# RPL-Programmierung

Wer schon einmal einen Rechner oder Computer benutzt hat, kennt vermutlich das
Konzept von Programmen. Allgemein gesagt ist ein Programm etwas, das den Rechner
oder Computer bestimmte Aufgaben erledigen lässt – mehr, als ein eingebauter
Befehl leisten würde. In DB48x ist ein Programm wie bei den Rechnern HP 48gII,
HP 49g+ und HP 50g ein Objekt, das genau das tut.

## Programmierung verstehen

Ein Rechnerprogramm ist ein Objekt mit den Begrenzern `«` `»`, das eine Folge von
Zahlen, Befehlen und anderen Objekten enthält, die automatisch ausgeführt werden
sollen, um eine Aufgabe zu erledigen.

Ein Programm, das eine Zahl vom Stack nimmt, ihre Fakultät bildet und das
Ergebnis durch 2 teilt, sähe zum Beispiel so aus: `« ! 2 / »`:

```rpl
6
«
	!  2 /
»
EVAL
@ Expecting 360
```

### Der Inhalt eines Programms

Wie oben erwähnt, enthält ein Programm eine Folge von Objekten. Was bei der
Verarbeitung eines Objekts im Programm geschieht, hängt vom Objekttyp ab, wie
im Folgenden zusammengefasst:

* Befehle wie `sin` werden ausgeführt
* Zahlen wie `12.34` werden auf den Stack gelegt
* Namen und algebraische Ausdrücke in Hochkommas wie `'A'` oder `'X+Y'` werden auf den Stack gelegt
* Texte wie `"Hello"` werden auf den Stack gelegt
* Listen und Arrays wie `{ 1 2 3}` oder `[ A B C]` werden auf den Stack gelegt
* Programme wie `« 1 + »` werden auf den Stack gelegt
* Namen ohne Hochkommas wie `Foo` werden ausgewertet. Programme und Befehle in
  Variablen werden ausgeführt, Namen werden ausgewertet, Verzeichnisse werden zum
  aktuellen Verzeichnis, andere Objekte werden auf den Stack gelegt.

