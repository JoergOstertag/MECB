// =====================================================================
//  MECB-Gehaeuse  -  Minimalist Europe Card Bus (DigicoolThings)
//  Backplane liegt flach am Boden, die Karten stehen senkrecht darin.
//
//  Die Hardware-Masse unten sind AUS DEN GERBERN DES MECB-REPOSITORIES
//  GEMESSEN (Edge_Cuts und Bohrdateien), nicht geschaetzt:
//    - Karte und Backplane     99.822 x 99.822 mm, Eckradius 2.54 mm
//    - Steckplatz-Teilung      20.32 mm (0.8 Zoll), Slot-Mitten in x
//    - Backplane-Befestigung   6x M3, x = 3.81 / 49.911 / 90.17
//                                     y = 3.81 / 96.012
//  Ausnahme: STECKHOEHE und UEBERSTAND_SLOT5 stehen nicht in den
//  Gerbern - siehe Kommentar dort. VOR dem grossen Druck das Teil
//  "probe" drucken und beides am eigenen Aufbau nachmessen.
//
//  Nullpunkt des Modells: linke vordere Ecke der Backplane,
//  z = 0 ist die OBERSEITE der Backplane-Leiterplatte.
//
//  DER RAHMEN BESTEHT AUS VIER SEITENTEILEN (senkrechte Teilung an den
//  Ecken), damit kein Teil hoch gedruckt werden muss:
//    wand (2x)    - Laengswand mit Kartenfuehrung, liegend  118 x 135 x 15
//    blende       - linke Seite, Fenster fuers Netzteil     135 x 101 x 3
//    wand_rechts  - rechte Seite, Lueftung                  135 x 101 x 3
//  Die beiden Laengswaende tragen die Gewinde fuer Deckel und
//  Seitenplatten und sind an Sockel des Bodens geschraubt.
//
//  SYMMETRIE (Nutzer 2026-11-27: "symetrischer, damit man die Teile
//  eher vertauschen kann"): der Innenraum liegt in x und y symmetrisch
//  zur Backplane-Mitte BP/2. Links ist dafuer derselbe Freiraum wie
//  rechts fuer die Winkelbuchse von Slot 5 (UEBERSTAND_SLOT5). Daraus
//  folgt: hintere Wand = vordere Wand um 180 Grad gedreht (ein Teil,
//  zweimal drucken); der Deckel passt in beiden Lagen samt
//  Einsatzoeffnungen; blende und wand_rechts haben dieselben Loecher und
//  passen auf beide Seiten. Nur der Boden hat eine feste Lage - die
//  Backplane-Loecher sind nicht symmetrisch.
//  Jedes Teil traegt seinen Namen als 0.6 mm tiefe Gravur auf einer
//  Innenflaeche (beschriftung()).
//
//  Teile:  boden + 2x wand + blende + wand_rechts + deckel
//          + 4x deckel_einsatz + blende_einsatz
//          (+ probe zum Vorabtest)
//  Schrauben, alle selbstschneidend in den Kunststoff; metrisch oder
//  kleine Holzschrauben 3.0 mm, Parameter "schraube". Alle Schrauben
//  des Gehaeuses sind SENKKOPFSCHRAUBEN (90 Grad, DIN 965 / ISO 7046
//  oder DIN 7991) und liegen senk_tiefer (0.2 mm) unter der Oberflaeche
//  (Nutzer 2026-11-27 und 2026-12-14). Die Laenge einer
//  Senkkopfschraube zaehlt MIT Kopf.
//    6x M3x8   Backplane auf die Dome des Bodens (Kopf beliebig)
//    4x M3x10  Laengswaende an die Sockel des Bodens, waagrecht von
//              vorn und hinten durch die Wand
//    4x M3x12  Deckel an die Laengswaende, von oben
//    4x M3x10  blende, 4x M3x10 wand_rechts, von der Seite.
//              M3x12 waere hier 1 mm zu lang: 3 mm Platte plus 9 mm
//              Gewinde gegen eine nur 8 mm tiefe Bohrung in der Saeule.
//
//  MINDESTDICKEN (Nutzerauftrag 2026-11-22, damit nichts ausbricht):
//  Waende, Deckel und Seitenplatten 3 mm, der Boden 5 mm. Die Senkung
//  fuer einen 6.0-mm-Kopf ist ein 90-Grad-Kegel (6.3 mm aussen) plus
//  senk_tiefer, zusammen 1.65 mm tief; darunter bleiben in 3 mm Platte
//  1.35 mm zylindrisches Loch. Der Kopf liegt auf der ganzen
//  Kegelflaeche auf, nicht auf einem duennen Boden unter der Senkung.
//  Die Wandung um ein selbstschneidendes M3-Gewinde ist mindestens
//  2.65 mm (Backplane-Dome 8 mm aussen, Saeulen 8 mm tief).
//
//  REIHENFOLGE DES ZUSAMMENBAUS (geprueft, nicht beliebig):
//    1. Backplane auf die Dome des Bodens schrauben (6x M3x8). Das MUSS
//       zuerst geschehen: zwei der sechs Schrauben liegen danach halb
//       unter den Saeulen der Laengswaende (Saeule bis x = 3.0, ab
//       z = saeule_z0 = 14 mm ueber der Backplane).
//    2. Karten einstecken, solange noch keine Wand steht.
//    3. die beiden Waende von oben aufsetzen und waagrecht
//       von aussen an die Sockel des Bodens schrauben. Die Waende
//       tragen unterhalb der Backplane NICHTS nach innen - sonst
//       stiessen sie beim Aufsetzen an die schon montierte Backplane
//       (so war es bis 2026-11-27: Gewindedome der Waende 7.4 mm
//       unter der Backplane-Kante, Nutzerbefund am gedruckten Teil).
//    4. blende und wand_rechts anschrauben, Deckel zuletzt.
// =====================================================================

/* [Was erzeugt werden soll] */
// alle   = Zusammenbau-Ansicht, NUR zum Ansehen (davon wird keine
//          STL-Datei erzeugt - eine solche Datei wuerde jemand drucken)
// sonst  = ein einzelnes Druckteil in Drucklage. Fertige Druckplatten
//          mit mehreren Teilen gibt es bewusst nicht - das Anordnen
//          auf dem Bett macht der Slicer besser (Nutzer 2026-11-26).
teil = "alle";          // [alle, boden, wand, blende, wand_rechts, deckel, deckel_einsatz, blende_einsatz, probe]
// Hardware in der Zusammenbau-Ansicht mitzeichnen
zeige_hardware = true;

