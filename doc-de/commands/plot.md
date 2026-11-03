# Skalierbare Plots und Grafiken

Grafiken werden auf dem Bildschirm anhand eines Koordinatensystems dargestellt,
das in den `PlotParameters`-Variablen definiert ist.

DB48X unterstützt mehrere Plot-Modi:
* **Function** – Standardplots der Form y=f(x)
* **Polar** – Plots in Polarkoordinaten
* **Parametric** – Plots von Parameterkurven
* **Scatter** – Streudiagramme aus Daten
* **Bar** – Balkendiagramme aus Daten
* **Histogram** – Histogramme für Häufigkeitsverteilungen


## PlotMin

Setzt den Minimalwert für den aktuellen Plot-Bereich.

Der Wert `PMin` ist typischerweise eine komplexe Zahl mit den Koordinaten des
Punkts, der als linke untere Bildschirmecke erscheint.

Der folgende Code zeichnet einen Kreis mit Mittelpunkt `(0;0)` und Radius `1`,
zuerst mit den Standardkoordinaten, wobei er zentriert erscheint, dann nach
Setzen von `PMin`, sodass die linke untere Bildschirmecke den Koordinaten
`(-1;-1)` entspricht, wodurch der Kreis näher an die linke untere Ecke rückt:

```rpl
(0;0) 1 CIRCLE
(-1;-1) PMIN
(0;0) 1 CIRCLE
@ Image plotmin-circle
```

## PlotMax

Setzt den Maximalwert für den aktuellen Plot-Bereich.

Der Wert `PMax` ist typischerweise eine komplexe Zahl mit den Koordinaten des
Punkts, der als rechte obere Bildschirmecke erscheint.

Der folgende Code zeichnet einen Kreis mit Mittelpunkt `(0;0)` und Radius `1`,
zuerst mit den Standardkoordinaten, wobei er zentriert erscheint, dann nach
Setzen von `PMax`, sodass die rechte obere Bildschirmecke den Koordinaten
`(3;2)` entspricht, wodurch der Kreis näher an die rechte obere Ecke rückt:

```rpl
(0;0) 1 CIRCLE
(3;2) PMAX
(0;0) 1 CIRCLE
@ Image plotmax-circle
```


## XRange

Setzt den Bereich der X-Achse für den aktuellen Plot.

Der folgende Code zeichnet einen Kreis mit Mittelpunkt `(0;0)` und Radius `1`,
zuerst mit den Standardkoordinaten, wobei er zentriert erscheint, dann nach
Setzen von `XRange`, sodass der horizontale Bereich zwischen `-1.5` und `1.5`
liegt, wodurch der Kreis horizontal gestreckt wird:

```rpl
(0;0) 1 CIRCLE
-1.5 1.5 XRNG
(0;0) 1 CIRCLE
@ Image xrange-circle
```

## YRange

Setzt den Bereich der Y-Achse für den aktuellen Plot.

Der folgende Code zeichnet einen Kreis mit Mittelpunkt `(0;0)` und Radius `1`,
zuerst mit den Standardkoordinaten, wobei er zentriert erscheint, dann nach
Setzen von `YRange`, sodass der vertikale Bereich zwischen `-1.5` und `1.5`
liegt, wodurch der Kreis vertikal gestreckt wird:

```rpl
(0;0) 1 CIRCLE
-1.5 1.5 YRNG
(0;0) 1 CIRCLE
@ Image yrange-circle
```

## Indep

Setzt die unabhängige Variable in `PlotParameters`.

Name und Plot-Bereich der unabhängigen Variablen werden als drittes Element in
`PlotParameters` gespeichert. Der Standardname ist `x` mit dem Bereich `-10` bis
`10`.

Das Argument kann sein:

* ein Variablenname, z. B. `'T'`, der den Namen der unabhängigen Variablen ersetzt
* eine Liste mit einem Namen, z. B. `{ 'T' }`, die den Namen ersetzt, den
  bestehenden Bereich aber beibehält
* eine Liste mit einem Namen und zwei reellen Zahlen, z. B. `{ 'T' 0 6.28 }`,
  die sowohl Namen als auch Bereich ersetzt
