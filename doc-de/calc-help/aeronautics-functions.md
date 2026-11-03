# Funktionen für die Luftfahrt

## AeronauticsLibrary

Der Bereich „Aeronautics“ der Bibliothek enthält Programme für Berechnungen im
Flugbetrieb, die Listen, Schleifen oder Vergleiche benötigen und nicht in den
Gleichungslöser passen. Die zugehörigen Gleichungen stehen im Bereich
„Aeronautics“ der Gleichungsbibliothek.

* [Flight Management](#flight-managementlibrary): Masse und Schwerpunkt, der
  Flugplan und die Überprüfung des Fahrtmessers.
* [Aircraft Performance](#aircraft-performancelibrary): die Widerstandspolare aus
  Messungen, die Geschwindigkeiten des besten Steigens und die Startrollstrecke.

## Flight ManagementLibrary

Masse und Schwerpunkt, vom Beladeplan bis zum Schwerpunktbereich, und der
Flugplan entlang einer Route:

* [WBLoad](#wbload): Gesamtmasse, Gesamtmoment und Schwerpunkt einer Beladung,
  Station für Station;
* [WBEnv](#wbenv): ob eine Beladung innerhalb des zulässigen
  Schwerpunktbereichs liegt, und die vordere und hintere Grenze bei ihrer Masse;
* [FPlan](#fplan): der Flugplan entlang der Route, Teilstrecke für Teilstrecke,
  mit Wind: Kurse, Steuerkurse, Geschwindigkeiten über Grund, Zeiten und
  Kraftstoff;
* [TAS3GS](#tas3gs): die wahre Eigengeschwindigkeit und der Wind aus drei
  GPS-Geschwindigkeiten über Grund, zur Überprüfung des Fahrtmessers.

## WBLoad

Masse und Schwerpunkt einer Beladung: die Gesamtmasse `Wt`, das Gesamtmoment
`Mom` und der Schwerpunkt `CG = Mom/Wt`.

Stack: eine Liste von Stationen, je eine Liste `{ "name" weight arm }` ▶ `Wt`
`Mom` `CG`, mit Tag. Die Hebelarme werden von der Bezugsebene aus gemessen,
positiv nach hinten, und können negativ sein. Eine negative Masse entfernt eine
Last, z. B. den vor der Landung verbrauchten Kraftstoff. Massen und Hebelarme
können Einheiten haben oder einfache Zahlen in zueinander passenden Einheiten
sein.

Die Beladung aus dem FAA-Beispiel: Leerflugzeug 2 100 lb bei 78,3 in,
Vordersitze 340 lb bei 85 in, Rücksitze 350 lb bei 121 in, 75 gal Kraftstoff,
also 450 lb, bei 75 in, und 80 lb Gepäck bei 150 in. Das Handbuch kommt auf
3 320 lb und einen Schwerpunkt bei 84,8 in (*Pilot's Handbook of Aeronautical
Knowledge*, FAA-H-8083-25C, Kapitel 10):

```rpl
{ { "Empty" 2100_lb 78.3_in } { "Front" 340_lb 85_in } { "Rear" 350_lb 121_in } { "Fuel" 450_lb 75_in } { "Baggage" 80_lb 150_in } } ⓁWBLoad
@ Expecting CG:84.76807 22892 in
```

Mit einfachen Zahlen und dem negativen Hebelarm eines Öltanks vor der
Bezugsebene. Das Handbuch gibt ein Moment von 122 086 und einen Schwerpunkt bei
74,0 an, weil sein Moment des Leerflugzeugs, 69 393, von
1 011,9 × 68,6 = 69 416,34 abweicht (gleiches Handbuch):

```rpl
{ { "Empty" 1011.9 68.6 } { "Oil" 11 -31 } { "Fuel" 108 84 } { "Aux" 108 84 } { "Pilot" 170 81 } { "Pax" 170 81 } { "Bag" 70 105 } } ⓁWBLoad
@ Expecting CG:74.05503 06265
```

Siehe auch: [WBEnv](#wbenv) sowie die Gleichungen Weight Shift, Weight Change und
CG in % MAC der Gleichungsbibliothek.

## WBEnv

Ob eine Beladung innerhalb des zulässigen Schwerpunktbereichs liegt, und die
vordere und hintere Grenze bei ihrer Masse.

Stack: der Schwerpunktbereich als Liste von Punkten `{ CG weight }` in der
Reihenfolge entlang seines Umrisses, die Masse `W` und der Schwerpunkt `CG` der
Beladung ▶ `Fwd` `Aft` `Inside`, mit Tag, wobei `Inside` 1 ist, wenn `CG`
zwischen den Grenzen liegt, und sonst 0.

Die Grenzen sind die Stellen, an denen der Umriss des Schwerpunktbereichs die
Masse `W` schneidet, linear zwischen seinen Punkten interpoliert: Der Bereich
muss konvex sein, wie es Schwerpunktbereiche sind. Eine Masse ober- oder
unterhalb des Bereichs ist ein Fehler.

Der Schwerpunktbereich aus dem FAA-Beispiel: von 77,0 bis 85,7 in bis
2 475 lb, dann eine vordere Grenze, die auf 77,5 in bei 2 525 lb und auf 82,1 in
bei 2 950 lb ansteigt, und eine hintere Grenze von 85,7 in bei 2 525 lb und
84,7 in bei 2 950 lb; als untere Kante wird für das Beispiel 1 500 lb gewählt.
Bei 2 799 lb liegen die Grenzen bei 80,47 und 85,06 in, und ein Schwerpunkt bei
81,39 in liegt dazwischen (*Pilot's Handbook of Aeronautical Knowledge*,
Kapitel 10):

```rpl
{ { 77.0 1500 } { 77.0 2475 } { 77.5 2525 } { 82.1 2950 } { 84.7 2950 } { 85.7 2525 } { 85.7 1500 } } 2799 81.3862 ⓁWBEnv
@ Expecting Inside:1
```

Dieselbe Beladung mit dem Schwerpunkt bei 80 in liegt zu weit vorn:

```rpl
{ { 77.0 1500 } { 77.0 2475 } { 77.5 2525 } { 82.1 2950 } { 84.7 2950 } { 85.7 2525 } { 85.7 1500 } } 2799 80 ⓁWBEnv
@ Expecting Inside:0
```

Siehe auch: [WBLoad](#wbload).

## FPlan

Der Flugplan entlang der Route, Teilstrecke für Teilstrecke: für jede
Teilstrecke ihre Entfernung, ihr Kurs, der zu fliegende Steuerkurs und die
Geschwindigkeit über Grund mit Wind, die Flugzeit und der Kraftstoff; danach die
Summen.

Stack: `TAS` `FFR` `wind` ▶ die Liste der Teilstrecken, `Dist`, `ETE` und `Fuel`,
mit Tag. `TAS` ist die wahre Eigengeschwindigkeit, bei einer einfachen Zahl in
Knoten. `FFR` ist der Kraftstoffdurchfluss, bei einer einfachen Zahl pro Stunde,
z. B. `12_gal/h`. Der Wind ist eine Liste `{ WD WS }` für die gesamte Route oder
eine Liste mit je einem `{ WD WS }` pro Teilstrecke, wobei `WD` die Richtung ist,
aus der der Wind kommt, bei einer einfachen Zahl in Grad, und `WS` seine
Geschwindigkeit, bei einer einfachen Zahl in Knoten. Jede Teilstrecke ist eine
Liste `{ "A→B" D TC TH GS ETE fuel }`.

Die Route ist die Variable `Route`, die mit den Route-Funktionen des Bereichs
Navigation erstellt wird; ihre Entfernungen und Kurse beziehen sich auf das
WGS-84-Ellipsoid. Auf einer langen Teilstrecke ändert sich der Kurs unterwegs:
Der Wind wird für den mittleren Kurs jeder Teilstrecke korrigiert, also den
Mittelwert aus Anfangs- und Endkurs. Von Albuquerque nach New York ändert sich der
Kurs von 67,9° auf 88,4°, und der Mittelwert 78,2° ergibt 1,8 gal weniger als der
Anfangskurs. Kraftstoff für das Rollen und die Reserve stehen in der Gleichung
Fuel Required der Gleichungsbibliothek; `→HMS` zeigt eine Zeit in Stunden,
Minuten und Sekunden.

Von Los Angeles über Albuquerque nach New York, mit 250 kt und 12 gal/h, bei Wind
aus 270° mit 30 kt auf der ersten und aus 300° mit 50 kt auf der zweiten
Teilstrecke:

```rpl
{ { "LAX" 33.9425 -118.4081 } { "ABQ" 35.0402 -106.6090 } { "JFK" 40.6398 -73.7789 } } 'Route' STO
250 12_gal/h { { 270 30 } { 300 50 } } ⓁFPlan
@ Expecting Fuel:92.02427 83446 gal
```

Dieselbe Route mit einem einzigen Wind aus 270° mit 30 kt für den gesamten Flug:

```rpl
{ { "LAX" 33.9425 -118.4081 } { "ABQ" 35.0402 -106.6090 } { "JFK" 40.6398 -73.7789 } } 'Route' STO
250_knot 12 { 270 30 } ⓁFPlan
@ Expecting Fuel:93.39856 62566
```

Siehe auch: [WPLegs](#wplegs), die Teilstrecken der Route ohne Wind.

## TAS3GS

Die wahre Eigengeschwindigkeit und der Wind aus drei GPS-Geschwindigkeiten über
Grund: eine Möglichkeit, den Fahrtmesser im Flug allein mit einem GPS zu
überprüfen. Man fliegt drei Teilstrecken mit derselben angezeigten
Fluggeschwindigkeit und Höhe auf Steuerkursen, die jeweils 120° auseinanderliegen,
und notiert jeweils die Geschwindigkeit über Grund.

Stack: `H1` `GS1` `GS2` `GS3` ▶ `TAS` `WD` `WS`, mit Tag. `H1` ist der erste
Steuerkurs, bei einer einfachen Zahl in Grad, und `GS1`, `GS2`, `GS3` sind die
Geschwindigkeiten über Grund auf `H1`, `H1+120°` und `H1+240°`, bei einfachen
Zahlen in Knoten. `TAS` ist die wahre Eigengeschwindigkeit, `WD` die Richtung,
aus der der Wind kommt, und `WS` seine Geschwindigkeit.

Wahre Eigengeschwindigkeit und Windgeschwindigkeit ergeben sich nach dem Verfahren
von Ed Williams (*Aviation Formulary*); die Windrichtung folgt dann aus der
Geschwindigkeit über Grund auf jedem Steuerkurs. Geschwindigkeiten über Grund, die
zu weit auseinanderliegen, um aus einer Fluggeschwindigkeit und einem Wind zu
stammen, sind ein Fehler.

Bei 120 kt und Wind aus 040° mit 20 kt betragen die Geschwindigkeiten über Grund
auf 000°, 120° und 240° jeweils 105,47, 118,18 und 138,96 kt:

```rpl
0 105.4659 118.17975 138.96218 ⓁTAS3GS
@ Expecting WS:19.99976 68283 knot
```

Derselbe Flug auf 030°, 150° und 270°:

```rpl
30_° 100.36395 128.22518 133.73623 ⓁTAS3GS
@ Expecting WS:19.99999 89702 knot
```

## Aircraft PerformanceLibrary

Die Flugleistungen des Flugzeugs aus seiner Widerstandspolare, wo der
Gleichungslöser nicht ausreicht: eine Ausgleichsrechnung nach der Methode der
kleinsten Quadrate, ein Optimum, eine Integration.

* [PolarFit](#polarfit): die an Messpunkte angepasste Widerstandspolare;
* [ClimbVxVy](#climbvxvy): die Geschwindigkeiten des besten Steigens (Steigrate)
  und des steilsten Steigens (Steigwinkel) eines Propellerflugzeugs;
* [TORoll](#toroll): die Startrollstrecke, schrittweise integriert, mit Wind und
  einem mit der Geschwindigkeit abnehmenden Schub.

## PolarFit

Die parabolische Widerstandspolare `CD = CD0 + Kind·CL²`, die am besten zu einer
Liste gemessener Auftriebs- und Widerstandsbeiwerte passt, nach der Methode der
kleinsten Quadrate in `CL²`, und die daraus folgende maximale Gleitzahl
(Verhältnis Auftrieb zu Widerstand).

Stack: eine Liste von Punkten, je eine Liste `{ CL CD }` ▶ `CD0` `Kind` `LDmax`
`CLmd`, mit Tag. Mindestens zwei Punkte müssen unterschiedliche Auftriebsbeiwerte
haben. Aus Flugtestmessungen erhält man die Beiwerte über die Gleichungen Lift
und Drag Polar der Gleichungsbibliothek: Im Horizontalflug ist der Auftrieb gleich
der Gewichtskraft und der Widerstand gleich dem Schub.

Drei Punkte, die genau auf der Polare `CD = 0.03 + 0.055·CL²` eines
Lehrbuchbeispiels liegen, ergeben diese wieder (J. G. Leishman, *Introduction to
Aerospace Flight Vehicles*, Embry-Riddle Aeronautical University, *Takeoff &
Landing Performance*):

```rpl
{ { 0.2 0.0322 } { 0.4 0.0388 } { 0.6 0.0498 } } ⓁPolarFit
@ Expecting CLmd:0.73854 89458 76
```

Fünf Punkte eines Leichtflugzeugs, auf drei signifikante Stellen abgelesen:

```rpl
{ { 0.3 0.0248 } { 0.5 0.0332 } { 0.7 0.0459 } { 0.9 0.0628 } { 1.1 0.0839 } } ⓁPolarFit
@ Expecting CLmd:0.61600 61969 29
```

Siehe auch: die Gleichungen Drag Polar und Characteristic Speeds der
Gleichungsbibliothek.

## ClimbVxVy

Die Geschwindigkeit `Vy` des besten Steigens, bei der man in einer gegebenen
Zeit am meisten Höhe gewinnt, und die Geschwindigkeit Vx des steilsten Steigens,
bei der man auf einer gegebenen Strecke am meisten Höhe gewinnt, für ein
Propellerflugzeug, dessen Triebwerk eine konstante Leistung liefert.

![Climb speeds](img/ClimbSpeeds.bmp)

Stack: `CD0` `Kind` `Wt` `Sw` `ρa` `Pav` `ηp` `CLmax` ▶ `Vy` `VSmax` Vx
`FPAmax`, mit Tag: die Widerstandspolare, die Masse, die Flügelfläche, die
Luftdichte, die verfügbare Wellenleistung, der Propellerwirkungsgrad und der
maximale Auftriebsbeiwert. Werte mit Einheiten werden umgerechnet; einfache
Zahlen sind in SI-Einheiten.

`Vy` ist die Geschwindigkeit minimaler Leistung. Vx ist die Lösung von
`2·a·Vx⁴ + ηp·Pav·Vx − 2·b = 0`, wobei der Widerstand `a·V² + b/V²` ist. In diesem
Modell liegt Vx oft unterhalb der Überziehgeschwindigkeit: Das Ergebnis ist dann
die Überziehgeschwindigkeit, mit dem Tag `VxStall`, da laut Handbuch Vx häufig
knapp über der Überziehgeschwindigkeit liegt (*Pilot's Handbook of Aeronautical
Knowledge*, FAA-H-8083-25C, Kapitel 11).

Ein Flugzeug mit 2 550 lb, einem Flügel von 174 ft², einer Polare mit `CD0`
0,0319 und `Kind` 0,0610515, 180 hp bei einem Wirkungsgrad von 0,8, in
Meereshöhe. Die Quelle kommt auf 1 257 ft/min bei 58,8 kt (J. G. Leishman,
*Climbing, Ceiling & Gliding*); der steilste Steigwinkel liegt bei der
Überziehgeschwindigkeit:

```rpl
0.0319 0.0610515 2550_lb 174_ft^2 1.225 180_hp 0.8 1.6 ⓁClimbVxVy
@ Expecting FPAmax:13.66030 53597 °
```

Dasselbe Flugzeug mit halber Leistung in Luft mit 0,9 kg/m³: Vx liegt jetzt über
der Überziehgeschwindigkeit von 60,7 kt:

```rpl
0.0319 0.0610515 2550_lb 174_ft^2 0.9 90_hp 0.8 1.6 ⓁClimbVxVy
DROP SWAP DROP
@ Expecting Vx:61.43051 8191 knot
```

Siehe auch: die Gleichungen Rate & Angle of Climb und Characteristic Speeds der
Gleichungsbibliothek.

## TORoll

Die Startrollstrecke, schrittweise über die Geschwindigkeit über Grund
integriert, mit Wind und einem Schub, der sich wie ein Propellerschub mit der
Fluggeschwindigkeit ändert.

Stack: `Wt` `Sw` `ρa` `CL` `CD` `μr` `Thr` `VLO` `HW` ▶ `GSLO` `tLO` `sLO`, mit
Tag: die Masse, die Flügelfläche, die Luftdichte, Auftriebs- und
Widerstandsbeiwert während des Rollens, die Rollreibung, der Schub, die
Abhebegeschwindigkeit und der Gegenwind, negativ bei Rückenwind. `Thr` ist ein
Schub oder eine Liste `{ T0 TLO }` aus Standschub und Schub beim Abheben. Werte
mit Einheiten werden umgerechnet; einfache Zahlen sind in SI-Einheiten. Die
Ergebnisse sind die Geschwindigkeit über Grund beim Abheben sowie Dauer und Länge
der Rollstrecke.

Die Beschleunigung ist `(T − D − μr·(W − L))/m`; Strecke und Zeit sind die
Integrale von `GS/a` und `1/a` über die Geschwindigkeit über Grund, berechnet mit
der Simpsonregel. Die Gleichung Takeoff Ground Roll schätzt dieselbe Strecke mit
den bei 70 % der Abhebegeschwindigkeit gemittelten Kräften.

Ein Flugzeug mit 6 600 lb und 1 200 lbf Schub, einem Flügel von 160 ft², das bei
einem `CL` von 0,4 und einem `CD` von 0,0388 auf trockener Piste rollt und bei
176,7 ft/s abhebt. Die exakte Lösung für konstanten Schub ist 3 289,2 ft und
36,1 s:

```rpl
6600_lb 160_ft^2 0.002378_slug/ft^3 0.4 0.0388 0.02 1200_lbf 176.702_ft/s 0_knot ⓁTORoll
@ Expecting sLO:3 289.14666 856 ft
```

Derselbe Start gegen 10 kt Gegenwind. Die Regel mit dem Quadrat des
Geschwindigkeitsverhältnisses ergibt 2 678 ft:

```rpl
6600_lb 160_ft^2 0.002378_slug/ft^3 0.4 0.0388 0.02 1200_lbf 176.702_ft/s 10_knot ⓁTORoll
@ Expecting sLO:2 707.12691 754 ft
```

Mit einem Propellerschub, der von 1 300 lbf im Stand auf 1 000 lbf beim Abheben
abnimmt, in Meereshöhe:

```rpl
6600_lb 160_ft^2 1.225 0.4 0.0388 0.02 { 1300_lbf 1000_lbf } 104.7_knot 0 ⓁTORoll
@ Expecting sLO:3 725.45580 94 ft
```

Siehe auch: die Gleichungen Takeoff Ground Roll und Wind on Runway Distances der
Gleichungsbibliothek.
