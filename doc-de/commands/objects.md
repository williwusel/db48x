# Objects

## Cycle

Durchläuft verschiedene Darstellungen des Objekts in der ersten Stack-Ebene.

* Polar <-> kartesisch bei komplexen Zahlen
* Dezimalzahl <-> Bruch
* Ganzzahl <-> Zahl mit Basis (durchläuft die Basen 2, 8, 10 und 16)
* Array <-> Liste <-> Programm
* Text <-> Symbol

Bei Objekten mit Einheit durchläuft `Cycle` alle SI-Präfixe, bei denen die
Dezimaldarstellung in den Bereich von `StandardExponent` passt (also nicht in
wissenschaftlicher Darstellung angezeigt würde), wobei der Zahlenwert steigt.
Danach wird der Wert in einen Bruch umgewandelt, und es werden alle
Bruchdarstellungen im selben Zahlenbereich durchlaufen.

Ist `StandardExponent` beispielsweise auf `6` gesetzt, durchläuft der Wert
`0.1_m` folgenden Zyklus:

* `0.1_m` ist eine Dezimalzahl, also geht es als Dezimalzahl zur nächstkleineren Einheit
* `1._dm`
* `10._cm`
* `100._mm`
* `100000._μm` – die Grenze dessen, was mit 6 Stellen darstellbar ist, also
  wird zur Bruchdarstellung gewechselt.
* `100000_μm` ist ein Bruch, also werden die Präfixe in umgekehrter Richtung durchlaufen.
* `100_mm`
* `10_cm`
* `1_dm`
* `1/10_m`
* `1/100_dam`
* `1/1000_hm`
* `1/10000_km` – hier läge die Umrechnung außerhalb des Bereichs, also wird
  wieder zur Dezimaldarstellung gewechselt.
* `0.0001_km`
* `0.001_hm`
* `0.01_dam`
* `0.1_m` – hier beginnt der Zyklus von vorn.


## Explode

Zerlegt ein Objekt in seine Bestandteile. Die einzelnen Bestandteile werden auf
den Stack gelegt; bei Bedarf wird zusätzlich eine Größenangabe in der ersten
Stack-Ebene abgelegt.

* Komplexe Zahlen werden in Real- und Imaginärteil (kartesische Form) bzw. in
  Betrag und Argument (Polarform) zerlegt. Letzteres ist eine Erweiterung
  gegenüber klassischem RPL, das komplexe Zahlen immer in kartesischer Form
  darstellt.

* Objekte mit Einheit werden in Wert und Einheitenausdruck zerlegt. Das weicht
  von Standard-RPL ab, das ein Einheitenobjekt in die erste Stack-Ebene legt.

* Listen, Programme und Ausdrücke werden in ihre einzelnen Bestandteile
  zerlegt, und die Anzahl der Bestandteile wird in die erste Stack-Ebene gelegt.
  Bei Programmen ist dies eine Erweiterung von Standard-RPL, bei Ausdrücken eine
  Abweichung: HP-Rechner legen stattdessen nur das oberste Objekt und dessen
  Stelligkeit (Arität) ab.

* Arrays und Vektoren werden in ihre einzelnen Komponenten zerlegt, und die
  Anzahl der Elemente wird als Liste in die erste Stack-Ebene gelegt. Die
  Dimensionsliste hat bei Vektoren ein Element, bei Matrizen zwei. Ist eine
  Matrix nicht rechteckig, meldet der Befehl den Fehler `Invalid dimension`.

* Text wird ausgewertet, als wäre er in der Befehlszeile ausgeführt worden,
  ähnlich wie beim Befehl `STR→`.


## →Program

Wandelt ein Objekt in ein Programm um.

* Algebraische Ausdrücke oder Polynome werden in ein gleichwertiges
  RPL-Programm umgewandelt. Zum Beispiel wird `'sin(X+2*Y)'` zu
  `« X 2 Y × + sin »`

* Listen werden in ein Programm mit genau derselben Struktur umgewandelt.
  Zum Beispiel wird `{ 1 2 + }` zu `« 1 2 + »`.

* Andere Objekte werden einfach in ein Programm eingeschlossen.
  Zum Beispiel wird `1.2` zu `« 1.2 »`.
  Das gilt auch für Programme.
