# MECB-Gehaeuse (3D-Druck)

Gehaeuse fuer den Minimalist Europe Card Bus (DigicoolThings). Die
Backplane liegt flach am Boden, die Karten stehen senkrecht darin.
Quelle ist `MECB_Gehaeuse.scad`; die STL-Dateien daneben sind daraus
erzeugt und koennen jederzeit neu erzeugt werden.

![Zusammenbau](bilder/zusammenbau.png)

Der Rahmen besteht aus **vier Seitenteilen** (senkrechte Teilung an den
Ecken). Kein Teil ist in Drucklage hoeher als 17 mm - vorher brauchte
der einteilige Rahmen 135 mm Bauhoehe.

## Dateien

| Datei                         | Inhalt                                   |
|-------------------------------|------------------------------------------|
| MECB_Gehaeuse.scad            | Quelle, alle Masse und Parameter         |
| MECB_Gehaeuse_boden.stl       | Bodenplatte 5 mm, Backplane-Dome, Sockel |
| MECB_Gehaeuse_wand.stl        | Laengswand mit Kartenfuehrung, 2x drucken|
| MECB_Gehaeuse_blende.stl      | linke Seite, Fenster fuer das Netzteil   |
| MECB_Gehaeuse_wand_rechts.stl | rechte Seite, Lueftung                   |
| MECB_Gehaeuse_deckel.stl      | Deckel mit 4 Oeffnungen fuer Einsaetze   |
| ..._deckel_einsatz_luft.stl   | Deckeleinsatz mit Querschlitzen          |
| ..._deckel_einsatz_zu.stl     | Deckeleinsatz geschlossen                |
| ..._blende_einsatz.stl        | Blendeneinsatz, nur Stromanschluesse     |
| MECB_Gehaeuse_probe.stl       | Testteil: ein Fuehrungskanal und ein Dom |
| pruefe_geometrie.py           | automatischer Geometriecheck (s. unten)  |
| bilder.scad, erzeuge_bilder.sh| Bilder in bilder/ erzeugen               |
| erzeuge_thingiverse.sh        | Upload-Paket fuer Thingiverse packen     |
| THINGIVERSE.md                | Upload-Text (Englisch), Lizenzhinweis    |
| MECB_Gehaeuse_thingiverse.zip | Upload-Paket: STLs, Quelle, Bilder, Doku |
| screenshot_slot5_ecke.png     | rechte vordere Ecke: Saeule ueber Slot 5 |

Jedes Druckteil liegt in seiner STL-Datei schon in Drucklage: z = 0 ist
das Druckbett, x und y sind positiv.

## Symmetrie und Beschriftung

Der Innenraum liegt symmetrisch zur Backplane-Mitte (Nutzerwunsch
2026-11-27: Teile sollen sich vertauschen lassen). Links ist dafuer
derselbe Freiraum von 6 mm wie rechts, wo ihn die Winkelbuchse von
Slot 5 braucht; das Gehaeuse ist dadurch 5.4 mm laenger als vorher.
Daraus folgt:

- vordere und hintere Wand sind DASSELBE Teil (`wand`, zweimal
  drucken), die hintere ist die vordere um 180 Grad gedreht;
- der Deckel passt in beiden Lagen, die Einsatzoeffnungen liegen in
  beiden Lagen ueber den Karten;
- blende und wand_rechts haben dieselben Schraubloecher. Die blende
  gehoert nach links: ihre Rastleisten fuer den Blendeneinsatz saessen
  rechts auf der Winkelbuchse von Slot 5;
- nur der Boden hat eine feste Lage: die Backplane-Loecher selbst sind
  nicht symmetrisch.

Jedes Teil traegt seinen Namen als 0.6 mm tiefe Gravur auf einer
Innenflaeche (Schrift 5 mm, Liberation Sans Bold): BODEN oben auf der
Bodenplatte, WAND 2x innen unter der Backplane-Hoehe, DECKEL auf der
Unterseite links, BLENDE LINKS und RECHTS innen unterhalb des Fensters
bzw. der Schlitze. Die Gravuren liegen so, dass sie von innen gelesen
richtig stehen. OpenSCAD braucht dafuer die Schrift Liberation Sans
(unter Ubuntu Paket `fonts-liberation`, unter Windows mit OpenSCAD
mitgeliefert).