/* [Hardware - gemessen, normalerweise nicht aendern] */
BP          = 99.822;   // Kantenlaenge Backplane und Karte
PCB_DICKE   = 1.6;
KARTE_H     = 99.822;   // fuer die 160-mm-Karte: 159.767 eintragen
SLOT_X      = [19.431, 39.751, 60.071, 80.391];  // Slot 1..4, Teilung 20.32
BP_LOCH_X   = [3.81, 49.911, 90.17];
BP_LOCH_Y   = [3.81, 96.012];

// Unterkante Karte ueber Backplane-Oberseite. DIN 41612 gibt fuer die
// Standard-Steckanordnung g = 12.4 .. 14.2 mm an (Harting-Katalog,
// "Standard fixing arrangement"); 13.5 ist die Mitte davon.
// => am eigenen Aufbau mit dem Messschieber pruefen und ggf. aendern.
STECKHOEHE  = 13.5;

// Die abgewinkelte Buchse von Slot 5 steht ueber die rechte Platinenkante
// hinaus (aus dem Foto MECB_Backplane_Assembled_v1.2.jpg auf ca. 4 mm
// geschaetzt, nicht gemessen) - hier mit Reserve.
UEBERSTAND_SLOT5 = 6.0;

// Koerper der Winkelbuchse von Slot 5, aus demselben Foto vermessen
// (Geometriecheck 2026-11-30, Massstab 12.64 Pixel/mm aus der
// Platinenhoehe): der Koerper beginnt mit seinen Eckflanschen bei
// x ~ 97.5 und reicht in y von ~5.4 bis ~95.6; die Flansche mit den
// Befestigungsmuttern sitzen bei y ~ 1..9 und ~91..99.6. Die HOEHE ueber
// der Backplane zeigt das Foto nicht; 13 mm ist eine vorsichtige
// Annahme (Querschnitt einer zweireihigen DIN-41612-Buchse plus
// Mutter). => am eigenen Aufbau nachmessen (TODO.txt Punkt 2c).
SLOT5_H      = 13.0;
SLOT5_X0     = 97.5;            // Beginn Koerper/Flansch in x
SLOT5_Y      = [0.9, 99.6];     // y-Ausdehnung inkl. Eckflansche

/* [Gehaeuse] */
wand        = 3.0;      // Wandstaerke
luft        = 0.6;      // Luft um die Backplane (vorn, hinten, links)
dom_h       = 12.0;     // Hoehe der Abstandsdome unter der Backplane
// Der Boden ist 5 mm dick: er traegt die Backplane-Dome und die
// Sockel, an die die Laengswaende geschraubt werden. (Bis 2026-11-27
// sass in ihm eine 3 mm tiefe Zylinderkopfsenkung; die gibt es nicht
// mehr, die Dicke ist geblieben, damit schon gedruckte Teile und die
// Bauhoehe gleich bleiben.)
boden_d     = 5.0;
deckel_d    = 3.0;
kopffrei    = 8.0;      // Luft ueber der Kartenoberkante (Griffe, Stecker)
rund        = 3.0;      // Aussen-Eckradius

/* [Kartenfuehrung] */
kanal       = 3.0;      // lichte Kanalbreite (Karte 1.6 mm + Lot + Spiel)
steg_t      = 2.2;      // wie weit der Steg von der Wandinnenseite vorsteht
steg_b      = 2.5;      // Stegdicke in x
steg_z0     = 2.0;      // Stegunterkante ueber der Backplane-Oberseite
// Einfuehrtrichter am oberen Stegende: auf dieser Hoehe weicht der Steg
// in x nach aussen (der Kanal wird breiter) und zieht sich in y zurueck.
// Ohne die x-Erweiterung muss man die Kartenkante beim Einstecken auf
// 3.0 mm genau treffen; mit ihr sind es oben 3.0 + 2*0.8 = 4.6 mm.
trichter_z  = 10.0;
trichter_x  = 0.8;

/* [Schrauben] */
// Die Art waehlt Kernloch, Durchgangsloch und Senkung (Nutzer
// 2026-12-14: "Mache das Konfigurierbar ob du Metrische Schrauben oder
// kleine Holzschrauben verwendet werden"):
//   metrisch - M3 Senkkopf DIN 7991 / ISO 10642 (DIN 965: Kopf 5.5 mm,
//              liegt dann 0.45 mm tiefer), schneidet sich ein
//   holz     - kleine Holz-/Spanplattenschraube 3.0 mm
// Je Art: [Kernloch, Durchgangsloch, Kopfdurchmesser, Senkwinkel]
schraube    = "metrisch";   // [metrisch, holz]
SCHRAUBE_METRISCH = [2.7, 3.4, 6.0, 90];
SCHRAUBE_HOLZ     = [2.4, 3.4, 6.0, 90];
senk_tiefer = 0.2;      // so weit liegt der Kopf UNTER der Oberflaeche
senk_spiel  = 0.3;      // Senkung im Durchmesser groesser als der Kopf

S_ = schraube == "holz" ? SCHRAUBE_HOLZ : SCHRAUBE_METRISCH;
s_kern  = S_[0];
s_frei  = S_[1];
s_senk  = S_[2] + senk_spiel;           // Senkungsdurchmesser aussen
// Tiefe der Senkung: Kegel bis auf das Durchgangsloch plus senk_tiefer
s_senk_t = (s_senk - s_frei) / 2 / tan(S_[3] / 2) + senk_tiefer;

/* [Oeffnungen] */
platte_luft = 0.2;      // Luft der Seitenplatten in y und z (nicht in x)
blende_fenster_z = [0, 22];   // Fenster Netzteilseite, z von..bis
slot5_schlitz = false;  // Schlitz in wand_rechts fuer die Winkelbuchse
// einsatz - je Steckplatz eine Oeffnung fuer einen Rasteinsatz
// offen   - grosse Oeffnung, zu - geschlossen
deckel_art  = "einsatz";   // [einsatz, offen, zu]

