# Analytische Funktionen

In der Mathematik ist eine analytische Funktion eine Funktion, die lokal durch
eine konvergente Potenzreihe gegeben ist. Es gibt reell-analytische und
komplex-analytische Funktionen. Funktionen beider Arten sind beliebig oft
differenzierbar, komplex-analytische Funktionen haben jedoch Eigenschaften, die
für reell-analytische Funktionen im Allgemeinen nicht gelten.

Die analytischen Funktionen von DB48X besitzen in der Regel eine symbolische
Ableitung. Viele haben außerdem eine symbolische Stammfunktion für die
symbolische Integration.

# Transzendente Funktionen

## sin

[Analytische Funktion](#analytische-funktionen), die den Sinus des Arguments liefert.

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Ist das Argument von `sin` ein Objekt
mit Einheit, hat die angegebene Winkeleinheit bei der Bestimmung des Ergebnisses
Vorrang vor dem Winkelmodus.

Bei komplexen Argumenten wird immer davon ausgegangen, dass der Realteil in
Radiant angegeben ist.

`z` ▶ *sin* `z`

`x_angleunit` ▶ *sin* `x_angleunit`

`symbexpr` ▶ `sin symbexpr`

## cos

[Analytische Funktion](#analytische-funktionen), die den Kosinus des Arguments liefert

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Ist das Argument von `cos` ein Objekt
mit Einheit, hat die angegebene Winkeleinheit bei der Bestimmung des Ergebnisses
Vorrang vor dem Winkelmodus.

`z` ▶ *cos* `z`

`x_angleunit` ▶ *cos* `x_angleunit`

`symbexpr` ▶ `cos symbexpr`


## tan

[Analytische Funktion](#analytische-funktionen), die den Tangens des Arguments liefert

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Ist das Argument von `tan` ein Objekt
mit Einheit, hat die angegebene Winkeleinheit bei der Bestimmung des Ergebnisses
Vorrang vor dem Winkelmodus.

Bei einem reellen Argument, das ein ungeradzahliges Vielfaches von 90 Grad ist,
wird ein [unendliches Ergebnis](#infinite-result) erzeugt.

`z` ▶ *tan* `z`

`x_angleunit` ▶ *tan* `x_angleunit`

`symbexpr` ▶ `tan symbexpr`


## sec

[Analytische Funktion](#analytische-funktionen), die den Sekans des Arguments liefert (1/cos).

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Bei ungeradzahligen Vielfachen von 90°
in der aktuellen Winkeleinheit wird ein [unendliches Ergebnis](#infinite-result)
erzeugt.

`z` ▶ *sec* `z`

`symbexpr` ▶ `sec symbexpr`


## csc

[Analytische Funktion](#analytische-funktionen), die den Kosekans des Arguments liefert (1/sin).

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Bei ganzzahligen Vielfachen von 180°
in der aktuellen Winkeleinheit wird ein [unendliches Ergebnis](#infinite-result)
erzeugt.

`z` ▶ *csc* `z`

`symbexpr` ▶ `csc symbexpr`


## cot

[Analytische Funktion](#analytische-funktionen), die den Kotangens des Arguments liefert (cos/sin).

Bei reellen Argumenten bestimmt der aktuelle Winkelmodus die Einheit der Zahl,
sofern keine Winkeleinheit angegeben ist. Bei ganzzahligen Vielfachen von 180°
in der aktuellen Winkeleinheit wird ein [unendliches Ergebnis](#infinite-result)
erzeugt.

`z` ▶ *cot* `z`

`symbexpr` ▶ `cot symbexpr`


## ASIN
Arkussinus berechnen


## ACOS
Arkuskosinus berechnen


## ATAN
Arkustangens berechnen


## sec⁻¹

Arkussekans berechnen. Das Argument muss |x| ≥ 1 erfüllen.


## csc⁻¹

Arkuskosekans berechnen. Das Argument muss |x| ≥ 1 erfüllen.


## cot⁻¹

Arkuskotangens berechnen.


## ATAN2
Arkustangens(y/x) berechnen


## LN
Natürlichen Logarithmus berechnen


## EXP
Exponentialfunktion berechnen


## SINH
Sinus hyperbolicus berechnen


## COSH
Kosinus hyperbolicus berechnen


## TANH
Tangens hyperbolicus berechnen


## ASINH
Areasinus hyperbolicus berechnen


## ACOSH
Areakosinus hyperbolicus berechnen


## ATANH
Areatangens hyperbolicus berechnen


## csch
Kosekans hyperbolicus berechnen (1/sinh)


## sech
Sekans hyperbolicus berechnen (1/cosh)


## coth
Kotangens hyperbolicus berechnen (cosh/sinh)


## csch⁻¹
Areakosekans hyperbolicus berechnen


## sech⁻¹
Areasekans hyperbolicus berechnen


## coth⁻¹
Areakotangens hyperbolicus berechnen


## LOG10
Logarithmus zur Basis 10 berechnen


## EXP10
Antilogarithmus zur Basis 10 berechnen


## SQRT
Quadratwurzel berechnen

## CBRT
Kubikwurzel berechnen


## Expm1
exp(x)-1 berechnen


## Ln1p
ln(x+1) berechnen


## Exp2
2^x berechnen


## HYPOT

Berechnet die Hypotenuse aus zwei Werten (x, y), d. h. sqrt(x^2 + y^2).

 * Funktioniert nur für numerische Typen (noch nicht für Ganzzahlen, große Ganzzahlen, Brüche oder komplexe Zahlen).
 * Nicht für ganzzahlige Sonderfälle optimiert (z. B. das 3-4-5-Dreieck).
 * Nicht für Bereiche oder komplexe Zahlen implementiert (dort als sqrt(x^2 + y^2) zu definieren).

*Dieser Befehl heißt im Code `hypot` und auf dem Rechner `⊿`.*
