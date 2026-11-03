# Statistics

## RDZ

Initialisiert den Zufallszahlengenerator mit einem Startwert (Seed). Ist der
angegebene Startwert null, wird ein echter Zufallswert auf Basis der internen
Systemuhr verwendet, der sich jede Millisekunde ändert.

Für jeden festen Wert ungleich null ist die von [RAND](#rand) bzw.
[Random](#random) erzeugte Zahlenfolge immer identisch.


## RAND

Erzeugt eine reelle Zufallszahl zwischen 0 und 1, wobei 1 ausgeschlossen ist.

DB48X verwendet einen additiven Kongruenz-Zufallszahlengenerator (ACORN), der
durch die beiden Einstellungen [RandomGeneratorOrder](#randomgeneratororder) und
[RandomGeneratorBits](#randomgeneratorbits) konfiguriert wird und einen mit
`RDZ` gesetzten Startwert verwendet.


## Random

Erzeugt eine Pseudozufallszahl zwischen zwei Grenzen.

Sind beide Grenzen Ganzzahlen, ist das Ergebnis eine Ganzzahl, und die obere
Grenze ist eingeschlossen. Zum Beispiel kann `2 4 Random` die Werte `2`, `3` oder
`4` erzeugen.

Andernfalls ist die obere Grenze ausgeschlossen. Zum Beispiel kann `2. 4. Random`
jede Zahl zwischen `2.0` und `4.0` erzeugen, die obere Grenze `4.0` jedoch nicht.

DB48X verwendet einen additiven Kongruenz-Zufallszahlengenerator (ACORN), der
durch die beiden Einstellungen [RandomGeneratorOrder](#randomgeneratororder) und
[RandomGeneratorBits](#randomgeneratorbits) konfiguriert wird und einen mit
`RDZ` gesetzten Startwert verwendet.

## ΣData

Die Variable `ΣData` enthält die Statistikdaten in Form einer Matrix.

*Hinweis*: Der Name `ΣData` gilt intern als Befehl und unterliegt daher
`CommandDisplayMode` und nicht `NamesDisplayMode`.

## ΣParameters

Die Variable `ΣParameters` enthält die Statistikparameter als Liste mit fünf
Elementen:

`{ xcol ycol intercept slope fit }`

Der Wert `xcol` ist eine Ganzzahl ab 1, die die unabhängige Spalte angibt.
Der Wert `ycol` gibt entsprechend die abhängige Spalte an.

`intercept` (Achsenabschnitt) und `slope` (Steigung) sind die Parameter der
linearen Regression. Der Wert `fit` gibt das verwendete Regressionsmodell an:
(`LinFit`, `ExpFit`, `PwrFit`, `LogFit`);

*Hinweis*: Der Name `ΣParameters` gilt intern als Befehl und unterliegt daher
`CommandDisplayMode` und nicht `NamesDisplayMode`.

## Σ+

Fügt Daten zum Statistikdaten-Array `ΣData` hinzu.

* Sind die Daten eine reelle oder komplexe Zahl, sind die Statistikdaten einspaltig.

* Sind die Daten ein Vektor, haben die Statistikdaten so viele Spalten, wie der
  Vektor Elemente hat.

## Σ-

Entfernt die zuletzt eingegebenen Daten aus dem Statistik-Array und legt sie auf den Stack.

## RecallΣ (RCLΣ)

Ruft die Statistikdaten ab und legt sie auf den Stack

## StoreΣ (STOΣ)

Speichert ein Array vom Stack als Statistikdaten in der Variablen `ΣData`.

## ClearΣ (CLΣ)

Löscht die Statistikdaten.

## Average

Berechnet den Durchschnitt (Mittelwert) der Werte in den Statistikdaten.
Bei einer einzigen Datenspalte ist das Ergebnis eine reelle Zahl,
andernfalls ein Vektor mit einem Wert je Datenspalte.

## Median

Berechnet den Median der Werte im Statistikdaten-Array `ΣData`.

## MinΣ

Ermittelt den kleinsten Wert im Statistikdaten-Array `ΣData`.

## MaxΣ

Ermittelt den größten Wert im Statistikdaten-Array `ΣData`.

## ΣSize

Liefert die Anzahl der Datenzeilen im Statistikdaten-Array `ΣData`.

## ΣX

Liefert die Summe der Werte in der Spalte `XCol` des Statistikdaten-Arrays
`ΣData`. Ist die Einstellung `CurrentFitSums` aktiv, werden die Werte gemäß dem
in `ΣParameters` definierten aktuellen Regressionsmodell angepasst.

## ΣY

Liefert die Summe der Werte in der Spalte `YCol` des Statistikdaten-Arrays
`ΣData`. Ist die Einstellung `CurrentFitSums` aktiv, werden die Werte gemäß dem
in `ΣParameters` definierten aktuellen Regressionsmodell angepasst.

## ΣXY

Liefert die Summe der Produkte der Werte in den Spalten `XCol` und `YCol` des
Statistikdaten-Arrays `ΣData`. Ist die Einstellung `CurrentFitSums` aktiv, werden
die Werte gemäß dem in `ΣParameters` definierten aktuellen Regressionsmodell
angepasst.

## ΣX²

Liefert die Summe der Quadrate der Werte in der Spalte `XCol` des
Statistikdaten-Arrays `ΣData`. Ist die Einstellung `CurrentFitSums` aktiv, werden
die Werte gemäß dem in `ΣParameters` definierten aktuellen Regressionsmodell
angepasst.

## ΣY²

Liefert die Summe der Quadrate der Werte in der Spalte `YCol` des
Statistikdaten-Arrays `ΣData`. Ist die Einstellung `CurrentFitSums` aktiv, werden
die Werte gemäß dem in `ΣParameters` definierten aktuellen Regressionsmodell
angepasst.

## ΣTotal

Liefert die Summe aller Spalten im Statistikdaten-Array `ΣData`.

## Variance

Berechnet die Stichprobenvarianz der Koordinatenwerte in jeder Spalte der
aktuellen Statistikmatrix (`ΣData`).

## Correlation

Liefert den Korrelationskoeffizienten der unabhängigen und der abhängigen
Datenspalte in der aktuellen Statistikmatrix (reservierte Variable `ΣData`).

Die Spalten werden durch die ersten beiden Elemente der reservierten Variablen
`ΣParameters` festgelegt, die mit `XCol` bzw. `YCol` gesetzt werden. Existiert
`ΣParameters` nicht, legt `Correlation` sie an und setzt die Elemente auf ihre
Standardwerte (1 und 2).

## Covariance

Liefert die Stichprobenkovarianz der unabhängigen und der abhängigen Datenspalte
in der aktuellen Statistikmatrix (reservierte Variable `ΣData`).

Die Spalten werden durch die ersten beiden Elemente der reservierten Variablen
`ΣParameters` festgelegt, die mit `XCol` bzw. `YCol` gesetzt werden. Existiert
`ΣParameters` nicht, legt `Correlation` sie an und setzt die Elemente auf ihre
Standardwerte (1 und 2).

## StandardDeviation

Berechnet die Stichprobenstandardabweichung jeder Spalte von Koordinatenwerten in der aktuellen Statistikmatrix (reservierte Variable `ΣData`).

`StandardDeviation` liefert einen Vektor von Zahlen bzw. eine einzelne Zahl, wenn es nur eine Datenspalte gibt.

Die Standardabweichung ist die Quadratwurzel der Varianz (`Variance`).

## LinearRegression

Berechnet mit dem aktuell gewählten statistischen Modell die Koeffizienten der
linearen Regression (Achsenabschnitt und Steigung) für die gewählten abhängigen
und unabhängigen Variablen in der aktuellen Statistikmatrix (reservierte
Variable `ΣData`).

Die Spalten der unabhängigen und abhängigen Daten werden durch die ersten beiden
Elemente der reservierten Variablen `ΣParameters` festgelegt, die mit `XCol` bzw.
`YCol` gesetzt werden. Standardmäßig sind die unabhängige und die abhängige
Spalte 1 und 2.

Das gewählte statistische Modell ist das fünfte Element von `ΣParameters`.
LR speichert Achsenabschnitt und Steigung (ohne Tag) als drittes bzw. viertes
Element in `ΣParameters`.

Die Koeffizienten des exponentiellen (`ExpFit`), logarithmischen (`LogFit`) und
Potenzmodells (`PwrFit`) werden mithilfe von Transformationen berechnet, mit
denen sich die Daten durch eine gewöhnliche lineare Regression anpassen lassen.

Die Gleichungen dieser Transformationen lauten:

* `LinFit`: `y = slope * x + intercept`
* `LogFit`: `y = slope * ln(x) + intercept`
* `ExpFit`: `y = intercept * exp(slope * x)`
* `PwrFit`: `y = intercept * x ^ slope`

Dabei ist b der Achsenabschnitt und m die Steigung. Das logarithmische Modell
erfordert positive x-Werte (XCOL), das exponentielle Modell positive y-Werte
(YCOL) und das Potenzmodell positive x- und y-Werte.

## Intercept

Liefert den zuletzt von `LinearRegression` berechneten Achsenabschnitt

Dies ist eine DB48X-Erweiterung, die es auf HP-Rechnern nicht gibt

## Slope

Liefert die zuletzt von `LinearRegression` berechnete Steigung

Dies ist eine DB48X-Erweiterung, die es auf HP-Rechnern nicht gibt

## BestFit

Wählt anhand der aktuellen Daten das beste lineare Regressionsmodell, d. h. das
Modell mit dem höchsten Korrelationswert.

## LinearFit

Wählt die lineare Anpassung, d. h. versucht die Daten mit einer linearen Gleichung `y = a*x+b` zu modellieren.

## ExponentialFit

Wählt die exponentielle Anpassung, d. h. versucht die Daten mit einer Gleichung `y = b*exp(a*x)` zu modellieren.

## LogarithmicFit

Wählt die logarithmische Anpassung, d. h. versucht die Daten mit einer Gleichung `y = a*ln(x)+b` zu modellieren.

## PowerFit

Wählt die Potenzanpassung, d. h. versucht die Daten mit einer Gleichung `y = x^a * b` zu modellieren.


## FrequencyBins

In Häufigkeitsklassen einteilen.

Teilt die Elemente der unabhängigen Spalte (`XCol`) der aktuellen
Statistikmatrix (reservierte Variable `ΣData`) in `nbins + 2` Klassen ein, wobei
der linke Rand von Klasse 1 beim Wert `xmin` liegt und jede Klasse die Breite
`xwidth` hat.

`FrequencyBins` liefert eine Matrix mit der Häufigkeit in jeder Klasse sowie ein
Array mit 2 Elementen, das die Häufigkeit der Werte unterhalb bzw. oberhalb des
festgelegten x-Wertebereichs enthält.

*Hinweis*: Das Array kann in der reservierten Variablen `ΣData` gespeichert und
zum Zeichnen eines Balkenhistogramms der Klassendaten verwendet werden, z. B. mit
`BarPlot`, wie im *HP50G Advanced Reference Manual* vorgeschlagen. Diese
Klasseneinteilung übernimmt jedoch der Befehl `HistogramPlot` direkt.

`xmin` `xwidth` `nbins` ▶ `[[ n1 .. n2 ]]` `[ nlow nhigh ]`

Im folgenden Beispiel werden die Daten in 5 Klassen der Breite 2 eingeteilt,
beginnend beim x-Wert 1 und endend beim x-Wert 11. Das erste Element der
Ergebnismatrix zeigt, dass 5 x-Werte (nämlich 2, 1, 1, 1 und 2) in Klasse 1
fallen, die vom x-Wert `1` (einschließlich) bis zum Wert `3` (ausschließlich)
reicht. Der Ausreißervektor zeigt, dass ein x-Wert kleiner als das Minimum 1 und
einer größer als der Maximalwert 13 war.

```rpl
[ 7 2 3 1 4 6 9 0 1 1 3 5 13 2 6 9 5 8 5 ] StoΣ
1 2 5 BINS
2 ToList
@ Expecting { [[ 5 ] [ 3 ] [ 5 ] [ 2 ] [ 2 ]] [ 1 1 ] }
```


## PopulationVariance

Berechnet die Varianz der Grundgesamtheit der Koordinatenwerte in jeder der m
Spalten der aktuellen Statistikmatrix (`ΣData`).

Die Varianz der Grundgesamtheit (gleich dem Quadrat der Standardabweichung der
Grundgesamtheit) wird als Vektor aus m reellen Zahlen geliefert bzw. als einzelne
reelle Zahl, wenn es nur eine Datenspalte gibt.

## PopulationStandardDeviation

Berechnet die Standardabweichung der Grundgesamtheit für jede der m Spalten von
Koordinatenwerten in der aktuellen Statistikmatrix (reservierte Variable `ΣData`).

Der Befehl liefert einen Vektor aus m reellen Zahlen bzw. eine einzelne reelle
Zahl, wenn es nur eine Datenspalte gibt.

## PopulationCovariance

Berechnet die Kovarianz der Grundgesamtheit der unabhängigen und der abhängigen
Datenspalte in der aktuellen Statistikmatrix (reservierte Variable `ΣData`).

Die Spalten werden durch die ersten beiden Elemente der reservierten Variablen
`ΣParameters` festgelegt, die mit `XCol` bzw. `YCol` gesetzt werden. Existiert
`ΣParameters` nicht, legt `PCOV` sie an und setzt die Elemente auf ihre
Standardwerte 1 und 2.

## IndependentColumn

Setzt die Spalte der unabhängigen Variablen in der reservierten Variablen `ΣParameters`.

`XCol` ▶ (Aktualisiert `ΣParameters`)

## DependentColumn

Setzt die Spalte der abhängigen Variablen in der reservierten Variablen `ΣParameters`.

`YCol` ▶ (Aktualisiert `ΣParameters`)

## DataColumns

Setzt sowohl die unabhängige als auch die abhängige Datenspalte in der
reservierten Variablen `ΣParameters`.

`XCol` `YCol` ▶ (Aktualisiert `ΣParameters`)

## GammaP

Regularisierte untere unvollständige Gammafunktion `P(a,x)`: die
Wahrscheinlichkeit, dass eine gammaverteilte Zufallsvariable mit Formparameter
`a` und Skalenparameter 1 den Wert `x` nicht überschreitet. Der Formparameter muss
positiv und `x` darf nicht negativ sein.

`a` `x` ▶ `P(a,x)`

Ausgewertet wird unterhalb von `a+1` über eine Reihe, oberhalb über einen
Kettenbruch, jeweils in der aktuell eingestellten Genauigkeit. Sie ist die
Grundfunktion hinter der Chi-Quadrat- und der Gammaverteilung sowie hinter `UTPC`.

```rpl
2 1.5 GammaP
@ Expecting 0.44217 45996 29
```

## BetaI

Regularisierte unvollständige Betafunktion `I(x;a,b)`. Beide Formparameter müssen
positiv sein, und `x` muss zwischen null und eins liegen.

`a` `b` `x` ▶ `I(x;a,b)`

Ausgewertet wird über einen Kettenbruch, wobei die Symmetrie
`I(x;a,b) = 1-I(1-x;b,a)` genutzt wird, wo diese schneller konvergiert. Sie ist die
Grundfunktion hinter der Beta-, Student- und Fisher-Verteilung sowie hinter
`UTPT` und `UTPF`.

```rpl
2 3 0.4 BetaI
@ Expecting 0.5248
```

## UTPC

Oberer Verteilungsrand (rechtsseitige Wahrscheinlichkeit) der
Chi-Quadrat-Verteilung mit `n` Freiheitsgraden: die Wahrscheinlichkeit, dass die
Zufallsvariable `x` überschreitet.

`n` `x` ▶ `P(X>x)`

```rpl
4 3 UTPC
@ Expecting 0.55782 54003 71
```

Am 95. Perzentil würde 0,05 geliefert, also der kritische Wert des Tests bei
fünf Prozent.

## UTPN

Oberer Verteilungsrand der Normalverteilung mit Mittelwert `m` und **Varianz**
`v` – wie beim HP50G die Varianz, nicht die Standardabweichung.

`m` `v` `x` ▶ `P(X>x)`

```rpl
0 1 1 UTPN
@ Expecting 0.15865 52539 31
```

Eine Standardabweichung über dem Mittelwert liegt noch etwa ein Sechstel der
Verteilung darüber.

## UTPT

Oberer Verteilungsrand der Student-Verteilung (t-Verteilung) mit `n`
Freiheitsgraden. Negative Werte von `t` werden über die Symmetrie behandelt.

`n` `t` ▶ `P(T>t)`

```rpl
4 1 UTPT
@ Expecting 0.18695 04831 5
```

Bei t = 2,7764451052 würde 0,025 geliefert, der kritische Wert des zweiseitigen
Tests bei fünf Prozent.

## UTPF

Oberer Verteilungsrand der Fisher-Verteilung (F-Verteilung) mit `n`
Freiheitsgraden im Zähler und `d` im Nenner.

`n` `d` `x` ▶ `P(F>x)`

```rpl
4 6 1 UTPF
@ Expecting 0.4752
```

Bei x = 4,5336769502 8 würde 0,05 geliefert.
