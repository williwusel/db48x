# Bibliotheksverwaltung

DB48x bietet eine [Bibliothek](#library), die beliebigen RPL-Code enthalten kann
und ihn direkt für die eigenen Programme bereitstellt.

Verweise auf Bibliotheksfunktionen sind sowohl beim Speicherbedarf als auch bei
der Ausführungsgeschwindigkeit effizient. Ein Verweis auf ein Bibliothekselement
belegt typischerweise 2 oder 3 Byte, und seine Auswertung ist so schnell, als
läge es auf dem Stack – und schneller, als wenn es in einer globalen Variablen
gespeichert wäre.

Bibliothekselemente werden außerdem von allen DB48x-Zuständen (States)
gemeinsam genutzt.

Ein wesentlicher Grund für die hohe Ausführungsgeschwindigkeit ist, dass
Bibliothekselemente nur einmal von der Festplatte geladen und dann in
kompilierter Form im Speicher zwischengespeichert werden. Deshalb sind spätere
Verwendungen desselben Elements so schnell, als läge es auf dem Stack.

 Welche Bibliothekselemente gerade im Speicher geladen sind, lässt sich mit
`Libs` feststellen. Mit dem Befehl `Attach` können Elemente vorab geladen werden,
mit dem Befehl `Detach` lassen sich nicht mehr benötigte Elemente entladen.

Nach einer Änderung des Bibliotheksinhalts sorgt die folgende Sequenz dafür,
dass die neue Version der Bibliothekselemente von der Festplatte neu geladen wird:

```rpl
LIBS DUP DETACH ATTACH
```


## Attach

Lädt ein oder mehrere Bibliothekselemente von der Festplatte und macht sie
einsatzbereit. Dieser Befehl ist nicht unbedingt nötig, da Bibliothekselemente
bei Bedarf geladen werden; er kann aber genutzt werden, um sie aus
Leistungsgründen „vorzuladen“.

Die einzubindenden Bibliotheken können angegeben werden durch:
* einen Bibliotheksindex, z. B. `0`
* einen Bibliotheksnamen als Textobjekt oder Symbol
* ein Bibliotheksobjekt
* eine Liste oder ein Array gültiger Argumente für `attach`

Um zum Beispiel das Bibliothekselement `Dedicace` vorzuladen, verwendet man:

```rpl
Libs Detach
'Dedicace' Attach
Libs
@ Expecting { Dedicace }
```

Die erste Zeile entlädt alles, was vorher geladen war, damit `Libs` nur das
anzeigt, was dieses Beispiel eingebunden hat.


## Detach

Entlädt ein oder mehrere Bibliothekselemente und gibt den von ihnen belegten
Speicher frei.

Die zu entladenden Bibliotheken können angegeben werden durch:
* einen Bibliotheksindex, z. B. `0`
* einen Bibliotheksnamen als Textobjekt oder Symbol
* ein Bibliotheksobjekt
* eine Liste oder ein Array gültiger Argumente für `detach`

Um zum Beispiel die Bibliothekselemente `Dedicace` und `KineticEnergy` zu
entladen, verwendet man:

```rpl
Libs Detach
{ Dedicace SiDensity "KineticEnergy" } Attach
{ Dedicace "KineticEnergy" } Detach
Libs
@ Expecting { SiDensity }
```

## Libs

Liefert eine Liste der aktuell eingebundenen Bibliotheken.

Eine typische Sequenz, um die Bibliothekselemente nach Änderung der Quelldateien
auf der Festplatte neu zu laden, ist:

```rpl
Libs Duplicate Detach Attach
```


## SecretsLibrary

Der Bereich „Secrets“ der Bibliothek, ein kleines Beispiel für
Bibliothekseinträge, die einfache Werte statt Programme sind.

### Dedicace

Eine Widmung auf Französisch an alle, die sich an Maubert Électronique erinnern.

### LibraryHelp

Ein Hinweis darauf, dass die Bibliothek durch die Datei `config/library.csv`
definiert wird, die man bearbeiten kann, um eigene Einträge hinzuzufügen.

## PhysicsLibrary

Programme und Formeln aus der Physik.

### KineticEnergy

Stellt die relativistische und die klassische kinetische Energie nebeneinander
dar, um sie zu vergleichen, wenn sich die Geschwindigkeit der
Lichtgeschwindigkeit nähert.

### SiDensity

Die intrinsische Ladungsträgerdichte von Silizium bei der Temperatur `T`:
`8.35123E20 cm⁻³·exp(-7555.17 K/T)`.

`T` ▶ Dichte

### Fanning

Der Fanning-Reibungsbeiwert eines Rohrs aus seiner relativen Rauheit und der
Reynolds-Zahl: `16/Reynolds` bei laminarer Strömung (Reynolds-Zahl bis 2100),
darüber eine explizite Näherung der Colebrook-Gleichung.

`Roughness` `Reynolds` ▶ Reibungsbeiwert

## MathematicsLibrary

Mathematische Programme, von denen einige auch als Benchmarks dienen.

### CollatzBenchmark

Misst die Laufzeit von `CollatzConjecture` ab 989345275647. Dank Endrekursion
kann der Rechner es ausführen, ohne für jeden Schritt Speicher zu verbrauchen.

### CollatzConjecture

Verfolgt die Collatz-Folge von der Zahl auf dem Stack bis hinunter zu 1 und
zeigt jeden Wert an. Zahlen mit einer langen Folge sind u. a. 1161, 2223 und
6171. Das Programm prüft Endrekursion innerhalb eines Tests.

### CountPrimes

Zählt die Primzahlen unterhalb eines gegebenen Wertes bzw. unterhalb von 1000,
wenn der Stack leer ist.

### TriangleEquations

Löst ein Dreieck mit dem Mehrgleichungslöser, ausgehend von einem
Gleichungssystem wie dem Satz des Pythagoras und dem Sinussatz.

### RombergPlot

Zeichnet die Funktion `x³·(sin(5x)+1)/(eˣ-1)`.

## GraphicsLibrary

Beispiele für Grafikprogramme.

### CurvePlottingExamples

Ein Rundgang durch das Zeichnen von Kurven: Funktionen, Polarkurven und weitere
Plot-Arten mit verschiedenen Linienstärken.

### WalkMan

Eine kleine Figur, die über den Bildschirm läuft, nach Seite 2-39 der HP 50G
Advanced Reference. Prüft die Kompatibilität mit dem HP-`GROB`-Format.

### DrawingLines

Zeichnet ein bewegtes Linienmuster.

### DrawingText

Zeigt Textzeilen in verschiedenen Graustufen an.

### DrawingShapes

Zeichnet ein bewegtes Muster aus Formen, gefüllt mit wechselnden Mustern.

### DrawingPatterns

Zeichnet abgerundete Rechtecke in 256 Graustufen.

### RandomPlot

Zeichnet in jeder Bildschirmspalte einen zufälligen Punkt.

### RandomXYPlot

Zeichnet 25 000 zufällige Punkte auf den Bildschirm.

## SoundLibrary

Beispiele für Klangprogramme.

### Beeps

Spielt eine aufsteigende Folge von 51 Tönen, jeweils einen Halbton höher als der
vorherige.

## PerformanceLibrary

Benchmarks, die meisten mit `TEval` gemessen.

### NQueens

Löst das Acht-Damen-Problem, einen klassischen Taschenrechner-Benchmark, mit
einem User-RPL-Programm aus dem HP Museum.

### SumTestWithFunction

Summiert `∛(exp(sin(atan(x))))` für `x` von 1 bis 1000 mit der Funktion `Σ` und
misst die Laufzeit. Siehe auch `SumTestWithLoop`.

### SumTestWithLoop

Dieselbe Summe wie `SumTestWithFunction`, berechnet mit einer `FOR`-Schleife,
mit Zeitmessung.

### Recursion

Ruft sich endlos selbst auf und zeigt die erreichte Tiefe und den freien
Speicher an, der nicht abnimmt: Endrekursion verbraucht keinen Speicher. Mit
`EXIT` beenden.

### UnitsBenchmark

Misst die Laufzeit von 26 Umrechnungen von Geschwindigkeiten von `m/s` in `km/yr`.

### InteractiveMenu

Ein Beispiel für ein interaktives Programm im Bereich „Examples“: Es hält im
Lösermenü für `C=√(A²+B²)` an; sobald `A`, `B` und `C` gelöst sind, setzt `=`
es fort, und es zeigt die Ergebnisse an.

## ConfigsLibrary

Die Konfigurationsdateien des Rechners, die seine Kataloge definieren. Jeder
Eintrag zeigt den Inhalt einer Datei:

* `Cst`: `config/constants.csv`, die Konstanten;
* `Eqns`: `config/equations.csv`, die Gleichungen;
* `Lib`: `config/library.csv`, die Bibliothek;
* `Units`: `config/units.csv`, die Einheiten.

Diese Dateien können bearbeitet werden, um eigene Einträge hinzuzufügen.

### Eqns

Der Inhalt von `config/equations.csv`, das die zur Gleichungsbibliothek
hinzugefügten Gleichungen definiert. Siehe [ConfigsLibrary](#configslibrary).

### Lib

Der Inhalt von `config/library.csv`, das die Funktionsbibliothek definiert.
Siehe [ConfigsLibrary](#configslibrary).
