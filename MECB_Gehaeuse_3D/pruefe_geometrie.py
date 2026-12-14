#!/usr/bin/env python3
"""Automatischer Geometriecheck fuer MECB_Gehaeuse.scad.

Rendert alle Gehaeuseteile in EINBAULAGE und in DRUCKLAGE mit OpenSCAD
und prueft mit exakten Booleschen Verschnitten (manifold3d):

  1. jedes Teil ist ein geschlossener Koerper aus genau einem Stueck
  2. Drucklage: liegt auf z = 0, steht im positiven x/y-Bereich, passt
     auf das Druckbett, und die STL-Datei im Repository stimmt mit der
     Quelle ueberein (Differenzvolumen 0)
  3. kein Teil schneidet ein anderes oder die Hardware (Backplane,
     Steckerleisten, Karten, Winkelbuchse von Slot 5)
  4. Montagewege sind frei: Waende und Deckel von oben aufsetzen,
     Seitenplatten seitlich einschieben, Karten nach oben herausziehen
  5. Rasteinsaetze rasten: ein Stueck nach aussen gezogen, schneidet
     jeder Haken seine Rastkante (Deckel: Leisten, Blende: Leisten)

Ein Verschnitt mit Volumen 0 ist eine beruehrende Flaeche (zulaessig).

Aufruf (aus diesem Verzeichnis):
    python3 pruefe_geometrie.py            # alles pruefen
    OPENSCAD_ARGS=--backend=cgal python3 pruefe_geometrie.py  # mit CGAL
Voraussetzungen: openscad (2021.01 oder neuer), Schrift Liberation Sans,
    pip install trimesh manifold3d numpy networkx scipy
Laufzeit: etwa 1-2 Minuten, fast alles davon OpenSCAD (parallel).
Rueckgabewert 0 = alles in Ordnung, 1 = mindestens ein Fehler.
"""
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

import numpy as np
import trimesh

HIER = os.path.dirname(os.path.abspath(__file__))
SCAD = os.path.join(HIER, "MECB_Gehaeuse.scad")
BETT = 256.0          # Druckbett in mm (Bambu Lab P2S)
TOL = 0.01            # mm3, darunter gilt ein Verschnitt als leer
SCHRITT = 0.5         # mm, Schrittweite der Montagewege

GEHAEUSE = ["boden", "wand_vorn", "wand_hinten", "blende", "wand_rechts",
            "deckel", "deckel_einsatz", "blende_einsatz"]
# Teile, die in Einbaulage aus mehreren Stuecken bestehen
STUECKE = {"deckel_einsatz": 4}         # ein Einsatz je Steckplatz
HARDWARE = ["bp", "buchsen", "slot5", "karten"]
# Druckteil: Name der STL-Datei (MECB_Gehaeuse_<name>.stl) -> -D-Werte
DRUCKTEILE = {
    "boden": ['teil="boden"'],
    "wand": ['teil="wand"'],
    "blende": ['teil="blende"'],
    "wand_rechts": ['teil="wand_rechts"'],
    "deckel": ['teil="deckel"'],
    "deckel_einsatz_luft": ['teil="deckel_einsatz"',
                            'deckel_einsatz="luft"'],
    "deckel_einsatz_zu": ['teil="deckel_einsatz"', 'deckel_einsatz="zu"'],
    "blende_einsatz": ['teil="blende_einsatz"'],
    "probe": ['teil="probe"'],
}
# Rastprobe: so weit wird ein Einsatz nach aussen gezogen; die Haken
# greifen 0.1 mm hinter der Rastkante an, bei 0.3 mm muss also jeder
# Haken 0.2 mm in seine Rastleiste ragen.
RAST_ZUG = 0.3

# Hilfsdatei: bindet die Quelle ein (teil = "keins" zeichnet nichts) und
# zeichnet je nach P genau ein Teil in Einbaulage oder einen Dummy.
HILFE = """include <%s>
if (P == "boden")       boden();
if (P == "wand_vorn")   wand_vorn();
if (P == "wand_hinten") wand_hinten();
if (P == "blende")      blende();
if (P == "wand_rechts") wand_rechts();
if (P == "deckel")      deckel();
if (P == "deckel_einsatz" || P == "deckel_einsatz_zug")
    translate([0, 0, P == "deckel_einsatz_zug" ? zug : 0])
        for (xc = SLOT_X) im_deckel(xc) deckel_einsatz();
if (P == "blende_einsatz" || P == "blende_einsatz_zug")
    translate([P == "blende_einsatz_zug" ? -zug : 0, 0, 0])
        in_blende() blende_einsatz();
if (P == "bp") translate([0, 0, -PCB_DICKE])
                   linear_extrude(PCB_DICKE) rrect(BP, BP, 2.54);
if (P == "buchsen") for (xc = SLOT_X)
                   translate([xc - 5, (BP - 94)/2, 0]) cube([10, 94, 11]);
if (P == "slot5")   slot5_dummy();
if (P == "karten")  for (xc = SLOT_X) karte_dummy(xc);
"""

