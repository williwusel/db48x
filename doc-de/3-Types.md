# Datentypen

DB48X unterstützt [wie HP RPL](#reichhaltige-datentypen) eine große Vielfalt an Datentypen.


## Integers

Die DB48X-Version von RPL unterscheidet zwischen ganzzahligen Werten wie `123`
und [Dezimalwerten](#decimal-numbers) wie `123.` Ganzzahlige Werte werden intern
in einem kompakten und effizienten Format dargestellt, das Speicher spart und
Berechnungen beschleunigt. Alle Werte zwischen -127 und 127 lassen sich in zwei
Byte speichern, alle Werte zwischen -16383 und 16383 in drei Byte.

Ganzzahlen können [so groß sein, wie es der Speicher erlaubt](#big-integers). Sie
stellen Werte aus den mathematischen Mengen ℕ (natürliche Zahlen, d. h. positive
Ganzzahlen) und ℤ (positive und negative Ganzzahlen) dar.


## Big integers

Die DB48X-Version von RPL kann mit beliebig großen Ganzzahlen rechnen, nur
begrenzt durch den verfügbaren Speicher. Das ermöglicht z. B. die exakte
Berechnung von `100!` und erlaubt die Bearbeitung von Problemen, die exakte
Ganzzahlberechnungen erfordern, etwa die Untersuchung der Syracuse-Vermutung
(Collatz-Problem).

## Fractions

Brüche stellen das Verhältnis zweier Ganzzahlen dar, etwa `2/3`. Sie stellen
Werte aus der mathematischen Menge ℚ dar. In DB48X sind Brüche vollwertige
Objekte, die in vielen üblichen Fällen exakte und relativ günstige Operationen
erlauben.


## Decimal numbers

Dezimalzahlen dienen zur Darstellung von Werten mit Nachkommaanteil.
DB48X unterstützt drei interne Darstellungen für Dezimalzahlen:

* Hardwarebeschleunigtes 32-Bit-IEEE-754 in binärer Darstellung. Das entspricht
  dem Typ `float` in einer Programmiersprache wie C.

* Hardwarebeschleunigtes 64-Bit-IEEE-754 in binärer Darstellung. Das entspricht
  dem Typ `double` in einer Programmiersprache wie C.

* Softwareseitige Dezimaldarstellung mit variabler Genauigkeit, die deutlich
  langsamer ist. Standardmäßig sind 24 Stellen Genauigkeit eingestellt.

Dezimalzahlen verschiedener Größen und Formate lassen sich transparent mischen.
Es ist zulässig und sicher, die Einstellung `Precision` im Lauf einer Berechnung
anzupassen, um die Kosten erhöhter Genauigkeit nur dort zu tragen, wo es darauf
ankommt.

Zum Beispiel lässt sich der folgende Ausdruck mit verschiedenen Genauigkeiten
berechnen:

```rpl
'(SQRT(2)-1)^10-(3363-2378*SQRT(2))' DUP
512 Precision EVAL 'Precision' PURGE
@ Expecting 5.99488 3⁳⁻⁵⁰⁹
```

In einem Rechner gehören Dezimalzahlen immer zur mathematischen Menge ℚ, genauer
zu einer Teilmenge, die manchmal als 𝔻 geschrieben wird. Häufig werden sie jedoch
fälschlich als Näherung der Menge der *reellen* Zahlen ℝ betrachtet.


### Dezimalzahlen mit variabler Genauigkeit

DB48X bietet wie [newRPL](#projekt-newrpl) eine dezimale
Gleitkommaimplementierung mit variabler Genauigkeit.

Der Befehl [Precision](#precision) wählt die Rechengenauigkeit als Anzahl von
Stellen.

Intern wird nicht zur Basis 10, sondern zur Basis 1000 gerechnet, was eine
kompaktere Dezimaldarstellung erlaubt. Jede „Kigit“ (Ziffer zur Basis 1000)
belegt 10 Bit im Speicher. Daraus folgt:

* Unter Leistungsgesichtspunkten werden die Rechenkosten durch `Precision`
  geteilt durch 3, aufgerundet auf die nächste Ganzzahl, bestimmt – jeweils
  entsprechend einer zusätzlichen Kigit zur Basis 1000.

* Unter Speichergesichtspunkten sind `Precision`-Werte, die Vielfache von 12
  sind, optimal, weil vier Kigits zur Basis 1000 genau 40 Bit belegen, die sich
  perfekt auf fünf 8-Bit-Bytes verteilen. `Precision`-Werte, die keine
  Vielfachen von 12 sind, enthalten einige ungenutzte Bits.

Der Befehl `typename` liefert `"decimal"` für dezimale Gleitkommawerte mit
variabler Genauigkeit.

Ist `HardwareFloatingPoint` deaktiviert, werden in der Befehlszeile oder in einem
Programm eingegebene Zahlenwerte intern immer mit genau den eingegebenen Stellen
gespeichert – nicht mehr und nicht weniger. Gibt man z. B. eine Dezimalzahl mit
höchstens 3 Stellen ein, belegt sie nur 5 Byte:

```rpl
1.23 BYTES
@ Expecting 5
```

Gibt man dagegen eine Konstante mit sehr vielen Stellen ein, bleiben unabhängig
von der Einstellung `Precision` intern alle Stellen erhalten:

```rpl
3.141592653589793238462643383279502884197169399375105820974944592307816406286208
BYTES
@ Expecting 37
```

Berechnungen erfolgen unabhängig von der Genauigkeit der Eingabewerte gemäß der
Einstellung `Precision`. So liefert die folgende Berechnung garantiert `0.`,
unabhängig von `Precision`, auch wenn eine der Eingaben von `+` intern mehr
Stellen gespeichert hat:

```rpl
3.141592653589793238462643383279502884197169399375105820974944592307816406286208
DUP 0 SWAP - +
@ Expecting 0.
```

Bei Bedarf lässt sich die größere Stellenzahl der vom Benutzer eingegebenen
Konstante ausnutzen, indem man `Precision` vor der stellenauslöschenden Operation
setzt, wie unten gezeigt:

```rpl
3.141592653589793238462643383279502884197169399375105820974944592307816406286208
DUP 0 SWAP -     @ Recompute value at 24 digits
60 Precision +   @ Computation at 60 digits
'Precision' PURGE
@ Expecting 3.38327 95028 8⁳⁻²⁴
```


### Binäre Gleitkommazahlen

Das 32-Bit-Format bietet eine 7-stellige Mantisse und einen maximalen Exponenten
von 96. Das 64-Bit-Format bietet eine 16-stellige Mantisse und einen maximalen
Exponenten von 384.

Die Vorteile der binären Gleitkommadarstellung sind:

* Sie bietet dank Hardwarebeschleunigung eine höhere Leistung.
* Sie ist kompatibel mit der IEEE-754-Darstellung, die die meisten Computer
  verwenden. Will man auf einem Desktop-Computer berechnete Ergebnisse
  reproduzieren, ist dies daher möglicherweise das beste Format.

Der Hauptnachteil dieser Darstellung ist, dass sich manche Dezimalwerte damit
nicht exakt darstellen lassen, so wie `1/3` dezimal nicht exakt darstellbar ist.
Zum Beispiel lässt sich `0.2` in binärer Gleitkommadarstellung nicht exakt
darstellen.

Ein binäres Format ist nicht zu empfehlen, wenn man exakte Ergebnisse mit
Dezimalwerten benötigt, etwa beim Addieren von Geldbeträgen. Aktiviert man z. B.
die 16-stellige binäre Hardware-Gleitkommadarstellung und addiert `0.20` und
`0.45`, ist das Ergebnis `0.65000 00000 00000 022`. Das ist kein Fehler, sondern
eine Grenze der Gleitkommadarstellung. Dieselbe Berechnung mit
`SoftwareFloatingPoint` liefert das erwartete exakte Ergebnis `0.65`.

Der Befehl `typename` liefert `"hwfloat"` für binäre 32-Bit-Gleitkommazahlen und
`"hwdouble"` für binäre 64-Bit-Gleitkommazahlen.

### HardwareFloatingPoint

Dieser Befehl aktiviert die beschleunigte binäre Gleitkommadarstellung nach
IEEE-754. Er ist das Gegenteil von `SoftwareFloatingPoint`.

Ist diese Einstellung aktiv, wird für `Precision`-Werte unter 7 ein
32-Bit-IEEE-754-Format und für `Precision`-Werte unter 16 ein
64-Bit-IEEE-754-Format verwendet. Für `Precision`-Werte ab 17 werden dezimale
Berechnungen mit variabler Genauigkeit verwendet.

Die Einstellung `HardwareFloatingPoint` ist standardmäßig deaktiviert, wegen des
dem Binärformat innewohnenden Genauigkeitsverlusts beim Umgang mit Dezimalzahlen.
Zum Beispiel lässt sich `0.2` in einem Binärformat nicht exakt darstellen.

### SoftwareFloatingPoint

Dieser Befehl deaktiviert die beschleunigte binäre Gleitkommadarstellung und
stellt sicher, dass auch für `Precision`-Werte unter 16 das dezimale
Gleitkommaformat mit variabler Genauigkeit verwendet wird. Diese Einstellung ist
das Gegenteil von `HardwareFloatingPoint`.


## Based numbers

Zahlen mit Basis dienen zum Rechnen in einer beliebigen Basis. Die in der
Informatik gebräuchlichsten Basen 2, 8, 10 und 16 haben eigene Kurzformen.
Das `BasesMenu` listet die Operationen mit Zahlen mit Basis auf.

Wie Ganzzahlen können auch Zahlen mit Basis [beliebig groß](#big-integers) sein.
Operationen mit Zahlen mit Basis lassen sich jedoch mit der Einstellung
`WordSize` auf eine bestimmte Anzahl von Bits abschneiden. So lassen sich
Berechnungen durchführen, die einen 16-Bit- oder 256-Bit-Prozessor simulieren.


## Boolesche Werte

DB48X hat zwei boolesche Werte, `True` und `False`. Diese Werte werden
typischerweise von Operationen wie Tests geliefert, die einen Wahrheitswert
zurückgeben.

Außerdem werden Zahlenwerte als `False` interpretiert, wenn der Wert 0 ist, und
sonst als `True`. Das gilt für bedingte Tests, bedingte Schleifen und andere
Operationen, die einen Wahrheitswert verarbeiten.

## Complex numbers

Komplexe Zahlen können in kartesischer Form (Normalform) oder in Polarform
dargestellt werden. Die kartesische Form erscheint auf der Anzeige etwa als
`2+3ⅈ`, wobei `2` der Realteil und `3` der Imaginärteil ist. Die Polarform
erscheint etwa als `1∡90°`, wobei `1` der Betrag und `90°` das Argument ist. Beide
Formen lassen sich in Operationen mischen. Der Rechner wählt in der Regel die für
eine Operation effizienteste Form.

Für komplexe Zahlen stehen Grundrechenarten, trigonometrische Funktionen,
Logarithmen, Exponential- und Hyperbelfunktionen sowie einige spezielle
Funktionen wie `conj` oder `arg` zur Verfügung. Diese Funktionen finden sich im
`ComplexMenu`.

## Ranges

Bereiche (auch *Intervalle* genannt) stellen einen Zahlenbereich dar, der als
`x…y` angezeigt wird und jeden Wert repräsentiert, von dem bekannt ist, dass er
zwischen `x` und `y` liegt. Es gibt drei Bereichsarten, die sich in der Anzeige unterscheiden:

* Explizite Bereiche zeigen die untere und obere Grenze, z. B. `2…4` für den
  Zahlenbereich zwischen `2` und `4`.
* Delta-Bereiche zeigen den Mittelpunkt und den Abstand zwischen diesem
  Mittelpunkt und der unteren bzw. oberen Grenze. Zum Beispiel steht `3±1`
  ebenfalls für Werte zwischen `2` und `4`.
* Prozent-Bereiche zeigen den Mittelpunkt und den Abstand zur unteren und oberen
  Grenze als Prozentsatz des Mittelwerts. Zum Beispiel steht `2±50%` für Werte
  zwischen `1` und `3`, da der Abstand zwischen `1` und `2` `50%` von `2` beträgt.
  Ist der Mittelwert `0`, wird der Prozentsatz relativ zu `1` statt zu `0`
  angezeigt, sodass `-3…3` als `0±300%` erscheint.

Der Befehl `Cycle` (auf der Taste _EEX_) wechselt zwischen den drei
Bereichsformaten.

Operationen mit Bereichen berechnen die obere und untere Grenze des Ergebnisses
und bilden daraus einen neuen Bereich. Das gilt für arithmetische Operationen:

```rpl
1…3 2…6 ÷
@ Expecting ¹/₆…1 ¹/₂
```


## Uncertain numbers

Unsichere Zahlen stellen einen Zahlenbereich dar, der als `a±σs` angezeigt wird,
und beschreiben einen Wert durch seinen Mittelwert `a` und eine
Standardabweichung `s`.

Berechnungen mit unsicheren Zahlen führen eine
[Fehlerfortpflanzung](https://de.wikipedia.org/wiki/Fehlerfortpflanzung) mittels
verallgemeinerter quadratischer Überlagerung durch.

Der Wert der Variablen `ρ` bestimmt die Korrelation zwischen den beiden
Variablen. Ist die Variable nicht gesetzt, wird der Wert `0` angenommen (keine
Korrelation):

```rpl
4±σ3 7±σ5 *
@ Expecting 28±σ29.
```

Ist `ρ` auf 1 gesetzt, liegt eine Korrelation vor:

```rpl
ρ=1 4±σ3 7±σ5 *
@ Expecting 28±σ41.
```

Ist `ρ` auf -1 gesetzt, liegt eine Antikorrelation vor:

```rpl
ρ=-1 4±σ3 7±σ5 *
@ Expecting 28±σ1.
```

## Expressions

Algebraische Ausdrücke und Gleichungen werden zwischen Hochkommas dargestellt,
z. B. `X+1` oder `A+B=C`. Viele Funktionen wie Kreisfunktionen,
Exponentialfunktion, Logarithmen oder Hyperbelfunktionen lassen sich auf
algebraische Ausdrücke anwenden.

Ein Ausdruck mit Gleichheitszeichen, z. B. `sin X + 1 = cos X`, heißt
*Gleichung*. Er kann dem Löser als Argument übergeben werden.


## Symbols

Ein Symbol ist eine Zeichenfolge wie `Hello` oder `A→B`, mit der sich Variablen
bezeichnen lassen. Die Auswertung eines Symbols wertet die zugehörige Variable
aus, falls sie existiert, andernfalls ergibt sie das Symbol selbst.

## Text

Text wird als Folge von Unicode-Zeichen zwischen doppelten Anführungszeichen
dargestellt, etwa `"Hello"`. Zu den Textoperationen gehören das Verketten mit dem
Operator `+` und die Multiplikation mit einer positiven Ganzzahl, um einen Text zu
wiederholen.

## Programs

Programme werden als RPL-Objekte zwischen den Begrenzern `«` und `»` dargestellt
und enthalten eine Folge von RPL-Objekten. Ein Programm wird mit den Befehlen
`Run` (Taste _=_) oder `Eval` ausgeführt (ausgewertet), die jedes RPL-Objekt im
Programm der Reihe nach auswerten.

Weitere Details und Beispiele zur Programmierung des DB48x finden sich unter
[RPL-Programmierung](#rpl-programmierung).

## Lists

Listen sind Folgen von Elementen zwischen geschweiften Klammern, etwa
`{ 1 'A' "Hello" }`. Sie können beliebig viele Elemente enthalten und
verschachtelt sein.

Operationen wie `sin` werden auf alle Elemente einer Liste angewendet.


## Vectors and matrices

Vektoren und Matrizen stellen Zahlentabellen dar und werden zwischen eckigen
Klammern geschrieben, z. B. `[1 2 3]` für einen Vektor und `[[1 2] [3 4]` für eine
2x2-Matrix.

Vektoren und Matrizen folgen eigenen Rechenregeln. Vektoren sind eindimensional,
Matrizen zweidimensional. DB48X unterstützt auch Tabellen mit mehr Dimensionen,
bietet dafür aber nur eingeschränkte Operationen an.

DB48X implementiert Addition, Subtraktion, Multiplikation und Division von
Vektoren, jeweils komponentenweise. Multiplikation und Division sind eine
Erweiterung gegenüber dem HP48.

DB48X implementiert außerdem Addition, Subtraktion, Multiplikation und Division
von Matrizen. Wie beim HP48 wird die Division der Matrix `A` durch die Matrix `B`
als Linksmultiplikation von `A` mit der Inversen von `B` interpretiert.

Als weitere Erweiterung werden algebraische Funktionen wie `sin` der Reihe nach
auf alle Elemente eines Vektors oder einer Matrix angewendet.


## Units

Einheitenobjekte stellen Werte mit einer zugehörigen Einheit dar. Sie werden mit
dem Operator `_` geschrieben, z. B. `1_km/s`, wobei dieser Operator in der Anzeige
als schmales Leerzeichen erscheint, z. B. `1 km/s`.

Die Einheiten in DB48X sind gegenüber dem HP48 modernisiert und unterscheiden sich
von der HP-RPL-Implementierung in folgenden Punkten:

* Die [neuen SI-Präfixe](https://www.nist.gov/pml/owm/metric-si-prefixes) wurden
  ergänzt: Z (Zetta), Y (Yotta), R (Ronna) und Q (Quetta) für große Werte sowie
  z (Zepto), y (Yocto), r (Ronto) und q (Quecto) für kleine Werte.

* Die Auswirkungen der
  [2023 revidierten Definition des Fußes](https://www.nist.gov/pml/us-surveyfoot/revised-unit-conversion-factors)
  auf Einheitenumrechnungen werden berücksichtigt.

* Wo immer möglich, werden exakte (bruchbasierte) Umrechnungen verwendet. Das ist
  insbesondere für die Umrechnung der US-Survey-Einheiten vor 2023 wichtig, bei
  denen das Verhältnis `1_ft = 1200/3937_m` beträgt, was sich mit Dezimalwerten
  schlecht darstellen lässt.

* Informatikbezogene Einheiten wie `byte`, `bit` und `baud` wurden ergänzt,
  zusammen mit einem Menü für diese Einheiten.

* Zur besseren Unterstützung informatikbezogener Einheiten werden auch die
  [Zweierpotenz-Varianten](https://de.wikipedia.org/wiki/Byte#Präfixe) erkannt,
  z. B. ist `1_kiB` gleich `1024_B`. Außerdem wird neben `k` auch das Präfix `K`
  erkannt.

### Einheitendatei

Die eingebauten Einheiten lassen sich durch einen eigenen Satz von Einheiten
ersetzen, der im Rechner in einer CSV-Datei namens `config/units.csv` definiert
wird. CSV steht für „Comma Separated Values“ (kommagetrennte Werte) und ist ein
gängiges Austauschformat für Tabellendaten.

Hier ein Beispiel für eine Datei, die ein Einheitenmenü namens `Money` zur
Umrechnung zwischen verschiedenen Währungen bereitstellt:

```
"Money"
"USD", "1_USD"
"EUR", "1.07_USD"
"GBP", "1.24_USD"
"CAD", "0.73_USD"
"AUD", "0.65_USD"
"CHF", "1.11_USD"
```

* Alle Werte müssen in Anführungszeichen stehen. Trennzeichen zwischen Textwerten
  werden weitgehend ignoriert.

* Zeilen mit nur einem Wert bezeichnen Einheitenmenüs, sofern der Wert nicht mit
  einem `=` beginnt.

* Zeilen mit zwei oder mehr Werten bezeichnen Einträge eines Einheitenmenüs, die
  dem vorangehenden Menü hinzugefügt werden.

* Die erste Spalte dieser Zeilen gibt den Namen der Einheit an, wie er im Menü
  erscheint.

* Die zweite Spalte dieser Zeilen gibt die Definition der Einheit an.

* Die Definition sollte auf `=` reduziert werden, wenn die erste Spalte bereits
  einen gültigen Einheitenausdruck enthält. Um z. B. `km/h` in ein Menü
  aufzunehmen, verwendet man `"km/h", "="`, da sich `km` aus der vorhandenen
  Einheit `m` mit dem Standardpräfix „Kilo“ ableiten lässt und `h` eine
  vorhandene Einheit ist.

Eine Einheit, deren Wert `1` derselben Einheit ist, ist eine Basiseinheit. Das
gilt im obigen Beispiel für `USD`, das als Basiseinheit für den Währungsumtausch
dient. Einheiten mit derselben Basiseinheit lassen sich ineinander umrechnen. So
kann man z. B. zwischen `GBP` und `AUD` umrechnen, da beide dieselbe Basiseinheit
`USD` haben.

Die Befehle `ShowBuiltinUnits` und `HideBuiltinUnits` legen fest, ob die
eingebauten Einheiten nach den aus der Datei geladenen Einheiten angezeigt
werden. Standardmäßig werden die eingebauten Einheiten ausgeblendet, wenn eine
Einheitendatei vorhanden ist. Das betrifft nur die Menüs. Eingebaute Einheiten
können in Ausdrücken immer verwendet werden, wenn man sie von Hand eingibt. Aus
der Datei geladene Einheiten werden jedoch zuerst gesucht, sodass eine eingebaute
Einheit durch die Einheitendatei überschrieben werden kann. Das ist nützlich, wenn
sich eine Definition ändert, wie beim US-Survey-Fuß zum 1. Januar 2023.

Beim Erstellen einer Einheitendatei empfiehlt es sich, nicht mehr als 17
Einheiten-Untermenüs anzulegen, damit alle Einheitenkategorien auf einen
Bildschirm passen.


### Anpassen des Befehls Cycle

Der Menüname `"=Cycle"` ist reserviert, um Einheitenfolgen zu definieren, die der
Befehl `Cycle` (auf der Taste _×10ⁿ_) gesondert behandelt. So lässt sich z. B.
festlegen, dass `mm` und `in` ineinander umgerechnet werden:

```
"=Cycle"
"in", "mm"
"mm", "in"
"USD", "EUR"
"EUR", "CHF"
"CHF", "USD"
```

Legt man für eine Einheit eine `Cycle`-Anpassung fest, werden andere übliche
Verhaltensweisen des Befehls `Cycle` für Einheiten abgeschaltet, insbesondere die
Umrechnung zwischen verschiedenen passenden Größenordnungen und zwischen Bruch-
und Dezimaldarstellung. Um eine bestimmte Umrechnung dezimal zu erzwingen, kann
man die Definition der entsprechenden Einheit in der Einheitendatei
überschreiben, zum Beispiel:

```
"in",   "25.4_mm"
```


## Constants

Konstantenobjekte stellen benannte Werte dar, etwa die Eulersche Zahl `e`, das
Verhältnis von Umfang zu Durchmesser eines Kreises `π` oder die
Lichtgeschwindigkeit `c`. Sie werden durch einen Namen dargestellt und haben einen
zugehörigen Wert.

Wie bei Einheiten gibt es eingebaute Konstanten, und weitere Konstanten können
über eine Datei `config/constants.csv` bereitgestellt werden, die dasselbe Format
wie die Einheitendatei hat.

In der Befehlszeile erhalten Konstantennamen das Präfix _CST_, um sie von
normalen Symbolen zu unterscheiden.

Die zusätzlichen Konstanten lassen sich bearbeiten, indem man den Inhalt dieser
Datei mit `"config:constants.csv" RCL` auf den Stack holt, die Werte bearbeitet
und den Inhalt dann mit `"config:constants.csv" STO` wieder auf die Festplatte
schreibt.


## Unendliche Ergebnisse

Von manchen Operationen wie `1/0` oder `tan 90 °` sagt man, sie erzeugten ein
*unendliches Ergebnis*. Wie HP-Rechner kann DB48X in diesen Fällen entweder einen
Fehler melden oder ein spezielles Ergebnis liefern.

* Ist das Flag `InfinityValue` (-22) gelöscht, was der Einstellung
  `InfinityError` entspricht, meldet die Operation den Fehler
  `Division by zero`. Der Fehlertext unterscheidet sich von dem der Rechner von
  Hewlett-Packard, die den Fehler `Infinite result` melden.

* Ist das Flag `InfinityValue` gesetzt und das Flag `NumericalConstants` (-2)
  gelöscht, was der Einstellung `SymbolicConstants` entspricht, liefert die
  Operation die Konstante `∞` (unendlich) mit dem passenden Vorzeichen, und das
  Flag `InfiniteResultIndicator` (-26) wird gesetzt.

* Sind die Flags `InfinityValue` und `NumericalConstants` gesetzt, liefert die
  Operation den der Konstanten `∞` zugeordneten Zahlenwert mit dem passenden
  Vorzeichen und setzt das Flag `InfiniteResultIndicator`.

Standardmäßig ist der Zahlenwert der Konstanten `∞` auf `9.99999E999999`
gesetzt; das ist deutlich kleiner als der Wert, der tatsächlich einen numerischen
[Überlauf](#overflow-and-underflow) auslösen würde, aber gut lesbar. Dieser Wert
kann in der Datei `config/constants.csv` geändert werden.


## Overflow and underflow

Für [Dezimalzahlen](#decimal-numbers) gibt es einen größten darstellbaren Wert.
Dieser ist deutlich größer als bei HP-Rechnern. Während HP-RPL-Implementierungen
keine Dezimalzahlen mit einem Exponenten über 499 oder unter -499 darstellen
konnten, unterstützt DB48X Exponenten von -2^60 bis 2^60
(±1 152 921 504 606 846 976).

Ein *Überlauf* (Overflow) tritt auf, wenn das Ergebnis einen Exponenten über dem
Maximum hätte. Ein *Unterlauf* (Underflow) tritt auf, wenn das Ergebnis einen
Exponenten unter dem Minimum hätte. Wie HP-Rechner kann DB48X in diesen Fällen
entweder einen Fehler melden oder ein spezielles Ergebnis liefern.

* Ist `UnderflowValue` (-20) bzw. `OverflowValue` (-21) gelöscht, was der
  Einstellung `UnderflowError` bzw. `OverflowError` entspricht, meldet die
  Operation je nach Berechnung den Fehler `Positive numerical underflow`,
  `Negative numerical underflow` oder `Numerical overflow`. Der Fehlertext
  unterscheidet sich von dem der Rechner von Hewlett-Packard, die die Fehler
  `Overflow`, `Positive
  Underflow` oder `Negative Underflow` melden.

* Ist `UnderflowValue` bzw. `OverflowValue` gesetzt und das Flag
  `NumericalConstants` (-2) gelöscht, was der Einstellung `SymbolicConstants`
  entspricht, liefern überlaufende Operationen die Konstante `∞` (unendlich) mit
  dem passenden Vorzeichen und unterlaufende Operationen den Wert null. Die
  Operation setzt außerdem das Flag `NegativeUnderflowIndicator` (-23),
  `PositiveOverflowIndicator` (-24) bzw. `OverflowIndicator` (-25).

* Ist `UnderflowValue` bzw. `OverflowValue` gesetzt und das Flag
  `NumericalConstants` gesetzt, liefern überlaufende Operationen den der
  Konstanten `∞` zugeordneten Zahlenwert und unterlaufende Operationen den Wert
  null. Die Operation setzt außerdem das Flag `NegativeUnderflowIndicator` (-23),
  `PositiveOverflowIndicator` (-24) bzw. `OverflowIndicator` (-25).


## Undefined

Manche Operationen wie `0/0` sind *undefiniert*, d. h. es gibt keine eindeutige
Antwort.

Ist das Flag `UndefinedValue` gesetzt, liefern solche Operationen die Konstante
`?`, und weitere Operationen mit diesem Wert liefern weiterhin dasselbe
undefinierte Ergebnis.

Ist das Flag `UndefinedValue` gelöscht, was gesetztem `UndefinedError`
entspricht, melden solche Operationen den Fehler `Undefined operation`.


## Library

Die `Library` ist ein Katalog häufig verwendeter und selten geänderter Objekte,
die auf der Festplatte in der Datei `config/library.csv` gespeichert sind.

Der Bibliotheksinhalt lässt sich bearbeiten, indem man ihn mit
`"config:library.csv" RCL` auf den Stack holt, die Werte bearbeitet und den
Inhalt dann mit `"config:library.csv" STO` wieder auf die Festplatte schreibt.

Bibliothekseinträge werden aus Effizienzgründen im Speicher zwischengespeichert.
Unter [Bibliotheksverwaltung](#bibliotheksverwaltung) finden sich die Operationen,
die beim Aktualisieren des Bibliotheksinhalts zu verwenden sind.


## Gleichungsbibliothek

Die Gleichungsbibliothek ist ein Katalog gängiger Gleichungen aus Mathematik,
Physik, Chemie und Informatik. Wie die Konstanten sind die Gleichungen eingebaut,
und weitere Gleichungen können über eine Datei `config/equations.csv`
bereitgestellt werden.

Die zusätzlichen Gleichungen lassen sich bearbeiten, indem man den Inhalt dieser
Datei mit `"config:equations.csv" RCL` auf den Stack holt, die Werte bearbeitet
und den Inhalt dann mit `"config:equations.csv" STO` wieder auf die Festplatte
schreibt.
