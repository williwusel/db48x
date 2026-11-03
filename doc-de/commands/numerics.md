# Numerical integration

## Integrate

Führt eine numerische Integration einer Funktion nach einer angegebenen
Variablen über ein numerisches Intervall durch. Zum Beispiel liefert
`2 3 'X*(X-3)' 'X' Integrate` den Wert `-7/6`.

Die Funktion nimmt vier Argumente entgegen:

* Die untere Grenze des Integrationsbereichs
* Die obere Grenze des Integrationsbereichs
* Das auszuwertende Programm bzw. den auszuwertenden Ausdruck
* Die Integrationsvariable

### IntegrationImprecision

Diese Einstellung legt die relative Ungenauigkeit des Ergebnisses bezogen auf
die Einstellung [Precision](#precision) fest. Der Standardwert ist `6`, d. h. bei
der Standardgenauigkeit von `24` Stellen versucht `Integrate`, auf 18 Stellen
genau zu rechnen.

Die Einstellung greift nur, wenn das Ergebnis kleiner ist als durch die
Anzeigeeinstellungen vorgegeben. Wie bei HP-Rechnern begrenzen die
Anzeigeeinstellungen die vom Integrationsalgorithmus geforderte Genauigkeit.
Ist die Anzeige z. B. auf `3 FIX` eingestellt, gelten nur 3 Stellen Genauigkeit
im Ergebnis als erforderlich.

### IntegrationIterations

Diese Einstellung begrenzt die Anzahl der Iterationen des
Integrationsalgorithmus. Jede Iteration erfordert doppelt so viele
Auswertungen der zu integrierenden Funktion wie die vorherige, sodass die
maximale Anzahl der Stützstellen in der Größenordnung von
`2^IntegrationIterations` liegt.


# Kettenbrüche

## DFC

Zerlegt eine reelle Zahl in die Koeffizienten ihres Kettenbruchs (Décomposition
en Fraction Continue).

`X` ▶ `{ a0 a1 a2 … }`

Liefert eine Liste von Ganzzahlen, sodass *X* ≈ a₀ + 1/(a₁ + 1/(a₂ + …)). Bei
Ganzzahlen ist das Ergebnis eine Liste mit einem Element. Bei rationalen Zahlen
ist die Entwicklung exakt und endlich. Bei Dezimalzahlen und irrationalen
Zahlen (π, *e*, √2 usw.) endet die Entwicklung, sobald der nächste Näherungsbruch
die Genauigkeit der Eingabe überschreiten würde.

Beispiele: `22/7 DFC` → `{ 3 7 }`, `2 √ DFC` → `{ 1 2 2 2 … }`.

Die Umkehrfunktion `DFC2F` rekonstruiert den Wert aus der Koeffizientenliste.

## DFC2F

Rekonstruiert eine reelle Zahl aus der Koeffizientenliste ihres Kettenbruchs.

`{ a0 a1 … an }` ▶ `a0 + 1/(a1 + 1/(… + 1/an))`

Wertet die Liste von rechts nach links aus und liefert ein rationales oder
dezimales Ergebnis. `DFC2F(DFC(x))` ergibt für Ganzzahlen und Brüche eine exakte
Hin- und Rückumwandlung, für irrationale Zahlen eine näherungsweise innerhalb
der aktuellen Genauigkeit.

Beispiel: `{ 3 7 } DFC2F` → `22/7`.


# Numerische Umwandlungen

## →Num

Wandelt Brüche und symbolische Konstanten in Dezimalform um.
Zum Beispiel ergibt `1/4 →Num` den Wert `0.25`.

## →Q

Wandelt Dezimalwerte in Brüche um. Zum Beispiel ergibt `1.25 →Frac` den Wert `5/4`.
Die Genauigkeit der Umwandlung in Stellen wird durch
[→FracDigits](#ToFractionDigits) festgelegt, die maximale Anzahl der Iterationen
für die Umwandlung durch [→FracDigits](#ToFractionIterations)

## →Qπ

Wandelt Dezimalwerte in eine rationale Form um bzw. in eine rationale Form, bei
der π, Quadratwurzeln, natürliche Logarithmen oder die Eulersche Zahl *e*
ausgeklammert sind – je nachdem, was den kleineren Nenner ergibt.

Das rationale Ergebnis ist eine „beste Schätzung“, da mehrere rationale
Ausdrücke mit dem Argument vereinbar sein können. `→Qπ` findet einen Quotienten
aus Ganzzahlen, der mit dem Argument auf so viele Nachkommastellen übereinstimmt,
wie das aktuelle Anzeigeformat vorgibt.

Zum Beispiel ergibt `3.14159265359 →Qπ` den Wert `π`, `1.4142135624 →Qπ` ergibt
`√2` und `0.346573590280 →Qπ` ergibt `ln 2/2`.

Bei einem komplexen Argument kann der Real- oder der Imaginärteil (oder beide)
einen konstanten Faktor haben.

Die Einstellung [→QπMaxPrime](#→qπmaxprime) (Standard 100, maximal 10000)
begrenzt, welche Primzahlen beim Faktorisieren von Quadraten zur Erkennung von
√*n* ausprobiert werden. Kleinere Werte beschleunigen die Umwandlung auf
leistungsschwacher Hardware.

Der Algorithmus probiert: π; beliebige √*n* (durch Quadrieren und
Faktorisieren); ln 2, ln 3, ln 5, ln 7, ln 10; *e*; *e*^(p/q); sowie die
kombinierten Faktoren π·√2, π·√3.

## →Integer

Wandelt Dezimalwerte in Ganzzahlen um. Zum Beispiel ergibt `1. →Integer` den Wert `1`.
Der Befehl schlägt absichtlich mit `Bad argument value` fehl, wenn die Eingabe
einen von null verschiedenen Nachkommaanteil hat.