/* [Rasteinsaetze] */
// Deckel und Blende haben Oeffnungen, in die von aussen ein Einsatz
// einrastet (Nutzer 2026-12-14). Der Einsatz traegt die Aussparungen
// fuer die jeweilige Karte bzw. fuer die Stromanschluesse; die
// Oeffnung selbst bleibt fuer alle gleich.
//
// Aufbau: aussen ein Falz (falz_b breit, falz_t tief), in dem die
// Platte des Einsatzes buendig liegt; darunter die lichte Oeffnung, die
// der Koerper des Einsatzes ausfuellt. An zwei gegenueberliegenden
// Kanten haengt je eine Rastzunge nach innen; ihr Haken greift hinter
// eine Rastkante:
//   Deckel - eine Leiste unter dem Deckel an jedem Oeffnungsende
//   Blende - eine Leiste innen an der Blende an jedem Fensterende
// Zum Loesen die Zungen von innen zusammendruecken.
einsatz_spiel = 0.15;   // Luft rundum zwischen Einsatz und Oeffnung
falz_b      = 1.0;
falz_t      = 1.2;
zunge_b     = 8.0;      // Breite der Rastzunge
zunge_d     = 1.0;      // Dicke der Rastzunge (federt)
haken       = 0.7;      // Hakenueberstand
haken_h     = 1.5;      // Laenge der Auflaufschraege
rast_d      = 1.5;      // Dicke der Rastleiste unter dem Deckel
rast_b      = 10.0;     // Breite der Rastleiste
rast_t_deckel = 5.0;    // Tiefe der Rastleiste unter der Deckelunterseite
                        //   (Zunge 6.6 mm, bleibt 1.4 mm ueber der Karte)
// Tiefe der Rastleisten innen an der Blende (bis x = 2, 2 mm vor der
// Backplane-Kante). Die Leisten liegen auf z = 6..16, unter dem
// 45-Grad-Anlauf der Saeulen (ab z = saeule_z0 = 14 an der Wand, an
// der Leiste bei y = 6.9 erst ab z = 21.5).
rast_t_blende = 8.0;    //   (Zunge 9.6 mm)

// Deckel: lichte Oeffnung je Steckplatz, mittig ueber der Karte
deckel_oeff_b = 15.0;   // in x; 20.32 - 15 = 5.3 mm Steg (oben 3.3)
deckel_oeff_l = 86.0;   // in y

// Welcher Einsatz erzeugt wird (teil = "deckel_einsatz")
//   zu         - geschlossen
//   luft       - Querschlitze
//   ausschnitt - Aussparungen aus DECKEL_AUSSCHNITT
deckel_einsatz = "luft";  // [zu, luft, ausschnitt]
// Aussparungen fuer eine bestimmte Karte: [y von, y bis, x von, x bis],
// y wie auf der Karte (0..99.8), x relativ zur Kartenmitte. Werden auf
// den Einsatz mit 1 mm Rand beschnitten. Der Wert unten ist aus einem
// Foto GESCHAETZT (Pfostenleiste 2x13 der Karte in Slot 1) - vor dem
// Druck an der Karte messen.
DECKEL_AUSSCHNITT = [[23, 63, -6, 6]];

// Blende: das Fenster reicht in y von Saeule zu Saeule.
// Aussparungen des Blendeneinsatzes fuer die Stromanschluesse:
// [y Mitte, z Mitte, Breite, Hoehe]. AUS EINEM FOTO GESCHAETZT
// (Lineal am Fenster, 2026-12-13) - vor dem Druck nachmessen.
STROM_AUSSCHNITTE = [
    [84.0, 12.7, 13, 8],    // USB-C
    [64.0,  8.5, 12, 12],   // Hohlbuchse
    [46.7, 14.0, 12, 12],   // Schraubklemme
    [34.0, 13.7,  6, 6],    // LED
];

$fn = 48;

// ---------------------------------------------------------------- Masse
// x symmetrisch zu BP/2: links derselbe Freiraum wie rechts
x0 = -(UEBERSTAND_SLOT5 + wand);
x1 = BP + UEBERSTAND_SLOT5 + wand;
y0 = -(luft + wand);
y1 = BP + luft + wand;
xi0 = x0 + wand;  xi1 = x1 - wand;
yi0 = y0 + wand;  yi1 = y1 - wand;

z_bo_top  = -(PCB_DICKE + dom_h);   // Oberseite Bodenplatte
z_bo_bot  = z_bo_top - boden_d;
z_top     = STECKHOEHE + KARTE_H + kopffrei;  // Oberkante Rahmen
z_karte_o = STECKHOEHE + KARTE_H;
steg_oben = z_top - 4;              // Platz fuer den Deckelkragen
kragen    = 3;                      // Deckelkragen, taucht in den Rahmen

// Verschraubung Boden <-> Laengswaende: SOCKEL AUF DEM BODEN, die
// Schraube geht WAAGRECHT von aussen durch die Wand in den Sockel.
// Der Sockel steht unter der Backplane-Kante; das ist zulaessig, weil
// der Boden VOR der Backplane da ist. Die Wand kommt danach von oben
// und gleitet mit ihrer Innenflaeche am Sockel vorbei.
// x-Lage zwischen den Steckerreihen und neben den Backplane-Domen
// (gegen die Bohrdatei der Backplane geprueft, wie die frueheren Dome).
BODEN_SCHRAUBE_X = [BP/2 - 20, BP/2 + 20];   // 29.9 / 69.9
sockel_b    = 10;       // Breite in x
sockel_t    = 8;        // Tiefe in y ab Wandinnenseite (Gewinde 8 mm)
sockel_h    = 9;        // Hoehe; Oberkante 3 mm unter der Backplane
z_boden_schraube = -(PCB_DICKE + dom_h) + sockel_h / 2;  // Lochmitte
// Schraubpunkte Deckel -> Laengswaende. Symmetrisch zur Gehaeusemitte
// (Nutzer 2026-11-27: der Deckel soll in beiden Lagen passen) - je
// 5.5 mm vom Innenmass, also 8.5 mm von der Aussenkante. Der Dom hat
// 10 mm Durchmesser; so ragt er rechts nicht in die Oeffnung der
// Seitenplatte (0.5 mm Luft) und links nicht in den Luftschlitz bei
// x = BP/2 - 40 (3.7 mm Luft).
DECKEL_SCHRAUBE = [[xi0 + 5.5, yi0 + 3.5], [xi1 - 5.5, yi0 + 3.5],
                   [xi1 - 5.5, yi1 - 3.5], [xi0 + 5.5, yi1 - 3.5]];
dom_deckel_d = 10;
// Schraubpunkte Seitenplatte -> Laengswand (y, z); die Gewinde sitzen in
// den Saeulen an den Enden der beiden Fuehrungswaende. Gleiche Lage
// links (blende) und rechts (wand_rechts).
// y = 4.5 mm vom Innenmass: die Kegelsenkung (6.3 mm) endet so 1.15 mm
// vor der Plattenkante (bei 3.5 mm waeren es 0.1 mm gewesen).
// z = 28 statt 20: bei z = 20 schnitt das Loch der Blende in das
// Netzteilfenster (z 0..22, y ab 4) - mit Senkung noch mehr.
PLATTE_SCHRAUBE = [[yi0 + 4.5, 28], [yi1 - 4.5, 28],
                   [yi0 + 4.5, 95], [yi1 - 4.5, 95]];