In DB48x ist das Verhalten bei lokalen und globalen Namen identisch. Das ist ein
[Unterschied](#unterschiede-zu-anderen-rpls) gegenüber HP-Rechnern.

Wie die Liste zeigt, werden die meisten Objekttypen einfach auf den Stack gelegt,
während eingebaute Befehle und über ihren Namen aufgerufene Programme eine
*Ausführung* bewirken. Die folgenden Beispiele zeigen die Ergebnisse der
Ausführung von Programmen mit unterschiedlichen Objektfolgen.


### Programmstrukturen

Programme können auch Strukturen enthalten. Eine Struktur ist ein
Programmabschnitt mit festgelegtem Aufbau. Es gibt zwei grundlegende Arten von
Strukturen:

* *Struktur lokaler Variablen*. Der Operator `→` definiert
  [lokale Variablen](#local-variables), gefolgt von einem algebraischen oder
  Programmobjekt, das mit diesen Variablen ausgewertet wird.
* *Verzweigungsstrukturen*. Strukturwörter (wie `DO`…`UNTIL`…`END`) definieren
  [bedingte Strukturen](#conditionals) oder [Schleifen](#loops), die die
  Ausführungsreihenfolge innerhalb eines Programms steuern.


### Local variables

Eine Struktur lokaler Variablen besteht aus `→`, gefolgt von lokalen Namen,
gefolgt von einem Programm oder einem algebraischen Ausdruck. Dabei werden Werte
vom Stack entfernt, in die lokalen Variablen gelegt, und dann wird der
algebraische Ausdruck bzw. das Programm ausgewertet.

Das folgende Programm nimmt z. B. zwei Zahlen vom Stack und liefert den
Absolutbetrag ihrer Differenz:

```rpl
3 5
« → a b 'ABS(a-b)' »
EVAL
@ Expecting 2
```

Bei der Auswertung des algebraischen Ausdrucks `'ABS(a-b)'` wird der Wert `3` in
die lokale Variable `a` und der Wert `5` in die lokale Variable `b` gelegt.


### Berechnungen in einem Programm

Viele Berechnungen in Programmen holen ihre Daten vom Stack. Zwei typische Wege,
Stack-Daten zu bearbeiten, sind:

* *Stack-Befehle*, die direkt auf den Objekten auf dem Stack arbeiten.
* *Strukturen lokaler Variablen*, die die Stack-Objekte in temporären lokalen
  Variablen speichern und dann im folgenden algebraischen oder Programmobjekt die
  Variablennamen für die Daten verwenden.

Numerische Berechnungen sind gute Beispiele für diese Methoden. Die folgenden
Programme berechnen aus zwei Zahlen auf dem Stack die Hypotenuse eines
rechtwinkligen Dreiecks als Quadratwurzel der Summe der Quadrate (Satz des
Pythagoras).

Das erste Programm verwendet Stack-Befehle zur Bearbeitung der Zahlen auf dem
Stack, und die Berechnung verwendet Stack-Syntax.

```rpl
3 4
« SQ SWAP SQ + √ »
EVAL
@ Expecting 5.
```

Das zweite Programm verwendet eine Struktur lokaler Variablen, um die Zahlen zu
speichern und abzurufen, während die Berechnung Stack-Syntax verwendet. Dabei wird
der Wert `3` in der lokalen Variablen `x` und der Wert `4` in der lokalen
Variablen `y` gespeichert.

```rpl
3 4
« → x y « x SQ y SQ + √ » »
EVAL
@ Expecting 5.
```

Das dritte Programm verwendet ebenfalls eine Struktur lokaler Variablen, die
Berechnung verwendet diesmal aber algebraische Syntax.

```rpl
« → x y '√(x^2+y^2)' »
```

Die zugrunde liegende Formel ist im dritten Programm am deutlichsten erkennbar.
Diese dritte Methode ist oft am einfachsten zu schreiben, zu lesen und zu
debuggen.


### Effizienz und Lesbarkeit

Programmierer sollten wissen, dass der Zugriff auf lokale Variablen in der
DB48x-Implementierung genauso effizient ist wie der Zugriff auf einen Stack-Wert.
Außerdem lassen sich mit lokalen Variablen oft Befehle zur Stack-Manipulation
vermeiden.

Daher führt dieser Programmierstil oft zu einer Implementierung, die sowohl
lesbarer als auch effizienter ist als komplizierte Stack-Manipulationen mit
Befehlen wie `Swap`, `Rot` oder `Over`.

Das gilt besonders, wenn ein Wert mehrfach verwendet wird, wie im folgenden
Beispiel:

```rpl
2 3
« → x y 'x^y-(x+y)/(x^2-y^2)' »
EVAL
@ Expecting 9
```

Ein gleichwertiges Programm mit Stack-Operationen ließe sich so schreiben:

```rpl
2 3
« DUP2 POW UNROT DUP2 + UNROT SQ SWAP SQ SWAP - / - »
EVAL
@ Expecting 9
```

Das erste Programm ist lesbarer. Beide Implementierungen laufen fast genau gleich
schnell. Die zweite Fassung belegt jedoch nur halb so viele Bytes im
Programmspeicher (17 statt 34), vor allem weil jeder Verweis auf eine lokale
Variable mindestens zwei Byte belegt, die meisten Stack-Operationen dagegen nur
eines. Dieser Unterschied kann bei größeren Programmen schrumpfen, da diese
möglicherweise kompliziertere Stack-Operationen wie `Pick` erfordern.

## Programme eingeben und ausführen

Die Programme in diesem Abschnitt veranschaulichen grundlegende
Programmierkonzepte in [RPL](#einführung-in-rpl). Sie sollen die eigenen
Programmierfähigkeiten entwickeln und verbessern und zusätzliche Funktionen für
den Rechner bereitstellen. Der Rechner DB48X bietet eine Bibliothek einführender
Programme aus Mathematik, Physik und Informatik, die über den Befehl `Library`,
🟦 _H_ (_LIB_), erreichbar ist.

### Was macht ein RPL-Programm aus?

Ein RPL-Programm ist ein gewöhnliches [RPL-Objekt](#programs), das einen Ablauf
beschreibt: eine durch Leerzeichen getrennte Folge von RPL-Objekten wie Zahlen,
algebraischen Ausdrücken und RPN-Anweisungen. Die gesamte Folge steht zwischen
den Begrenzern `«` und `»`.

### Ein Programm eingeben

Zur Eingabe eines Programms verwendet man die Taste 🟨 _=_ (`«PROG»`), die `« »`
mit dem Cursor in der Mitte in den Texteditor setzt. An der Cursorposition gibt
man die Anweisungsfolge ein, die den Ablauf definiert. Die Taste _Enter_ legt die
Folge dann als Objekt auf den Stack. Enthält das Programm einen Fehler, wird er
gemeldet, und der Cursor wird daneben positioniert.

### Programme benennen

Programme lassen sich wie jedes RPL-Objekt in Variablen speichern. Dazu legt man
das Programm auf den Stack, gibt dann mit der Taste _'()_ und im Alpha-Modus einen
Namen ein und speichert das Programm mit dem Befehl `Store` (_STO_).

### Programme ausführen

Ein Programm wird durch Auswerten ausgeführt, typischerweise mit der Taste _=_,
die mit dem Befehl `Run` belegt ist. Auch die Befehle `Run` und `Eval` führen
Programme aus.

Die Auswertung des Variablennamens wertet das Programm aus. Bei aktivem
`VariablesMenu` (Taste _VAR_) lässt sich das Programm auch schnell über die
Funktionstasten ausführen.

Es gibt vier Wege, ein Programm auszuführen:

* Taste _VAR_ und dann die Menütaste mit dem Programmnamen drücken
* Den Programmnamen ohne Begrenzer eingeben und dann _Enter_ drücken
* Das Programm auf den Stack legen und _=_ drücken, um den Befehl `Run` auszulösen
* Den Programmnamen auf den Stack legen und _=_ drücken, um den Befehl `Run` auszulösen

### Ein Programm anhalten

Ein laufendes Programm lässt sich mit der Taste _EXIT_ unterbrechen.
Ist `DebugOnError` aktiv, kann das Programm dann mit `Step` im Einzelschritt
ausgeführt und mit `Continue` fortgesetzt werden. Diese Befehle sind im
`DebugMenu` verfügbar.


## Volumen einer Kugel

Das folgende Programm berechnet stackbasiert das Volumen einer Kugel aus dem auf
den Stack gelegten Radius und wird in einer Variablen namens `VOL` gespeichert:

```rpl
« 3 ^ Ⓒπ * 4 3 / * →NUM »
'VOL' STO
4 VOL
@ Expecting 268.08257 3106
```

Der Befehl `→NUM` ist in diesem Programm nötig, um ein numerisches Ergebnis zu
erhalten, da die Konstante `Ⓒπ` standardmäßig symbolisch ausgewertet wird.
Das lässt sich mit den Einstellungen `NumericalConstants` bzw. `NumericalResults`
ändern oder, zur Kompatibilität mit dem HP48, mit dem Befehl `SF` auf die Flags
`-2` bzw. `-3`.

Hier dasselbe Programm mit einem algebraischen Ausdruck für bessere Lesbarkeit:

```rpl
« → r '4/3*Ⓒπ*r^3' →NUM »
'VOL' STO
4 VOL
@ Expecting 268.08257 3106
```


## Volumen eines Kugelabschnitts

Statt lokaler Variablen kann ein Programm seine Eingaben auch aus globalen
Variablen beziehen. Das folgende Programm `SPH` berechnet das Volumen eines
Kugelabschnitts der Höhe *h* in einer Kugel mit dem Radius *R* aus den in den
Variablen `H` und `R` gespeicherten Werten.

Mit dem Befehl `STO` initialisieren wir die Werte für `R` und `H`:

```rpl
10 'R' STO
3 'H' STO
@ Keep these variables for the next step
```

Danach geben wir das Programm `SPH` ein, das das Volumen eines Kugelabschnitts
berechnet:


```rpl
« '1/3*Ⓒπ*H^2*(3*R-H)' →NUM »
'SPH' STO
@ Keep this variable for the next step
```

Schließlich führen wir das Programm über seinen Namen aus:

```rpl
SPH
@ Expecting 254.46900 4941
@ Keep SPH for the next step
```

Man kann auch Zuweisungen wie `R=20` oder `H=18` verwenden, um die Werte globaler Variablen zu ändern, und dann das Programm `SPHP` mit den neuen Werten auswerten:

```rpl
R=20 H=18 SPH
@ Expecting 14 250.26427 67
```

`R` ist auch der Name einer eingebauten Konstanten. Tippt man `R` und gibt es
keine Variable dieses Namens, wird es als Konstante `ⒸR` interpretiert. Das Flag
`ExplicitConstants` schaltet diese automatische Suche nach Konstanten ab.
Alternativ kann man `Ⓥ` als Präfix verwenden, damit der folgende Name als
Variablenname interpretiert wird. Obwohl `Clone` z. B. ein eingebauter Befehl
ist, kann man eine globale Variable namens `ⓋClone` verwenden. In Hochkommas
verweist `'R'` immer auf den Variablennamen.



## Programme ansehen und bearbeiten

Programme sieht man sich genauso an und bearbeitet sie genauso wie andere Objekte,
nämlich mit der Befehlszeile.

### Bearbeiten aus Ebene 1

Um ein Programm in Ebene 1 des Stacks anzusehen oder zu bearbeiten, legt man es
mit der Taste _▶_ in den Texteditor. Dann bearbeitet man es normal und drückt
_ENTER_, um es wieder auf den Stack zu legen, oder _EXIT_, um den Texteditor zu
schließen und das Programm unverändert auf dem Stack zu lassen.

### Bearbeiten vom Stack aus

Um ein Programm in einer anderen Ebene des Stacks anzusehen oder zu bearbeiten,
ruft man zunächst mit der Taste _◀︎_ den [interaktiven Stack](#interactive-stack)
auf und bewegt sich mit den Tasten _◀︎_ und _▶_ nach oben und unten. Dann
bearbeitet man das Programm mit der Taste _F6_. Nach der Bearbeitung bestätigt man
die Änderungen mit der Taste _ENTER_ oder verwirft sie mit der Taste _EXIT_.

### Bearbeiten aus Variablen

Liegt ein Programm in einer Variablen, muss man es zuerst abrufen, um es auf den
Stack zu legen, und danach wieder speichern. Dazu kann man die Befehle `Recall`
und `Store` mit einem Namen auf dem Stack verwenden. Schneller geht es mit dem
`VariablesMenu`, das man über die Taste _VAR_ erreicht. 🟨 und eine
Funktionstaste ruft die entsprechende Variable ab, 🟦 und eine Funktionstaste
speichert in die entsprechende Variable.

## Programme auf einem Computer erstellen

Es ist praktisch, Programme und andere Objekte auf einem Computer zu erstellen und
dann in den Rechner zu laden. Typischerweise bearbeitet man dazu eine Textdatei
mit der Endung `.48s` und speichert sie dann im internen Speicher des DM42. Die
unter `STATE` gespeicherten Zustandsdateien sind solche Dateien, ein Beispiel ist
die mit DB48x ausgelieferte Datei `STATE/Demo.48s`.


### Kommentare

Erstellt man Programme auf einem Computer, kann man in die Computerfassung des
Programms *Kommentare* aufnehmen. Kommentare sind frei formulierte Anmerkungen,
mit denen ein Programmierer ein Programm dokumentieren kann.

Kommentare in einem DB48x-Programm beginnen mit `@` oder `@@` und enden am
Zeilenende. Kommentare, die mit `@` beginnen, bleiben im Programm erhalten,
Kommentare, die mit `@@` beginnen, werden beim Laden eines Programms entfernt.

Das folgende Programm ist das Programm aus einem
[früheren Abschnitt](#berechnungen-in-einem-programm), das die Hypotenuse eines
rechtwinkligen Dreiecks berechnet, ergänzt um Kommentare:

```rpl
«
@@ Compute the hypothenuse of a square rectangle
@@ Input is from the two levels of the stack
@@ Output is left on the first level of the stack
@@ These comment will be removed from the program
@@ The comments below will remain the program

@ Square first side
SQ

@ Get second side and square it
SWAP SQ

@ Add the two squares
+

@ Take the square root
√
»
```

Gibt man dieses Programm aus der Hilfedatei ein, kann man prüfen, dass alle
`@@`-Kommentare am Anfang entfernt werden, während die `@`-Kommentare in der Mitte
im entstehenden Programm erhalten bleiben.


## Lokale Variablen verwenden

Das Programm SPH im vorigen Beispiel verwendet globale Variablen zum Speichern und
Abrufen von Daten. Globale Variablen in Programmen haben Nachteile:

* Nach der Programmausführung müssen nicht mehr benötigte globale Variablen
gelöscht werden, wenn man das `VariablesMenu` (Taste _VAR_) aufräumen und
Benutzerspeicher freigeben möchte.

* Man muss die Daten vor der Programmausführung ausdrücklich in globalen Variablen
  speichern oder das Programm `STO` ausführen lassen.

*Lokale Variablen* beheben die Nachteile globaler Variablen in Programmen. Lokale
Variablen sind temporäre Variablen, die *von einem Programm angelegt* werden. Sie
existieren nur während der Programmausführung und können außerhalb des Programms
nicht verwendet werden. Sie erscheinen nie im `VariablesMenu` (Taste _VAR_).
Außerdem ist der Zugriff auf lokale Variablen schneller als auf globale, mit
Kosten sehr ähnlich einem Stack-Zugriff, und sie benötigen im Allgemeinen weniger
Speicher.

### Lokale Variablen anlegen

In einem Programm legt eine [Struktur lokaler Variablen](#local-variable) lokale
Variablen an. Am schnellsten gibt man eine Struktur lokaler Variablen in ein
Programm ein, indem man das `ProgramMenu` (🟨 _3_) und dann die Eingabetaste
`→  «»` (_F4_) verwendet. Für eine Struktur lokaler Variablen mit einem
algebraischen Ausdruck verwendet man stattdessen die Eingabetaste `→  ''` (_F5_).

Rechts vom Symbol `→` stehen die Namen der lokalen Variablen, durch Leerzeichen
getrennt. Dann gibt man innerhalb von `«»` ein RPL-Programm ein, das die lokalen
Variablen verwendet, oder innerhalb von `''` einen algebraischen Ausdruck.

Enthält der Stack z. B. `10` in Ebene 3, `6` in Ebene 2 und `20` in Ebene 1, dann
gilt:

* `→ a « a a ^ »` bzw. `→ a 'a^a'` wird mit `a` gleich `20` ausgeführt und
  berechnet dann `20^20`, also `104 857 600 000 000 000 000 000 000`.

* `→ a b « a b ^ »` bzw. `→ a b 'a^b'` wird mit `a` gleich `6` und `b` gleich
  `20` ausgeführt und berechnet dann `6^20`, also
  `3 656 158 440 062 976`.

* `→ a b c « a b ^ c + »` bzw. `→ a b c 'a^b+c'` wird mit `a` gleich `10`,
  `b` gleich `6` und `c` gleich `20` ausgeführt und berechnet dann
  `10^6+20`, also `1 000 020`.

### Vorteile lokaler Variablen

Strukturen lokaler Variablen haben folgende Vorteile:

* Der Befehl `→` speichert die Werte vom Stack in den entsprechenden Variablen:
  `STO` muss nicht ausdrücklich ausgeführt werden.

* Lokale Variablen verschwinden automatisch, wenn der Ablauf, für den sie angelegt
  wurden, beendet ist. Daher erscheinen lokale Variablen nicht im
  `VariablesMenu`, und sie belegen Benutzerspeicher nur während der
  Programmausführung.
* Lokale Variablen existieren nur innerhalb der Struktur, die sie definiert.
  Verschiedene Strukturen lokaler Variablen können dieselben Variablennamen ohne
  Konflikt verwenden, auch im selben Programm.
* Lokale Variablen belegen sowohl im Programm als auch im Speicher weniger Platz
  als eine globale Variable.

### Vergleich des Speicherbedarfs

Jeder globale Variablenname mit `n` Zeichen belegt `n+2` Byte (sofern `n` kleiner
als 128 ist). Weitere `n+2` Byte belegt er in dem Verzeichnis, das die globale
Variable enthält. Verwendet ein Programm eine globale Variable `VOLUME` dreimal,
sind das 24 Byte Speicher im Programm und 8 zusätzliche Byte im Verzeichnis.

Jeder lokale Variablenname mit `n` Zeichen belegt `n+1` Byte in der Struktur
lokaler Variablen und zusätzlich 4 Byte temporären Speicher, und jeder Verweis in
einem Programm belegt zwei Byte (sofern es weniger als 128 lokale Variablen gibt).
Verwendet ein Programm eine lokale Variable `volume` dreimal, sind das 13 Byte
Speicher im Programm (statt 24) und 4 Byte im temporären Speicher (statt 8).


### Kugelabschnitt mit lokalen Variablen

Das folgende Programm SPHLV berechnet das Volumen eines Kugelabschnitts mit
lokalen Variablen. Der definierende Ablauf ist ein algebraischer Ausdruck.

```rpl
«
  @@ Creates local variables r and h for the radius
  @@ of the sphere and height of the cap.
  @@ Expresses the defining procedure. In this
  @@ program, the defining procedure for the local
  @@ variable structure is an algebraic expression.
  → r h
  '1/3*Ⓒπ*h^2*(3*r-h)'

  @@ Converts expression to a number.
  →NUM
»
'SPHLV' STO
@ Save for later use
```

Nun können wir mit `SPHLV` das Volumen eines Kugelabschnitts mit Radius `r=10`
und Höhe `h=3` berechnen. Wir legen die Daten in der richtigen Reihenfolge auf
den Stack und führen das Programm dann über seinen Namen oder durch Drücken der
entsprechenden Taste ohne Shift im `VariablesMenu` aus:

```rpl
10 3 SPHLV
@ Expecting 254.46900 4941
```


### Auswertung lokaler Namen

In DB48x werden lokale Namen genauso ausgewertet wie globale Namen.

Bei HP-Rechnern werden lokale Namen dagegen anders ausgewertet als globale Namen.
Wird ein globaler Name ausgewertet, wird das in der entsprechenden Variablen
gespeicherte Objekt selbst ausgewertet. Wird bei HP-Rechnern ein lokaler Name
ausgewertet, wird das in der entsprechenden Variablen gespeicherte Objekt auf den
Stack gelegt, aber nicht ausgewertet. Enthält eine lokale Variable eine Zahl, ist
die Wirkung
dieselbe wie bei der Auswertung eines globalen Namens, da das Ablegen einer Zahl
auf dem Stack ihrer Auswertung gleichkommt. Enthält eine lokale Variable jedoch
ein Programm, einen algebraischen Ausdruck oder einen globalen Variablennamen,
der ausgewertet werden soll, führen Programme auf HP-Rechnern typischerweise
`EVAL` aus, nachdem das Objekt auf den Stack gelegt wurde. In DB48x ist das nicht
nötig.


### Gültigkeitsbereich lokaler Variablen

Lokale Variablen existieren *nur* innerhalb des definierenden Ablaufs.

Der folgende Programmausschnitt veranschaulicht die Verfügbarkeit lokaler
Variablen in verschachtelten definierenden Abläufen (Abläufen innerhalb von
Abläufen). Da die lokalen Variablen `a`, `b` und `c` bereits existieren, wenn der
definierende Ablauf für die lokalen Variablen `d`, `e` und `f` ausgeführt wird,
stehen sie in diesem Ablauf zur Verfügung.

```rpl
«
  → a b c «
    a b + c +
    → d e f 'a/(d*e+f)'
    a c / -
 »
»
'Nested' STO

'X' 'Y' 'Z' 'T' 'U' Nested
@ Expecting 'Z÷(X·Y+(Z+T+U))-Z÷U'
```

Im folgenden Programmausschnitt ruft der definierende Ablauf für die lokalen
Variablen `d`, `e` und `f` ein Programm auf, das zuvor erstellt und in der
globalen Variablen `P1` gespeichert wurde.


```rpl
«
  a b - c * → d e f '(a+d)/(d*e+f)' a c / -
»
'P1' STO

«
  → a b c « a b + c + → d e f 'P1+a/(d*e+f)' a c / - »
»
'Nested' STO

'X' 'Y' 'Z' 'T' 'U' 'V' 'W' Nested
@ Expecting '(a+X)÷(X·Y+(a-b)·c)-a÷c+U÷(Z·T+(U+V+W))-U÷W'
```

Die sechs lokalen Variablen `a`, `b`, `c`, `d`, `e` und `f` stehen im Programm
`P1` nicht zur Verfügung, da sie bei der Erstellung von `P1` nicht existierten.
Daher wird `a` in `P1` zu sich selbst ausgewertet. Die in den lokalen Variablen
gespeicherten Objekte stehen `P1` nur zur Verfügung, wenn man sie für `P1` auf den
Stack legt oder in globalen Variablen speichert. Umgekehrt kann das Programm `P1`
eine eigene Struktur lokaler Variablen anlegen (mit beliebigen Namen, z. B. auch
`d`, `e` und `f`), ohne mit den gleichnamigen lokalen Variablen des aufrufenden
Ablaufs in Konflikt zu geraten.


### Benutzerdefinierte Funktionen

Ein Programm, das ausschließlich aus einer Struktur lokaler Variablen besteht,
deren definierender Ablauf ein algebraischer Ausdruck ist, ist eine
benutzerdefinierte Funktion. Sie lässt sich in einem algebraischen Ausdruck wie
eine eingebaute Funktion verwenden.

```rpl
« → x y 'x+2*y/x'» 'MyFN' STO
'MyFN(A;B)' EVAL
@ Expecting 'A+2·B÷A'
```

### Kompilierte lokale Variablen

DB48x unterstützt keine kompilierten lokalen Variablen.

Beim HP50G kann man eine besondere Art lokaler Variablen anlegen, die in anderen
Programmen oder Unterprogrammen verwendet werden kann. Diese Art lokaler Variablen
heißt *kompilierte lokale Variable*.

Für kompilierte lokale Variablen gilt eine besondere Namenskonvention: Sie müssen
mit `←` beginnen. Im folgenden Code ist z. B. die Variable `←y` eine kompilierte
lokale Variable, die in den beiden Programmen `BELOW` und `ABOVE` verwendet
werden kann.

```rpl
« ←y " is negative" + »
'BELOW' STO
« ←y " is positive" + »
'ABOVE' STO

« → ←y 'IFTE(←y<0;BELOW;ABOVE)' »
'Incompatible' STO
-33 Incompatible

@ Expecting "'←y' is negative"
@ HP50G: "-33 is negative"
```

Begründung dafür, dass sie nicht unterstützt werden: Sie wirken wie eine komplexe
Nicht-Lösung für ein einfaches Nicht-Problem und fördern einen schlechten
Programmierstil. Das obige Beispiel lässt sich mit benutzerdefinierten
Funktionen ganz einfach wie folgt umschreiben:

```rpl
« → y « y " is negative" + » »
'BELOW' STO
« → y « y " is positive" + » »
'ABOVE' STO

« → y 'IFTE(y<0;BELOW(y);ABOVE(y))' »
'Compatible' STO
-33 Compatible

@ Expecting "-33 is negative"
```

## Volumen eines Zylinders

Die folgenden Programme berechnen aus dem Radius `r` und der Höhe `h` eines
Zylinders dessen Gesamtoberfläche nach der Gleichung `ACyl=2·π·R↑2+2·π·R·H`. Wir
verwenden die symbolische Konstante `Ⓒπ`, die wir mit der Funktion `→Num` in ihren
Zahlenwert umwandeln.

Der folgende Code speichert das Programm in der Variablen `ACyl` und übergibt dann
die Werte für `R` und `H` in Ebene 1 bzw. 2 des Stacks. In den Beispielen
verwenden wir `R=2_m` und `H=3_m`.

Siehe auch den Eintrag [Zylinder](#cylinder) in der Gleichungsbibliothek.

### ACyl: RPN-Stil

Der folgende Code berechnet die Zylinderoberfläche mit *Stack-RPN-Anweisungen*,
d. h. durch direkte Bearbeitung der Werte auf dem Stack. Dieser Ansatz kommt den
traditionellen HP-Rechnern am nächsten.

```rpl
« Duplicate Rot + * 2 * Ⓒπ →Num * »
'ACyl' Store

3_m 2_m ACyl
@ Expecting 62.83185 30718 m↑2
```

### ACyl: Mit globalen Variablen

Die folgende Implementierung berechnet die Zylinderoberfläche mit
*RPN-Anweisungen* und globalen Variablen zum Speichern von `R` und `H`. Das
Ergebnis speichert sie dann in einer globalen Variablen namens `A`, und zwar mit
dem Befehl `Copy`, der das Ergebnis vom Stack in die globale Variable `A` kopiert,
ohne es vom Stack zu entfernen.

Globale Variablen sind selten am effizientesten, haben aber den Vorteil, dass Ein-
und Ausgaben des Programms für die spätere Verwendung erhalten bleiben. Das kann
nützlich sein, wenn diese Werte wertvoll sind und aufbewahrt werden sollen.

```rpl
«
  'R' Store 'H' Store
  2 Ⓒπ →Num * r * r H + *
  'A' Copy
»
'ACyl' Store

3_m 2_m ACyl
@ Expecting 62.83185 30718 m↑2
```

Globale Variablen bleiben nach der Programmausführung im aktuellen Verzeichnis
erhalten. Sie lassen sich mit `{ r H A } Purge` löschen.

Außerdem kann man den in `R` gespeicherten Wert mit `r` abrufen. Anders als der
HP50G unterscheidet DB48x standardmäßig nicht zwischen Groß- und Kleinschreibung.
Wer das Verhalten des HP50G bevorzugt, bei dem `r` und `R` verschieden sind,
setzt das Flag `DistinguishSymbolCase`.

Zudem ist `R` auch der Name einer [eingebauten Konstanten](#r-constant). Existiert
keine globale Variable dieses Namens, wird `R` als diese Konstante interpretiert,
sofern man nicht das Flag `ExplicitConstants` setzt. Das entspricht dem Verhalten
des HP50G bei Konstanten wie `e` oder `π`. Anders als bei Variablen spielt bei
Konstanten die Groß-/Kleinschreibung immer eine Rolle. Zum Beispiel ist `ⒸG` die
Gravitationskonstante, `Ⓒg` dagegen die Fallbeschleunigung auf der Erde.


### ACyl: Mit algebraischen Ausdrücken

Das folgende Beispiel berechnet die Zylinderoberfläche mit einem *algebraischen
Ausdruck* und globalen Variablen. Algebraische Ausdrücke können Programme leichter
lesbar machen, da die Operationen normalen mathematischen Ausdrücken ähneln.

```rpl
« 'r' Store 'H' Store
'2*Ⓒπ*r*(r+H)' →Num 'A' Copy »
'ACyl' Store

3_m 2_m ACyl
@ Expecting 62.83185 30718 m↑2
```

### ACyl: Mit lokalen Variablen

Das folgende Beispiel berechnet die Zylinderoberfläche mit *lokalen Variablen*,
mit denen sich derselbe Wert leichter mehrfach verwenden lässt, und das deutlich
schneller als mit globalen Variablen. Ansonsten verwendet der Code normale
RPN-Anweisungen.

```rpl
« → H R « 2 Ⓒπ →Num * R * R H + * » »
'ACyl' Store

3_m 2_m ACyl
@ Expecting 62.83185 30718 m↑2
```

Bei der Deklaration lokaler Variablen entspricht die Reihenfolge der Argumente der
Reihenfolge, in der sie in der Befehlszeile eingegeben werden, nicht der
Reihenfolge auf dem Stack. Hier geben wir zuerst `H` und dann `R` ein, d. h. `R`
liegt in Ebene 1 und `H` in Ebene 2 des Stacks, dennoch müssen wir die
Schreibweise `→ H R` statt `→ R H` verwenden. Das ist die umgekehrte Reihenfolge
wie bei den `Store`-Befehlen, die wir für globale Variablen verwendet haben.

### ACyl: Lokale algebraische Ausdrücke

Das folgende Beispiel berechnet die Zylinderoberfläche mit *lokalen Variablen*
zusammen mit einem *algebraischen Ausdruck*.

```rpl
« → H R '2*→Num(Ⓒπ)*R*(R+H)' »
'ACyl' Store

3_m 2_m ACyl
@ Expecting 62.83185 30718 m↑2
```


## Tests und bedingte Strukturen

Mit Befehlen und Verzweigungsstrukturen können Programme Fragen stellen und
Entscheidungen treffen. *Vergleichsfunktionen* und *logische Funktionen* prüfen,
ob bestimmte Bedingungen vorliegen. *Bedingte Strukturen* und *bedingte Befehle*
treffen anhand der Testergebnisse Entscheidungen.

### Bedingungen prüfen

Ein Test ist ein algebraischer Ausdruck oder eine Befehlsfolge, die ein
Testergebnis auf den Stack legt. Ein Testergebnis ist entweder `True` oder
`False`. Alternativ wird ein von null verschiedener Zahlenwert als `True` und der
Zahlenwert null als `False` interpretiert.

Hinweis: Das ist ein Unterschied zu HP-Rechnern, bei denen ein Test `0` oder `1`
liefert.

#### Einen Test in ein Programm aufnehmen

Tests lassen sich in Stack- oder in algebraischer Syntax eingeben.

Für die Stack-Syntax gibt man die beiden Argumente und dann den Testbefehl ein.

```rpl
2 3 >
@ Expecting False
```

Für die algebraische Syntax gibt man den Testausdruck zwischen Hochkommas ein:

```rpl
'2<3'
@ Expecting True
```

Testergebnisse verwendet man oft in bedingten Strukturen, um festzulegen, welche
Klausel der Struktur ausgeführt wird. Bedingte Strukturen werden unter
[Bedingte Strukturen und Befehle verwenden](#using-conditional-structures-and-commands)
beschrieben.


### Vergleichsfunktionen

Vergleichsfunktionen vergleichen zwei Objekte und sind am bequemsten über das
`TestsMenu` (🟦 _3_) erreichbar:

* `=`: Gleichheit der Werte
* `==`: Gleichheit der Darstellung
* `≠`: Ungleichheit der Werte
* `<`: kleiner als
* `≤`: kleiner als oder gleich
* `>`: größer als
* `≥`: größer als oder gleich
* `Same`: Identität der Objekte

In Stack-Syntax ist die Vergleichsreihenfolge `level2` *Test* `level1`, wobei
*Test* die Vergleichsfunktion ist und `level2` und `level1` für die Werte in den
Stack-Ebenen 2 und 1 stehen. In algebraischen Ausdrücken steht der Test zwischen
den beiden Werten, z. B. `'X<5'`.

Alle Vergleichsbefehle liefern `True` oder `False`; bei Verwendung als Test, etwa
im Befehl `IFTE`, werden von null verschiedene Zahlenwerte jedoch als `True` und
der Zahlenwert null als falsch interpretiert. Der folgende Code interpretiert z. B.
`42` als `True` und `0+0ⅈ` als `False`.

```rpl
IF 42 THEN
    'IFTE(0+0ⅈ;"KO";"OK")' EVAL
ELSE
    "WRONG!"
END
@ Expecting "OK"
```

Alle Vergleiche außer `Same` liefern Folgendes:

* Ist keines der Objekte ein algebraischer Ausdruck oder Name, wird `True`
  geliefert, wenn beide Objekte vom selben Typ sind und ihre Werte der Operation
  entsprechend vergleichbar sind, andernfalls `False`. Listen, Arrays und Texte
  werden lexikographisch verglichen. Programme können nur mit `==` oder `Same`
  verglichen werden; Ordnungsvergleiche brechen mit `Bad argument type` ab.
* Ist ein Objekt ein algebraischer Ausdruck oder Name und das andere ein
  algebraischer Ausdruck, ein Name oder eine Zahl, liefert der Befehl einen
  Ausdruck, der ausgewertet werden muss, um ein Testergebnis auf Basis des
  Zahlenwerts zu erhalten. Diese Auswertung erfolgt automatisch, wenn der
  entstehende Ausdruck als Test in einer bedingten Anweisung wie
  `IF THEN ELSE END` verwendet wird.

Zum Beispiel liefert `'X' 5 <` den Ausdruck `'X<5'`:

```rpl
'X' 5 <
@ Expecting 'X<5'
```

Ist `6` in `X` gespeichert, ergibt die Auswertung `False`:

```rpl
X=6
'X' 5 < EVAL
@ Expecting False
```

Innerhalb einer bedingten Anweisung erfolgt diese Auswertung automatisch:

```rpl
X=6
IF 'X' 5 > THEN "OK" ELSE "KO" END
@ Expecting "OK"
```

### Gleichheitsvergleiche

Drei Funktionen prüfen, ob zwei Objekte gleich sind: `=`, `==` und `same`. Sie
spielen etwas unterschiedliche Rollen für unterschiedliche Anwendungsfälle.

Innerhalb eines algebraischen Ausdrucks erzeugt `=` eine Gleichung, die im Löser
oder in `Isol` verwendet werden kann, wird aber (anders als bei HP-Rechnern) auch
als numerische Gleichheit ausgewertet. Das gilt etwa für `'sin X=0.5'`. Der Befehl
`==` schließlich dient für nicht numerische Vergleiche.

In der Befehlszeile erzeugt `=` ein [Zuweisungsobjekt](#assignment), z. B. `X=6`;
das ist eine DB48x-Erweiterung von RPL, die insbesondere in den Beispielen der
[Gleichungsbibliothek](#gleichungsbibliothek) verwendet wird.

Die Funktion `=` prüft die Gleichheit der *Werte* zweier Objekte, unabhängig von
ihrer Darstellung. Diese Operation verwendet man typischerweise, wenn einen der
mathematische Aspekt der Gleichheit interessiert. Zum Beispiel gelten eine
Ganzzahl und eine Dezimalzahl mit demselben Wert bei `=` als gleich.

```rpl
'1=1.'
@ Expecting True
```

Die Funktion `==` prüft dagegen die Gleichheit der *Darstellung* zweier Objekte,
d. h. ob zwei Objekte dieselbe interne Struktur haben. Diese Funktion
unterscheidet zwei Objekte unterschiedlichen Typs, auch wenn ihr Zahlenwert gleich
ist.

```rpl
'1==1.'
@ Expecting False
```

Die Funktion `same` schließlich prüft die *Identität* zweier Objekte. Sie
unterscheidet sich von `==` dadurch, dass sie nicht einmal versucht, Namen
auszuwerten.

```rpl
2 'A' STO
2 'B' STO
'A' 'B' == EVAL
'A==B' EVAL
'A' 'B' SAME EVAL
3 →List
@ Expecting { True True False }
```

#### Gleichheit: Unterschiede zu HP

Der Operator `=` von DB48x unterscheidet sich von HP-Rechnern, die `=` nur zum
Bilden von Gleichungen verwenden. Daher liefert `2=3` bei DB48x `False`, wird beim
HP50G aber zu `2=3` ausgewertet und mit `→Num` zu `-1` (d. h. `2-3`). Bei
Zahlenwerten verhält sich `=` bei DB48x ungefähr wie `==` beim HP50G, z. B. liefert
`1=1.` den Wert `True`, so wie `1==1.` beim HP50G `1` liefert.

Der Vergleich `==` von DB48x entspricht ungefähr `SAME`, wertet aber Namen aus.
Anders gesagt: `A==B` liefert `True`, wenn die Variablen `A` und `B` identische
Objekte enthalten, während `SAME(A,B)` `False` liefert, weil die Namen
verschieden sind.


### Logische Funktionen verwenden

Logische Funktionen liefern ein Testergebnis auf Basis der Ergebnisse eines oder
zweier zuvor ausgeführter Tests. Diese Funktionen interpretieren jedes
*von null verschiedene numerische Argument* als wahres Ergebnis, mit der wichtigen
Ausnahme, dass die Operation bitweise erfolgt, wenn beide Argumente Ganzzahlen
sind. Bei Ganzzahlen ohne Basis [weicht das von HP-Rechnern ab](#auswertung) und
kann mit dem Flag `TruthLogicForIntegers` geändert werden.

* `and` liefert nur dann `True`, wenn beide Argumente wahr sind
* `or` liefert `True`, wenn eines oder beide Argumente wahr sind
* `xor` liefert `True`, wenn genau eines der Argumente wahr ist, aber nicht beide
* `not` liefert `True`, wenn sein Argument falsch ist
* `nand` liefert das `not` von `and`
* `nor` liefert das `not` von `and`
* `implies` liefert `True`, wenn `not` das erste Argument `or` das andere gilt
  (d. h. wenn das erste Ergebnis das andere logisch impliziert)
* `equiv` liefert das `not` von `xor`, d. h. es liefert genau dann `True`, wenn
  die beiden Argumente logisch äquivalent sind.
* `excludes` liefert `True`, wenn das erste wahr ist und `not` das zweite, d. h.
  wenn das erste Ergebnis das zweite ausschließt.

`AND`, `OR` und `XOR` verknüpfen zwei Testergebnisse. Ist z. B. `4` in `Y`
gespeichert, liefert `Y 8 < 5 AND` den Wert `True`. Zuerst liefert `Y 8 <` den Wert
`True`, dann entfernt `AND` `True` und `5` vom Stack, interpretiert beide als wahre
Ergebnisse und legt `True` auf den Stack.

```rpl
Y=4
Y 8 < 5 AND
@ Expecting True
```

`NOT` liefert die logische Umkehrung eines Testergebnisses. Ist z. B. `1` in `X`
und `2` in `Y` gespeichert, liefert `X Y < NOT` den Wert `False`:

```rpl
X=1 Y=2
X Y < NOT
@ Expecting False
```

`AND`, `OR` und `XOR` lassen sich in algebraischen Ausdrücken als Infixfunktionen
verwenden; der folgende Code liefert z. B. `True`:

```rpl
'3<5 XOR 4>7'
@ Expecting True
```

`NOT` lässt sich in algebraischen Ausdrücken als Präfixfunktion verwenden.
Der folgende Code liefert z. B. `False`:

```rpl
Z=2
'NOT(Z≤4)'
@ Expecting False
```

### Logische Funktionen auf Ganzzahlen

Bei Ganzzahlen oder Zahlen mit Basis als Eingabe wirken logische Operationen
bitweise, wobei jedes gesetzte Bit als `True` und jedes gelöschte Bit als `False`
interpretiert wird.

Im folgenden Beispiel wirkt die Operation `Xor` z. B. Bit für Bit:

```rpl
16#32 16#F24 XOR
@ Expecting #F16₁₆
```

Mit binären Operationen wird das deutlicher sichtbar:

```rpl
                 2#11 0010
           2#111 0010 0100 XOR
@ Expecting #111 0001 0110₂
```

Sofern das Flag `TruthLogicForIntegers` nicht gesetzt ist, gilt das auch für
ganzzahlige Werte:

```rpl
42 7 XOR
@ Expecting 45
```

## Objekttypen prüfen

Der Befehl `Type` nimmt ein beliebiges Objekt als Argument und liefert eine Zahl,
die dessen Objekttyp bezeichnet. Man findet ihn im `ObjectsMenu` (🟦 _-_) auf dem
Softkey _Type_ (_F2_).

### Detaillierte DB48x-Typen

Im detaillierten DB48x-Typmodus (`DetailedTypes`) ist der gelieferte Wert ein
negativer Wert, der jeden DB48x-Typ eindeutig bezeichnet. Zum Beispiel:

```rpl
DetailedTypes
"Hello" TYPE
@ Expecting -3
```

### HP-kompatible Typen

Im HP-Kompatibilitätsmodus (`CompatibleTypes`) ist der gelieferte Wert eine
positive Ganzzahl, die dem Wert der HP-Implementierung von RPL entspricht und
möglicherweise verschiedene DB48x-Typen unter derselben Nummer zusammenfasst. Zum
Beispiel:

```rpl
CompatibleTypes
"Hello" TYPE
@ Expecting 2
```

Eine Liste der gelieferten Werte findet sich in der Beschreibung des Befehls
`Type`.

### Typnamen

Der Befehl `TypeName` ist ein reiner DB48x-Befehl, der einen Text liefert, der den
Typ beschreibt. Zum Beispiel:

```rpl
"Hello" TYPENAME
@ Expecting "text"
```

Mit `TypeName` lässt sich Code leichter lesbar machen.

Man findet `TypeName` im `ObjectsMenu` (🟦 _-_) auf dem Softkey _TypeName_ (_F3_).


## Bedingte Strukturen und Befehle

Mit *bedingten Strukturen* kann ein Programm anhand von Testergebnissen eine
Entscheidung treffen.

Mit *bedingten Befehlen* führt man einen Wahr-Zweig oder einen Falsch-Zweig aus,
die jeweils aus einem *einzelnen* Befehl oder Objekt bestehen.

Diese bedingten Strukturen und Befehle befinden sich im `TestsMenu` (🟦 _3_):

* Struktur `IF…THEN…END`
* Struktur `IF…THEN…ELSE…END`
* Struktur `CASE…END`
* Befehl `IFT` (if-then)
* Funktion `IFTE` (if-then-else)

### Die Struktur IF…THEN…END

Die Syntax dieser Struktur lautet:
`IF` *Testklausel* `THEN` *Wahr-Zweig* `END`

```rpl
Condition='1<2'
IF Condition THEN Success END
@ Expecting 'Success'
```

`IF…THEN…END` führt die Befehlsfolge im *Wahr-Zweig* nur aus, wenn die
*Testklausel* einen wahren Wert ergibt, d. h. `True` oder einen von null
verschiedenen Zahlenwert. Die Testklausel kann eine Befehlsfolge sein, z. B.
`A B <`, oder ein algebraischer Ausdruck, z. B. `'A<B'`. Ist die *Testklausel* ein
algebraischer Ausdruck, wird sie *automatisch ausgewertet* – `→NUM` oder `EVAL`
ist nicht nötig.

`IF` beginnt die *Testklausel*, die ein Testergebnis auf dem Stack hinterlässt.
`THEN` entfernt das Testergebnis gedanklich vom Stack. Ist der Wert `True` oder ein
von null verschiedener Zahlenwert, wird der *Wahr-Zweig* ausgeführt. Andernfalls
wird die Programmausführung nach `END` fortgesetzt.

Um `IF…THEN…END` in ein Programm einzugeben, wählt man das `TestsMenu` (🟦 _3_)
und dann den Befehl _IfThen_ (🟨 _F1_).

### Der Befehl IFT

Der Befehl `IFT` nimmt zwei Argumente entgegen: ein *Testergebnis* in Ebene 2 und
ein Objekt als *Wahr-Zweig* in Ebene 1. Ist das *Testergebnis* wahr, wird das
Objekt des *Wahr-Zweigs* ausgeführt:

```rpl
Condition='2<3'
Condition Success IFT
@ Expecting 'Success'
```

Andernfalls werden die beiden Argumente vom Stack entfernt:

```rpl
Condition='2>3'
Success
Condition Failure IFT
@ Expecting 'Success'
```

Um `IFT` in ein Programm einzugeben, wählt man das `TestsMenu` (🟦 _3_) und dann
den Befehl _IFT_ (🟨 _F5_).


### Die Struktur IF…THEN…ELSE…END

Die Syntax dieser Struktur lautet:
`IF` *Testklausel* `THEN` *Wahr-Zweig* `ELSE` *Falsch-Zweig* `END`

```rpl
Condition='1<2'
IF Condition THEN Success END
@ Expecting 'Success'
```

`IF…THEN…END` führt entweder die Befehlsfolge des *Wahr-Zweigs* aus, wenn die
*Testklausel* `True` oder ein von null verschiedener Zahlenwert ist, oder den
*Falsch-Zweig*, wenn die *Testklausel* `False` oder der Zahlenwert null ist. Ist
die *Testklausel* ein algebraischer Ausdruck, wird sie automatisch ausgewertet.

die Befehlsfolge im *Wahr-Zweig* nur aus, wenn die
*Testklausel* einen wahren Wert ergibt, d. h. `True` oder einen von null
verschiedenen Zahlenwert. Die Testklausel kann eine Befehlsfolge sein, z. B.
`A B <`, oder ein algebraischer Ausdruck, z. B. `'A<B'`. Ist die *Testklausel* ein
algebraischer Ausdruck, wird sie *automatisch ausgewertet* – `→NUM` oder `EVAL`
ist nicht nötig.

`IF` beginnt die *Testklausel*, die ein Testergebnis auf dem Stack hinterlässt.
`THEN` entfernt das Testergebnis gedanklich vom Stack. Ist der Wert `True` oder ein
von null verschiedener Zahlenwert, wird der *Wahr-Zweig* ausgeführt. Andernfalls
wird die Programmausführung nach `END` fortgesetzt.

Um `IF…THEN…ELSE…END` in ein Programm einzugeben, wählt man das `TestsMenu`
(🟦 _3_) und dann den Befehl _IfElse_ (🟨 _F2_).

### Die Funktion IFTE

Der Befehl `IFTE` nimmt drei Argumente entgegen: ein *Testergebnis* in Ebene 3,
ein Objekt als *Wahr-Zweig* in Ebene 2 und einen *Falsch-Zweig* in Ebene 1. Er
kann auch in einem algebraischen Ausdruck als
`'IFTE(test-result;true-clause;false-clause)' eingegeben werden.

Ist das *Testergebnis* `True` oder eine von null verschiedene Zahl, wird das Objekt
des *Wahr-Zweigs* ausgeführt und auf dem Stack belassen:

```rpl
Condition='2<3'
Condition Success Failure IFTE
@ Expecting 'Success'
```

Andernfalls werden die Argumente vom Stack entfernt, und das Objekt des
*Falsch-Zweigs* wird ausgeführt und auf dem Stack belassen:

```rpl
Condition='2>3'
Condition Failure Success IFTE
@ Expecting 'Success'
```

In einem algebraischen Ausdruck wird `IFTE` als Funktion verwendet, die ihr
zweites Argument liefert, wenn die Bedingung im ersten Argument `True` oder eine
von null verschiedene Zahl ist:

```rpl
'IFTE(0<1;Success;Failure)'
@ Expection 'Success'
```

Ist die Bedingung `False` oder die Zahl null, liefert die Funktion `IFTE` ihr
drittes Argument:

```rpl
'IFTE(0.0;Failure;Success)'
@ Expection 'Success'
```

Um `IFTE` in ein Programm einzugeben, wählt man das `TestsMenu` (🟦 _3_) und dann
den Befehl _IFTE_ (🟨 _F6_).