## Abmessungen der Druckteile

| Teil        |     x |     y |    z | Hinweis zum Druck               |
|-------------|------:|------:|-----:|---------------------------------|
| boden       | 117.8 | 107.0 | 17.0 | flach, Dome nach oben           |
| wand (2x)   | 117.8 | 134.9 | 12.0 | liegt auf der Aussenflaeche     |
| blende      | 134.5 | 100.6 | 11.0 | Aussenseite unten, Leisten oben |
| wand_rechts | 134.5 | 100.6 |  3.0 | liegt flach                     |
| deckel      | 117.8 | 107.0 |  8.0 | Aussenseite unten, Kragen oben  |
| d._einsatz  |  87.7 |  16.7 |  9.6 | je Steckplatz einer, Zungen oben|
| b._einsatz  |  84.7 |  23.7 | 12.6 | Aussenseite unten, Zungen oben  |
| probe       |  44.0 |  14.0 | 40.0 | zuerst drucken                  |

Aussenmass des Gehaeuses: 117.8 x 107.0 x 142.9 mm. Groesster
Bettbedarf: 134.9 mm in einer Achse. Kein Teil braucht
Stuetzmaterial; alle Anbauteile (Stege, Saeulen, Dome, Rastleisten,
Rastzungen) zeigen in Drucklage nach oben. Die Senkungen liegen am
Bett (Waende, Deckel, blende) oder oben (wand_rechts); als Kegel mit
45 Grad druckt sich auch die Senkung am Bett ohne Stuetzen.

## Mehrere Teile in einem Druck

Fertige Druckplatten mit mehreren Teilen liegen hier bewusst NICHT
(Nutzerentscheidung 2026-11-26). Das Anordnen auf dem Bett macht der
Slicer besser: alle gewuenschten STL-Dateien laden und automatisch
anordnen lassen - der Slicer kennt das eigene Bett, den
Reinigungsbereich und die Teile, die man gerade NICHT drucken will.

Auf ein Bett von 256 x 256 mm (Bambu Lab P2S) gehen die sieben grossen
Teile ohnehin nicht in einem Durchgang: ihre Grundflaechen sind zusammen
82058 mm^2, das Bett hat 65536 mm^2 - das reicht auch bei lueckenlosem
Packen nicht. Jedes EINZELNE Teil passt dagegen bequem, das groesste
braucht 134.9 mm in einer Achse.

## Aufbau und Verschraubung

Die Laengswaende tragen die Gewinde fuer Deckel und Seitenplatten; der
Boden traegt vier Sockel, an die die Laengswaende WAAGRECHT von aussen
geschraubt werden. Die Waende haben unterhalb der Backplane nichts, was
nach innen ragt - sonst stiessen sie beim Aufsetzen an die schon
montierte Backplane (so war es bis 2026-11-27, siehe CHANGES.txt).

Alle Gehaeuseschrauben sind SENKKOPFSCHRAUBEN (90 Grad, DIN 965 /
ISO 7046 oder DIN 7991) und liegen ganz versenkt (Nutzerentscheidung
2026-12-14), siehe die Schraubenarten unten. Bei Senkkopfschrauben
zaehlt die Laenge MIT dem Kopf.

| Verbindung                | Schrauben          | Richtung                |
|---------------------------|--------------------|-------------------------|
| Backplane -> Boden        | 6x M3x8            | von oben, Kopf beliebig |
| Laengswand -> Boden       | 4x M3x10 Senkkopf  | waagrecht, vorn/hinten  |
| Deckel -> Laengswand      | 4x M3x12 Senkkopf  | von oben                |
| blende -> Laengswand      | 4x M3x10 Senkkopf  | von links               |
| wand_rechts -> Laengswand | 4x M3x10 Senkkopf  | von rechts              |

