#!/bin/bash
# Packt alles fuer den Thingiverse-Upload in MECB_Gehaeuse_thingiverse.zip:
# STL-Dateien, OpenSCAD-Quelle, Bilder, Upload-Text und Dokumentation.
#
# Aufruf aus diesem Verzeichnis:   ./erzeuge_thingiverse.sh
# Erzeugt vorher die Bilder neu (erzeuge_bilder.sh), damit das Paket nie
# alte Bilder neben neuen STLs enthaelt. Die STLs selbst werden NICHT neu
# erzeugt - dafuer gilt der Aufruf aus der README; pruefe_geometrie.py
# meldet, wenn eine STL nicht zur Quelle passt.
set -euo pipefail
cd "$(dirname "$0")"

./erzeuge_bilder.sh >/dev/null

ZIP=MECB_Gehaeuse_thingiverse.zip
rm -f "$ZIP"
# -X: ohne Dateiattribute, damit das Paket bei gleichem Inhalt gleich bleibt
zip -q -X "$ZIP" \
    MECB_Gehaeuse_*.stl MECB_Gehaeuse.scad \
    THINGIVERSE.md README.md CHANGES.txt TODO.txt \
    bilder/*.png
unzip -l "$ZIP" | tail -n +4 | head -n -2
ls -l "$ZIP"