fehler = []


# Programm und Zusatzargumente, z.B. unter Windows mit der Nightly:
#   OPENSCAD="C:/Program Files/OpenSCAD (Nightly)/openscad.com"
#   OPENSCAD_ARGS="--backend=cgal"
# (das Manifold-Backend der Nightly 2026.07.26 hinterlaesst an den
# Gravuren flaechenlose Splitter, Pruefpunkt 1 schlaegt dann fehl).
OPENSCAD = os.environ.get("OPENSCAD", "openscad")
OPENSCAD_ARGS = os.environ.get("OPENSCAD_ARGS", "").split()


def openscad(ziel, *defs, datei=SCAD):
    """Rendert datei mit den -D-Definitionen nach ziel (STL)."""
    cmd = [OPENSCAD] + OPENSCAD_ARGS + ["-q", "-o", ziel]
    for d in defs:
        cmd += ["-D", d]
    cmd.append(datei)
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(ziel):
        raise RuntimeError("OpenSCAD-Fehler bei %s:\n%s" % (ziel, r.stderr))
    return ziel


def pruefe(bedingung, text):
    print(("  ok    " if bedingung else "  FEHLER ") + text, flush=True)
    if not bedingung:
        fehler.append(text)


def schnitt(a, b):
    """Volumen des Booleschen Verschnitts zweier geschlossener Netze."""
    return trimesh.boolean.intersection([a, b], engine="manifold").volume


def weg(netz, richtung, laenge):
    """Ueberstrichener Raum: netz entlang richtung um 0..laenge bewegt.

    Angenaehert als Vereinigung verschobener Kopien im Abstand SCHRITT -
    ausreichend, weil alle Hindernisse dicker als SCHRITT sind (die
    duennste Platte, die Backplane, hat 1.6 mm).

    Laufzeit: statt n = laenge/SCHRITT Kopien auf einmal zu vereinigen
    (bei 300 Kopien einer Wand ueber 10 Minuten), wird VERDOPPELT:
    S = S u (S + d), d = SCHRITT, 2*SCHRITT, 4*SCHRITT ... Nach k Runden
    deckt S die Verschiebungen 0 .. (2^k - 1)*SCHRITT im Raster SCHRITT
    ab - mit nur log2(n) Vereinigungen."""
    r = np.asarray(richtung, float)
    s = netz.copy()
    d = SCHRITT
    abgedeckt = 0.0
    while abgedeckt < laenge:
        s = trimesh.boolean.union(
            [s, s.copy().apply_translation(r * d)], engine="manifold")
        abgedeckt += d
        d *= 2
    return s


def kollision(teil, richtung, laenge, hindernisse):
    """Volumen, das teil auf seinem Montageweg mit den Hindernissen teilt.

    teil kommt aus richtung (Einheitsvektor) aus bis zu laenge mm
    Entfernung in seine Endlage. Gleichwertig zu "teil entlang des Weges
    ueberstreichen" ist, die HINDERNISSE in Gegenrichtung zu verschieben
    und mit dem Teil in Endlage zu verschneiden - das ist viel billiger:
    die Waende haben Dutzende Schlitze und Loecher, ihr ueberstrichener
    Raum hatte 20 Mio. Dreiecke und brauchte 5.5 Minuten; Boden und
    Hardware sind dagegen fast nur senkrechte Prismen. Vorher werden die
    Hindernisse auf den Quader beschnitten, den der Weg ueberhaupt
    beruehrt."""
    r = np.asarray(richtung, float)
    lo, hi = teil.bounds
    lo = np.minimum(lo, lo + r * laenge) - 1
    hi = np.maximum(hi, hi + r * laenge) + 1
    box = trimesh.creation.box(bounds=[lo, hi])
    hind = trimesh.boolean.union(hindernisse, engine="manifold")
    hind = trimesh.boolean.intersection([hind, box], engine="manifold")
    if hind.volume < TOL:
        return 0.0
    return schnitt(weg(hind, -r, laenge), teil)