dom_bp_d  = 8;          // Abstandsdome der Backplane, aussen
saeule_x  = 9;          // Laenge der Saeulen in x
saeule_y  = 9;          // Tiefe der Saeulen in y (Wandung ums Gewinde)
// Unterkante der Saeulen ueber der Backplane-Oberseite. Bis 2026-11-30
// war das steg_z0 = 2 mm: dann sassen die beiden RECHTEN Saeulen genau
// auf den Eckflanschen und dem Koerper der Slot-5-Winkelbuchse
// (Verschnitt mit dem Buchsen-Dummy 27 + 58 mm3 schon bei nur 10 mm
// Buchsenhoehe). Jetzt beginnen alle vier Saeulen (symmetrisch) 1 mm
// ueber SLOT5_H. Die untere Seitenplatten-Schraube bei z = 28 liegt
// weiter im vollen Saeulenquerschnitt (ab saeule_z0 + saeule_y = 23).
saeule_z0 = SLOT5_H + 1;
// Luftschlitze in den Fuehrungswaenden (x-Mitten zwischen den Kanaelen)
// Symmetrisch zu BP/2: Mitte, zwischen Slot 1/2 und 3/4, aussen.
LUEFT_X = [for (o = [-40, -20.32, 0, 20.32, 40]) BP/2 + o];
LUEFT_Y = [12 : 15 : 95];

// Luftschlitze im Deckel (deckel_art = "einsatz") nur in den Streifen
// links von Slot 1 und rechts von Slot 4, ueber den Karten liegen die
// Einsaetze. Je Streifen zwei Schlitze, 4 mm breit, x = BP/2 -+ 49.5
// und -+ 43: je 2 mm zum Kragen (x = -3.7 / 103.5) und zum Falz der
// Einsatzoeffnungen (bis 10.9 / ab 88.9). Der aeussere laeuft y 12..88
// (3.1 mm zur Kragenaussparung der Deckeldome bis y = 8.9); der innere
// ist kuerzer, daneben steht links die Gravur. Rechts liegt er um BP/2
// gedreht, damit das Lochbild in beiden Deckellagen gleich bleibt.
DECKEL_LUEFT_AUSSEN = [12, 88];         // y von..bis, Schlitz -+ 49.5
DECKEL_LUEFT_INNEN  = [12, 60];         // y von..bis, Schlitz -+ 43

// Blendenfenster in y: von der Stirnseite der vorderen Saeule bis zur
// hinteren, damit keine Saeule hinter dem Fenster sichtbar ist. Die
// Schrauben der Blende (y = 3.9 / 95.9, z = 28 / 95) liegen ausserhalb
// des Fensters.
blende_fenster_y = [yi0 + saeule_y, yi1 - saeule_y];

// Teilungsebene der Laengswaende: so weit reicht das tiefste Anbauteil
// einer Wand nach innen (Saeule 9.8 mm, Deckeldom 3.5 + 10/2 = 8.5 mm).
// 12 mm laesst
// Luft und schneidet durch kein Bauteil.
wand_tief = 12;

// ------------------------------------------------------------- Hilfen 2D
module rrect(w, h, r) {
    translate([r, r]) offset(r = r) square([w - 2*r, h - 2*r]);
}
module p_aussen() translate([x0, y0]) rrect(x1 - x0, y1 - y0, rund);
module p_innen()  translate([xi0, yi0])
                      rrect(xi1 - xi0, yi1 - yi0, max(0.5, rund - wand));

// Senkrechter Langschlitz, Schnitt laeuft in y von ya ueber die Laenge yl
module schlitz_xz(xm, z1, z2, b, ya, yl) {
    translate([xm, ya + yl, 0]) rotate([90, 0, 0]) linear_extrude(yl)
        hull() { translate([0, z1 + b/2]) circle(d = b);
                 translate([0, z2 - b/2]) circle(d = b); }
}
// Senkrechter Langschlitz, Schnitt laeuft in x von xa ueber die Laenge xl
module schlitz_yz(ym, z1, z2, b, xa, xl) {
    translate([xa, ym, 0]) rotate([90, 0, 90]) linear_extrude(xl)
        hull() { translate([0, z1 + b/2]) circle(d = b);
                 translate([0, z2 - b/2]) circle(d = b); }
}
// Liegender Langschlitz (2D, fuer Deckel und Boden)
module schlitz_xy(xm, ym, l, b) {
    translate([xm, ym]) hull() {
        translate([0, -(l - b)/2]) circle(d = b);
        translate([0,  (l - b)/2]) circle(d = b);
    }
}
// Senkloch fuer eine Senkkopfschraube in einer Platte der Dicke t.
// Oberflaeche bei z = 0, das Material liegt bei z = -t .. 0, die
// Schraube kommt von +z. Der Kopf liegt senk_tiefer unter der Flaeche.
// Der Kegel laeuft 0.2 mm unter die Senkungstiefe weiter (dort schon
// duenner als die Bohrung): so beruehren sich Kegel und Bohrung nicht in
// einer gemeinsamen Kreiskante - sonst bleibt in gedrehter Lage ein
// flaechenloser Splitter stehen und die STL ist nicht geschlossen
// (Befund des Geometriechecks 2026-11-30).
module senkloch(t) {
    translate([0, 0, -t - 1]) cylinder(d = s_frei, h = t + 2);
    hull() {
        translate([0, 0, -s_senk_t - 0.2]) cylinder(d = s_frei - 0.4, h = 0.01);
        translate([0, 0, -senk_tiefer - 0.01]) cylinder(d = s_senk, h = 0.01);
    }
    translate([0, 0, -senk_tiefer - 0.01]) cylinder(d = s_senk, h = 1.01);
}

// ---------------------------------------------------- Rasteinsaetze
// Alles in Einsatz-Koordinaten (u, v, w): u laengs der Oeffnung (an
// den u-Enden sitzen die Rastzungen), v quer, w von der Aussenflaeche
// (w = 0) nach innen. L0 x B0 ist die lichte Oeffnung, D die Dicke der
// Platte, in der sie sitzt, rt die Tiefe der Rastkante hinter der
// Platte, zv die Lage der Zungen in v.