* eine Liste mit zwei reellen Zahlen, z. B. `{ 0 6.28 }`, oder zwei reelle
  Zahlen auf dem Stack, die den Bereich ersetzen, den bestehenden Namen aber
  beibehalten

```rpl
'PPAR' PGALL
'T' INDEP
'PPAR' RCL 3 GET
@ Expecting { T -10 10 }
```

## Depnd

Setzt die abhängige Variable in `PlotParameters`.

Der Name der abhängigen Variablen wird als letztes Element in `PlotParameters`
gespeichert. Der Standardname ist `y`.

Die Argumentformate sind dieselben wie bei `Indep`. Wird ein Bereich angegeben,
aktualisiert er den vertikalen Plot-Bereich (`YRange`), der z. B. von
`TruthPlot` verwendet wird.

```rpl
'PPAR' PGALL
'U' DEPND
'V' INDEP
'sin(25*V)+cos(32*U)*exp(ⅈV)' TruthPlot
@ Image depend
```

## PlotParameters

Die reservierte Variable `PlotParameters` definiert die Plot-Parameter als Liste
mit folgenden Elementen:

* Koordinaten *links unten* als komplexe Zahl (Standard `-10-6i`)
* Koordinaten *rechts oben* als komplexe Zahl (Standard `10+6i`)
* Name der *unabhängigen Variablen* (Standard `x`)
* *Auflösung*, die den Abstand zwischen den Werten der unabhängigen Variablen
  angibt (Standard `0`). Eine Binärzahl gibt eine Auflösung in Pixeln an.
* *Achsen*: entweder eine komplexe Zahl mit dem Ursprung der Achsen (Standard
  `0+0i`) oder eine Liste mit dem Ursprung, der Angabe der Teilstriche und den
  Namen der Achsen.
* *Typ* des Plots (Standard `function`)
* Name der *abhängigen Variablen* (Standard `y`)

Um `PlotParameters` auf die Standardwerte zurückzusetzen, muss jeder
`PlotParameters`-Wert aus dem aktuellen Verzeichnis und allen übergeordneten
Verzeichnissen gelöscht werden:

```rpl
'PPAR' PGALL
```

## FunctionPlot

Zeichnet eine Funktion der Form y=f(x). Die Funktion wird vom Stack genommen.

```rpl
'tan(13*x) * sin(500*x)' FunctionPlot
@ Image fnplot-example
```


## PolarPlot

Zeichnet eine Funktion in Polarkoordinaten mit r=f(θ).

```rpl
'6*sin(15*x)*sin(113*x)' PolarPlot
@ Image polarplot-example
```


## ParametricPlot

Zeichnet eine Parameterkurve, bei der x und y beide Funktionen eines Parameters
sind.

Die Eingabefunktion liefert eine komplexe Zahl, deren Realteil als Position
entlang der x-Achse und deren Imaginärteil als Position entlang der y-Achse
interpretiert wird.


```rpl
'exp((0.25+4.5ⅈ)*x)' ParametricPlot
@ Image parametricplot-example
```

## TruthPlot

Zeichnet eine Kurve, bei der ein Ausdruck in `x` und `y` geprüft wird.

Die Eingabefunktion kann liefern:

* den Wahrheitswert `True` oder `False` für Vorder- bzw. Hintergrundfarbe
* reelle Werte zwischen `0.0` und `1.0` für Graustufen
* komplexe Werte, die gesättigte HSV-Farben (Farbkreis) darstellen
* Vektoren mit 3 Elementen, die HSV-Farben (Farbkreis) darstellen
* Listen mit 3 Elementen, die RGB-Farben darstellen
* Namen oder Symbole, die gängige Farbnamen darstellen

Gezeichnet wird inkrementell, indem der horizontale und vertikale
Koordinatenraum immer weiter unterteilt wird. Steht `Res` auf dem Standardwert
`0`, wird die maximale Anzahl von Feldern (Bins) entlang der X- und Y-Achse durch
`XYPlotBins` festgelegt. Andernfalls legt `Res` die Mindestgröße der Felder fest.