def main():
    tmp = tempfile.mkdtemp(prefix="mecb_geo_")
    hilfe = os.path.join(tmp, "hilfe.scad")
    with open(hilfe, "w") as f:
        f.write(HILFE % SCAD)

    # --- Rendern (parallel; OpenSCAD ist einfaedig)
    auftraege = {}
    with ThreadPoolExecutor(max_workers=os.cpu_count() or 4) as ex:
        for n in GEHAEUSE + HARDWARE:
            auftraege[n] = ex.submit(
                openscad, os.path.join(tmp, n + ".stl"),
                'teil="keins"', 'P="%s"' % n, datei=hilfe)
        for n in ["deckel_einsatz_zug", "blende_einsatz_zug"]:
            auftraege[n] = ex.submit(
                openscad, os.path.join(tmp, n + ".stl"),
                'teil="keins"', 'P="%s"' % n, "zug=%s" % RAST_ZUG,
                datei=hilfe)
        for t, defs in DRUCKTEILE.items():
            auftraege["druck_" + t] = ex.submit(
                openscad, os.path.join(tmp, "druck_%s.stl" % t), *defs)
        M = {n: trimesh.load(a.result()) for n, a in auftraege.items()}

    print("1. Geschlossene Koerper (Einbaulage)")
    for n in GEHAEUSE:
        m = M[n]
        stuecke = len(m.split(only_watertight=False))
        pruefe(m.is_watertight and stuecke == STUECKE.get(n, 1),
               "%-12s geschlossen=%s, Stuecke=%d" % (n, m.is_watertight,
                                                     stuecke))

    print("2. Drucklage und STL-Dateien im Repository")
    for t in DRUCKTEILE:
        m = M["druck_" + t]
        lo, hi = m.bounds
        pruefe(m.is_watertight and len(m.split(only_watertight=False)) == 1,
               "%-12s geschlossen, ein Stueck" % t)
        pruefe(abs(lo[2]) < 1e-3 and lo[0] > -1e-3 and lo[1] > -1e-3,
               "%-12s liegt auf z=0 im positiven x/y (min %s)"
               % (t, np.round(lo, 3).tolist()))
        groesse = hi - lo
        pruefe(max(groesse[0], groesse[1]) <= BETT,
               "%-12s passt aufs Bett: %.1f x %.1f x %.1f mm"
               % ((t,) + tuple(groesse)))
        repo = os.path.join(HIER, "MECB_Gehaeuse_%s.stl" % t)
        if os.path.exists(repo):
            r = trimesh.load(repo)
            d = (trimesh.boolean.difference([m, r], engine="manifold").volume
                 + trimesh.boolean.difference([r, m], engine="manifold").volume)
            pruefe(d < TOL, "%-12s STL im Repository aktuell (Diff %.3f mm3)"
                   % (t, d))
        else:
            pruefe(False, "%-12s STL fehlt im Repository" % t)

    print("3. Verschnitte in Einbaulage (0 = nur Beruehrung)")
    alle = GEHAEUSE + HARDWARE
    for i, a in enumerate(alle):
        for b in alle[i + 1:]:
            if a in HARDWARE and b in HARDWARE:
                continue            # Hardware untereinander: nicht unser Bier
            v = schnitt(M[a], M[b])
            if v >= TOL:
                pruefe(False, "%s x %s: %.2f mm3" % (a, b, v))
    pruefe(True, "alle Paare Gehaeuse/Gehaeuse und Gehaeuse/Hardware "
                 "geprueft")

    print("4. Montagewege")
    unten = [M[n] for n in ["boden"] + HARDWARE]
    for w in ["wand_vorn", "wand_hinten"]:
        v = kollision(M[w], (0, 0, 1), 150, unten)
        pruefe(v < TOL, "%s von oben aufsetzen ueber Boden, Backplane und "
                        "Karten: %.3f mm3" % (w, v))
    rahmen = [M[n] for n in ["boden", "wand_vorn", "wand_hinten", "blende",
                             "wand_rechts"] + HARDWARE]
    v = kollision(M["deckel"], (0, 0, 1), 30, rahmen)
    pruefe(v < TOL, "Deckel von oben aufsetzen: %.3f mm3" % v)
    rest = [M[n] for n in ["boden", "wand_vorn", "wand_hinten"] + HARDWARE]
    for n, r in [("blende", (-1, 0, 0)), ("wand_rechts", (1, 0, 0))]:
        v = kollision(M[n], r, 20, rest)
        pruefe(v < TOL, "%s seitlich einschieben: %.3f mm3" % (n, v))
    waende = [M[n] for n in ["wand_vorn", "wand_hinten", "blende",
                             "wand_rechts"]]
    v = kollision(M["karten"], (0, 0, 1), 120, waende)
    pruefe(v < TOL, "Karten ohne Deckel nach oben herausziehen: %.3f mm3"
           % v)

    print("5. Rasteinsaetze, %.1f mm nach aussen gezogen" % RAST_ZUG)
    for n, gegen in [("deckel_einsatz", "deckel"),
                     ("blende_einsatz", "blende")]:
        z = trimesh.boolean.intersection([M[n + "_zug"], M[gegen]],
                                         engine="manifold")
        teile = [t for t in z.split(only_watertight=False)
                 if abs(t.volume) >= TOL] if z.volume >= TOL else []
        soll = 2 * STUECKE.get(n, 1)
        pruefe(len(teile) == soll,
               "%s greift: %d von %d Haken in der Rastleiste (%.2f mm3)"
               % (n, len(teile), soll, z.volume))

    print()
    if fehler:
        print("%d FEHLER" % len(fehler))
        return 1
    print("Alles in Ordnung.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