// Was aus der Platte herausgeschnitten wird: Oeffnung plus Falz aussen
module rast_oeffnung(L0, B0, D) {
    translate([-L0/2, -B0/2, -1]) cube([L0, B0, D + 2]);
    translate([-L0/2 - falz_b, -B0/2 - falz_b, -1])
        cube([L0 + 2*falz_b, B0 + 2*falz_b, falz_t + 1]);
}
// Rastleisten an den u-Enden, unter der Platte (nur Deckel)
module rast_leisten(L0, D, rt) {
    for (s = [-1, 1])
        translate([s > 0 ? L0/2 : -L0/2 - rast_d, -rast_b/2, D - 0.5])
            cube([rast_d, rast_b, rt + 0.5]);
}
// Rastzunge an der Kante u = e (Aussenseite der Zunge), haengt von der
// Innenseite des Einsatzes (w = D) nach innen. Der Haken steht nach +u
// ueber, seine Rastflaeche liegt 0.1 mm hinter der Rastkante (w = D +
// rt), darunter laeuft die Auflaufschraege auf null aus.
module rast_zunge(e, D, rt, zv) {
    lz = rt + 0.1 + haken_h;
    wc = D + rt + 0.1;
    translate([e - zunge_d, zv - zunge_b/2, D - 0.01])
        cube([zunge_d, zunge_b, lz + 0.01]);
    hull() {
        translate([e - zunge_d, zv - zunge_b/2, wc - 0.01])
            cube([zunge_d + haken, zunge_b, 0.01]);
        translate([e - zunge_d, zv - zunge_b/2, D + lz - 0.01])
            cube([zunge_d, zunge_b, 0.01]);
    }
}
// Der Einsatz selbst. children() sind die Aussparungen; sie werden auf
// den Einsatz mit 1 mm Rand beschnitten, damit Rahmen und Zungenwurzel
// stehen bleiben.
module rast_einsatz(L0, B0, D, rt, zv) {
    L = L0 - 2*einsatz_spiel;
    B = B0 - 2*einsatz_spiel;
    difference() {
        union() {
            translate([-L/2 - falz_b, -B/2 - falz_b, 0])
                cube([L + 2*falz_b, B + 2*falz_b, falz_t]);
            translate([-L/2, -B/2, 0]) cube([L, B, D]);
            rast_zunge(L/2, D, rt, zv);
            mirror([1, 0, 0]) rast_zunge(L/2, D, rt, zv);
        }
        intersection() {
            translate([-L/2 + 1, -B/2 + 1, -1]) cube([L - 2, B - 2, D + 2]);
            children();
        }
    }
}
// Einsatz-Koordinaten -> Gehaeuse: Deckel ueber Steckplatz xc
module im_deckel(xc) {
    multmatrix([[0, 1, 0, xc], [1, 0, 0, BP/2],
                [0, 0, -1, z_top + deckel_d], [0, 0, 0, 1]]) children();
}
// Einsatz-Koordinaten -> Gehaeuse: Fenster der Blende
bl_ym = (blende_fenster_y[0] + blende_fenster_y[1]) / 2;
bl_zm = (blende_fenster_z[0] + blende_fenster_z[1]) / 2;
bl_L0 = blende_fenster_y[1] - blende_fenster_y[0];
bl_B0 = blende_fenster_z[1] - blende_fenster_z[0];
// Zungen und Rastleisten der Blende in der Fenstermitte (z = 11)
bl_zv = 0;
module in_blende() {
    multmatrix([[0, 0, 1, x0], [1, 0, 0, bl_ym],
                [0, 1, 0, bl_zm], [0, 0, 0, 1]]) children();
}

module deckel_einsatz(art = deckel_einsatz) {
    rast_einsatz(deckel_oeff_l, deckel_oeff_b, deckel_d, rast_t_deckel, 0) {
        if (art == "luft")
            for (u = [-36 : 6 : 36])
                translate([u, 0, -1]) linear_extrude(deckel_d + 2)
                    hull() { translate([0, -3]) circle(d = 3);
                             translate([0,  3]) circle(d = 3); }
        if (art == "ausschnitt")
            for (a = DECKEL_AUSSCHNITT)
                translate([a[0] - BP/2, a[2], -1])
                    cube([a[1] - a[0], a[3] - a[2], deckel_d + 2]);
    }
}
module blende_einsatz() {
    rast_einsatz(bl_L0, bl_B0, wand, rast_t_blende, bl_zv) {
        for (a = STROM_AUSSCHNITTE)
            translate([a[0] - bl_ym - a[2]/2, a[1] - bl_zm - a[3]/2, -1])
                linear_extrude(wand + 2) rrect(a[2], a[3], 1);
    }
}

// --------------------------------------------------------- Fuehrungssteg
// y_wand: Innenflaeche der Wand, dir: +1 = Steg ragt nach +y.
// Der Steg beginnt 0.8 mm INNERHALB der Wand, damit er sicher
// verschmilzt (sonst nur eine beruehrende Flaeche).
// xm1/xm2: Stegmitte unten/oben - oben weicht sie fuer den
// Einfuehrtrichter nach aussen.
module _steg_abschnitt(xm1, xm2, y_wand, dir, z1, p1, z2, p2) {
    hull() {
        translate([xm1 - steg_b/2,
                   dir > 0 ? y_wand - 0.8 : y_wand - p1, z1])
            cube([steg_b, max(p1, 0.01) + 0.8, 0.01]);
        translate([xm2 - steg_b/2,
                   dir > 0 ? y_wand - 0.8 : y_wand - p2, z2])
            cube([steg_b, max(p2, 0.01) + 0.8, 0.01]);
    }
}
// s = -1 / +1: auf welcher Seite der Kanalmitte der Steg sitzt. Der
// Trichter weicht in diese Richtung aus, der Kanal wird oben breiter.
module steg(xm, y_wand, dir, s) {
    _steg_abschnitt(xm, xm, y_wand, dir, steg_z0, 0.01,
                    steg_z0 + 2.2, steg_t);
    _steg_abschnitt(xm, xm, y_wand, dir, steg_z0 + 2.2, steg_t,
                    steg_oben - trichter_z, steg_t);
    _steg_abschnitt(xm, xm + s * trichter_x, y_wand, dir,
                    steg_oben - trichter_z, steg_t, steg_oben, 0.6);
}
module fuehrungen() {
    for (xc = SLOT_X) for (s = [-1, 1]) {
        xm = xc + s * (kanal + steg_b) / 2;
        steg(xm, yi0, +1, s);
        steg(xm, yi1, -1, s);
    }
}