### TruthPlot mit einem Wahrheitswert

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit einem Wahrheitswert:

```rpl
'x²-2·y²>1.9+38·sin(21·x·y)' TruthPlot
@ Image truthplot
```

### TruthPlot mit einem reellen Wert

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit einem reellen Wert:

```rpl
'sin(21·x·y)' TruthPlot
@ Image truthplot-real
```

### TruthPlot mit einem komplexen Wert

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit einem komplexen Wert:

```rpl
« x y RealToComplex 0.15 * »  TruthPlot
@ Image truthplot-complex
```

Ist `AutoSimplify` aktiviert, zeigt dieser Graph eine weiße horizontale Linie
entlang der reellen Achse. Das liegt daran, dass die Multiplikation mit `0.15`
das Ergebnis automatisch zu einer reellen Zahl vereinfacht, wenn der
Imaginärteil null ist.

### TruthPlot mit einem Vektor

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit einem Vektor aus
Komponenten, um beliebige Farbton-Sättigung-Hellwert-Werte (HSV) zwischen 0 und 1
zu erzeugen.

```rpl
«
    x y atan2 0 + 90 / 1 REM
    x y HYPOT
    DUP 300 * SIN
    SWAP 10 /
    →3D
»  TruthPlot
@ Image truthplot-vector
```

### TruthPlot mit einer Liste

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit einer Liste von
Farbkomponenten, die Rot-, Grün- und Blauwerte zwischen 0 und 1 angeben.

```rpl
«
    {} x 36 * COS + y 45 * COS + x y HYPOT 100 * COS +
»  TruthPlot
@ Image truthplot-list
```

### TruthPlot mit einem Namen

Das folgende Beispiel zeigt die Verwendung von `TruthPlot` mit Farbnamen.

```rpl
«
    case
        x -3.4 < THEN "Red"     END
        x  3.4 < THEN "White"   END
                      "NavyBlue"
    end
»  TruthPlot
@ Image truthplot-list
```


## ScatterPlot

Erstellt ein Streudiagramm aus den ersten beiden Spalten einer Matrix; die erste
Spalte steht für die horizontale, die zweite für die vertikale Achse.

```rpl
[ [ -5 -5 ]
  [ -3  0 ]
  [ -5  5 ]
  [  0  3 ]
  [  5  5 ]
  [  3  0 ]
  [  5 -5 ]
  [  0 -3 ]
  [ -5 -5 ] ]
ScatterPlot
@ Image scatterplot-example
```

## BarPlot

Erstellt ein Balkendiagramm aus einem Vektor von Werten.

Die Größe des Vektors bestimmt die Anzahl der angezeigten Balken.
Anders als bei anderen Plot-Befehlen wird die Einstellung `xrange` bei der
horizontalen Positionierung der Balken nicht berücksichtigt. Die Einstellung
`yrange` bestimmt jedoch die vertikale Lage der Balken.

```rpl
[1 2 3 4 3 2 1 -1 -3 -5 3 5 1 2 3 ]
BarPlot
@ Image barplot-example
```

Steht `Res` auf dem Standardwert `0`, wird die Anzahl der Felder entlang der X-
und Y-Achse durch `StatsPlotBins` festgelegt.


## HistogramPlot

Erstellt ein Histogramm aus einem Datenvektor auf dem Stack.

Die Variable `PPar` legt den horizontalen Bereich (wie mit `xrange` definiert)
und den vertikalen Bereich (wie mit `yrange` definiert) fest. Der
Auflösungsparameter in `PPar` bestimmt die Größe der Klassen (Bins). Beim
Standardwert `0` wird der Bereich in 25 Klassen unterteilt.

```rpl
1 RDZ
ClΣ
1 1000 for i
  RAND 21 * 10 - Σ+
next
RclΣ
-1 100 YRANGE
HistogramPlot
@ Image histogramplot-example
```

Steht `Res` auf dem Standardwert `0`, wird die Anzahl der Klassen entlang der X-
und Y-Achse durch `StatsPlotBins` festgelegt.