Die Seitenplatten brauchen M3x10, nicht M3x12: 3 mm Platte plus 9 mm
Gewinde waeren 1 mm mehr, als die Bohrung in der Saeule tief ist (8 mm).
Die Bodensockel sind 8 mm tief, eine M3x10 greift dort 7 mm.

Die Schraubloecher des Deckels liegen symmetrisch zur Gehaeusemitte
(8.5 mm von der linken und rechten, 6.5 mm von der vorderen und hinteren
Aussenkante): der Deckel passt auch um 180 Grad gedreht.

Alle Schrauben schneiden sich selbst in den Kunststoff. Der Parameter
`schraube` waehlt die Schraubenart; je Art stehen Kernloch,
Durchgangsloch, Kopfdurchmesser und Senkwinkel in der scad:

| schraube   | Schraube                     | Kernloch | Loch   | Kopf   |
|------------|------------------------------|---------:|-------:|-------:|
| "metrisch" | M3 Senkkopf DIN 7991         |   2.7 mm | 3.4 mm | 6.0 mm |
| "holz"     | Holz-/Spanplattenschr. 3.0mm |   2.4 mm | 3.4 mm | 6.0 mm |

Die Senkung ist ein 90-Grad-Kegel, 0.3 mm groesser als der Kopf, und
0.2 mm tiefer (`senk_tiefer`), damit der Kopf ganz unter der
Oberflaeche liegt. Andere Schrauben: die Zeile `SCHRAUBE_METRISCH` bzw.
`SCHRAUBE_HOLZ` anpassen, die STL-Dateien neu erzeugen.

## Rasteinsaetze in Deckel und Blende

Deckel und Blende haben Oeffnungen, in die von aussen ein Einsatz
einrastet (Nutzerentscheidung 2026-12-14). Die Oeffnungen sind fuer
alle Einsaetze gleich; die Aussparungen fuer eine bestimmte Karte oder
fuer die Stromanschluesse traegt der Einsatz.

- **Deckel:** ueber jedem Steckplatz eine Oeffnung 15 x 86 mm, aussen
  ein Falz 1 mm breit und 1.2 mm tief, in dem die Platte des Einsatzes
  buendig liegt. Unter dem Deckel sitzt an jedem Oeffnungsende eine
  Rastleiste (1.5 x 10 mm, 5 mm tief). Die Rastzungen des Einsatzes
  (8 x 1 mm, 6.6 mm lang) greifen mit 0.7 mm Haken hinter diese
  Leisten; sie enden 1.4 mm ueber der Kartenoberkante.
- **Blende:** das Fenster reicht in y von der Stirnseite der vorderen
  Saeule bis zur hinteren (83 mm, y = 8.4..91.4) und in z von 0 bis
  22 mm. Innen an der Blende sitzt an jedem Fensterende eine
  Rastleiste (1.5 x 10 mm, 8 mm tief, z = 6..16); die Zungen des
  Blendeneinsatzes (9.6 mm lang) greifen hinter sie. Die Leisten liegen
  unter dem 45-Grad-Anlauf der Saeulen (die erst 14 mm ueber der
  Backplane beginnen, an der Leiste bei z = 21.5). Die Schrauben der
  Blende liegen ausserhalb des Fensters.

Einsaetze fuer den Deckel (`teil="deckel_einsatz"`, Parameter
`deckel_einsatz`): `luft` mit 13 Querschlitzen 3 x 9 mm, `zu`
geschlossen, `ausschnitt` mit den Rechtecken aus `DECKEL_AUSSCHNITT`
(fuer Karten mit Steckern an der Oberkante). Der Blendeneinsatz
(`teil="blende_einsatz"`) hat die Aussparungen aus
`STROM_AUSSCHNITTE`. BEIDE LISTEN SIND AUS FOTOS GESCHAETZT, nicht
gemessen - vor dem Druck an Karte bzw. Netzteil nachmessen (TODO).

