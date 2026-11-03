# Numerische Löser

## NUMINT
Numerische Integration (adaptives Simpson-Verfahren)


## Zeros

Findet die verschiedenen Nullstellen eines Ausdrucks in einer Variablen.

`'Expr'` `'Var'` ▶ `{ Zeros }`

`'Expr'` kann ein algebraischer Ausdruck, eine Gleichung oder ein Polynom in der
Variablen `'Var'` sein. Gleichungen wie `'X+1=X^2'` werden vor dem Lösen in die
Differenz ihrer beiden Seiten umgewandelt. `'Var'` muss der in Anführungszeichen
gesetzte Name einer im Ausdruck vorkommenden Variablen sein.

```rpl
'Zeros(X^3-X^2-8*X+12;X)'
@ Expecting { -3 2 }
```

`Zeros` versucht nach Möglichkeit symbolische Ergebnisse zu liefern:

```rpl
'A*X^2+B*X+C' 'X' Zeros
@ Expecting { '(-B+√(B²-4·A·C))÷(2·A)' '(-B-√(B²-4·A·C))÷(2·A)' }
```

`Zeros` findet unabhängige Nullstellen in den Faktoren eines Produkts:

```rpl
'zeros(sin(x)*cos(x);x)'
@ Expecting { 'π÷2+s1·(π÷2)+2·i2·π' 's3·(π÷2)+2·i4·π' }
```

Sind bei der Nullstellensuche von Polynomen `SymbolicResults` und `AutoSimplify`
gesetzt, rundet `Zeros` numerische Ergebnisse nach Möglichkeit zu Brüchen und
Quadratwurzeln. Komplexe Ergebnisse liefert `Zeros` nur, wenn `ComplexResults`
gesetzt ist.

```rpl
ComplexResults 'Zeros(x^2+3;x)' Eval  RealResults
@ Expecting { '√ 3'ⅈ -'√ 3'ⅈ }
```


## Root

Findet die Nullstelle (Lösung) einer Gleichung oder eines Gleichungssystems.

'Expr' 'Var' 'Guess' ▶ 'Solution'

Der Befehl `Root` nimmt einen Ausdruck oder eine Gleichung `Expr`, eine Variable
`Var` und einen Startwert (Schätzwert) `Guess` entgegen und sucht einen Wert von
`Var`, der den Ausdruck zu null macht bzw. die Gleichung erfüllt.

Um zum Beispiel den Wert von `x` zu finden, bei dem `sin(x)` in der Nähe von
`1.5_°` gleich `cos(x)/3` ist, verwendet man:

```rpl
'sin(x)=cos(x)/3'
'x' 0.5_° ROOT
@ Expecting x=18.43494 88229 °
```

### Schätzbereich

Der Startwert `Guess` kann als Liste oder Vektor mit zwei Werten angegeben
werden; dann wertet der Algorithmus zuerst diese beiden Werte aus. Andernfalls
wertet er zuerst den Startwert und einen Wert in dessen Nähe aus.


### Mehrere Variablen

Anders als bei HP-Rechnern kann der DB48x-Befehl `Root` nach mehreren Variablen
auflösen und übernimmt damit die Rolle des Befehls `Root`, des
_Mehrgleichungslösers_ (Multiple Equation Solver) und des Befehls `MROOT`. Der
Befehl `MROOT`, der die Variable `Eq` verwendet, bleibt aus Kompatibilitätsgründen
verfügbar.

Der Befehl `Root` ist adaptiv. Wenn möglich, wechselt er in den Modus des
Mehrgleichungslösers und löst eine Variable nach der anderen.

### Mehrgleichungslöser

Lassen sich die Gleichungen einzeln nacheinander lösen, verwendet der Befehl
`Root` den Mehrgleichungslöser, um sie der Reihe nach zu lösen.

Im folgenden Code kann der Mehrgleichungslöser z. B. zuerst mit der zweiten
Gleichung nach `y` und dann nach `x` auflösen. In beiden Fällen kann er mit dem
Befehl `Isolate` einen exakten Ausdruck für die Lösung ermitteln.

```rpl
{ 'sin(x)=y' '7*y^3=2' } { x y } { 0 0 } ROOT
@ Expecting { x=41.19575 8315 ° y=0.65863 37560 08 }
```

### Jacobi-Löser

Lassen sich die Gleichungen nicht einzeln lösen, berechnet der Befehl `Root` die
Jacobi-Matrix der eingegebenen Gleichungen und löst damit das System iterativ.
Das ist nötig, wenn zwischen den Variablen über die Gleichungen hinweg eine
gegenseitige Abhängigkeit („Übersprechen“) besteht.

Um zum Beispiel die Koordinaten der Schnittpunkte zweier Kreise zu bestimmen,
kann man folgenden Code verwenden:

```rpl
[ 'X^2+Y^2=1' '(X-1)^2+Y^2=1' ] [ X Y ] [ 0 0 ] ROOT
@ Expecting [ X=0.5 Y=0.86602 54037 84 ]
```


### Algebraisches Isolieren

Wenn möglich, versucht der numerische Löser mit dem Befehl `Isolate` schneller
und genauer zu Ergebnissen zu kommen, indem er einen exakten symbolischen
Ausdruck für die Lösung verwendet. Gesteuert wird dies durch das Flag
`SymbolicSolver`.


### Umgang mit Einheiten

Gibt man für den Startwert eine Einheit an, berechnet der Rechner das Ergebnis
in dieser Einheit.

Im obigen Beispiel war der Startwert in Grad angegeben. Andernfalls hinge das
Ergebnis vom Winkelmodus ab, z. B. im Modus `Radians`:

```rpl
RAD
'sin(x)=cos(x)/3'
'x' 0.5 ROOT
@ Expecting x=0.32175 05543 97
```

### Algebraic form

Anders als bei der HP-Version kann `ROOT` als algebraische Funktion verwendet
werden, mit einer Syntax ähnlich der im algebraischen Modus des HP50G.

Das vorige Beispiel lässt sich in algebraischer Form so schreiben:

```rpl
'ROOT(sin(x)=cos(x)/3;x;1.5_°)'
EVAL
@ Expecting x=18.43494 88229 °
```

### (Un-)Genauigkeit des Lösers

Die gewünschte Genauigkeit ergibt sich aus der Einstellung `SolverImprecision`
relativ zur aktuellen Einstellung `Precision`, sodass der Löser früher anhalten
kann. So bedeutet der Standardwert `6` für `SolverImprecision` zusammen mit der
standardmäßigen 24-stelligen `Precision`, dass der Löser höchstens 18 Stellen
Genauigkeit anstrebt (24-6). Wie bei HP-Rechnern kann die Lösungsgenauigkeit
abhängig von den Anzeigeeinstellungen weiter verringert werden.

Das folgende Beispiel findet etwa eine „Lösung“ von `1/x=0`, sobald die
gewünschte Genauigkeit erreicht ist:

```rpl
NumericalSolver
'ROOT(1/x;x;1)' EVAL
SymbolicSolver
@Expect: :x:1.10008 77783 66101 93099 87⁳18
```

### Aktualisierung globaler Variablen

Unabhängig davon, ob der Löser eine Lösung gefunden hat, aktualisiert `Root` die
Zielvariable mit dem nächstliegenden bisher gefundenen Wert. Wurde keine Lösung
gefunden, enthält die globale Variable den Wert, an dem der berechnete Wert am
nächsten bei null lag; meist liegt dieser nahe an einem lokalen Extremum.


### Komplexe Lösungen finden

Ist der Startwert der Variablen eine komplexe Zahl, durchsucht die DB48X-Version
von `ROOT` die komplexe Ebene nach Lösungen. Dies ist eine Erweiterung gegenüber
den HP-Implementierungen von RPL.

So lässt sich z. B. eine komplexe Nullstelle der folgenden Gleichung finden:
```rpl
'ROOT((X-5)²+3;X;0+0ⅈ)'
@ Expecting X=5+1.73205 08075 7ⅈ
```

### Unterschiede zu HP-Rechnern

Da der Algorithmus zur Nullstellensuche in DB48X ein anderer ist, gibt es keine
Garantie, dass der numerische Löser dieselbe Lösung findet wie HP-Rechner.

Laut HP50G Advanced Reference Manual meldet `ROOT` einen Fehler, wenn keine
Lösung gefunden wird. Experimentell liefern HP-Rechner jedoch stillschweigend
ein Extremum, während DB48X anzeigt, dass keine Lösung gefunden wurde. Der
folgende Code liefert z. B. auf dem HP48SX oder HP50G einen Wert nahe 5, auf
DB48X dagegen einen Fehler, wobei die Variable `X` einen Wert nahe 5 enthält.

```rpl
@ Expecting "DB48X"
IFERR
 'sq(X-5)+3' 'X' 0 ROOT
THEN
 "DB48X"
ELSE
 "HP50G"
END
```

Als Erweiterung der HP-Implementierung kann `ROOT` Gleichungssysteme mit
mehreren Variablen lösen, indem es eine Gleichung nach der anderen löst – eine
programmierbare Variante dessen, was das HP50G Advanced Reference Manual den
Multiple Equation Solver nennt (Befehle `MINIT`, `MITM` und `MSOLVR`).

## Solving Menu Solve Key

Ein Variablenname gefolgt von „?“ löst das Gleichungssystem nach der
betreffenden Variablen auf.

## Solving Menu Recall Key

Ein Variablenname gefolgt von ▶ ruft den Wert der betreffenden Gleichung ab.
Der Wert wird als Zuweisung zurückgegeben.

## Solving Menu Store Key

Ein Variablenname mit vorangestelltem ▶ speichert den Wert der betreffenden
Gleichung. Der gespeicherte Wert wird als Zuweisung auf den Stack gelegt.

## MultipleEquationsSolver

Löst ein System aus mehreren Gleichungen simultan.

## MultipleVariablesSolver

Löst ein Gleichungssystem nach mehreren Variablen auf.

Auf dem HP50G dient `MSlv` speziell zum Lösen von Gleichungssystemen.
Bei DB48x verhält es sich fast genau wie `Root`, lässt aber zusätzlich zum
Ergebnis die Gleichungen und Variablenlisten auf dem Stack.

```rpl
RAD
[ 'sin(x)+y' 'x+sin(y)=1' ] [x y] [0 0] MSLV
"" + + +
@ Expecting "[ 'sin x+y' 'x+sin y=1' ][ x y ][ x=1.82384 11261 1 y=-0.96815 46361 75 ]"
```

Da `Root` bei DB48x mehr Eingabeformen akzeptiert und automatisch erkennt, wann
[Systeme simultaner Gleichungen](#jacobi-löser) zu lösen sind, funktioniert
`MSLV` in den vom HP50G akzeptierten Fällen, akzeptiert aber auch weitere von
`Root` akzeptierte Eingaben, z. B. einzelne Variablen, und profitiert vom
symbolischen Lösen mit `isol` (was im folgenden Beispiel zu einer Winkeleinheit
im Ergebnis führt):

```rpl
DEG
'sin(x)=0.3' x 0 MSLV
@ Expecting x=17.45760 31237 °
```