// Gravur: Text in der xy-Ebene, mittig um den Ursprung, nach +z
// gravur_t tief (der Aufrufer zieht sie von der Flaeche ab).
gravur_t = 0.6;
gravur_h = 5;           // Schrifthoehe
module beschriftung(t, spiegeln = false) {
    linear_extrude(gravur_t + 0.01)
        mirror([spiegeln ? 1 : 0, 0, 0])
            text(t, size = gravur_h, font = "Liberation Sans:style=Bold",
                 halign = "center", valign = "center");
}

// ------------------------------------------------------------------ Dome
module dom(x, y, z_unten, hoehe, d_aussen, d_loch, loch_tief) {
    translate([x, y, z_unten]) difference() {
        cylinder(d = d_aussen, h = hoehe);
        translate([0, 0, hoehe - loch_tief + 0.01])
            cylinder(d = d_loch, h = loch_tief);
    }
}
// Saeule am Ende einer Fuehrungswand, traegt die Gewinde einer
// Seitenplatte. Beginnt bei z = saeule_z0 (ueber der Slot-5-Buchse) mit
// 45-Grad-Anlauf. x_von = linke Kante der Saeule.
module saeule(x_von, y_wand, dir) {
    y_a = dir > 0 ? y_wand - 0.8 : y_wand - saeule_y;
    // Anfang der 45-Grad-Schraege immer AN DER WAND. Bis 2026-11-27
    // lag er bei der hinteren Wand (dir < 0) an der Innenkante der
    // Saeule - dort klaffte ein Keil zwischen Saeule und Wand, und die
    // beiden Waende waren nicht gleich (Verschnitt 729 mm3).
    y_b = dir > 0 ? y_wand - 0.8 : y_wand - 0.01;
    hull() {
        translate([x_von, y_b, saeule_z0]) cube([saeule_x, 0.81, 0.01]);
        translate([x_von, y_a, saeule_z0 + saeule_y])
            cube([saeule_x, saeule_y + 0.8, 0.01]);
    }
    translate([x_von, y_a, saeule_z0 + saeule_y])
        cube([saeule_x, saeule_y + 0.8, steg_oben - saeule_z0 - saeule_y]);
}

// =================================================================== BODEN
module boden() {
    difference() {
        union() {
            translate([0, 0, z_bo_bot]) linear_extrude(boden_d) p_aussen();
            // Positionierrand innen (fuehrt die Waende)
            translate([0, 0, z_bo_top]) linear_extrude(3)
                difference() { p_innen(); offset(r = -2) p_innen(); }
            // Sockel fuer die waagrechten Schrauben der Laengswaende,
            // buendig mit der Aussenkante des Positionierrands
            for (x = BODEN_SCHRAUBE_X) {
                translate([x - sockel_b/2, yi0, z_bo_top - 0.01])
                    cube([sockel_b, sockel_t, sockel_h + 0.01]);
                translate([x - sockel_b/2, yi1 - sockel_t, z_bo_top - 0.01])
                    cube([sockel_b, sockel_t, sockel_h + 0.01]);
            }
            // Abstandsdome fuer die Backplane (M3 schneidet sich ein)
            for (x = BP_LOCH_X) for (y = BP_LOCH_Y)
                dom(x, y, z_bo_top, dom_h, dom_bp_d, s_kern, 10);
        }
        // Gravur oben auf der Bodenplatte, zwischen Domen und Schlitzen
        translate([BP/2, 14, z_bo_top - gravur_t]) beschriftung("BODEN");
        // Kernloecher in den Sockeln, waagrecht in y, durchgehend
        for (x = BODEN_SCHRAUBE_X) {
            translate([x, yi0 - 1, z_boden_schraube]) rotate([-90, 0, 0])
                cylinder(d = s_kern, h = sockel_t + 2);
            translate([x, yi1 + 1, z_boden_schraube]) rotate([90, 0, 0])
                cylinder(d = s_kern, h = sockel_t + 2);
        }
        // Luftschlitze
        translate([0, 0, z_bo_bot - 1]) linear_extrude(boden_d + 2)
            for (o = [-30 : 10 : 30]) schlitz_xy(BP/2 + o, BP/2, 56, 4);
    }
}

// ============================================ RAHMEN (zwei Laengswaende)
// rahmen_voll() ist der vollstaendige Rahmen OHNE die beiden
// Seitenplatten: zwei Laengswaende samt Ecken, links und rechts offen.
// Daraus schneiden wand_vorn() und wand_hinten() ihr Stueck heraus; so
// kann die Teilung nicht von der Zusammenbau-Ansicht abweichen.
module rahmen_voll() {
    difference() {
        union() {
            // umlaufende Wand
            translate([0, 0, z_bo_top]) linear_extrude(z_top - z_bo_top)
                difference() { p_aussen(); p_innen(); }
            fuehrungen();
            saeule(xi0, yi0, +1);                 // links vorn
            saeule(xi0, yi1, -1);                 // links hinten
            saeule(xi1 - saeule_x, yi0, +1);      // rechts vorn
            saeule(xi1 - saeule_x, yi1, -1);      // rechts hinten
            // Gewindedome fuer den Deckel (ragen 1.5 mm in die Waende)
            for (p = DECKEL_SCHRAUBE)
                dom(p[0], p[1], z_top - 14, 14, dom_deckel_d, s_kern, 11);
        }
        // Durchgangsloecher zu den Sockeln des Bodens, Senkung aussen
        for (x = BODEN_SCHRAUBE_X) {
            translate([x, y0, z_boden_schraube]) rotate([90, 0, 0])
                senkloch(wand);
            translate([x, y1, z_boden_schraube]) rotate([-90, 0, 0])
                senkloch(wand);
        }
        // Oeffnung links (blende) und rechts (wand_rechts): die Wand
        // zwischen den Fuehrungswaenden heraus
        translate([x0 - 1, yi0, z_bo_top - 1])
            cube([wand + 1, yi1 - yi0, z_top - z_bo_top + 2]);
        translate([xi1, yi0, z_bo_top - 1])
            cube([wand + 1, yi1 - yi0, z_top - z_bo_top + 2]);
        // Gewinde fuer die Seitenplatten in die Saeulen
        for (p = PLATTE_SCHRAUBE) {
            translate([xi0 - 0.01, p[0], p[1]]) rotate([0, 90, 0])
                cylinder(d = s_kern, h = 8);
            translate([xi1 + 0.01, p[0], p[1]]) rotate([0, -90, 0])
                cylinder(d = s_kern, h = 8);
        }
        // Luftschlitze in den beiden Fuehrungswaenden
        for (x = LUEFT_X) for (zz = [[30, 60], [66, 96], [102, z_top - 8]]) {
            schlitz_xz(x, zz[0], zz[1], 3.5, y0 - 1, wand + 2);
            schlitz_xz(x, zz[0], zz[1], 3.5, yi1 - 1, wand + 2);
        }
    }
}
// Das Druckteil "wand": senkrechte Teilung an den Ecken. Die hintere
// Wand ist DIESELBE, um 180 Grad um die Hochachse durch BP/2 gedreht -
// das geht, weil rahmen_voll() symmetrisch ist (Verschnitt-Test in
// CHANGES.txt: gedrehte vordere gegen herausgeschnittene hintere Wand,
// Differenz leer).
module wand_vorn() {
    difference() {
        intersection() {
            rahmen_voll();
            translate([x0 - 1, y0 - 1, z_bo_top - 1])
                cube([x1 - x0 + 2, (yi0 + wand_tief) - (y0 - 1),
                      z_top - z_bo_top + 2]);
        }
        // Gravur innen, unter der Backplane zwischen den Sockeln und
        // ueber dem Positionierrand des Bodens;
        // gespiegelt, damit sie von innen gelesen richtig steht
        translate([BP/2, yi0 + 0.01, z_bo_top + 6.5])
            rotate([90, 0, 0]) beschriftung("WAND 2x", true);
    }
}
module wand_hinten() {
    translate([BP/2, BP/2, 0]) rotate([0, 0, 180])
        translate([-BP/2, -BP/2, 0]) wand_vorn();
}

