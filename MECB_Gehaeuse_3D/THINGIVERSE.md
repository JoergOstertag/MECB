# Thingiverse-Upload

Alles, was im Upload-Formular von Thingiverse einzutragen ist, steht
unten zum Kopieren bereit (Englisch, weil Thingiverse international
ist). Das Paket `MECB_Gehaeuse_thingiverse.zip` enthaelt alle Dateien;
es entsteht mit `./erzeuge_thingiverse.sh`.

**Vor dem Upload:** das Gehaeuse ist bisher nur gerechnet, nicht
gedruckt (TODO.txt, Punkte 1b, 2b, 2c, 3, 11). Erst nach einem
erfolgreichen Probedruck hochladen - oder den Abschnitt "Status"
unten so stehen lassen.

**Lizenz:** im Formular selbst waehlen. Das MECB-Repository hat keine
Lizenzdatei; das Gehaeuse ist ein eigener Entwurf, der nur auf die
Masse der MECB-Platinen passt. Vorschlag: Creative Commons -
Attribution - Share Alike (CC BY-SA 4.0). DigicoolThings wird in der
Beschreibung genannt.

## Dateien zum Hochladen

| Datei                                      | Thingiverse-Bereich       |
|--------------------------------------------|---------------------------|
| MECB_Gehaeuse_boden.stl                    | Things Files              |
| MECB_Gehaeuse_wand.stl (2x drucken)        | Things Files              |
| MECB_Gehaeuse_blende.stl                   | Things Files              |
| MECB_Gehaeuse_wand_rechts.stl              | Things Files              |
| MECB_Gehaeuse_deckel.stl                   | Things Files              |
| MECB_Gehaeuse_deckel_einsatz_luft.stl (4x) | Things Files              |
| MECB_Gehaeuse_deckel_einsatz_zu.stl        | Things Files              |
| MECB_Gehaeuse_blende_einsatz.stl           | Things Files              |
| MECB_Gehaeuse_probe.stl                    | Things Files              |
| MECB_Gehaeuse.scad                         | Things Files (Customizer) |
| bilder/zusammenbau.png                     | Bild 1 (Titelbild)        |
| bilder/offen.png                           | Bild 2                    |
| bilder/explosion.png                       | Bild 3                    |
| bilder/druck_*.png                         | Bilder 4-11               |

Nach dem Probedruck ein Foto des echten Gehaeuses als Titelbild
voranstellen - Fotos verkaufen ein Thing besser als Renderings.

---

## Name

MECB Enclosure - Minimalist Europe Card Bus case (4 slots, 100x100 cards)

## Category / Tags

Category: Electronics > Electronics Cases (or: Gadgets > Computer)

Tags: `MECB`, `ECB`, `Europe Card Bus`, `retro computer`, `6809`,
`6502`, `backplane`, `card cage`, `enclosure`, `case`, `eurocard`,
`DIN 41612`, `homebrew computer`, `openscad`, `customizable`

## Summary

A printable card cage for the **Minimalist Europe Card Bus (MECB)** by
DigicoolThings: the 4-slot backplane lies flat on the floor, the
100 x 100 mm cards stand upright in printed card guides with lead-in
funnels. Finger openings in the lid let you grip each card. Fully
parametric OpenSCAD source.

## Description

The enclosure holds the MECB backplane (99.8 x 99.8 mm) with up to four
cards plus the right-angle slot 5 connector. All hardware dimensions
were taken from the Gerber files of the MECB repository
(https://github.com/DigicoolThings/MECB), not guessed.

**Parts** (nine files, eleven prints):

- `boden` - floor plate with standoffs for the backplane
- `wand` - long wall with the card guides, **print twice** (front and
  back are the same part)
- `blende` - left side plate with a window for the power connectors;
  it belongs on the left (its catch ribs would hit the slot 5
  connector on the right)
- `blende_einsatz` - snap-in insert for that window with cut-outs for
  USB-C, barrel jack, screw terminal and LED (positions estimated from
  a photo - measure your power module and adjust `STROM_AUSSCHNITTE`)
- `wand_rechts` - right side plate with ventilation
- `deckel` - lid with an opening above every slot for a snap-in insert
- `deckel_einsatz_luft` (vented, print four) or `deckel_einsatz_zu`
  (closed) - lid inserts; with `deckel_einsatz="ausschnitt"` and
  `DECKEL_AUSSCHNITT` you get an insert with cut-outs for a card with
  connectors on its top edge
- `probe` - small test piece: one card guide and one standoff. Print
  this first to check card fit and M3 self-tapping.

The case is symmetric about the backplane centre: walls, side plates and
lid can be swapped or turned round. Every part carries its (German)
name engraved on an inside face.

Outer size: 117.8 x 107.0 x 142.9 mm. Largest part: 134.9 mm, so it
fits any 180 mm bed.

**Hardware** (all self-tapping into the plastic, 2.7 mm pilot holes;
set `schraube="holz"` for 3.0 mm countersunk wood screws, 2.4 mm
pilot holes):

| Qty | Screw                         | Where                     |
|----:|-------------------------------|---------------------------|
|   6 | M3 x 8, any head              | backplane to floor        |
|  12 | M3 x 10 countersunk (DIN 7991) | walls to floor, side plates |
|   4 | M3 x 12 countersunk (DIN 7991) | lid                       |

**Assembly order** (it matters):

1. Screw the backplane onto the floor standoffs.
2. Plug in the cards.
3. Lower both walls from above and screw them horizontally into the
   floor blocks.
4. Fit the side plates, then the lid. Snap the inserts in from the
   outside; to remove one, press its two tongues together from inside.

**Before printing** measure two values on your own build and set them
in the .scad file (all parameters show up in the OpenSCAD Customizer panel): `STECKHOEHE` (card bottom edge
above the backplane, default 13.5 mm), `UEBERSTAND_SLOT5` and
`SLOT5_H` (overhang and height of the right-angle slot 5 connector,
defaults 6 mm and 13 mm).

The repository contains `pruefe_geometrie.py`, which checks every part
for closed geometry, print orientation and collisions (parts against
each other, against the backplane and cards, and along every assembly
path).

**Status:** designed and checked in CAD, test print pending.

## Print Settings

- Printer: any FDM, bed >= 140 mm (designed for a Bambu Lab P2S)
- Rafts: No
- Supports: **No** - every part is already in print orientation, all
  overhangs <= 45 degrees
- Resolution: 0.2 mm
- Infill: 20-30 %
- Walls: **4 perimeters** (0.4 mm nozzle) - with 3 perimeters the 3 mm
  walls keep a thin infill core
- Filament: PLA or PETG

## Post-Printing

Run each M3 screw in once and back it out before assembly; the pilot
holes form their thread on the first pass. No other post-processing.

## How I Designed This

OpenSCAD, fully parametric. Dimensions from the MECB Gerber files
(edge cuts and drill files). Clearances verified with Boolean
intersections of all parts (automated script in the source folder).
