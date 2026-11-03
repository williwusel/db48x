# Operationen mit symbolischen Ausdrücken

## ↑Match

Musterabgleich aufwärts und [Umschreiben des Ausdrucks](#umschreiben-von-ausdrücken),
beginnend mit den innersten Teilausdrücken. Dieser Ansatz eignet sich gut für
Vereinfachungen: Ein bei einem Durchlauf vereinfachter Teilausdruck ist ein
einfacheres Argument seines übergeordneten Ausdrucks, der sich dadurch weiter
vereinfachen lässt.

`Expr` { `From` `To` } ▶ `Expr` `Count`
`Expr` { `From` `To` `Cond` } ▶ `Expr` `Count`

Das erste Argument `Expr` ist der umzuformende Ausdruck.

Das zweite Argument ist eine Liste mit dem abzugleichenden Muster `From`,
dem Ersetzungsmuster `To`
und einer optionalen Bedingung `Cond` für das Muster.


## ↓Match

Musterabgleich abwärts und [Umschreiben des Ausdrucks](#umschreiben-von-ausdrücken),
beginnend mit dem äußersten Ausdruck. Dieser Ansatz eignet sich gut zum
Ausmultiplizieren bzw. Erweitern: Ein bei einem Durchlauf von `↓Match`
erweiterter Ausdruck enthält zusätzliche Teilausdrücke, die weiter erweitert
werden können.

`Expr` { `From` `To` } ▶ `Expr` `Count`
`Expr` { `From` `To` `Cond` } ▶ `Expr` `Count`

Das erste Argument `Expr` ist der umzuformende Ausdruck.

Das zweite Argument ist eine Liste mit dem abzugleichenden Muster `From`,
dem Ersetzungsmuster `To`
und einer optionalen Bedingung `Cond` für das Muster.

## Umschreiben von Ausdrücken

Operationen wie `↑Match` und `↓Match` wenden beliebige Umformungen auf
algebraische Ausdrücke an. Die Funktionsweise ähnelt der von HP-Rechnern, es gibt
aber wichtige Unterschiede, die durch Flags gesteuert werden.

Erstens können Muster Platzhalter (Wildcards) enthalten, die durch den
entsprechenden Teilausdruck im abgeglichenen `Expr` ersetzt werden.

* Bei HP-Rechnern müssen Platzhalternamen mit `&` beginnen, und nur optionale
  externe Bedingungen können steuern, was passt und was nicht.

* Bei DB48X wirkt standardmäßig jeder Name im Muster als Platzhalter, und `&`
  bezeichnet eine bestimmte Variable, d. h. `&A` passt nur auf die Variable
  namens `A`.

Begründung: Der Standardansatz von DB48X erleichtert das Schreiben von
Umformungsregeln für die üblichen Fälle, zumal das Zeichen `&` auf der Tastatur
des Rechners etwas schwerer zu erreichen ist. Es wird angenommen, dass man selten
Muster schreibt, die auf eine bestimmte Variable passen sollen, also einen
Ausdruck nur ersetzt, wenn er sich auf `X`, aber nicht auf `Y` bezieht. Das
HP-Verhalten lässt sich mit dem Flag `ExplicitWildcards` wiederherstellen.

Eine weitere Erweiterung in DB48X ist, dass der Anfangsbuchstabe von
Variablennamen eine Bedeutung hat:

* `a`, `b` und `c` stehen für numerische Konstanten wie reelle oder ganzzahlige Werte.
* `i`, `j` sind nicht negative ganzzahlige Werte, die null sein und das Ergebnis
  einer Berechnung sein können, d. h. `3-3` passt.
* `k`, `l`, `m` sind positive ganzzahlige Werte ungleich null, die das Ergebnis
  einer Berechnung sein können, d. h. `3-2` passt.
* `n`, `o`, `p` sind Symbole oder Namen wie `'ABC'`.
* `u`, `v`, `w` sind eindeutige Terme, d. h. Terme, die in einem Ausdruck nicht
  mehr als einmal vorkommen können.
* Namen mit kleinem Anfangsbuchstaben müssen sortiert sein, sodass `x+y` auf
  `A+B` passt, aber nicht auf `B+A`.

Ein weiterer wichtiger Unterschied: Bei HP-Rechnern ist die Anzahl der
Umschreibungen von Teilausdrücken unabhängig von Flag `-100` (schrittweiser
CAS-Modus) auf einen einzigen Durchlauf begrenzt, während DB48X die Anwendung
standardmäßig wiederholt (das lässt sich durch Setzen von
`StepByStepAlgebraResults` oder alternativ durch Löschen von Flag `-100` ändern).

Daraus ergibt sich der letzte wichtige Unterschied. Bei HP-Rechnern liefern
`↑Match` und `↓Match` in der ersten Stack-Ebene entweder `0` oder `1`, um
anzuzeigen, ob eine Ersetzung stattgefunden hat. Bei DB48X wird die Anzahl der
ersetzten Teilausdrücke geliefert, die größer als 1 sein kann.


Beispiele:
* `'A+B+0' {'X+0' 'X' } ↓Match` liefert `'A+B' 1`
* `'A+B+C' { 'X+Y' 'Y-X' } ↓Match` liefert `'C-(B-A)' 2`
* `'(A+B)^3' { 'X^N' 'X*X^(N-1)' } ↓Match` liefert `(A+B)*(A+B)^2`.


## Isolate

Variable isolieren: Liefert einen Ausdruck, der den Ausdruck in Stack-Ebene 2 so
umstellt, dass die in Stack-Ebene 1 angegebene Variable „isoliert“ wird (nach ihr
aufgelöst).

Zum Beispiel ergibt `A+1=sin(X+B)+C' 'X' ISOL` den Ausdruck `X=sin⁻¹(A-C+1)+2·i1·π-B`.

Ist das Flag `PrincipalSolution` nicht gesetzt, kann der Ergebnisausdruck
nummerierte Variablen wie `i1` als Parameter enthalten. Variablen, die mit `i`
beginnen, stehen für beliebige ganze Zahlen mit Vorzeichen, Variablen, die mit `n`
beginnen, für beliebige natürliche Zahlen und Variablen, die mit `s` beginnen,
für beliebige Vorzeichen.

Lässt sich der Ausdruck nicht umstellen, etwa weil er Funktionen ohne bekannte
Umkehrfunktion enthält, meldet der Befehl `Unable to isolate`.


## Quote

Liefert ein Objekt unausgewertet (in Anführungszeichen).

`Obj` `Quote` → `QuotedObj`

Das Ergebnis ist ein algebraischer Ausdruck, der `Obj` unausgewertet enthält.
Damit lassen sich unausgewertete Namen oder Formeln als Argumente übergeben, z. B.
beim Aufbau symbolischer Funktionen oder wenn ein CAS-Befehl seine Parameter
nicht vorzeitig auswerten darf.

`5` `QUOTE` → `'5'`
`'A+B'` `QUOTE` → `'A+B'` (unverändert, wenn bereits in Anführungszeichen)

`Quote` ist vor allem in algebraischen Ausdrücken nützlich:

```rpl
@ Create an ArcLen commnand
@ Note that the HP50G ARM erroneously lacks ∫ at end of the program
@ We changed the names compared to ARM example because DB48x is case-insensitive,
@ and START..END or VAR would cause a syntax error with original example names.
« → arcstart arcend arcexpr arcvar
  « arcstart arcend arcexpr arcvar ∂ SQ 1 + SQRT arcvar ∫ »
» 'ArcLen' STO

@ Evaluate the result numerically in radians
'ArcLen(0,π,QUOTE(SIN(X)),QUOTE(X))'
RAD →Decimal DEG
@ Expecting 3.82019 77890 3
```

Wegen der Regeln für die Auswertung lokaler Namen ist `Quote` jedoch seltener nötig als auf HP-Rechnern. Man betrachte folgendes Beispiel:

```rpl
@ Example program
« → A B C 'A+B*C' » 'MyFn' STO

@ Evaluation of MyFn with symbolic names
'MyFn(X;Y;Z)' EVAL

@ Evaluation of MyFn with expressions
'MyFn(X+1;Y-1;Z*2)' EVAL

@ Store a numerical value in X
42 'X' STO

@ Evaluation of MyFn without quotes will evaluate X
'MyFn(X+1;Y-1;Z*2)' EVAL

@ Evaluation of MyFn with quote will not evaluate X
'MyFn(Quote(X+1);Y-1;Z*2)' EVAL

4 →List
@ Expecting { 'X+Y·Z' 'X+1+(Y-1)·(Z·2)' '43+(Y-1)·(Z·2)' 'X+1+(Y-1)·(Z·2)' }
```

## Derivative

Berechnet die Ableitung eines Ausdrucks. Die algebraische Syntax für `∂` lautet `'∂name(expr)'`. Zum Beispiel berechnet `'∂x(sin(2*x^2)'` den Ausdruck `4*X*cos(2*X^2)`.

Beim Ableiten einer benutzerdefinierten Funktion namens `F` erzeugt DB48X `F′`
als Namen der Ableitungsfunktion. Das unterscheidet sich von HP-Rechnern, die
`d1F` verwenden würden. Hat `F` mehrere Parameter, wird die partielle Ableitung
nach dem ersten Argument als `F′₁` bezeichnet, die partielle Ableitung nach dem
zweiten Argument als `F′₂` usw.

Bei eingebauten Funktionen ohne bekannte Ableitung, etwa `GAMMA`, meldet DB48X
den Fehler `Unknown derivative`. Das unterscheidet sich von HP-Rechnern, die in
diesem Fall eine Funktion `d1GAMMA` erzeugen würden.

Das Verhalten der HP-Ableitungsfunktion `∂` hängt davon ab, ob sie in einem
algebraischen Objekt steht (schrittweises Ableiten) oder in Stack-Syntax
verwendet wird (vollständiges Ableiten). Die DB48X-Variante leitet unabhängig von
der verwendeten Syntax immer vollständig ab.

Laut _HP50G Advanced Reference Manual_ setzt `∂` die Werte globaler Variablen
ein. Enthält `Y` z. B. `X+3*X^2`, sollte `'Y' 'X' ∂` den Ausdruck `1+6*X` liefern.
Tatsächlich liefert es `0`, sofern man `Y` nicht zuvor auswertet. DB48X
entspricht dem tatsächlichen Verhalten des HP50G und nicht dem dokumentierten.
Für das dokumentierte Verhalten den Ausdruck vor dem Ableiten auswerten.


## AutoSimplify

Aktiviert die automatische Vereinfachung numerischer Teilausdrücke nach den
üblichen Rechenregeln. Nach Ausführen von `AutoSimplify` wird `'X+0'` zu `'X'`
ausgewertet und '`X*1-B*0'` ebenfalls zu `'X'`.

Die gegenteilige Einstellung ist [NoAutoSimplify](#noautosimplify)

## NoAutoSimplify

Deaktiviert die automatische Vereinfachung numerischer Teilausdrücke nach den
üblichen Rechenregeln. Nach Ausführen von `NoAutoSimplify` werden Gleichungen
wie `'X+0'` oder `X*1-B*0` bei der Auswertung nicht mehr vereinfacht.

Die gegenteilige Einstellung ist [AutoSimplify](#autosimplify)


## SymbolicResults

Aktiviert die Erzeugung symbolischer Ergebnisse, im Gegensatz zu
`NumericalResults`. Zum Beispiel liefert `2 3 /` mit `SymbolicResults` das
exakte Ergebnis `2/3` statt einer numerischen Näherung wie `0.66667`.

## NumericalResults

Aktiviert die Erzeugung numerischer Ergebnisse, im Gegensatz zu
`SymbolicResults`. Zum Beispiel liefert `2 3 /` bei gesetztem Flag die numerische
Näherung `0.66667` statt des exakten Ergebnisses `2/3`.


## FinalAlgebraResults

Wendet algebraische Regeln wiederholt auf symbolische Ausdrücke an, bis sich durch ihre Anwendung nichts mehr ändert.


## StepByStepAlgebraResults

Wendet algebraische Regeln schrittweise auf symbolische Ausdrücke an.

## ListExpressionNames

Listet alle in einem Ausdruck oder Polynom verwendeten Variablen auf, lässt das
ursprüngliche Objekt auf dem Stack und liefert das Ergebnis als Array.
Die Namen sind absteigend nach Länge und bei gleicher Länge alphabetisch
sortiert.

`'A*Foo*G(X;Y;cos Z)`  ▶ `'A*Foo*G(X;Y;cos Z)` `[ Foo A G X Y Z ]`
`'(U_V)=(I_A)*(R_Ω)'`  ▶ `'(U_V)=(I_A)*(R_Ω)'` `[ I R U ]`

Als DB48X-Erweiterung funktioniert dieser Befehl auch für Programme, Listen und
Arrays. Eine weitere Erweiterung ist der Befehl `ExpressionVariables`, der
gegebenenfalls auch die den Variablen zugeordneten Einheiten liefert. Der Befehl
`LName` liefert nur die Namen ohne zugehörige Einheit.


## ExpressionVariables

Listet alle in einem Ausdruck oder Polynom verwendeten Variablen auf und liefert
das Ergebnis als Liste.
Die Namen sind absteigend nach Länge und bei gleicher Länge alphabetisch
sortiert.
Enthält der Ausdruck Einheiten, werden diese in der Ergebnisliste mitgeliefert.

`'A*Foo*G(X;Y;cos Z)`  ▶ `{ Foo A G X Y Z }`
`'(U_V)=(I_A)*(R_Ω)'`  ▶ `{ (I_A) (R_Ω) (U_V) }`

Dies ist eine Variante des HP-Befehls `LNAME`, die sich in Programmen etwas
bequemer verwenden lässt.

## RULEAPPLY1
Eine Regel abgleichen und nur einmal auf einen Ausdruck anwenden


## TRIGSIN
Vereinfachen, indem `cos(x)²` durch `1-sin(x)²` ersetzt wird

Dieser Befehl wendet den trigonometrischen Pythagoras an, um Ausdrücke so
umzuschreiben, dass Kosinusquadrate durch Sinusquadrate ersetzt werden. Dadurch
wird im Ausdruck `sin` gegenüber `cos` bevorzugt.

`'cos(X)^2'` ▶ `'1-(sin X)²'`
`'cos(A+B)^2'` ▶ `'1-(sin(A+B))²'`


## ALLROOTS
Potenzen mit rationalen Exponenten so erweitern, dass alle Wurzeln berücksichtigt werden


## CLISTCLOSEBRACKET


## RANGE
Eine Fallliste von Ganzzahlen im angegebenen Bereich erzeugen.


## ASSUME
Bestimmte Annahmen über eine Variable auf einen Ausdruck anwenden.

## PartFrac

Zerlegt eine rationale Funktion der aktuellen Algebravariablen in
Partialbrüche. Das Argument muss ein Quotient von Polynomen in dieser Variablen
sein (mit numerischen Koeffizienten).

```rpl
'1/(X^2-1)' PartFrac
@ Expecting '¹/₂÷(x-1)+-¹/₂÷(x+1)'
```

 Ist der Bruch unecht, wird der Polynomanteil gesondert geliefert, gefolgt von
der Summe der echten Bruchterme.

```rpl
'1/(X*(X-1))' PartFrac
@ Expecting '(x-1)⁻¹+-1÷x'
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'PartialFractions(1/(X*(X-1)))'
@ Expecting '1÷(x-1)+-1÷x'
```

Mit `ComplexResults` werden irreduzible Faktoren in lineare Terme mit komplexen
Nennern zerlegt. Ohne `ComplexResults` bleiben irreduzible quadratische Faktoren
als Terme der Form `(A·X+B)/(X^2+…)` erhalten.

Siehe auch: `Expand`, `Collect`, `ToPolynomial`, `AlgebraVariable`

## AlgebraConfiguration

Reservierter Name für das Verzeichnis der aktuellen Algebra-Konfiguration.

Der Befehl `AlgebraConfiguration` bietet Zugriff auf das Verzeichnis, in dem die
aktuelle Konfiguration des Computeralgebrasystems (CAS) gespeichert ist.
Dieses Verzeichnis enthält Einstellungen und Variablen für symbolische
Berechnungen. Existiert noch kein Konfigurationsverzeichnis, wird bei Bedarf
eines angelegt. Das Konfigurationsverzeichnis ist in der globalen Variablen
namens `AlgebraConfiguration` gespeichert.

## AlgebraVariable

Ruft die aktuelle CAS-Algebravariable ab (HP-50G `VX` / `RCLVX`).

Der Befehl `AlgebraVariable` liefert die aktuelle Variable, die für die
Auswertung von Polynomen und für symbolische Berechnungen verwendet wird.
Ist keine Variable gesetzt, ist der Standardwert `X`.
Die Variable wird im Verzeichnis `AlgebraConfiguration` gespeichert.

Schreibweisen: `VX`, `RclVX`, `RCLVX`, `ⓧ`.

## ToPolynomial

Wandelt ein algebraisches Objekt in ein Polynom um.

`X` ▶ `Poly`

* Ist `X` bereits ein Polynom, wird es unverändert zurückgegeben.
* Ist `X` ein Array oder eine Liste von Koeffizienten in absteigender
  Gradreihenfolge, wird ein Polynom in der aktuellen `AlgebraVariable` gebildet
  (dasselbe Format wie bei `PRoot` und `PCoef` im Modus
  [CompatiblePolynomials](#compatiblepolynomials)).
* Andernfalls wird `X` als Ausdruck behandelt und nach Möglichkeit zu einem
  Polynom ausmultipliziert.

```rpl
[ 1 2 -25 -26 120 ] ToPolynomial
@ Expecting x↑4+2·x↑3-25·x↑2-26·x+120
```

Mit `ToArray` erhält man den Koeffizientenvektor zurück. Zum
Standard-Ergebnistyp von `PCoef` siehe
[NewStylePolynomials](#newstylepolynomials).

## FromPolynomial

Wandelt ein Polynom in einen gewöhnlichen Ausdruck um.

`Poly` ▶ `Expr`

Schreibt das Polynom in normaler Infix-Schreibweise um (Summen und Produkte von
Potenzen). Variablennamen und Reihenfolge der Terme folgen der internen
Polynomdarstellung. Die Umkehrung ist `ToPolynomial`.

## StoreAlgebraVariable

Speichert die aktuelle CAS-Algebravariable (HP-50G `STOVX`).

Der Befehl `StoreAlgebraVariable` legt die Variable fest, die für die Auswertung
von Polynomen und für symbolische Berechnungen verwendet wird.
Die Variable muss ein Symbol in Anführungszeichen sein (z. B. `'X'`).
Die Variable wird im Verzeichnis `AlgebraConfiguration` gespeichert.

Schreibweisen: `StoVX`, `STOVX`, `Storeⓧ`.

## Equation

Definiert eine Gleichung zur Verwendung beim Lösen oder Integrieren.
Dies wird in der Regel als Name einer Variablen verwendet und kann mit den Befehlen `RcEQ` (Gleichung abrufen) und `StEQ` (Gleichung speichern) bearbeitet werden.


## StEq

Speichert einen Ausdruck in der Variablen `Equation`.

Der Befehl `StEq` speichert einen Ausdruck, ein Polynom oder eine Gleichung in
der reservierten Variablen `Equation`.
Gespeichert werden kann eine einzelne Gleichung oder eine Liste von Gleichungen.
Alle gespeicherten Gleichungen müssen vom Typ Ausdruck, Polynom oder Gleichung
sein. Die gespeicherte Gleichung wird vom Lösermenü und anderen
gleichungsbezogenen Befehlen verwendet.

## RcEq

Ruft einen Ausdruck aus der Variablen `Equation` ab.

Der Befehl `RcEq` ruft die aktuell gespeicherte Gleichung aus der Variablen
`Equation` ab. Ist keine Gleichung gespeichert, wird der Fehler
`EQ variable not found` gemeldet. Die abgerufene Gleichung kann weiter bearbeitet
oder gelöst werden.

## NextEq

Durchläuft die Gleichungen in der Variablen `Equation`, falls diese eine Liste ist.

Der Befehl `NextEq` durchläuft die Gleichungen, wenn die Variable `Equation` eine
Liste von Gleichungen enthält. Er rotiert die Gleichungen in der Liste, sodass
die nächste Gleichung zur aktuellen wird. Das ist nützlich, wenn man mit mehreren
Gleichungen arbeitet und sie nacheinander lösen möchte, siehe
`MultipleEquationsSolver`.

## EvalEq

Wertet die aktuelle Gleichung aus.

Der Befehl `EvalEq` wertet die aktuell gespeicherte Gleichung aus.

Bei Gleichungen (Ausdrücken mit `=`) werden beide Seiten ausgewertet, und es wird
eine Gleichung mit beiden ausgewerteten Seiten geliefert, wobei die rechte Seite
eine Summe sein kann, die sie an die linke Seite angleicht:

```rpl
'A+1=B^2' STEQ
A=3 B=4 EVALEQ {} +
@ Expecting { '4=16-12' }
```

Andere Ausdrücke werden normal ausgewertet:

```rpl
'A+1-B^2' STEQ
A=3 B=4 EVALEQ {} +
@ Expecting { -12 }
```

## Where

Führt eine Ersetzung durch und wertet den entstehenden Ausdruck aus.

Der Befehl `Where` führt symbolische Ersetzungen in Ausdrücken durch.
Er nimmt einen Ausdruck und eine Ersetzungsregel (oder eine Liste von Regeln)
entgegen und wendet die Ersetzung an. Ersetzungen können als Gleichungen oder als
Liste angegeben werden.

In Gleichungsform werden Variablen, die der linken Seite der Gleichung
entsprechen, durch den Ausdruck auf der rechten Seite ersetzt:

```rpl
'sin(Z)=2*(Z-1)^2' 'Z=3-A' Where {} +
@ Expecting { 'sin(3-A)=2·(3-A-1)↑2' }
```

Gleichungen lassen sich in algebraischer Form verwenden und leicht verketten:

```rpl
'sin(Z)=2*(Z-A)^2|Z=3-A|A=B^3-1'
@ Expecting 'sin(3-(B↑3-1))=2·(3-(B↑3-1)-(B↑3-1))↑2'
```

In Listenform werden die an ungeraden Positionen der Liste angegebenen Variablen
durch den Ausdruck an der jeweils folgenden geraden Position ersetzt:

```rpl
'sin(Z)=2*(Z-1)^2' { Z '3-A' A 'B^3' } Where {} +
@ Expecting { 'sin(3-B↑3)=2·(3-B↑3-1)↑2' }
```
