# Funktionen für die Navigation

## NavigationLibrary

Der Bereich „Navigation“ der Funktionsbibliothek berechnet Positionen,
Entfernungen und Richtungen auf der Erde, für die Navigation in der Luft, auf See
und an Land.

Der Unterbereich [Geodesy](#geodesylibrary) rechnet auf der Erde selbst:

* Auf dem **WGS-84-Ellipsoid**, der Bezugsfläche von GPS, millimetergenau:
  [VincentyInv](#vincentyinv) liefert Entfernung und Azimute zwischen zwei
  Punkten, [VincentyDir](#vincentydir) den Punkt, den man von einem gegebenen
  Punkt aus mit Azimut und Entfernung erreicht, und [LLH→XYZ](#llh→xyz) und
  [XYZ→LLH](#xyz→llh) rechnen GPS-Koordinaten in erdzentrierte kartesische
  Koordinaten um und umgekehrt.
* Auf einer **Kugel**, wo die Formeln kürzer sind und Winkel genügen:
  [RadialFix](#radialfix) bestimmt eine Position aus zwei Peilungen und
  [GCPoint](#gcpoint) einen Punkt entlang einer Großkreisroute.

Der Unterbereich [Route](#routelibrary) speichert eine Route aus Wegpunkten und
verfolgt sie unterwegs.

**Konventionen.** Breiten sind nach Norden positiv, Längen nach Osten positiv, wie
bei GPS-Koordinaten: Westliche Längen sind negativ. Azimute und Peilungen werden im
Uhrzeigersinn von rechtweisend Nord gemessen. Einfache Zahlen werden als Grad bzw.
Meter gelesen; Winkel und Längen mit Einheit werden ebenfalls akzeptiert, z. B.
`'33_°+57_arcmin'`. Ergebnisse tragen ihre Einheiten.

Intern rechnen die Funktionen in Radiant; Winkelmodus und Einstellung der
Winkeleinheiten bleiben so, wie sie vorgefunden wurden.

Die Ellipsoidfunktionen verwenden die Konstanten `Ⓒa♁GPS`, `Ⓒf♁GPS`, `Ⓒe12♁GPS`
und `Ⓒe22♁GPS`. Der Bereich `Navigation` der Gleichungsbibliothek enthält die
sphärischen Gleichungen der Großkreise sowie des Wind- und Stromdreiecks.


## GeodesyLibrary

Der Unterbereich Geodesy berechnet Entfernungen, Richtungen und Positionen:

* auf dem WGS-84-Ellipsoid: [VincentyInv](#vincentyinv),
  [VincentyDir](#vincentydir), [LLH→XYZ](#llh→xyz) und [XYZ→LLH](#xyz→llh);
* auf einer Kugel: [RadialFix](#radialfix) und [GCPoint](#gcpoint).


## VincentyInv

Die geodätische Umkehraufgabe (zweite geodätische Hauptaufgabe): die Entfernung
zwischen zwei Punkten des WGS-84-Ellipsoids und der Azimut der kürzesten
Verbindung an beiden Enden.

![Geodesic route](img/GreatCircleRoute.bmp)

Stack: `φ1` `λ1` `φ2` `λ2` ▶ `s` `α1` `α2`, wobei `s` die Entfernung entlang des
Ellipsoids, `α1` der Azimut beim Abflug und `α2` der Azimut bei der Ankunft ist,
beide von rechtweisend Nord aus.

Das Verfahren ist die Iteration von T. Vincenty (Survey Review 23(176), 1975), die
auf etwa 0,006 mm konvergiert. Bei nahezu antipodischen Punkten, etwa 20 000 km
voneinander entfernt, konvergiert sie nicht: Die Funktion bricht dann mit einem
Fehler ab, statt einen falschen Wert zu liefern.

Von Flinders Peak nach Buninyong in Australien, der klassische Test von Geoscience
Australia: 54 972,271 m, Azimut 306°52′05,37″:

```rpl
-37.95103341666667 144.42486788888889 -37.65282113888889 143.92649552777778
ⓁVincentyInv 3 →LIST
@ Expecting { 54 972.27113 87 m 306.86815 9203 ° 307.17363 0629 ° }
```

Von New York (JFK, 40°38′23″N, 73°46′44″W) nach Singapur (Changi, 1°21′33″N,
103°59′22″E); GeographicLib liefert 15 347 628 m und 3°18′29,9″:

```rpl
'40_°+38_arcmin+23_arcs' '-(73_°+46_arcmin+44_arcs)'
'1_°+21_arcmin+33_arcs' '103_°+59_arcmin+22_arcs'
4 →LIST →Num LIST→ DROP
ⓁVincentyInv 3 →LIST
@ Expecting { 15 347 627.6596 m 3.30831 24000 9 ° 177.48590 2144 ° }
```


## VincentyDir

Die geodätische Hauptaufgabe (erste geodätische Hauptaufgabe): der Punkt, den man
auf dem WGS-84-Ellipsoid von einem gegebenen Punkt aus mit Anfangsazimut und
Entfernung erreicht.

Stack: `φ1` `λ1` `α1` `s` ▶ `φ2` `λ2` `α2`, wobei `α2` der Azimut bei der Ankunft ist.

Von 40°N auf dem Nullmeridian 10 000 km auf Azimut 30°; C. F. F. Karney (Journal
of Geodesy 87, 2013) liefert 41,793310205°, 137,844900044° und 149,090169318°:

```rpl
40 0 30 10000_km ⓁVincentyDir 3 →LIST
@ Expecting { 41.79331 0205 ° 137.84490 0044 ° 149.09016 9318 ° }
```


## LLH→XYZ

Rechnet eine GPS-Position – Breite, Länge und Höhe über dem WGS-84-Ellipsoid – in
erdzentrierte, erdfeste Koordinaten (ECEF) um. `X` zeigt zum Äquator auf dem
Nullmeridian, `Y` zum Äquator bei 90°E, `Z` zum Nordpol.

![ECEF and geodetic coordinates](img/EcefCoordinates.bmp)

Stack: `φ` `λ` `h` ▶ `X` `Y` `Z`.

Das Beispiel aus IOGP Guidance Note 7-2, §4.1.1 (EPSG-Methode 9602):
53°48′33,820″N, 2°07′46,380″E, 73 m ergeben 3 771 793,968 m, 140 253,342 m und
5 124 304,349 m:

```rpl
'53_°+48_arcmin+33.820_arcs' '2_°+7_arcmin+46.380_arcs' 2 →LIST →Num LIST→ DROP
73_m ⓁLLH→XYZ 3 →LIST
@ Expecting { 3 771 793.96764 m 140 253.3419 m 5 124 304.34935 m }
```


## XYZ→LLH

Rechnet erdzentrierte, erdfeste Koordinaten (ECEF) in Breite, Länge und Höhe über
dem WGS-84-Ellipsoid um, nach dem Verfahren von B. R. Bowring (Survey Review
23(181), 1976), nahe der Erdoberfläche genauer als ein Millimeter.

Stack: `X` `Y` `Z` ▶ `φ` `λ` `h`.

Das Beispiel von LLH→XYZ in umgekehrter Richtung; die auf Millimeter gerundeten
Koordinaten ergeben wieder 53°48′33,820″N, 2°07′46,380″E und 73 m:

```rpl
3771793.968 140253.342 5124304.349 ⓁXYZ→LLH 3 →LIST
@ Expecting { 53.80939 444 ° 2.12955 00013 2 ° 72.99993 06719 m }
```

Siehe auch: [LLH→XYZ](#llh→xyz), die Umrechnung in die andere Richtung.


## RadialFix

Die Position, an der sich zwei Radiale schneiden: die Peilungen desselben Punkts
von zwei bekannten Stationen aus, etwa zwei VOR-Funkfeuern oder zwei von einem
Schiff aus gesehenen Landmarken. Die Erde wird als Kugel angenommen.

![Fix by two radials](img/RadialFix.bmp)

Stack: `φ1` `λ1` `C1` `φ2` `λ2` `C2` ▶ `φ` `λ`, wobei `C1` und `C2` die
rechtweisenden Peilungen der gesuchten Position von der ersten bzw. zweiten
Station aus sind.

Die Funktion bricht mit einem Fehler ab, wenn beide Radiale auf demselben
Großkreis liegen („Infinity of intersections“) oder wenn sie auseinanderlaufen, so
dass sich ihre Großkreise erst auf der anderen Seite der Erde treffen
(„Intersection ambiguous“).

Aus Ed Williams' *Aviation Formulary*: das Radial 051° von Rome (REO, 42,600°N,
117,866°W) und das Radial 137° von Baker City (BKE, 44,840°N, 117,806°W)
schneiden sich über Boise (BOI, 43,572°N, 116,189°W):

```rpl
42.600 -117.866 51 44.840 -117.806 137 ⓁRadialFix 2 →LIST
@ Expecting { 43.57190 03837 ° -116.18875 7484 ° }
```


## GCPoint

Ein Punkt auf dem Großkreis zwischen zwei Punkten einer Kugel, bei einem gegebenen
Bruchteil der Strecke: 0 beim Abflug, 1 am Ziel. Einem Großkreis zu folgen
bedeutet meist, gerade Teilstrecken zwischen solchen Punkten zu fliegen bzw. zu
steuern.

![Great circle route](img/GreatCircleRoute.bmp)

Stack: `φ1` `λ1` `φ2` `λ2` `f` ▶ `φ` `λ`.

Für antipodische Punkte ist sie nicht definiert, da zwischen ihnen jeder
Großkreis eine kürzeste Verbindung ist.

Vier Zehntel des Wegs von Los Angeles (LAX, 33°57′N, 118°24′W) nach New York (JFK,
40°38′N, 73°47′W); Ed Williams liefert 38°40,167′N, 101°37,570′W:

```rpl
33.95 -118.4 40.63333333333333 -73.78333333333333 0.4 ⓁGCPoint 2 →LIST
@ Expecting { 38.66944 7748 ° -101.62616 0313 ° }
```


## RouteLibrary

Der Unterbereich Route speichert eine Route – eine Liste von Wegpunkten – und
verfolgt sie unterwegs.

![Route and waypoints](img/RouteWaypoints.bmp)

* Die Route ist die Variable `Route` des aktuellen Verzeichnisses: eine Liste mit
  je einer Liste `{ "name" φ λ }` pro Wegpunkt. Sie lässt sich wie jede Liste
  ansehen und bearbeiten.
* Die aktive Teilstrecke ist die Variable `RouteLeg`: Teilstrecke 1 führt vom
  ersten zum zweiten Wegpunkt.

Zum Aufbau einer Route: [WPAdd](#wpadd) fügt einen Wegpunkt am Ende hinzu,
[WPIns](#wpins) fügt einen ein, z. B. für eine Umleitung, und [WPDel](#wpdel)
entfernt einen. [WPLegs](#wplegs) listet die Teilstrecken mit Entfernung und Kurs
auf.

Unterwegs: [WPNext](#wpnext) liefert von der aktuellen Position aus Peilung,
Entfernung und Zeit zum nächsten Wegpunkt und wie weit man von der Route abweicht;
nach dem Passieren eines Wegpunkts wechselt es selbstständig zur nächsten
Teilstrecke. [WPDirect](#wpdirect) führt von der aktuellen Position direkt zu
einem gewählten Wegpunkt.

Entfernungen und Peilungen werden mit [VincentyInv](#vincentyinv) auf dem
WGS-84-Ellipsoid berechnet.


## WPAdd

Fügt einen Wegpunkt am Ende der Route hinzu und legt die Route bei Bedarf an.

Stack: `"name"` `φ` `λ` ▶ nichts; der Wegpunkt wird zu `Route` hinzugefügt.

Die Beispiele dieses Unterbereichs löschen zuerst eine eventuell vorhandene Route,
bauen eine Route von Los Angeles über Albuquerque nach New York auf und zeigen dann
mit `Route « 1 GET » MAP` die Namen ihrer Wegpunkte:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
Route « 1 GET » MAP
@ Expecting { "LAX" "ABQ" "JFK" }
```

Siehe die Abbildung unter [Route](#routelibrary): Wegpunkte, Teilstrecken und die
aktive Teilstrecke.


## WPIns

Fügt einen Wegpunkt in die Route ein: Er wird zum Wegpunkt `n`, und die folgenden
rücken um eins nach hinten. So leitet man um oder fügt einen Wendepunkt hinzu. Die
aktive Teilstrecke folgt den Wegpunkten, auf die sie verwies.

Stack: `"name"` `φ` `λ` `n` ▶ nichts.

Ein Zwischenstopp in Denver, eingefügt zwischen Albuquerque und New York:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
"DEN" 39.8561 -104.6737 3 ⓁWPIns
Route « 1 GET » MAP
@ Expecting { "LAX" "ABQ" "DEN" "JFK" }
```

Siehe die Abbildung unter [Route](#routelibrary): Wegpunkte, Teilstrecken und die
aktive Teilstrecke.


## WPDel

Entfernt den Wegpunkt `n` aus der Route. Die aktive Teilstrecke folgt den
Wegpunkten, auf die sie verwies.

Stack: `n` ▶ nichts.

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
2 ⓁWPDel
Route « 1 GET » MAP
@ Expecting { "LAX" "JFK" }
```

Siehe die Abbildung unter [Route](#routelibrary): Wegpunkte, Teilstrecken und die
aktive Teilstrecke.


## WPLegs

Listet die Teilstrecken der Route auf: für jede Teilstrecke `"A→B"`, ihre
Entfernung in Seemeilen und ihren rechtweisenden Anfangskurs; danach die
Gesamtentfernung.

Stack: ▶ `{ legs }` `Total`.

Das Beispiel zeigt die Gesamtentfernung und dann die Entfernung jeder Teilstrecke:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
ⓁWPLegs SWAP « 2 GET » MAP LIST→ DROP 3 →LIST
@ Expecting { Total:2 174.82710 563 nmi 588.50367 4436 nmi 1 586.32343 12 nmi }
```

Siehe die Abbildung unter [Route](#routelibrary): Wegpunkte, Teilstrecken und die
aktive Teilstrecke.


## WPNext

Wo ist der nächste Wegpunkt, und wie weit bin ich von der Route abgewichen?

![Route and waypoints](img/RouteWaypoints.bmp)

Stack: `φ` `λ` `GS` ▶ `To` `Brg` `Dist` `XTD` `ETE` `ETA`, aus der aktuellen
Position und der Geschwindigkeit über Grund (bei einer einfachen Zahl in Knoten;
0, um `ETE` und `ETA` auszulassen):

* `To`: der nächste Wegpunkt, das Ende der aktiven Teilstrecke;
* `Brg` und `Dist`: seine rechtweisende Peilung und seine Entfernung in Seemeilen;
* `XTD`: die Querablage (Cross-Track Distance) von der aktiven Teilstrecke,
  positiv rechts davon;
* `ETE`: die voraussichtliche Flugzeit (Estimated Time En route), also die
  verbleibende Zeit bis zum Wegpunkt bei der aktuellen Geschwindigkeit über
  Grund, in Stunden, Minuten und Sekunden;
* `ETA`: die voraussichtliche Ankunftszeit (Estimated Time of Arrival) nach der
  Uhr des Rechners.

Liegt die aktuelle Position querab oder hinter dem Ende der aktiven Teilstrecke,
wird die nächste Teilstrecke aktiv, und die Ergebnisse beziehen sich auf sie.

Über der Mojave-Wüste mit 450 kt auf dem Weg von Los Angeles nach Albuquerque. Die
Beispiele verwerfen die `ETA`, da sie vom Ausführungszeitpunkt abhängt:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
34.3 -114.0 450 ⓁWPNext DROP 5 →LIST
@ Expecting { To:"ABQ" Brg:80.99381 77706 ° Dist:368.36060 6014 nmi XTD:11.28267 43886 nmi ETE:0:49:07 }
```

Östlich von Albuquerque liegt die erste Teilstrecke hinter einem: Die zweite
Teilstrecke nach New York wird aktiv, und das am Ende hinzugefügte `RouteLeg` ist
2:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
35.3 -104.0 450 ⓁWPNext DROP 5 →LIST RouteLeg +
@ Expecting { To:"JFK" Brg:68.26395 64658 ° Dist:1 461.44173 207 nmi XTD:32.14230 0708 nmi ETE:3:14:52 2 }
```


## WPDirect

„Direct to“: von der aktuellen Position direkt zum Wegpunkt `n` der Route. Die
aktuelle Position wird unter dem Namen `"DCT"` vor dem Wegpunkt `n` eingefügt, und
die Teilstrecke von dort zum Wegpunkt `n` wird zur aktiven Teilstrecke.

Stack: `φ` `λ` `n` ▶ nichts.

Über Los Angeles, Freigabe direkt nach New York; die Route führt jetzt über
`"DCT"`, und die aktive Teilstrecke ist die dritte, von `"DCT"` nach New York:

```rpl
{ Route RouteLeg } PURGE
"LAX" 33.9425 -118.4081 ⓁWPAdd
"ABQ" 35.0402 -106.6090 ⓁWPAdd
"JFK" 40.6398 -73.7789 ⓁWPAdd
34.0 -118.0 3 ⓁWPDirect
Route « 1 GET » MAP RouteLeg +
@ Expecting { "LAX" "ABQ" "DCT" "JFK" 3 }
```

Siehe die Abbildung unter [Route](#routelibrary): Wegpunkte, Teilstrecken und die
aktive Teilstrecke.