Der Deckel hat ausserhalb der Einsaetze Luftschlitze links von Slot 1
und rechts von Slot 4: je zwei Schlitze 4 mm breit bei x = 0.4 / 6.9
und 92.9 / 99.4; die aeusseren laufen y = 12..88, die inneren sind 48 mm
lang (links y = 12..60, rechts um die Mitte gedreht), daneben liegt
links die Gravur DECKEL. Das Lochbild ist in beiden Deckellagen gleich.

Zum Loesen eines Einsatzes beide Zungen von innen zusammendruecken -
beim Deckel also Deckel abnehmen. Die Dehnung der Zungen beim
Einrasten: Deckel 2.4 %, Blende 1.1 % (`1.5 t f / L^2`).

## Mindestdicken

Damit im Betrieb nichts ausbricht, ist jede tragende Stelle auf ihr
duennstes Mass hin geprueft. Die kritische Groesse ist nicht die Wand,
sondern das Material, das einen Schraubenkopf haelt - gemessen an der
Geometrie, nicht aus den Parametern gerechnet:

| Stelle                                  |    Mass |
|-----------------------------------------|--------:|
| Wand, Deckel, Seitenplatten             | 3.00 mm |
| Boden                                   | 5.00 mm |
| Kegelsenkung, Tiefe                     | 1.65 mm |
| zylindrisches Loch unter der Senkung    | 1.35 mm |
| Material Senkung -> Plattenkante        | >= 1 mm |
| Wandung um ein M3-Gewinde, Dome         | 2.65 mm |
| Wandung um ein M3-Gewinde, Saeule       | 3.15 mm |
| Wandung um ein M3-Gewinde, Bodensockel  | 3.15 mm |

Die Senkung ist ein 90-Grad-Kegel (oben 6.3 mm, unten 3.4 mm) plus
0.2 mm (`senk_tiefer`), damit ein 6.0-mm-Kopf ganz unter der Oberflaeche
liegt. Ein Senkkopf liegt auf der ganzen Kegelflaeche auf; die Regel
"2 mm Material unter der Senkung" gilt fuer die flache Senkung eines
Zylinderkopfs, unter der nur ein duenner Boden den Kopf haelt. Ob der
Lochrand von 1.35 mm am gedruckten Teil haelt, ist ein Pruefpunkt
(TODO).

Die Seitenplatten-Schrauben sitzen 4.5 mm vom Innenmass, die Senkung
endet 1.15 mm vor der Plattenkante. Die untere Schraube sitzt bei
z = 28, oberhalb des Blendenfensters (z bis 22, Falz bis 23).

### Einordnung nach den gaengigen Konstruktionsregeln

Recherche 2026-11-26 (Quellen am Ende des Abschnitts). Die
veroeffentlichten Regeln fuer FDM-Gehaeuse nennen 2 mm als Minimum und
2 bis 3 mm als ueblichen Bereich; 3.2 mm (vier Perimeter bei 0.4-mm-
Duese) gelten als besser fuer ein Gehaeuse, das man staendig in die
Hand nimmt. Dieses Gehaeuse liegt damit am oberen Ende des ueblichen
Bereichs:

| Regel                                   | Vorgabe     | hier           |
|-----------------------------------------|-------------|----------------|
| Wandstaerke Gehaeuse, Minimum           | 2.0 mm      | 3.0 mm         |
| Wandstaerke, ueblicher Bereich          | 2.0..3.0 mm | 3.0 mm         |
| Wand bei staendiger Handhabung          | 3.2 mm      | 3.0 mm Deckel  |
| Material rund um ein Schraubloch        | >= 1x Loch  | 2.65..4.15 mm  |
| Gewindeeingriff selbstschneidend        | 2.0..2.5x d | 2.33..3.0x d   |
| Kernloch, Anteil am Nenndurchmesser     | 80..90 %    | 90 % (2.7 mm)  |
| Versteifungsrippe, Dicke                | 60..80 %    | 2 mm von 3 mm  |
| Versteifungsrippe, Hoehe                | <= 3x Wand  | <= 9 mm        |

