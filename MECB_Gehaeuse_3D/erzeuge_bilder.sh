#!/bin/bash
# Erzeugt alle Bilder in bilder/ aus MECB_Gehaeuse.scad (ueber bilder.scad).
#
# Aufruf aus diesem Verzeichnis:   ./erzeuge_bilder.sh
# Braucht: openscad; ohne Bildschirm (Server, CI) zusaetzlich xvfb-run.
# Laufzeit: etwa 40 s. Zwei Stufen (Grund siehe Kopf von bilder.scad):
#   1. jedes Teil exakt (CGAL) in Einbaulage nach STL, parallel
#   2. Szenen aus diesen STLs farbig in der Vorschau aufnehmen, parallel
# Die Druckteil-Bilder zeigen die STL-Dateien dieses Verzeichnisses.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p bilder

# OpenSCAD braucht fuer PNG einen OpenGL-Kontext; ohne DISPLAY ueber xvfb
OSC=(openscad)
if [ -z "${DISPLAY:-}" ] && command -v xvfb-run >/dev/null; then
    OSC=(xvfb-run -a openscad)
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# Stufe 1: Einbaulage-STLs
for p in boden wand_vorn wand_hinten blende wand_rechts deckel \
         deckel_einsatz blende_einsatz; do
    openscad -q -o "$TMP/$p.stl" -D 'teil="keins"' -D 'bild="export"' \
        -D "P=\"$p\"" bilder.scad &
done
wait

# bild <datei> <kamera> <weitere -D ...>
# Kamera: entweder Augpunkt,Zielpunkt (6 Zahlen, Modellkoordinaten in mm)
# oder Drehung (7 Zahlen) - dann wird mit --viewall eingepasst.
bild() {
    local ziel=$1 kamera=$2; shift 2
    local defs=(-D 'teil="keins"' -D "stl_dir=\"$TMP\"")
    for d in "$@"; do defs+=(-D "$d"); done
    local opt=()
    [ "$(tr -cd , <<<"$kamera" | wc -c)" -eq 6 ] && opt=(--viewall --autocenter)
    "${OSC[@]}" -q -o "bilder/$ziel.png" --imgsize=1600,1200 \
        --camera="$kamera" "${opt[@]}" --projection=p \
        --colorscheme=Tomorrow "${defs[@]}" bilder.scad
}

# Gesamtansichten, schraeg von vorn links oben
bild zusammenbau "0,0,0,65,0,-35,600" 'bild="zusammenbau"' &
bild offen       "0,0,0,60,0,-30,600" 'bild="offen"' &
bild explosion   "0,0,0,65,0,-35,600" 'bild="explosion"' &
# Druckteile in Drucklage, schraeg von vorn oben, eingepasst
for t in boden wand blende wand_rechts deckel deckel_einsatz_luft \
         blende_einsatz probe; do
    bild "druck_$t" "0,0,0,50,0,20,400" 'bild="teil"' "druckteil=\"$t\"" &
done
wait
ls -1 bilder
