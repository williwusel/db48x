# Missionen — Erde zum Mars und zurück

Didaktische Planer für Hin- und Rückflüge Erde⇄Mars, aufbauend auf den
Transfer-Werkzeugen der Astronautik (Lambert-Löser mit universellen Variablen,
Swing-by/Gravitationsumlenkung) und den heliozentrischen Ephemeriden.
Datumsangaben sind Julianische Tage, ΔV in km/s. Abgedeckt sind zwei
Missionsklassen: **Konjunktion** (langer Aufenthalt, geringstes ΔV) mit `RTPlan`
und **Opposition** (kurzer Aufenthalt, Rückflug mit Swing-by an der Venus) mit
`OppRoute` und `RTPlanOpp`. `MarsRoundTrip` vergleicht beide nebeneinander, und
`MissionΔV` liefert ein vollständiges Antriebs-ΔV-Budget.

Ein Untermenü **Examples** enthält **vier benannte, ausgearbeitete Missionen**,
jeweils ein bestimmter Rückflug mit Venus-Vorbeiflug samt maßstäblicher
Bahngrafik: **ETMB1** (2022), **ETMB2** (2035 — der hervorgehobene Zwilling mit
sanftem Wiedereintritt, bei dem der Venus-Swing-by die meiste Arbeit leistet),
**ETMB3** (2042) und **ETMB4** (2048).

## MissionsLibrary