Nicht erfuellt ist nur zweierlei, beides knapp: die Dome der
Backplane-Verschraubung haben 2.65 mm Material um das 2.7-mm-Kernloch
(die Regel will 2.7 mm, also 0.05 mm mehr - `dom_bp_d` von 8 auf
8.2 mm wuerde reichen), und der Deckel hat 3.0 statt 3.2 mm. Der
Deckel wird bei jedem Kartenwechsel abgenommen, traegt aber nichts; er
hat zusaetzlich einen 3 mm hohen Kragen rundum, der wie ein Flansch
wirkt.

Die duennste Stelle ist nicht die Wand, sondern die Flaeche: die
Seitenplatten sind 134.5 x 100.6 mm bei 3.0 mm und nur an vier Punkten
verschraubt. Als allseitig gelenkig gelagerte Platte gerechnet
(`D = E t^3 / (12 (1 - nu^2))`, nu = 0.35, Punktlast 20 N in der
Mitte) biegt sie sich 0.33 mm bei E = 3500 MPa bis 0.46 mm bei
E = 2500 MPa; die vier Punktauflagen sind weicher als eine
Linienauflage, real ist also etwa das Zwei- bis Dreifache zu erwarten.
Fuer einen Deckel ohne Tragfunktion reicht das. 4 statt 3 mm waeren
2.37-mal so steif (t^3), kosten aber 2 mm Aussenmass je Seite - erst
nach dem Druck entscheiden (TODO-Punkt 6).

Fuer den Slicer folgt daraus eine Einstellung: bei 0.4-mm-Duese
ergeben drei Perimeter je Seite 2.64 mm, in der Mitte der 3-mm-Wand
bleiben also 0.36 mm Fuellung. Mindestens VIER Perimeter einstellen,
dann ist die Wand durchgehend massiv.

Quellen: Hubs (Enclosure design for 3D printing), FacFox Enclosure
Design Guide, JC Fasteners "Plastite" Thread Forming Screws Technical
Guide, Core77 (Ribs and Gussets).

## Reihenfolge des Zusammenbaus

Die Reihenfolge ist nicht beliebig; sie folgt aus geprueften
Verschnitt-Tests (siehe CHANGES.txt):

1. **Backplane auf die Dome des Bodens schrauben** (6x M3x8). Das muss
   zuerst geschehen: zwei der sechs Schrauben (x = 3.81, y = 3.81 und
   y = 96.012) liegen danach halb unter den Saeulen der Laengswaende
   (Saeule bis x = 3.0, Unterkante 14 mm ueber der Backplane), ein
   Schrauber kommt dort nicht mehr hin.
2. **Karten einstecken**, solange noch keine Wand steht.
3. **die beiden Waende** von oben aufsetzen und waagrecht von
   aussen in die Sockel des Bodens schrauben (je 2x M3x10 Senkkopf).
4. **blende und wand_rechts** anschrauben, **Deckel** zuletzt.

Die Backplane laesst sich nicht von oben durch den fertigen Rahmen
einsetzen - Fuehrungsstege und Saeulen versperren den Weg (gemessen:
19 695 mm3 im Einschubweg). Mit der vierteiligen Teilung ist das kein
Problem, weil die Waende zuletzt kommen - vorausgesetzt, sie tragen
unterhalb der Backplane nichts nach innen. Das ist seit 2026-11-27
geprueft (Verschnitt des Aufsetzwegs mit der Backplane: 0 mm3; der
Stand davor hatte 2018 mm3 Konflikt durch die Gewindedome der Waende).

## Kartenfuehrung - Masse der Passung

