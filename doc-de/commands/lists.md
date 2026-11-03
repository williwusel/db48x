# Operationen mit Daten

Daten werden in RPL im Allgemeinen als Listen dargestellt, etwa `{ {1 2 } 3 "A"}`.
Numerische Daten können als Arrays dargestellt werden, etwa `[1 2 3 4]`. In der
DB48X-Implementierung von RPL können Arrays und Listen beliebig viele Dimensionen
haben und müssen nicht rechteckig sein, auch wenn manche Operationen (z. B.
Matrixoperationen mit Arrays als Eingabe) strengere Einschränkungen vorgeben.


## →List

Bildet eine Liste aus Elementen auf dem Stack. Ebene 1 des Stacks enthält die
Anzahl der Elemente der Liste. Die Elemente liegen auf dem Stack, das erste
Element am tiefsten. Dies ist die Umkehrung von [List→](#fromlist).

`A` `B` ... `Count` ▶ `{ A B ... }`

## List→

Zerlegt eine Liste auf dem Stack und liefert die Anzahl der Elemente. Nach
Ausführung des Befehls enthält Ebene 1 die Anzahl der Elemente, und eine
entsprechende Anzahl von Stack-Ebenen enthält die einzelnen Elemente der Liste,
das erste Element in der tiefsten Ebene. Dies ist die Umkehrung von
[→List](#tolist). Der Befehl [Obj→](#explode) führt auf eine Liste angewendet
dieselbe Operation aus.

`{ A B ... }` ▶ `A` `B` ... `Count`

## Head

Liefert das erste Element einer Liste bzw. den Fehler `Invalid dimension`, wenn
die Liste leer ist.

`{ A B ... }` ▶ `A`

## Tail

Liefert alle Elemente einer Liste außer dem ersten bzw. den Fehler
`Invalid dimension`, wenn die Liste leer ist.

`{ A B ... }` ▶ `{ B ... }`

## Map

Wendet eine Operation auf alle Elemente einer Liste oder eines Arrays an. Die
Operation in der ersten Stack-Ebene sollte ein Argument entgegennehmen und einen
einzelnen Wert liefern.

`{ A B ... }` `F` ▶ `{ F(A) F(B) ... }`


```rpl
{ 1 2 A 42.2 [ 1 2 3 ]} « →STR » MAP
@ Expecting { "1" "2" "A" "42.2" "[ 1 2 3 ]" }
```

Anders als bei HP-Rechnern wird `Map` standardmäßig nicht rekursiv auf innere Listen angewendet.

```rpl
{ 1 2 { 3 4 } } « →STR » MAP
@ Expecting { "1" "2" "{ 3 4 }" }
```

Das lässt sich ändern, indem man `ListRecursionDepth` auf `0` setzt.

```rpl
0 ListRecursionDepth
{ 1 2 { 3 4 } }  « →STR » MAP
@ Expecting { "1" "2" { "3" "4" } }
```

`Map` kann auch auf eine bestimmte Tiefe begrenzt werden.

```rpl
2 ListRecursionDepth
{ 1 2 { 3 { 4 { 5 } } } }  « →STR » MAP
@ Expecting { "1" "2" { "3" "{ 4 { 5 } }" } }
'ListRecursionDepth' Purge
```

## Reduce

Wendet eine kumulative paarweise Operation auf alle Elemente einer Liste oder
eines Arrays an. Die Operation in der ersten Stack-Ebene sollte zwei Argumente
entgegennehmen und zu einem einzelnen Wert verknüpfen. Das Ergebnis ist die
wiederholte Anwendung dieser Operation auf alle Elemente.

`{ A B ... }` `F` ▶ `F(F(A, B), ...)`

Um zum Beispiel alle Elemente einer Liste als Text aneinanderzuhängen, kann man
verwenden:

```rpl
{ X Y Z T 12 { Hello World } } « →STR + » REDUCE
@ Expecting "XYZT12{ Hello World }"
```

Reduce berücksichtigt die Einstellung `ListRecursionDepth`:

```rpl
0 ListRecursionDepth
{ X Y Z T 12 { Hello World } } « →STR + » REDUCE
@ Expecting "XYZT12HelloWorld"
'ListRecursionDepth' Purge
```


## Filter

Filtert die Elemente einer Liste oder eines Arrays anhand eines Prädikats. Das in
Ebene 1 des Stacks übergebene Prädikat nimmt einen Wert als Argument und liefert
einen Wahrheitswert. Die Ergebnisliste besteht aus allen Elementen, für die das
Prädikat wahr ist.

`{ A B ... }` `P` ▶ `{ A ... }`, wenn `P(A)` wahr und `P(B)` falsch ist.

Um zum Beispiel alle geraden Zahlen eines Arrays herauszufiltern, kann man
verwenden:

```rpl
[ 1 2 3 4 5 6 42 ] « 2 MOD 0 = » FILTER
@ Expecting [ 2 4 6 42 ]
```

`Filter` berücksichtigt die Einstellung `ListRecursionDepth`:

```rpl
0 ListRecursionDepth
{ 1 2 3 4 { 5 6 { 42 } } } « 2 MOD 0 = » FILTER
@ Expecting { 2 4 { 6 { 42 } } }
'ListRecursionDepth' Purge
```


## Get

Holt ein Element aus zusammengesetzten Daten wie einer Liste, einem Array oder
einem Text. Die Elemente sind ab 1 nummeriert. Der Index kann selbst eine Liste
sein, die als aufeinanderfolgende Indizes in die Daten interpretiert wird.

Zum Beispiel liefert
`{ A B C } 2 GET` den Wert `B`,
`"ABC" 3 GET` den Wert `"C"`,
`[ [ 1 2 ] [ 4 5 ] [ 5 6 ] ] { 2 2 } GET` den Wert `5`.

Ist die Datenangabe ein Name, werden die Daten direkt aus der so benannten
Variablen geholt.

`Data` `Index` ▶ `Element`


## Put

Setzt ein Element in zusammengesetzte Daten wie eine Liste, ein Array oder einen
Text. Dies ist die Umkehroperation zu `Get`.

Die Elemente sind ab 1 nummeriert. Der Index kann selbst eine Liste sein, die als
aufeinanderfolgende Indizes in die Daten interpretiert wird.

Zum Beispiel liefert
`{ A B C } 2 'X' PUT` den Wert `{ A X C }`,
`"ABC" 2 "Hello" PUT` den Wert `"AHelloC"`,
`[ [ 1 2 ] [ 4 5 ] [ 5 6 ] ] { 2 2 } 7 PUT` den Wert `[ [ 1 2 ] [4 7 ] [5 6] ]`.

Ist die Datenangabe ein Name, werden die Daten direkt aus der so benannten
Variablen geholt.

`Data` `Index` ▶ `Element`


## Sort

Sortiert die Elemente einer Liste oder eines Arrays in aufsteigender
Reihenfolge, wobei Zahlen, Texte oder Symbole verglichen werden.

```rpl
{ 27 42 2.2 "DEF" "ABC" } SORT
@ Expecting { 2.2 27 42 "ABC" "DEF" }
```

Das kann etwas langsamer sein als `QuickSort`, eignet sich aber zum Sortieren
von Listen oder Arrays mit Zahlen- oder Textwerten.

Ausdrücke werden nach ihrem ausgewerteten Wert verglichen, bleiben aber
unverändert erhalten:

```rpl
{ 1 '2/3+0.21' 0 } Sort
@ Expecting { 0 '²/₃+0.21' 1 }
```

## QuickSort

Sortiert die Elemente einer Liste oder eines Arrays anhand der
Speicherdarstellung der Objekte. Das garantiert eine konsistente
Sortierreihenfolge, die jedoch – anders als bei `Sort` – numerische oder
textuelle Eigenschaften nicht unbedingt berücksichtigt. Die Vergleiche sind
dafür deutlich schneller als bei `Sort`.

## ReverseSort

Sortiert eine Liste oder ein Array nach Wert, in umgekehrter Reihenfolge zu `Sort`.

## ReverseQuickSort

Sortiert eine Liste oder ein Array anhand der Speicherdarstellung der Objekte,
in umgekehrter Reihenfolge zu `QuickSort`.

## ReverseList

Kehrt die Reihenfolge der Elemente einer Liste um

## Unique

Entfernt aufeinanderfolgende doppelte Werte.

```rpl
{ 1 2 3 2 2 3 3 1 1 1 1 2 3 } Unique
@ Expecting { 1 2 3 2 3 1 2 3 }
```

Um Eindeutigkeit über alle Werte zu garantieren, sollte die Liste zuvor sortiert
werden.

```rpl
{ 1 2 3 2 2 3 3 1 1 1 1 2 3 } Sort Unique
@ Expecting { 1 2 3 }
```

Wie bei `Sort` werden Ausdrücke ausgewertet, bleiben im Ergebnis aber erhalten:

```rpl
{ '1+2' '1-2' '2+3' '2-1' '2/(1+1)' '3+2' } Sort Unique
@ Expecting { '1-2' '2÷(1+1)' '1+2' '3+2' }
```

## QuickUnique

Entfernt aufeinanderfolgende doppelte Werte, die im Speicher exakt übereinstimmen

```rpl
{ '1+2' '1-2' '2+3' '2-1' '1-2' '2-1' '2/(1+1)' '3+2' } QuickSort QuickUnique
@ Expecting { '1+2' '1-2' '2-1' '2+3' '3+2' '2÷(1+1)' }
```

## ADDROT
Elemente zu einer Liste hinzufügen und nur die letzten N Elemente behalten


## SEQ
Eine Liste aus den Ergebnissen eines sequenziellen Ablaufs zusammensetzen

## ListSum

Liefert die Summe einer Liste oder eines Arrays.

Der Befehl `ListSum` berechnet die Summe aller Elemente einer Liste oder eines
Arrays. Er verwendet die Operation `+`, um alle Elemente zu addieren.
Das Ergebnis ist ein einzelner Wert, der die Summe aller Elemente darstellt.

Im folgenden Beispiel werden die Werte `1`, `3` und `5` addiert, was `9` ergibt.
Dann wird der Vektor `[ 1 2 3 ]` zu `9` addiert, was einen weiteren Vektor mit
dem Wert `[ 10 11 12 ]` ergibt. Schließlich wird dieser Vektor zum Text `"ABC"`
addiert, was einen Text mit dem Inhalt `"[ 10 11 12 ]ABC|` ergibt:

```rpl
{ 1 3 5 [ 1 2 3 ] "ABC" } ΣList
@ Expecting "[ 10 11 12 ]ABC"
```

## ListProduct

Liefert das Produkt einer Liste oder eines Arrays.

Der Befehl `ListProduct` berechnet das Produkt aller Elemente einer Liste oder
eines Arrays. Er verwendet die Operation `×`, um alle Elemente miteinander zu
multiplizieren. Das Ergebnis ist ein einzelner Wert, der das Produkt aller
Elemente darstellt.

Im folgenden Beispiel multiplizieren wir die Werte `1`, `3`, `6`, `42` und
schließlich den komplexen Wert `2+3ⅈ`:

```rpl
[ 1 3 6 42 2+3ⅈ ] ∏List
@ Expecting 1 512+2 268ⅈ
```

## ListDifferences

Liefert die Differenzen aufeinanderfolgender Elemente einer Liste oder eines Arrays.

Der Befehl `ListDifferences` berechnet die Differenzen zwischen
aufeinanderfolgenden Elementen einer Liste oder eines Arrays.
Er verwendet die Operation `-`, um jeweils das vorherige Element vom folgenden
abzuziehen. Das Ergebnis ist eine Liste mit einem Element weniger als die
Eingabe, die die paarweisen Differenzen enthält.

Um zum Beispiel den Zuwachs zwischen aufeinanderfolgenden Elementen eines
Vektors zu berechnen, kann man verwenden:

```rpl
[ 1 3 4 7 9 ] ∆List
@ Expecting [ 2 1 3 2 ]
```

Auf HP-Rechnern funktioniert dieser Befehl nur mit Listen, nicht mit Vektoren.
Bei DB48x funktioniert er sowohl mit Listen als auch mit Arrays.
    Matrizen werden als Arrays von Vektoren betrachtet, wie unten gezeigt:

```rpl
[[ 1 2 3 ]
 [ 4 5 6 ]
 [ 7 9 0 ]] ∆List
@ Expecting [[ 3 3 3 ] [ 3 4 -6 ]]
```