Der Bereich „Missions“ der Bibliothek: vollständige interplanetare Missionen,
geplant mit den Funktionen für Astronomie und Astronautik. Er enthält eine
Missionsfamilie, [Earth To Mars & Back](#earth-to-mars-&-backlibrary).

## Earth To Mars & BackLibrary

Hin- und Rückflüge Erde⇄Mars, in zwei Untermenüs: [Planners](#plannerslibrary),
die Planungswerkzeuge, und [Examples](#exampleslibrary), vier ausgearbeitete
Missionen.

## PlannersLibrary

* [RTPlan](#rtplan): ein Hin- und Rückflug der Konjunktionsklasse mit langem
  Aufenthalt und geringstem ΔV.
* [OppRoute](#opproute) und [RTPlanOpp](#rtplanopp): ein Rückflug der
  Oppositionsklasse mit Swing-by an der Venus.
* [MarsRoundTrip](#marsroundtrip): beide Klassen nebeneinander.
* [MissionΔV](#missionΔv): das vollständige Antriebs-ΔV-Budget.

## ExamplesLibrary

Zwei Menüs der Bibliothek heißen Examples:

* unter Missions, Earth To Mars & Back: vier ausgearbeitete Missionen mit
  Rückflug über einen Venus-Vorbeiflug, [ETMB1](#etmb1) (2022), [ETMB2](#etmb2)
  (2035), [ETMB3](#etmb3) (2042) und [ETMB4](#etmb4) (2048);
* der Bereich „Examples“: [InteractiveMenu](#interactivemenu), ein Programm, das
  im Lösermenü anhält und dann mit `=` fortgesetzt wird, um die Ergebnisse
  anzuzeigen.

## RTPlan

Optimierer für Hin- und Rückflüge Erde⇄Mars der Konjunktionsklasse
(heliozentrisches ΔV). Er optimiert den Hinflug Erde→Mars, dann den Rückflug
Mars→Erde, der nach einer Mindestaufenthaltsdauer auf der Marsoberfläche beginnt,
und liefert die vollständige Reiseroute. Die Berechnung ist langsam, daher setzt
das Beispiel zuerst eine schnelle Suchgenauigkeit. Es reproduziert das
tatsächliche Startfenster des Hinflugs von Perseverance.

`t1lo t1hi stay` → `{ t1 t2 stay t3 t4 ΔVout ΔVret ΔVtot }`

```rpl
1 'AstronTXPrecision' STO
2459030 2459075 500 ⓁRTPlan
@ Expecting { 2 459 055.66964D 2 459 260.58467D 508.51449 4501D 2 459 769.09917D 2 460 045.08584D 6.31705 18103 9D 6.48113 49517 3D 12.79818 67621D }
@ Earth 2020-07-25 → Mars 2021-02-15, stay 509 d, home 2023-04-10; ΔVtot 12.80 km/s
```

## RTPlanOpp

Bester Rückflug Mars→Erde mit Venus-Vorbeiflug innerhalb eines
Mars-Abflugfensters (Oppositionsklasse). Eine zweistufige Suche (grobes Raster,
dann lokale Verfeinerung), die kombinierte Kosten minimiert und dabei einen
ballistischen und hinsichtlich des Umlenkwinkels machbaren Venus-Swing-by
bevorzugt. Das Fenster eng halten (~60 d); jede Teilstrecke der Reiserouten wird
nur einmal berechnet, sodass es im Simulator etwa 2 s, auf einem Rechner einige
Minuten dauert. Das Ergebnis ist machbar, wenn matchErr nahe null liegt und
turnReq turnMax nicht überschreitet.

`t3lo t3hi` → `{ t3 tv t4 ΔVTEI matchErr turnReq turnMax tof }`

```rpl
@ The rounding hides minor differences between platforms for hw_double
2459920 2459980 ⓁRTPlanOpp 10 ROUND
@ Expecting { 2 459 930. 2 460 150. 2 460 220. 5.90036 89129 0.00084 43154 30.92503 57352 ° 49.71715 56229 290. 5.44155 12278 }
@ Mars 2022-12-16 → Venus 2023-07-24 → Earth 2023-10-02; Earth entry only ~4.9 km/s
```

## OppRoute

Bewertet einen Rückflug Mars→Venus→Erde mit Gravitationsumlenkung: zwei
Lambert-Bögen, verbunden durch einen Venus-Swing-by. Geliefert werden das ΔV beim
Mars-Abflug, die Abweichung von v∞ an der Venus (nahe null bei einem gültigen
ballistischen Vorbeiflug), der erforderliche gegenüber dem erreichbaren
Umlenkwinkel, die Rückflugdauer und die Eintrittsgeschwindigkeit an der Erde.
Sofortige Berechnung ohne Suche. Eine Route ist machbar, wenn matchErr nahe null
liegt und turnReq turnMax nicht überschreitet; ein niedriges EarthEntry
kennzeichnet eine starke Unterstützung durch die Venus (sanfter Eintritt).

`t3 tv t4` → `{ ΔVTEI matchErr turnReq turnMax tof EarthEntry }`

```rpl
2459950 2460160 2460240 ⓁOppRoute     @ feasible (turnReq 29.6 ≤ turnMax 37.7);
@ Expecting { 6.85680 22977 2 0.26798 63486 98 29.61008 76473 ° 37.69932 0865 290 4.87223 59083 7 }
@ EarthEntry only 4.87 km/s = a soft, Venus-assisted entry
```

## ♀Pf

Heliozentrischer Ortsvektor der Venus (in AE) zu einem Julianischen Tag — die
Positionsfunktion der Venus, das Gegenstück zu den von den Transfer-Werkzeugen
verwendeten Positionsfunktionen von Erde und Mars.

`JD` → `[x y z]`

```rpl
2459950 Ⓛ♀Pf     @ (au, 2023-01-05)
@ Expecting [ 0.61400 36319 03 -0.38907 09841 12 -4.07721 22786 7⁳⁻² ]
```

## MarsRoundTrip

Vergleicht einen Hin- und Rückflug Erde⇄Mars der Konjunktions- mit einem der
Oppositionsklasse. Führt RTPlan (Konjunktion) und RTPlanOpp (Oppositions-Rückflug
mit Venus-Vorbeiflug) aus, berechnet die Eintrittsgeschwindigkeit an der Erde für
die Opposition und hinterlässt fünf Werte mit Tag auf dem Stack zum direkten
Vergleich. Beide Optimierer laufen nacheinander: etwa 5 s im Simulator, mehrere
Minuten auf einem Rechner. Danach lassen sich eigene Fenster direkt mit RTPlan und
RTPlanOpp untersuchen.

(keine Eingabe) → `Conj_years Conj_dVtot Opp_return_d Opp_TEI Opp_entry`

```rpl
ⓁMarsRoundTrip
@ affichage complet : Conj_years:2.71 Conj_dVtot:12.80 Opp_return_d:290 Opp_TEI:5.90 Opp_entry:5.44
@ Expecting Opp_entry:5.44155 12278 3D
@ Conjunction 2.71 yr / 12.80 km/s; opposition Venus return, Earth entry only 5.4 km/s.
```

## MissionΔV

Vollständiges Antriebs-ΔV-Budget eines Hin- und Rückflugs der Konjunktionsklasse.
Als Eingabe dient eine RTPlan-Reiseroute; daraus werden die beiden
Transferstrecken (TrCost) für ihre Abflug-/Ankunfts-v∞ neu berechnet, die
Manöver im All ab Parkbahnen mit TrToOrbi umgerechnet und repräsentative
atmosphärische Phasen addiert. Geliefert werden acht ΔV-Werte mit Tag (sieben
Phasen plus Summe) in km/s. Folgt auf RTPlan; das Beispiel verwendet eine feste
Konjunktions-Reiseroute, nämlich die aus dem RTPlan-Beispiel, und läuft daher
sofort. RTPlan minimiert das heliozentrische ΔV, nicht dieses Budget, dessen
Manöver von Parkbahnen ausgehen: Eine Route, die für das eine günstiger ist, kann
für das andere etwas teurer sein.

Die sieben Antriebsphasen in zeitlicher Reihenfolge:

* **AscentEarth** — von der Erdoberfläche in eine niedrige Erdumlaufbahn (Start in eine Parkbahn).
* **TMI** — Trans-Mars Injection: von der LEO auf die interplanetare Transferbahn zum Mars.
* **MOI** — Mars Orbit Insertion: Bremseinfang aus der Ankunftshyperbel in eine Marsumlaufbahn.
* **EDL_Mars** — Entry, Descent and Landing (Eintritt, Abstieg, Landung): von der Marsumlaufbahn zur Oberfläche.
* **AscentMars** — von der Marsoberfläche zurück in die Marsumlaufbahn.
* **TEI** — Trans-Earth Injection: von der Marsumlaufbahn auf die Rücktransferbahn zur Erde.
* **EntryEarth** — Eintritt in die Erdatmosphäre bei der Rückkehr (aerodynamisch gebremst, daher ~0).

Die Phasen im All (TMI, MOI, TEI) werden exakt berechnet; die atmosphärischen
Phasen (Aufstiege, EDL, Eintritt) sind repräsentative Werte (Aufstieg Erde 9,4,
EDL Mars 0,6, Aufstieg Mars 4,1, Eintritt Erde 0 km/s), mit Parkbahnen LEO
6678 km und Mars 3689 km.

`{ itinerary }` → `1_AscentEarth … 8_TOTAL`

```rpl
{ 2459055.670 2459260.585 508.514 2459769.099 2460045.086 6.31705 6.48113 12.79819 } ⓁMissionΔV     @ AscentEarth 9.4, TMI 3.81, MOI 2.07, EDL 0.6,
@ Expecting 8_TOTAL:22.48135 24918D
@ AscentMars 4.1, TEI 2.50, Entry 0. A typical chemical Mars round-trip budget.
```

## ETMB1

Mission Erde–Mars–zurück 2022 (Start) mit Rückflug über einen Venus-Vorbeiflug —
ein ausgearbeitetes Beispiel. Es berechnet den validierten Rückflug der
Oppositionsklasse (Mars→Venus→Erde) zu festen Daten mit OppRoute und liefert die
Reiseroute des Rückflugs als Werte mit Tag. Die ursprüngliche Mission von 2022.
Die Venus lenkt um ~31° um, was einen sanften Eintritt an der Erde mit ~5,4 km/s
ergibt. Ihr Hinflug Erde→Mars folgt dem Fenster von Mars 2020 / Perseverance
(optimiert mit `RTPlan`).

![ETMB1 trajectory](img/etmb1.bmp)

`(no input)` → `MarsDeparture VenusFlyby EarthArrival ReturnDays dVTEI turnReq EarthEntry`

```rpl
ⓁETMB1
@ affichage complet : MarsDeparture:2459930 VenusFlyby:2460150 EarthArrival:2460220 ReturnDays:290
@ Expecting EarthEntry_kms:5.44155 12169 6
@ dVTEI_kms:5.90 turnReq_deg:30.9° EarthEntry_kms:5.44
```

## ETMB2

Mission Erde–Mars–zurück 2035 (Start) mit Rückflug über einen Venus-Vorbeiflug —
ein ausgearbeitetes Beispiel. Es berechnet den validierten Rückflug der
Oppositionsklasse (Mars→Venus→Erde) zu festen Daten mit OppRoute und liefert die
Reiseroute des Rückflugs als Werte mit Tag. **★ Hervorgehobene Mission.** Der
stärkste gefundene Zwilling: Die Venus leistet noch mehr Arbeit als bei ETMB1
(~39° Umlenkung) für den *sanftesten* Eintritt — ~4,0 km/s, sanfter noch als
ETMB1 selbst. Sie verbindet einzigartig die synodische Resonanz der Venus mit
einer **perihelischen Marsopposition** (Mars nahe der Sonne), die den Swing-by so
stark macht — der beste künftige Kandidat für einen bemannten Rückflug im
Bereich der Ephemeriden.

![ETMB2 trajectory](img/etmb2.bmp)

`(no input)` → `MarsDeparture VenusFlyby EarthArrival ReturnDays dVTEI turnReq EarthEntry`

```rpl
ⓁETMB2
@ affichage complet : MarsDeparture:2464635 VenusFlyby:2464825 EarthArrival:2464915 ReturnDays:280
@ Expecting EarthEntry_kms:3.97248 80606 2
@ dVTEI_kms:7.14 turnReq_deg:39.3° EarthEntry_kms:3.97
```

## ETMB3

Mission Erde–Mars–zurück 2042 (Start) mit Rückflug über einen Venus-Vorbeiflug —
ein ausgearbeitetes Beispiel. Es berechnet den validierten Rückflug der
Oppositionsklasse (Mars→Venus→Erde) zu festen Daten mit OppRoute und liefert die
Reiseroute des Rückflugs als Werte mit Tag. Venus „light“: Die 6,4-Jahres-Resonanz
ergibt eine machbare Passage, aber nur eine schwache Unterstützung (~7°
Umlenkung), was einen brutalen Eintritt mit ~14,7 km/s zur Folge hat.

![ETMB3 trajectory](img/etmb3.bmp)

`(no input)` → `MarsDeparture VenusFlyby EarthArrival ReturnDays dVTEI turnReq EarthEntry`

```rpl
ⓁETMB3
@ affichage complet : MarsDeparture:2466965 VenusFlyby:2467105 EarthArrival:2467170 ReturnDays:205
@ Expecting EarthEntry_kms:14.68803 65576
@ dVTEI_kms:9.19 turnReq_deg:7.5° EarthEntry_kms:14.69
```

## ETMB4

Mission Erde–Mars–zurück 2048 (Start) mit Rückflug über einen Venus-Vorbeiflug —
ein ausgearbeitetes Beispiel. Es berechnet den validierten Rückflug der
Oppositionsklasse (Mars→Venus→Erde) zu festen Daten mit OppRoute und liefert die
Reiseroute des Rückflugs als Werte mit Tag. Die günstigste vollständige Mission
(v∞ beim Hinflug nur ~3,6 km/s), mit einem moderaten Eintritt von ~9,6 km/s.

![ETMB4 trajectory](img/etmb4.bmp)

`(no input)` → `MarsDeparture VenusFlyby EarthArrival ReturnDays dVTEI turnReq EarthEntry`

```rpl
ⓁETMB4
@ affichage complet : MarsDeparture:2469315 VenusFlyby:2469470 EarthArrival:2469535 ReturnDays:220
@ Expecting EarthEntry_kms:9.57918 83462 1
@ dVTEI_kms:6.24 turnReq_deg:9.7° EarthEntry_kms:9.58
```
