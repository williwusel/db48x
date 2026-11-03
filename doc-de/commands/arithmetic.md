# Arithmetic

## Add

Addiert zwei Werte.

`Y` `X` ▶ `Y+X`

* Bei Ganzzahlen, Brüchen, Dezimalzahlen oder komplexen Zahlen erfolgt die
  erwartete numerische Addition. Zum Beispiel ergibt `1 2 +` den Wert `3`.
* Bei Gleichungen und Symbolen wird eine Summe gebildet, wobei Additionen von
  null entfallen, wenn [autosimplify](#autosimplify) aktiv ist.
* Bei Listen werden Listen verkettet bzw. Objekte zu einer Liste hinzugefügt.
  Zum Beispiel ergibt `{ A } { B
  } +` die Liste `{ A B }` und `{ A B C } "D" +` die Liste `{ A B C "D" }`.
* Bei Text werden Texte verkettet bzw. die Textdarstellung eines Objekts an
  einen vorhandenen Text angehängt. Zum Beispiel ergibt `"X" "Y" + ` den Text
  `"XY"` und `"X=" 1 +` den Text `"X=1"`.

*Hinweis*: Der Befehl ` Add ` und die Operation ` + ` sind bei DB48X identisch.
[Das unterscheidet sich von HP-Rechnern](#unterschiede-bei-listenoperationen).



## Subtract

Subtrahiert zwei Werte

`Y` `X` ▶ `Y-X`

* Bei Ganzzahlen, Brüchen, Dezimalzahlen oder komplexen Zahlen erfolgt die
  erwartete numerische Subtraktion. Zum Beispiel ergibt `1 2 -` den Wert `-1`.
* Bei Gleichungen und Symbolen wird eine Differenz gebildet, wobei
  Subtraktionen von 0 entfallen, wenn [autosimplify](#autosimplify) aktiv ist.


## Multiply

Multipliziert zwei Werte.

`Y` `X` ▶ `Y×X`

* Bei Ganzzahlen, Brüchen, Dezimalzahlen oder komplexen Zahlen erfolgt die
  erwartete numerische Multiplikation. Zum Beispiel ergibt `3 2 *` den Wert `6`.
* Bei Vektoren werden die einzelnen Elemente multipliziert (Abweichung vom HP48).
  Zum Beispiel ergibt `[ 1 2 3 ] [ 4 5 6 ] +` den Vektor `[ 4 10 18 ]`.
* Bei Matrizen erfolgt eine Matrizenmultiplikation.
* Bei einer Matrix und einem Vektor wird die Matrix auf den Vektor angewendet.
* Bei Gleichungen und Symbolen wird ein Produkt gebildet, wobei
  Multiplikationen mit 1 oder 0 entfallen, wenn [autosimplify](#autosimplify)
  aktiv ist.
* Bei einer Liste und einer positiven Ganzzahl wird die Liste wiederholt. Zum
  Beispiel ergibt `{ A } 3 *` die Liste `{ A A A }`.
* Bei einem Text und einer positiven Ganzzahl wird der Text wiederholt. Zum
  Beispiel ergibt `"X" 3 * ` den Text `"XXX"`.


## Divide

Dividiert zwei Werte

`Y` `X` ▶ `Y÷X`

* Bei Ganzzahlen wird ein Bruch gebildet. Zum Beispiel ergibt `1 7 /` den Wert `1/7`.
* Bei Brüchen, Dezimalzahlen oder komplexen Zahlen erfolgt die erwartete
  numerische Division. Zum Beispiel ergibt `1. 2. /` den Wert `0.5`.
* Bei Vektoren werden die einzelnen Elemente dividiert. Zum Beispiel ergibt
  `[ 1 2 3 ] [ 3 2 1 ] /` den Vektor `[ 1/3 1 3 ]`.
* Bei Gleichungen und Symbolen wird ein Quotient gebildet, wobei Divisionen
  durch eins und Divisionen von 0 entfallen, wenn [autosimplify](#autosimplify)
  aktiv ist.


## Pow

Potenzieren

`Y` `X` ▶ `Y^X`

* Bei Ganzzahlen, Brüchen, Dezimalzahlen oder komplexen Zahlen wird der Wert in
  Ebene 2 mit dem Wert in Ebene 1 potenziert. Zum Beispiel ergibt `2 3 ↑` den
  Wert `8`.
* Bei Vektoren werden die einzelnen Elemente des ersten Vektors mit dem
  entsprechenden Element des zweiten Vektors potenziert.
* Bei Gleichungen und Symbolen wird ein Ausdruck gebildet, wobei Sonderfälle
  entfallen, wenn [autosimplify](#autosimplify) aktiv ist.


## xroot

Potenzieren mit dem Kehrwert (Wurzel ziehen). `X Y xroot` ist gleichwertig mit `X Y inv pow`.

`Y` `X` ▶ `Y↑(1/X)`


## Floor

Größte Ganzzahl kleiner als die Eingabe (Abrunden)


## Ceil

Kleinste Ganzzahl größer als die Eingabe (Aufrunden)


## IntPart

Ganzzahliger Anteil einer Zahl


## FracPart

Nachkommaanteil einer Zahl


## Abs

Liefert den Absolutbetrag einer reellen Zahl.
Liefert den Betrag einer komplexen Zahl.
Liefert bei einer Matrix oder einem Vektor die Absolutbeträge der Elemente; das unterscheidet sich von HP-Rechnern, siehe `NORM`.


# Ganzzahlarithmetik und Polynome

Dieser Abschnitt beschreibt Befehle der Ganzzahlarithmetik, einschließlich
Operationen rund um Primzahlen. Einige Befehle (z. B. MODSTO, GETPREC) sind
geplant, in DB48X aber noch nicht implementiert.

## SETPREC
Die aktuelle Systemgenauigkeit festlegen


## GETPREC
Die aktuelle Systemgenauigkeit abfragen


## MODSTO
Den aktuellen System-Modul für alle MOD-Operationen festlegen


## MODRCL
Den aktuellen System-Modul abfragen


## POWMOD
Potenzoperator modulo dem aktuellen System-Modul


## MOD
Rest der ganzzahligen Division


## SQ
Quadrat der Eingabe


## Factorial
Fakultät einer Zahl


## MANT
Mantisse einer reellen Zahl

```rpl
1.2345E123 MANT
@Expecting 1.2345
```


## XPON
Exponent einer reellen Zahl

```rpl
1.2345E123 XPON
@Expecting 123
```


## SigDig
Anzahl der signifikanten Stellen einer reellen Zahl

```rpl
1.2345E123 SigDig
@Expecting 5
```

## Sign

Vorzeichen einer Zahl: -1, 0 oder 1.

Bei komplexen Zahlen wird eine Zahl auf dem Einheitskreis mit demselben Argument
wie die ursprüngliche Zahl geliefert.


## Percent

Prozentsatz einer Zahl

`Y` `X` ▶ `Y×(X÷100)`


## PercentChange

Prozentuale Änderung einer Zahl

`Y` `X` ▶ `(X÷Y-1)×100`


## PercentTotal

Prozentualer Anteil an einer Gesamtsumme

`Y` `X` ▶ `(X÷Y)×100`


## GCD
Größter gemeinsamer Teiler (ggT) zweier Ganzzahlen.

`Y` `X` `GCD` → `gcd(X,Y)`

Das Ergebnis ist stets nicht negativ. `gcd(0,0)` ist `0`.


## LCM
Kleinstes gemeinsames Vielfaches (kgV) zweier Ganzzahlen.

`Y` `X` `LCM` → `lcm(X,Y)`

Das Ergebnis ist stets nicht negativ. Ist eines der Argumente `0`, ist das Ergebnis `0`.


## IQUOT
Quotient der ganzzahligen Division


## ADDTMOD
Additionsoperator modulo dem aktuellen System-Modul


## SUBTMOD
Subtraktionsoperator modulo dem aktuellen System-Modul


## MULTMOD
Multiplikationsoperator modulo dem aktuellen System-Modul


## PEval

Wertet ein Polynom an einer Stelle aus (Horner-Schema).

`Poly` `X` ▶ `Value`

* `Poly` (Ebene 2) ist ein Koeffizienten-Array, eine Liste, ein Polynom oder ein
  Ausdruck in einer Variablen (dieselben Eingaben wie bei `PRoot`; umgewandelt in
  absteigende Koeffizienten).
* `X` (Ebene 1) ist die Auswertungsstelle (beliebiger algebraischer Wert).
* Koeffizienten können Zahlen oder Symbole sein (z. B. `[ 'A' 'B' 'C' ]` für
  `A·X²+B·X+C` in absteigender Gradreihenfolge).
* Der Grad ist durch [MaxPolynomialDegree](#maxpolynomialdegree) begrenzt
  (Standard 100).
* Liefert `Value`, den Wert des Polynoms an der Stelle `X`.

```rpl
[ 1 -5 6 ] 2 PEval
@ Expecting 0
```

```rpl
'X^2-5*X+6' 3 PEval
@ Expecting 0
```

```rpl
'x↑4+2·x↑3-25·x↑2-26·x+120' 3 PEval
@ Expecting -48
```


## PCoef

Bildet das normierte Polynom, dessen Nullstellen die gegebenen Werte sind.

`Roots` ▶ `Poly` oder `Coeffs`

* `Roots` ist ein Array oder eine Liste algebraischer Werte (Ganzzahlen, Brüche,
  Dezimalzahlen oder komplexe Zahlen). Jeder Eintrag ist eine Nullstelle des
  Polynoms.
* Der Grad nach dem Ausmultiplizieren ist durch
  [MaxPolynomialDegree](#maxpolynomialdegree) begrenzt (Standard 100).
* Liefert das normierte Polynom ∏(x − rᵢ) über alle Nullstellen rᵢ.
* Ist [NewStylePolynomials](#newstylepolynomials) aktiv (Standard), ist das
  Ergebnis ein Polynomobjekt. Mit `ToArray` erhält man die Koeffizienten in
  absteigender Gradreihenfolge (höchste Potenz zuerst).
* Ist [CompatiblePolynomials](#compatiblepolynomials) aktiv, ist das Ergebnis
  wie bei HP-Rechnern ein Koeffizienten-Array in derselben Reihenfolge.
* Die Koeffizientenreihenfolge entspricht der von `PEval`, `PDIV2` und `PRoot`.

```rpl
CompatiblePolynomials
[ 2 -3 4 -5 ] PCoef
@ Expecting [ 1 2 -25 -26 120 ]
```

```rpl
NewStylePolynomials
[ 2 -3 4 -5 ] PCoef
@ Expecting x↑4+2·x↑3-25·x↑2-26·x+120
```

Der Vektor im Kompatibilitätsmodus ist die Koeffizientenliste von
`x⁴+2x³−25x²−26x+120`. Mit `PRoot` auf diesen Vektor erhält man die Nullstellen
zurück.


## IEGCD
Erweiterter euklidischer Algorithmus


## IABCUV
Ganzzahlen u,v finden, die a*u+b*v=c lösen


## PTCHEBYCHEFF
N-tes Tschebyschow-Polynom


## PLEGENDRE
N-tes Legendre-Polynom


## PHERMITE
N-tes Hermite-Polynom (physikalische Konvention)


## PTCHEBYCHEFF2
N-tes Tschebyschow-Polynom zweiter Art


## PHERMITE2
N-tes Hermite-Polynom (wahrscheinlichkeitstheoretische Konvention)


## QuotientRemainder

Euklidische Division, liefert Quotient und Rest.

Bei HP-Rechnern gilt dies nur für Polynome.

Bei DB48X gilt dies für Ganzzahlen, große Ganzzahlen, Dezimalzahlen, Brüche und
Polynome. Sowohl Quotient als auch Rest werden auf den Stack gelegt. Bei vielen
Datentypen ist diese Operation deutlich effizienter, als Quotient und Rest
getrennt zu berechnen.

`Y` `X` ▶ `IP(Y/X)` `Y rem X`


## PDIV2
Euklidische Polynomdivision als Koeffizientenvektor


## PDER
Ableitung eines Polynoms als Koeffizientenvektor


## PINT
Integration von Polynomen als Koeffizientenvektor


## PMUL
Multiplikation von Polynomen als Koeffizientenvektoren


## PADD
Addition von Polynomen als Koeffizientenvektor


## PSUB
Subtraktion von Polynomen als Koeffizientenvektor


## Min
Kleineres von 2 Objekten


## Max
Größeres von 2 Objekten


## RND
Eine Zahl auf die angegebene Stellenzahl runden


## TRNC
Eine Zahl auf die angegebene Stellenzahl abschneiden


## DIGITS
Ziffern aus einer reellen Zahl entnehmen


## PRoot

Findet alle Nullstellen eines durch seine Koeffizienten gegebenen Polynoms.

`Coeffs` ▶ `Roots`

* `Coeffs` ist ein Array, eine Liste, ein Polynom oder ein Ausdruck in einer
  Variablen (dieselben Eingaben wie bei `PEval`; Polynome werden mit `ToArray`
  umgewandelt), deren Koeffizienten in absteigender Gradreihenfolge stehen
  (dieselbe Konvention wie bei `PEval` und `PCoef`). Der Leitkoeffizient muss
  ungleich null sein; führende Nullen auf der hohen Seite werden ignoriert.
* Liefert `Roots`, ein Array mit allen Nullstellen in aufsteigender Reihenfolge.
* Der Grad ist durch [MaxPolynomialDegree](#maxpolynomialdegree) begrenzt
  (Standard 100). Die Koeffizienten müssen reelle oder komplexe Zahlen sein
  (keine symbolischen Namen).
* Die Suche nach rationalen Nullstellen ist durch
  [MaxRootDivisor](#maxrootdivisor) begrenzt; numerische Nullstellen werden mit
  dem Laguerre-Verfahren mit höchstens
  [MaxLaguerreIterations](#maxlaguerreiterations) Iterationen je Nullstelle
  bestimmt.

Bei niedrigem Grad werden die Nullstellen über geschlossene Formeln (linear und
quadratisch) bestimmt. Bei höherem Grad probiert die Implementierung zunächst
exakte rationale Kandidaten (sofern das Absolutglied dies zulässt) und verwendet
dann für die übrigen Nullstellen das Laguerre-Verfahren mit Deflation.

Numerische Ergebnisse werden nach denselben Ungenauigkeitsregeln wie beim
Gleichungslöser bereinigt: Werte, die innerhalb von `SolverImprecision` bei einer
Ganzzahl liegen, werden auf diese Ganzzahl gesetzt, und vernachlässigbare
Imaginärteile werden verworfen.

```rpl
[ 1 2 -25 -26 120 ] PRoot
@ Expecting [ -5 -3 2 4 ]
```

```rpl
[ 1 -5 6 ] PRoot
@ Expecting [ 2 3 ]
```

Um die Koeffizienten aus einem symbolischen Ausdruck in einer Variablen zu
erhalten, verwendet man `ToPolynomial` und dann `ToArray`, oder man wendet `Zeros`
direkt auf den Ausdruck an. Wie `PCoef` sein Ergebnis formatiert, ist unter
[NewStylePolynomials](#newstylepolynomials) beschrieben.


## IsPrime

Prüft, ob eine Ganzzahl eine Primzahl ist.

`n` ▶ `True` oder `False`

* Liefert `True`, wenn die Ganzzahl `n` eine Primzahl ist, `False`, wenn sie
  zusammengesetzt ist.
* Akzeptiert ganzzahlige Eingaben einschließlich großer Ganzzahlen (Bignums).
  Die maximale Größe wird durch die Einstellung `MaxFactorsBits` bestimmt.
* Verwendet zunächst Probedivision durch kleine Primzahlen, bei größeren Werten
  dann den Miller-Rabin-Test.
* Deterministisch für Zahlen bis etwa 82 Bit; darüber probabilistisch mit
  vernachlässigbarer Fehlerwahrscheinlichkeit.

```rpl
17 IsPrime
@ Expecting True
```

```rpl
15 IsPrime
@ Expecting False
```

```rpl
561 IsPrime
@ Expecting False
```


## Factors

Zerlegt eine Ganzzahl in ihre Primfaktoren.

`n` ▶ `{ p₁ e₁ p₂ e₂ … }`

* Liefert eine Liste abwechselnder Paare aus Primzahl und Exponent: jeder
  Primfaktor gefolgt von seiner Vielfachheit.
* Akzeptiert ganzzahlige Eingaben einschließlich großer Ganzzahlen. Null und
  eins liefern eine leere Liste. Die maximale Größe wird durch die Einstellung
  `MaxFactorsBits` bestimmt.
* Verwendet Probedivision durch kleine Primzahlen, bei größeren Faktoren dann
  Pollards Rho-Methode.
* Die Einstellung `MaxFactorIterations` begrenzt die Iterationen der
  Rho-Methode je Versuch; ein kleinerer Wert kann lange Laufzeiten bei schwer
  zerlegbaren Semiprimzahlen vermeiden.
* Das Produkt aller `pᵢ^eᵢ` ergibt die ursprüngliche Zahl.

```rpl
12 Factors
@ Expecting { 2 2 3 1 }
```

```rpl
100 Factors
@ Expecting { 2 2 5 2 }
```


## NextPr

Liefert die kleinste Primzahl, die echt größer als die Eingabe ist.

`n` ▶ `p`

* Liefert die nächste Primzahl nach `n`.
* Akzeptiert Ganzzahlen ≥ 1. Die maximale Eingabegröße wird durch die
  Einstellung `MaxFactorsBits` bestimmt.
* Existiert keine Primzahl (z. B. weil die Suchgrenze erreicht ist), wird ein
  Fehler gemeldet.

```rpl
10 NextPrime
@ Expecting 11
```

```rpl
2 NextPrime
@ Expecting 3
```


## PrevPr

Liefert die größte Primzahl, die echt kleiner als die Eingabe ist.

`n` ▶ `p`

* Liefert die vorhergehende Primzahl vor `n`.
* Akzeptiert Ganzzahlen > 2 (unter 2 gibt es keine Primzahl). Die maximale
  Eingabegröße wird durch die Einstellung `MaxFactorsBits` bestimmt.
* Existiert keine Primzahl oder ist die Suchgrenze erreicht, wird ein Fehler
  gemeldet.

```rpl
10 PreviousPrime
@ Expecting 7
```

```rpl
3 PreviousPrime
@ Expecting 2
```