// ======================================== SEITENPLATTEN (blende, rechts)
// seite = -1: links, mit Fenster fuer das Netzteil (die "Blende").
// seite = +1: rechts, nur Lueftung.
module seitenplatte(seite) {
    // Die Platte ist volle wand dick und liegt buendig in ihrer
    // Oeffnung. Luft braucht sie nur in y und z, nicht in x - x ist ihre
    // Einschubrichtung, dort setzt sie einfach auf. Vorher wurde
    // platte_luft auch von der DICKE abgezogen, die Platte war also nur
    // 2.6 statt 3.0 mm stark.
    // Kegelsenkung fuer Senkkopfschrauben aussen (Nutzer 2026-11-27).
    xa = seite < 0 ? x0 : xi1;                   // Innenkante in x
    difference() {
        union() {
            translate([xa, yi0 + platte_luft, z_bo_top + platte_luft])
                cube([wand,
                      (yi1 - yi0) - 2*platte_luft,
                      (z_top - z_bo_top) - 2*platte_luft]);
            // Rastleisten fuer den Blendeneinsatz
            if (seite < 0)
                in_blende() translate([0, bl_zv, 0])
                    rast_leisten(bl_L0, wand, rast_t_blende);
        }
        // Fenster fuer die Stromanschluesse, mit Falz fuer den
        // Blendeneinsatz
        if (seite < 0)
            in_blende() rast_oeffnung(bl_L0, bl_B0, wand);
        // Senkloecher, Kopf aussen versenkt
        xo = seite < 0 ? x0 : x1;                // Aussenflaeche
        for (p = PLATTE_SCHRAUBE)
            translate([xo, p[0], p[1]])
                rotate([0, seite < 0 ? -90 : 90, 0]) senkloch(wand);
        // Luftschlitze: links oberhalb des Fensters, rechts ueber die
        // ganze Hoehe
        for (y = LUEFT_Y)
            schlitz_yz(y, seite < 0 ? 35 : 30, z_top - 10, 3.5,
                       xa - 1, wand + 2);
        // Gravur innen, unterhalb des Fensters; so gedreht, dass sie
        // von innen gelesen richtig steht
        if (seite < 0)
            translate([xi0 - gravur_t, BP/2, z_bo_top + 7])
                rotate([90, 0, 90]) beschriftung("BLENDE LINKS");
        else
            translate([xi1 - 0.01, BP/2, z_bo_top + 7])
                rotate([90, 0, 90]) beschriftung("RECHTS", true);
        // optionaler Schlitz fuer eine Karte in der Winkelbuchse (Slot 5)
        if (seite > 0 && slot5_schlitz)
            translate([xa - 1, 2, STECKHOEHE - 3])
                cube([wand + 2, BP - 4, 12]);
    }
}
module blende()      seitenplatte(-1);
module wand_rechts() seitenplatte(+1);

// ================================================================== DECKEL
module deckel() {
    difference() {
        union() {
            translate([0, 0, z_top]) linear_extrude(deckel_d) p_aussen();
            // Kragen, taucht in den Rahmen ein und zentriert die Platte
            difference() {
                translate([0, 0, z_top - kragen]) linear_extrude(kragen)
                    difference() { offset(r = -0.3) p_innen();
                                   offset(r = -2.3) p_innen(); }
                // Platz fuer die Gewindedome der Laengswaende
                for (p = DECKEL_SCHRAUBE)
                    translate([p[0], p[1], z_top - kragen - 1])
                        cylinder(d = dom_deckel_d + 2, h = kragen + 2);
            }
            // Rastleisten fuer die Einsaetze
            if (deckel_art == "einsatz")
                for (xc = SLOT_X) im_deckel(xc)
                    rast_leisten(deckel_oeff_l, deckel_d, rast_t_deckel);
        }
        // Senkloecher, Kopf oben versenkt
        for (p = DECKEL_SCHRAUBE)
            translate([p[0], p[1], z_top + deckel_d]) senkloch(deckel_d);
        if (deckel_art == "einsatz") {
            // Oeffnung mit Falz ueber jedem Steckplatz
            for (xc = SLOT_X) im_deckel(xc)
                rast_oeffnung(deckel_oeff_l, deckel_oeff_b, deckel_d);
            // Luftschlitze in den Streifen neben den Karten; der innere
            // rechts um BP/2 gedreht (gleiches Lochbild in beiden Lagen)
            translate([0, 0, z_top - 1]) linear_extrude(deckel_d + 2) {
                a = DECKEL_LUEFT_AUSSEN;  i = DECKEL_LUEFT_INNEN;
                for (s = [-1, 1])
                    schlitz_xy(BP/2 + s * 49.5, (a[0] + a[1])/2,
                               a[1] - a[0], 4);
                schlitz_xy(BP/2 - 43, (i[0] + i[1])/2, i[1] - i[0], 4);
                schlitz_xy(BP/2 + 43, BP - (i[0] + i[1])/2, i[1] - i[0], 4);
            }
            // Gravur auf der Unterseite links, zwischen aeusserem
            // Schlitz (bis x = 2.4) und Falz (ab 10.9), neben dem Ende
            // des inneren Schlitzes, laengs in y
            translate([BP/2 - 43.7, (DECKEL_LUEFT_INNEN[1] + 88) / 2 + 1,
                       z_top - 0.01])
                rotate([0, 0, 90]) beschriftung("DECKEL", true);
        }
        if (deckel_art == "offen")
            translate([0, 0, z_top - kragen - 1])
                linear_extrude(deckel_d + kragen + 2)
                    offset(r = -10) p_innen();
    }
}

