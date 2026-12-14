// =====================================================================
//  Bildszenen fuer README und Thingiverse. Wird von erzeuge_bilder.sh
//  aufgerufen; bindet die Quelle ein und zeichnet je nach "bild" eine
//  Szene. Druckt man nichts davon - hier entstehen nur PNG-Dateien.
//
//  teil = "keins" (per -D) schaltet die Ausgabe der Quelle selbst ab.
//
//  WARUM ZWEI STUFEN: die OpenSCAD-Vorschau (OpenCSG) stellt Teile mit
//  sehr vielen Ausschnitten falsch dar - die Waende erschienen
//  durchsichtig, obwohl die STL geschlossen ist. Deshalb rendert
//  erzeuge_bilder.sh jedes Teil zuerst exakt (CGAL) in Einbaulage nach
//  stl_dir (bild = "export"), und die Szenen importieren diese STLs.
//  Importierte Netze zeigt die Vorschau korrekt UND farbig.
// =====================================================================
include <MECB_Gehaeuse.scad>

stl_dir = ".";          // Verzeichnis der Einbaulage-STLs (per -D)
P = "";                 // Teil fuer bild = "export"
module t(n) import(str(stl_dir, "/", n, ".stl"));

if (bild == "export") {
    if (P == "boden")       boden();
    if (P == "wand_vorn")   wand_vorn();
    if (P == "wand_hinten") wand_hinten();
    if (P == "blende")      blende();
    if (P == "wand_rechts") wand_rechts();
    if (P == "deckel")      deckel();
    if (P == "deckel_einsatz") for (xc = SLOT_X) im_deckel(xc) deckel_einsatz();
    if (P == "blende_einsatz") in_blende() blende_einsatz();
}

bild = "zusammenbau";   // [zusammenbau, offen, explosion, teil]
explosion = 45;         // Abstand der Teile in der Explosionsansicht

// geschlossenes Gehaeuse, wie es auf dem Tisch steht
if (bild == "zusammenbau") {
    color("gainsboro")      t("boden");
    color("silver")         t("wand_vorn");
    color("silver")         t("wand_hinten");
    color("lightsteelblue") t("blende");
    color("lightsteelblue") t("wand_rechts");
    color("gainsboro")      t("deckel");
    color("dimgray")        t("deckel_einsatz");
    color("dimgray")        t("blende_einsatz");
}

// ohne Deckel und ohne vordere Wand: Blick auf Backplane, Karten und
// Kartenfuehrung der hinteren Wand
if (bild == "offen") {
    color("gainsboro")      t("boden");
    color("silver")         t("wand_hinten");
    color("lightsteelblue") t("blende");
    color("lightsteelblue") t("wand_rechts");
    color("dimgray")        t("blende_einsatz");
    backplane_dummy();
    slot5_dummy();
    for (xc = SLOT_X) karte_dummy(xc);
}

// Explosionsansicht: jedes Teil in seiner Montagerichtung abgerueckt
if (bild == "explosion") {
    e = explosion;
    color("gainsboro")      translate([0, 0, -e])     t("boden");
    color("silver")         translate([0, -e, 0])     t("wand_vorn");
    color("silver")         translate([0,  e, 0])     t("wand_hinten");
    color("lightsteelblue") translate([-e, 0, 0])     t("blende");
    color("lightsteelblue") translate([ e, 0, 0])     t("wand_rechts");
    color("gainsboro")      translate([0, 0, 1.5*e])  t("deckel");
    color("dimgray")        translate([0, 0, 2.2*e])  t("deckel_einsatz");
    color("dimgray")        translate([-1.6*e, 0, 0]) t("blende_einsatz");
    translate([0, 0, -e/2]) {
        backplane_dummy();
        slot5_dummy();
        for (xc = SLOT_X) karte_dummy(xc);
    }
}

// ein einzelnes Druckteil in Drucklage (Name per -D druckteil=...)
druckteil = "boden";
if (bild == "teil") color("lightsteelblue")
    import(str("MECB_Gehaeuse_", druckteil, ".stl"));