| Mass                                | Wert                         |
|-------------------------------------|------------------------------|
| Kanalbreite, Karte 1.6 mm           | 3.0 mm, also 0.7 mm je Seite |
| Kanalbreite oben (Einfuehrtrichter) | 4.6 mm                       |
| Fuehrungstiefe an der Kartenkante   | 1.6 mm je Seite              |
| Luft ueber der Kartenoberkante      | 8.0 mm, mit Deckel 5.0 mm    |
| Einsatzoeffnung im Deckel je Slot   | 15 x 86 mm                   |

Der Einfuehrtrichter sitzt auf den obersten 10 mm der Stege: dort weicht
der Steg in x um 0.8 mm nach aussen (der Kanal wird breiter) und zieht
sich in y auf 0.6 mm zurueck. Man muss die Kartenkante beim Einstecken
also nicht auf 3.0 mm genau treffen.

Der senkrechte Weg einer Karte aus dem Steckplatz heraus ist frei
geprueft - eine Karte laesst sich gerade nach oben herausziehen.

Zum Kartenwechsel wird der Deckel abgenommen (vier Schrauben). Ohne
Einsatz gibt die Deckeloeffnung eines Steckplatzes 15 x 86 mm der
Kartenoberkante frei; Stecker an der Oberkante einer Karte bekommen
ihre Aussparung im Einsatz (siehe "Rasteinsaetze in Deckel und
Blende").

## Bilder

| Innen (ohne Deckel und vordere Wand) | Explosionsansicht |
|---|---|
| ![offen](bilder/offen.png) | ![Explosion](bilder/explosion.png) |

| boden | wand (2x) | deckel |
|---|---|---|
| ![](bilder/druck_boden.png) | ![](bilder/druck_wand.png) | ![](bilder/druck_deckel.png) |
| **blende** | **wand_rechts** | **probe** |
| ![](bilder/druck_blende.png) | ![](bilder/druck_wand_rechts.png) | ![](bilder/druck_probe.png) |
| **deckel_einsatz_luft** | **blende_einsatz** | |
| ![](bilder/druck_deckel_einsatz_luft.png) | ![](bilder/druck_blende_einsatz.png) | |

Die Druckteile sind in Drucklage abgebildet, so wie sie aufs Bett
kommen. Alle Bilder entstehen mit `./erzeuge_bilder.sh` (etwa 25 s,
braucht ohne Bildschirm `xvfb-run`). Das Skript rendert jedes Teil
zuerst exakt nach STL und nimmt dann die importierten Netze auf: die
OpenSCAD-Vorschau stellte die Waende mit ihren vielen Ausschnitten
sonst durchsichtig dar - ein reiner Darstellungsfehler, die STLs sind
geschlossen.

## Thingiverse

`THINGIVERSE.md` enthaelt alle Formularfelder zum Kopieren (Name,
Tags, Beschreibung, Print Settings) und den Lizenzhinweis;
`./erzeuge_thingiverse.sh` erzeugt die Bilder neu und packt
`MECB_Gehaeuse_thingiverse.zip`. Hochladen erst nach dem Probedruck
(TODO.txt Punkt 12).

## STL-Dateien neu erzeugen

```bash
for t in boden wand blende wand_rechts deckel probe blende_einsatz; do
    openscad -o "MECB_Gehaeuse_$t.stl" -D "teil=\"$t\"" MECB_Gehaeuse.scad
done
for a in luft zu; do
    openscad -o "MECB_Gehaeuse_deckel_einsatz_$a.stl" \
        -D 'teil="deckel_einsatz"' -D "deckel_einsatz=\"$a\"" \
        MECB_Gehaeuse.scad
done
```

Mit Holzschrauben: zusaetzlich `-D 'schraube="holz"'`. Ein Einsatz
mit Aussparungen fuer eine Karte: `-D 'deckel_einsatz="ausschnitt"'`,
vorher `DECKEL_AUSSCHNITT` auf die gemessenen Werte setzen.

Von der Zusammenbau-Ansicht (`teil="alle"`) wird KEINE STL-Datei
erzeugt. Sie ist nur zum Ansehen in OpenSCAD (F5) gedacht; als Datei
neben den Druckteilen war sie eine Einladung, sie zu drucken. Wer sie
sehen will, oeffnet `MECB_Gehaeuse.scad` und laesst `teil` auf `alle`.

Unter Windows liegt das Programm als
`C:\Program Files\OpenSCAD\openscad.com` (Konsolenfassung; eine
Nightly-Installation liegt in `OpenSCAD (Nightly)\`), unter Ubuntu
als `openscad`. Die Aufrufe laufen unter Cygwin/Git Bash ebenso
wie unter Ubuntu.

## Verschnitt-Tests (automatisch)

Die Freigaengigkeit der Teile ist nicht geschaetzt, sondern mit
Booleschen Verschnitten geprueft. Seit 2026-11-30 steht der komplette
Check als Skript im Repository:

```bash
pip install trimesh manifold3d numpy networkx scipy
python3 pruefe_geometrie.py
# andere OpenSCAD-Fassung bzw. anderes Backend:
OPENSCAD="C:/Program Files/OpenSCAD (Nightly)/openscad.com" \
    OPENSCAD_ARGS=--backend=cgal python3 pruefe_geometrie.py
```

Laufzeit etwa 1 Minute, Rueckgabewert 0 = alles in Ordnung. Mit der
OpenSCAD-Nightly 2026.07.26 unter Windows CGAL verwenden: ihr
Manifold-Backend hinterlaesst an den Gravuren flaechenlose Splitter,
Punkt 1 schlaegt dann fehl. Die STL-Dateien sind ebenfalls mit CGAL
erzeugt. Das Skript
rendert jedes Teil mit OpenSCAD in Einbau- und Drucklage und prueft:

1. jedes Teil ist ein geschlossener Koerper aus genau einem Stueck;
2. jedes Druckteil liegt auf z = 0 im positiven x/y-Bereich, passt auf
   ein 256-mm-Bett, und die STL-Datei im Repository stimmt mit der
   Quelle ueberein (vergessenes Neu-Erzeugen faellt auf);
3. kein Teil schneidet ein anderes oder die Hardware - Backplane,
   Steckerleisten, Karten und die Winkelbuchse von Slot 5;
4. die Montagewege sind frei: Waende und Deckel von oben, Seitenplatten
   seitlich, Karten (ohne Deckel) nach oben heraus;
5. die Rasteinsaetze rasten: 0.3 mm nach aussen gezogen, ragt jeder
   Haken in seine Rastleiste (Deckel 8 Haken, Blende 2).

Volumen 0 heisst beruehrende Flaeche (zulaessig), Volumen groesser
0.01 mm3 heisst Materialkonflikt. Die Montagewege rechnet das Skript
umgekehrt: statt das bewegte Teil ueber seinen Weg zu ziehen (bei den
Waenden 20 Mio. Dreiecke, 5.5 Minuten), werden die Hindernisse in
Gegenrichtung verschoben - mathematisch dasselbe, aber Boden und
Hardware sind einfache Prismen.

Die Hardware-Dummys sind Huellquader, keine Bauteilmodelle. Was nicht
im Modell steht (z. B. die Hoehe der Bauteile am linken Rand), prueft
auch das Skript nicht.

## Vor dem grossen Druck

Zwei Masse stehen nicht in den Gerbern des MECB-Repositories und sind
daher am eigenen Aufbau zu pruefen - `STECKHOEHE` (Unterkante Karte
ueber der Backplane, derzeit 13.5 mm aus DIN 41612) und
`UEBERSTAND_SLOT5` (Winkelbuchse ueber der rechten Platinenkante,
derzeit 6 mm; im Foto an der Oberkante der Buchse rund 6.2 mm
gemessen, also ohne Reserve) sowie `SLOT5_H` (Hoehe dieser Buchse
ueber der Backplane, 13 mm angenommen - die Saeulen der Waende beginnen
1 mm darueber). Deshalb zuerst `probe` drucken, Kartenkante,
Einfuehrtrichter und M3-Gewinde pruefen, dann die grossen Teile.