// =================================================================== PROBE
// Testteil: ein Fuehrungskanal mit Einfuehrtrichter und ein Dom wie im
// Boden. Erst drucken, Kartenkante und M3 pruefen, dann die grossen
// Teile starten.
module probe() {
    union() {
        cube([30, wand, 40]);                       // Wandstueck
        translate([0, wand, 0])
            for (s = [-1, 1]) {
                xm = 15 + s * (kanal + steg_b) / 2;
                _steg_abschnitt(xm, xm, 0, +1, 2, 0.01, 4.2, steg_t);
                _steg_abschnitt(xm, xm, 0, +1, 4.2, steg_t, 30, steg_t);
                _steg_abschnitt(xm, xm + s * trichter_x, 0, +1,
                                30, steg_t, 40, 0.6);
            }
        translate([30, 0, 0]) cube([14, 14, 4]);    // Sockel
        translate([37, 7, 4]) difference() {        // Dom wie im Boden
            cylinder(d = dom_bp_d, h = 12);
            translate([0, 0, 2]) cylinder(d = s_kern, h = 10.1);
        }
    }
}

// =============================================================== Hardware
module backplane_dummy() {
    color("navy", 0.75) difference() {
        translate([0, 0, -PCB_DICKE]) linear_extrude(PCB_DICKE)
            rrect(BP, BP, 2.54);
        for (x = BP_LOCH_X) for (y = BP_LOCH_Y)
            translate([x, y, -PCB_DICKE - 1]) cylinder(d = 3.2, h = 4);
    }
    // Buchsenkoerper (94 mm lang, in y mittig) nur zur Lagekontrolle
    for (xc = SLOT_X)
        color("khaki", 0.8) translate([xc - 5, (BP - 94)/2, 0])
            cube([10, 94, 11]);
}
// Winkelbuchse von Slot 5 (Masse siehe SLOT5_*), nur Huellquader
module slot5_dummy() {
    color("khaki", 0.8) translate([SLOT5_X0, SLOT5_Y[0], 0])
        cube([BP + UEBERSTAND_SLOT5 - SLOT5_X0, SLOT5_Y[1] - SLOT5_Y[0],
              SLOT5_H]);
}
module karte_dummy(xc) {
    color("green", 0.6)
        translate([xc - PCB_DICKE/2, 0, STECKHOEHE])
            cube([PCB_DICKE, BP, KARTE_H]);
}

// ============================================================ Zusammenbau
module assembly() {
    color("gainsboro")      boden();
    color("silver")         wand_vorn();
    color("silver")         wand_hinten();
    color("lightsteelblue") blende();
    color("lightsteelblue") wand_rechts();
    color("gainsboro")      deckel();
    if (deckel_art == "einsatz")
        for (xc = SLOT_X) color("dimgray") im_deckel(xc) deckel_einsatz();
    color("dimgray") in_blende() blende_einsatz();
    if (zeige_hardware) {
        backplane_dummy();
        slot5_dummy();
        for (xc = SLOT_X) karte_dummy(xc);
    }
}

// =============================================================== Ausgabe
// Die Druckteile werden so gelegt, dass sie mit z = 0 auf dem Druckbett
// aufliegen und vollstaendig im positiven x/y-Bereich stehen (sonst legen
// Slicer das Teil unter oder neben das Bett). Die beiden Laengswaende
// liegen auf ihrer Aussenflaeche, wand_rechts auf ihrer Rueckseite,
// die blende auf ihrer Aussenflaeche (siehe druck_blende).
// platte_luft gehoert NICHT in die z-Verschiebung der Seitenplatten: es
// ist die Luft in ihrer Oeffnung, nicht unter ihnen. Mit ihr lagen
// blende und wand_rechts 0.2 mm UNTER dem Druckbett (z = -0.2 .. 2.8).
module druck_boden()  { translate([-x0, -y0, -z_bo_bot]) boden(); }
module druck_wand_vorn() {
    translate([-x0, z_top, -y0]) rotate([90, 0, 0]) wand_vorn();
}
// Die blende liegt anders als wand_rechts auf ihrer AUSSENFLAECHE: ihre
// Rastleisten ragen 8 mm nach innen und muessen nach oben zeigen. Der
// Falz des Fensters wird damit zu einem 1-mm-Ueberhang, die Senkungen
// liegen am Bett (45-Grad-Kegel, ohne Stuetzen).
module druck_blende() {
    translate([z_top - platte_luft, -(yi0 + platte_luft), -x0])
        rotate([0, -90, 0]) blende();
}
module druck_wand_rechts() {
    translate([z_top - platte_luft, -(yi0 + platte_luft),
               -xi1])
        rotate([0, -90, 0]) wand_rechts();
}
module druck_deckel() {
    translate([-x0, y1, z_top + deckel_d]) rotate([180, 0, 0]) deckel();
}

// Einsaetze liegen mit der Aussenflaeche auf dem Bett, die Zungen zeigen
// nach oben. Die Rastflaeche des Hakens ist dabei ein Ueberhang von
// haken = 0.7 mm - ohne Stuetzen druckbar.
module druck_deckel_einsatz() {
    translate([deckel_oeff_l/2 + falz_b + 1, deckel_oeff_b/2 + falz_b + 1, 0])
        deckel_einsatz();
}
module druck_blende_einsatz() {
    translate([bl_L0/2 + falz_b + 1, bl_B0/2 + falz_b + 1, 0])
        blende_einsatz();
}

if (teil == "alle")             assembly();
else if (teil == "boden")       druck_boden();
else if (teil == "wand")        druck_wand_vorn();
else if (teil == "blende")      druck_blende();
else if (teil == "wand_rechts") druck_wand_rechts();
else if (teil == "deckel")      druck_deckel();
else if (teil == "deckel_einsatz") druck_deckel_einsatz();
else if (teil == "blende_einsatz") druck_blende_einsatz();
else if (teil == "probe")       probe();
