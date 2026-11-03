# Operationen mit Matrizen und Vektoren

## →Array

Befehl „Stack zu Array“: Liefert einen Vektor oder eine Matrix, gebildet aus
einzelnen Elementen auf dem Stack und einer Dimensionsangabe.

Ist das Argument auf dem Stack ein Polynom, liefert `→Array` dessen
Koeffizientenvektor in absteigender Gradreihenfolge (dasselbe Format, das `PRoot`
und `PCoef` im Modus [CompatiblePolynomials](#compatiblepolynomials) verwenden).
So erhält man üblicherweise die Koeffizienten aus einem `PCoef`-Ergebnis im Modus
[NewStylePolynomials](#newstylepolynomials). Außer dem Polynom werden keine
Stack-Elemente verbraucht.

Ist die Dimension als positive Ganzzahl angegeben, liefert `→Array` einen Vektor
aus der angegebenen Anzahl einzelner Elemente.

```rpl
x y z 3 →Array
@ Expecting [ 'x' 'y' 'z' ]
```

Die Anzahl der Elemente kann auch als Liste oder Array mit einer oder zwei
positiven Ganzzahlen angegeben werden. Enthält sie ein Element, liefert `→Array`
einen Vektor:

```rpl
1.2 3.4 5.6 { 2.5 } →Array
@ Expecting [ 3.4 5.6 ]
```

Enthält die Liste zwei Elemente, ist das erste die Anzahl der Zeilen, das zweite
die Anzahl der Spalten. Die Elemente des Ergebnis-Arrays sind zeilenweise auf
den Stack zu legen.

```rpl
1 2 3 4 5 6 [ 2 3 ] →Array
@ Expecting [[ 1 2 3 ] [ 4 5 6 ]]
```

## Array→

Befehl „Array zu Stack“: Nimmt ein Array und liefert seine Elemente als einzelne
Werte. Liefert außerdem eine Liste der Dimensionen des Arrays.

Ist das Argument ein Vektor, werden die Elemente so auf den Stack gelegt, dass
das erste am höchsten im Stack und das letzte in der zweiten Stack-Ebene liegt.

```rpl
[ 1 2 3 ] Array→ + + +
@ Expecting { 1 2 3 3 }
```

Ist das Argument eine Matrix, werden die Elemente zeilenweise auf den Stack gelegt:

```rpl
[[1 2 3][4 5 6]] Array→ + + + + + +
@ Expecting { 1 2 3 4 5 6 2 3 }
```

## →Columns

Zerlegt ein Array in Spaltenvektoren

Ist die Eingabe ein Vektor, liefert `→Columns` die einzelnen Elemente.

```rpl
[ 1 2 3 ] →Columns
4 →List
@ Expecting { 1 2 3 3 }
```

Ist die Eingabe eine Matrix, liefert `→Columns` die einzelnen Spalten.

```rpl
[[ 1 2 3 ][ 4 5 6 ]] →Columns
4 →List
@ Expecting { [ 1 4 ] [ 2 5 ] [ 3 6 ] 3 }
```



## COL+

Befehl „Spalten einfügen“: Fügt Spalten in ein vorhandenes Array ein. Der Befehl
`COL+` nimmt drei Argumente entgegen:
* ein Eingabe-Array bzw. eine Eingabeliste, in das/die die Spalten eingefügt werden
* die einzufügenden Spalten
* die Einfügeposition

Ist die Eingabe eine Matrix, können die Spalten ein einzelner Vektor sein:

```rpl
[[ 1 2 3 ] [ 4 5 6 ]]  @ Input matrix
[ 22 33 ]              @ Column to insert
2                      @ Insertion position
COL+
@ Expecting [[ 1 22 2 3 ] [ 4 33 5 6 ]]
```

oder eine Matrix mit derselben Zeilenzahl:

```rpl
[[ 1 2 3 ] [ 4 5 6 ]]  @ Input matrix
[ [22 33 ] [ 44 55 ] ] @ Columns to insert
2                      @ Insertion position
COL+
@ Expecting [[ 1 22 33 2 3 ] [ 4 44 55 5 6 ]]
```

Ist die Eingabe ein Vektor, können die Spalten ein einzelner Wert sein:

```rpl
[ 1 2 3 ]  @ Input vector
4          @ Value to insert
2          @ Insertion position
COL+
@ Expecting [ 1 4 2 3 ]
```

Die Spalten können auch ein weiterer Vektor sein:

```rpl
[ 1 2 3 ]  @ Input vector
[ 4 5 ]    @ Values to insert
2          @ Insertion position
COL+
@ Expecting [ 1 4 5 2 3 ]
```


## COL-

Befehl „Spalten löschen“: Löscht eine oder mehrere Spalten aus einem Array.

Der Befehl `COL-` nimmt ein Eingabe-Array und einen Spaltenindex entgegen und
liefert in Ebene 2 das Array ohne die angegebene Spalte und in Ebene 1 die
entfernte Spalte als Vektor.

```rpl
[[11 12 13 14 15 16]
 [21 22 23 24 25 26]
 [31 32 33 34 35 36]]
3 COL-
2 →List
@ Expecting { [[ 11 12 14 15 16 ] [ 21 22 24 25 26 ] [ 31 32 34 35 36 ]] [ 13 23 33 ] }
```

Mehrere Spalten lassen sich entfernen, indem man die erste und die Anzahl der zu
entfernenden Spalten angibt. Ebene 1 enthält dann die entfernten Spalten als
Matrix.

```rpl
[[11 12 13 14 15 16]
 [21 22 23 24 25 26]
 [31 32 33 34 35 36]]
[ 3 2 ] COL-
2 →List
@ Expecting { [[ 11 12 15 16 ] [ 21 22 25 26 ] [ 31 32 35 36 ]] [[ 13 14 ] [ 23 24 ] [ 33 34 ]] }
```

Ist die Eingabe ein Vektor, enthält Ebene 1 das entfernte Element.
Ein Index außerhalb des Arrays führt zum Fehler `Bad argument value`.

## Columns→

Befehl „Spalten zu Matrix“: Wandelt eine Folge von Spaltenvektoren und eine
Spaltenanzahl in eine Matrix mit diesen Spalten um bzw. eine Folge von Zahlen
und eine Elementanzahl in einen Vektor mit diesen Zahlen als Elementen.

```rpl
[ 1 2 ]
[ 4 5 ]
[ 7 8 ]
3 Columns→
@ Expecting [[ 1 4 7 ] [ 2 5 8 ]]
```

Sind die einzelnen Werte keine Arrays, wird ein Vektor erzeugt:

```rpl
1 2 3 4
4 Columns→
@ Expecting [ 1 2 3 4 ]
```

Sind nicht alle Vektoren gleich lang, entspricht die Zeilenzahl des von
`Columns→` gelieferten Arrays der maximalen Länge aller Eingabevektoren, und die
fehlenden Elemente werden mit `0` aufgefüllt.

```rpl
[ 1     ]
[ 2 3 4 ]
[ 5 6   ]
3 Columns→
@ Expecting [[ 1 2 5 ] [ 0 3 6 ] [ 0 4 0 ]]
```


## →Rows

Zerlegt ein Array in Zeilenvektoren

Ist die Eingabe ein Vektor, liefert `→Rows` die einzelnen Elemente.

```rpl
[ 1 2 3 ] →Rows
4 →List
@ Expecting { 1 2 3 3 }
```

Ist die Eingabe eine Matrix, liefert `→Rows` die einzelnen Zeilen.

```rpl
[[ 1 2 3 ][ 4 5 6 ]] →Rows
3 →List
@ Expecting { [ 1 2 3 ] [ 4 5 6 ] 2 }
```



## ROW+

Befehl „Zeilen einfügen“: Fügt Zeilen in ein vorhandenes Array ein. Der Befehl
`ROW+` nimmt drei Argumente entgegen:
* ein Eingabe-Array bzw. eine Eingabeliste, in das/die die Zeilen eingefügt werden
* die einzufügenden Zeilen
* die Einfügeposition; sie kann um eins hinter der letzten Zeile liegen, um anzuhängen

Ist die Eingabe eine Matrix, können die Zeilen ein einzelner Vektor sein:

```rpl
[[ 1 2 3 ] [ 4 5 6 ]]  @ Input matrix
[ 22 33 44 ]           @ Row to insert
2                      @ Insertion position
ROW+
@ Expecting [[ 1 2 3 ] [ 22 33 44 ] [ 4 5 6 ]]
```

oder eine Matrix mit derselben Spaltenzahl:

```rpl
[[ 1 2 3 ] [ 4 5 6 ]]                @ Input matrix
[ [ 22 33 44 ] [ 55 66 77 ] ]        @ Rows to insert
3                                    @ Insertion position
ROW+
@ Expecting [[ 1 2 3 ] [ 4 5 6 ] [ 22 33 44 ] [ 55 66 77 ]]
```

Ist die Eingabe ein Vektor, können die Zeilen ein einzelner Wert sein:

```rpl
[ 1 2 3 ]  @ Input vector
4          @ Value to insert
2          @ Insertion position
ROW+
@ Expecting [ 1 4 2 3 ]
```

Die Zeilen können auch ein weiterer Vektor sein:

```rpl
[ 1 2 3 ]  @ Input vector
[ 4 5 ]    @ Values to insert
2          @ Insertion position
ROW+
@ Expecting [ 1 4 5 2 3 ]
```

## ROW-

Befehl „Zeilen löschen“: Löscht eine oder mehrere Zeilen aus einem Array.

Der Befehl `ROW-` nimmt ein Eingabe-Array und einen Zeilenindex entgegen und
liefert in Ebene 2 das Array ohne die angegebene Zeile und in Ebene 1 die
entfernte Zeile.

```rpl
[[11 12 13 14 15 16]
 [21 22 23 24 25 26]
 [31 32 33 34 35 36]]
3 ROW-
2 →List
@ Expecting { [[ 11 12 13 14 15 16 ] [ 21 22 23 24 25 26 ]] [ 31 32 33 34 35 36 ] }
```

Mehrere Zeilen lassen sich entfernen, indem man die erste und die Anzahl der zu
entfernenden Zeilen angibt. Ebene 1 enthält dann die entfernten Zeilen als
Matrix.

```rpl
[[11 12 13 14 15 16]
 [21 22 23 24 25 26]
 [31 32 33 34 35 36]]
[ 2 2 ] ROW-
2 →List
@ Expecting { [[ 11 12 13 14 15 16 ]] [[ 21 22 23 24 25 26 ] [ 31 32 33 34 35 36 ]] }
```

Ist die Eingabe ein Vektor, enthält Ebene 1 das entfernte Element.
Ein Index außerhalb des Arrays führt zum Fehler `Bad argument value`.

## Rows→

Befehl „Zeilen zu Matrix“: Wandelt eine Folge von Zeilenvektoren und eine
Zeilenanzahl in eine Matrix mit diesen Zeilen um bzw. eine Folge von Zahlen und
eine Elementanzahl in einen Vektor mit diesen Zahlen als Elementen.

```rpl
[ 1 2 ]
[ 4 5 ]
[ 7 8 ]
3 Rows→
@ Expecting [[ 1 2 ] [ 4 5 ] [ 7 8 ]]
```

Sind die einzelnen Werte keine Arrays, wird ein Vektor erzeugt:

```rpl
1 2 3 4
4 Rows→
@ Expecting [ 1 2 3 4 ]
```

Sind nicht alle Vektoren gleich lang, entsteht ein nicht rechteckiges Array.
Anders als bei `Rows→` werden fehlende Elemente nicht mit `0` aufgefüllt.

```rpl
[ 1     ]
[ 2 3 4 ]
[ 5 6   ]
3 Rows→
@ Expecting [[ 1 ] [ 2 3 4 ] [ 5 6 ]]
```

## TODIAG
Diagonalelemente aus einer Matrix entnehmen


## FROMDIAG
Eine Matrix mit den gegebenen Diagonalelementen erzeugen



## AXL
Eine Matrix in eine Liste umwandeln und umgekehrt


## BASIS
Vektoren finden, die eine Basis des durch die Matrix dargestellten Unterraums bilden


## CHOLESKY
Cholesky-Zerlegung einer Matrix durchführen


## ColumnNorm
Spaltennorm (Einsnorm) einer Matrix


## RowNorm
Zeilennorm (Unendlichnorm) einer Matrix


## Norm

Euklidische Norm eines Vektors oder einer Matrix


## ConstantArray

Liefert ein konstantes Array, d. h. ein Array, dessen Elemente alle denselben
Wert haben.

Der konstante Wert ist ein Objekt aus Argument 2/Ebene 1. Das Ergebnis ist
entweder ein neues Array oder ein vorhandenes Array, dessen Elemente durch die
Konstante ersetzt werden, je nach Objekt in Argument 1/Ebene 2.

* Neues Array anlegen: Enthält Ebene 2 eine Liste mit einer oder zwei
  Ganzzahlen, liefert `CON` ein neues Array. Enthält die Liste eine einzelne
  Ganzzahl `n`, liefert `CON` einen konstanten Vektor mit `n` Elementen. Enthält
  sie zwei Ganzzahlen `n` und `m`, liefert `CON` eine konstante Matrix mit `n`
  Zeilen und `m` Spalten.

* Elemente eines vorhandenen Arrays ersetzen: Enthält Ebene 2 ein Array, liefert
  `CON` ein Array gleicher Dimensionen, dessen Elemente alle gleich der
  Konstanten sind.

* Enthält Ebene 2 einen Namen, muss dieser eine Variable bezeichnen, die eine
  gültige Eingabe für `con` enthält, etwa ein Array. In diesem Fall wird der
  Inhalt der Variablen durch den von `CON` erzeugten Wert ersetzt

`n` `k` ▶ `[ k ... k ]`

`{ n }` `k` ▶ `[ k ... k ]`

`{ n m }` `k` ▶ `[ [ k ... k ] [ k ... k ] ... [ k ... k ] ]`

`[ vec ]` `k` ▶ `[ k ... k]`

`[ [ mat ] ]` `k` ▶ `[ [ k ... k ]]`

`'name'` `k` ▶



## Cond
Konditionszahl einer Matrix bezüglich der Spaltennorm


## Cross
Kreuzprodukt von Vektoren


## CSWP
Vertauscht zwei Spalten in einem Array oder Vektor. Der Befehl `CSWP` nimmt ein
Array und zwei Spaltennummern entgegen.

Ist die Eingabe ein Vektor, werden die Elemente an den angegebenen Indizes
miteinander vertauscht, ähnlich wie bei `RSWP`.

```rpl
[11 22 33 44 55] 2 3 CSWP
@ Expecting [ 11 33 22 44 55 ]
```

Ist die Eingabe ein Array mit mehr als einer Dimension, werden die Spalten an den
angegebenen Indizes miteinander vertauscht:

```rpl
[[ 11 12 13 14 ]
 [ 21 22 23 24 ]
 [ 31 32 33 34 ]]
1 4 CSWP
@ Expecting [[ 14 12 13 11 ] [ 24 22 23 21 ] [ 34 32 33 31 ]]
```

Als Erweiterung gegenüber der HP-Implementierung funktioniert der Befehl auch mit
Listen.

```rpl
{ { "A" 2 } { "C" 4 "X" } }
1 2 CSWP
@ Expecting { { 2 "A" } { 4 "C" "X" } }
```

## Determinant

Berechnet die Determinante einer Matrix

## DOT

Skalarprodukt (inneres Produkt) von Vektoren


## EGV


## EGVL
Eigenwerte einer Matrix berechnen


## GRAMSCHMIDT


## HADAMARD
Entsprechende Elemente einer Matrix multiplizieren


## HILBERT
Eine symbolische Hilbert-Matrix erzeugen


## IBASIS
Eine Basis des Durchschnitts zweier Vektorräume finden


## IdentityMatrix

Befehl „Einheitsmatrix“: Liefert eine Einheitsmatrix, also eine quadratische
Matrix, deren Diagonalelemente gleich 1 und deren übrige Elemente gleich 0 sind.

Je nach Argument ist das Ergebnis entweder eine neue quadratische Matrix oder
eine vorhandene quadratische Matrix, deren Elemente durch die der Einheitsmatrix
ersetzt werden.

* Neue Matrix anlegen: Ist das Argument eine Ganzzahl `n`, wird eine neue reelle
  Einheitsmatrix mit `n` Zeilen und `n` Spalten geliefert.

* Elemente einer vorhandenen Matrix ersetzen: Ist das Argument eine quadratische
  Matrix, wird eine Einheitsmatrix gleicher Dimensionen geliefert.

* Einheitsmatrix zu einem Vektor erzeugen: Ist das Argument ein Vektor mit `n`
  Elementen, wird eine Einheitsmatrix mit `n` Zeilen und `n` Spalten erzeugt.

* Ist das Argument ein Name, muss dieser eine Variable bezeichnen, die eine der gültigen Eingaben enthält. In diesem Fall wird sie durch das Ergebnis ersetzt.


`n`  ▶ `IDN(n)`

`{ n }` ▶ `IDN(n)`

`{ n n }`  ▶ `IDN(n)`

`[ n-vec ]` ▶ `IDN(n)`

`[[ nxn-mat ]]` ▶ `IDN(n)`

`'name'` ▶


## IMAGE
Eine Basis des Bildes einer linearen Abbildung finden


## ISOM


## JORDAN


## KER
Eine Basis des Kerns einer linearen Abbildung finden


## LQ


## LSQ


## LU

LU-Zerlegung nach Crout mit Spaltenpivotisierung (partieller Pivotisierung) für
eine quadratische Matrix `A`.

Liefert `L`, `U` und eine Permutationsmatrix `P`, sodass `P·A = L·U`.
`L` ist eine untere Dreiecksmatrix, `U` eine obere Dreiecksmatrix mit Einsen auf
der Diagonalen, und `P` hält die bei der Pivotisierung vorgenommenen
Zeilenvertauschungen fest.

`M` → `L` `U` `P`

```rpl
[[-1 2 5][3 1 -2][7 6 5]] LU 3 →List
@ Expecting { [[ 7 0 0 ] [ -1 2 ⁶/₇ 0 ] [ 3 -1 ⁴/₇ -1 ]] [[ 1 ⁶/₇ ⁵/₇ ] [ 0 1 2 ] [ 0 0 1 ]] [[ 0 0 1 ] [ 1 0 0 ] [ 0 1 0 ]] }
```

Siehe auch: `REF`, `RREF`, `QR`, `DET`, `INV`, `LSQ`.


## MAD


## MKISOM


## PMINI
Minimalpolynom einer Matrix


## QR
QR-Zerlegung einer Matrix


## RANK
Rang einer Matrix


## RandomMatrix

Liefert ein Array mit zufälligen ganzzahligen Werten zwischen -9 und 9.


## RCI
Eine Zeile mit einer Konstanten multiplizieren


## RCIJ
Eine Zeile mit einer Konstanten multiplizieren und zu einer anderen Zeile addieren


## RDM
Dimensionen eines Arrays ändern


## REF
Bringt eine Matrix mit dem Gaußschen Eliminationsverfahren auf Zeilenstufenform
(obere Dreiecksform). Erfordert symbolische Ergebnisse.

`M` `REF` → `M'`

Siehe auch: `RREF`, `RREFP`.


## RREF
Bringt eine Matrix mit dem Gauß-Jordan-Verfahren vollständig auf reduzierte
Zeilenstufenform. Bei einer erweiterten Systemmatrix wird der Koeffizientenblock
zur Einheitsmatrix, und die zusätzliche Spalte enthält die Lösung. Erfordert
symbolische Ergebnisse.

`M` `RREF` → `M'`

```rpl
[[3 4 5][5 6 7]] RREF
@ Expecting [[ 1 0 -1 ] [ 0 1 2 ]]
```

Siehe auch: `REF`, `RREFP`.


## RREFP
Reduzierte Zeilenstufenform mit Pivotliste. Liefert die Pivotwerte und eine
Matrix, deren Koeffizientenblock diagonal, aber nicht unbedingt auf 1 skaliert
ist. DB48X verwendet `RREFP`, weil bei Befehlen Groß-/Kleinschreibung keine Rolle
spielt und der HP50G-Name `rref` mit `RREF` kollidieren würde. Erfordert
symbolische Ergebnisse.

`M` `RREFP` → `{ pivots }` `M'`

```rpl
[[2 1][3 4]] RREFP 2 →List
@ Expecting { { 10 5 } [[ 10 0 ] [ 0 5 ]] }
```

Siehe auch: `RREF`, `REF`, `RREFMOD`.


## RREFMOD
Modulare reduzierte Zeilenstufenform (Reduktion modulo dem aktuellen CAS-Modul).
Erfordert symbolische Ergebnisse.


## EchelonFormKeepLastColumn

Ist dies gesetzt, reduzieren `RREF` und `RREFP` den Koeffizientenblock, lassen
die letzte Spalte aber unnormiert. Die letzte Spalte wird dennoch durch die
Zeilenoperationen auf dem Rest der Matrix aktualisiert. Das gegenteilige Flag
ist `EchelonFormReduceLastColumn`.

Dies entspricht dem HP50G-System-Flag −126.

## EchelonFormReduceLastColumn

Ist dies gesetzt, reduzieren `RREF` und `RREFP` den Koeffizientenblock einschließlich der letzten Spalte. Das gegenteilige Flag ist `EchelonFormKeepLastColumn`.

## RSD
Residuum R=B-A*X' eines Systems A*X=B


## RSWP
Vertauscht zwei Zeilen in einem Array oder Vektor. Der Befehl `RSWP` nimmt ein
Array und zwei Zeilennummern entgegen.

Ist die Eingabe ein Vektor, werden die Elemente an den angegebenen Indizes
miteinander vertauscht, ähnlich wie bei `CSWP`.

```rpl
[11 22 33 44 55] 2 3 RSWP
@ Expecting [ 11 33 22 44 55 ]
```

Ist die Eingabe ein Array mit mehr als einer Dimension, werden die Zeilen an den
angegebenen Indizes miteinander vertauscht:

```rpl
[[ 11 12 13 14 ]
 [ 21 22 23 24 ]
 [ 31 32 33 34 ]]
1 2 RSWP
@ Expecting [[ 21 22 23 24 ] [ 11 12 13 14 ] [ 31 32 33 34 ]]
```

Als Erweiterung gegenüber der HP-Implementierung funktioniert der Befehl `RSWP`
auch mit Listen.

```rpl
{ { "A" 2 } { "C" 4 "X" } }
1 2 RSWP
@ Expecting { { "C" 4 "X" } { "A" 2 } }
```



## SCHUR


## SNRM


## SRAD


## SVD


## SVL


## SYLVESTER


## TRACE
Summe der Diagonalelemente einer Matrix (Spur)


## TRAN
Eine Matrix transponieren (ohne Konjugation, anders als `TRN`)


## TRN
Konjugiert-transponierte (adjungierte) Matrix bilden


## VANDERMONDE


## LDUP
A in LDUP zerlegen, sodass P*A=L*D<sup>-1</sup>*U


## MMAP
Einen Ausdruck oder ein Programm auf die Elemente einer Matrix anwenden
