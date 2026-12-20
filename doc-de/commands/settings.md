# Settings

Der Rechner hat eine Reihe vom Benutzer konfigurierbarer Einstellungen:

* [Anzeige](#anzeigeeinstellungen)
* [Winkel](#winkeleinstellungen)
* [Befehlsanzeige](#befehlsanzeige)
* [Dezimaltrennzeichen](#decimal-separator-settings)
* [Genauigkeit](#genauigkeitseinstellungen)
* [Basis](#basiseinstellungen)
* [Benutzeroberfläche](#benutzeroberfläche)
* [Kompatibilität](#compatibility)

Die aktuellen Einstellungen lassen sich mit dem Befehl `Modes` abrufen und sichern.

## Modes

Liefert ein Programm, das die aktuellen Einstellungen wiederherstellt.
Dieses Programm kann in einer Variablen gespeichert werden, um
Benutzereinstellungen schnell wiederherzustellen. Zusammen mit `ResetModes`
lassen sich so Einstellungen wiederherstellen, wie im folgenden Beispiel, das
`1.3` im Modus `FIX` mit 2 Stellen anzeigt, dann die Einstellungen
wiederherstellt und `1.3` erneut mit den ursprünglichen Einstellungen des
Benutzers anzeigt:

```rpl
«
    Modes
    → M
    «
        @ Fixed mode
        2 FixedDisplay
        1.3 1 DrawText

        @ Restore standard mode
        ResetModes M Evaluate
        1.3 2 DrawText
    »
»
```

Der Rechner stellt den Modus automatisch wieder her, wenn er einen
[Zustand lädt](#Zustände).

## ResetModes

Setzt alle Einstellungen auf ihre Standardwerte zurück.

In Kombination mit einem gespeicherten Wert des Befehls `Modes` lassen sich so
Benutzereinstellungen sichern und wiederherstellen, die ein Programm ändern
könnte.

Der folgende Code erzeugt ein Programm `SaveModes`, das ein Programm auf dem Stack auswertet und danach die vorherigen Einstellungen wiederherstellt:

```rpl
«
    Modes
    → P M
    «
        P ResetModes M Evaluate
    »
» 'SafeRun' STO


@ Example of use: change display mode twice, restore it afterwards
1.3
«
    6 ENG
    «
        2 FIX
        1.3 1 DISP
    »
    SafeRun

    1.3 2 DISP
» SafeRun

@ Expecting: 1.3
```

## ModesMenu

Das `ModesMenu` steuert die wichtigsten Modi des Rechners.

Es enthält Befehle zur Auswahl der
[trigonometrischen Winkeleinheiten](#winkeleinstellungen) sowie Untermenüs für
mathematische Einstellungen (`MathModesMenu`), Einstellungen der
Benutzeroberfläche (`UIModesMenu`) und Anzeige-Trennzeichen
(`SeparatorModesMenu`).

# Anzeigeeinstellungen

Der Anzeigemodus bestimmt, wie DB48X Zahlen anzeigt. Unabhängig vom
Anzeigemodus werden Zahlen stets mit voller Genauigkeit gespeichert.

DB48X hat fünf Anzeigemodi (einen mehr als der HP48):

* [Standardmodus](#StandardDisplay)
* [Festkommamodus](#FixedDisplay)
* [Wissenschaftlicher Modus](#ScientificDisplay)
* [Technischer Modus](#EngineeringDisplay)
* [Modus „signifikante Stellen“](#SignificantDisplay)

DB48X bietet außerdem [Zifferngruppierung und Abstände](#zifferngruppierung-und-abstände-in-der-anzeige)


## DisplayModesMenu

Das `DisplayModesMenu` ist über 🟨_O_ erreichbar und bietet schnellen Zugriff
auf die verschiedenen [Anzeigeeinstellungen](#anzeigeeinstellungen).

## StandardDisplay

Zeigt Zahlen mit voller Genauigkeit an. Alle signifikanten Stellen rechts vom
Dezimaltrennzeichen werden angezeigt, bis zu 34 Stellen.

## FixedDisplay

Zeigt Zahlen auf eine bestimmte Anzahl von Nachkommastellen gerundet an.

## ScientificDisplay

Zeigt Zahlen in wissenschaftlicher Schreibweise an, d. h. mit Mantisse und
Exponent. Die Mantisse hat eine Stelle links vom Dezimaltrennzeichen und zeigt
die angegebene Anzahl von Nachkommastellen.

## EngineeringDisplay

Zeigt Zahlen als Mantisse mit einer angegebenen Anzahl von Stellen an, gefolgt
von einem Exponenten, der ein Vielfaches von 3 ist.

## SignificantDisplay

Zeigt bis zur angegebenen Anzahl von Stellen ohne nachfolgende Nullen an. Dieser
Modus ist nützlich, weil DB48X mit hoher Genauigkeit rechnen kann und man
möglicherweise nicht alle Stellen sehen möchte. `StandardDisplay` entspricht
`34 SignificantDisplay`, während `12 SignificantDisplay` in etwa dem
Standardmodus des HP48 mit 12 signifikanten Stellen entspricht.

## StandardExponent

Legt den maximalen Exponenten fest, ab dem auf wissenschaftliche Schreibweise umgeschaltet wird. Der Standardwert ist 9, d. h. die Anzeige verwendet die wissenschaftliche Schreibweise für Exponenten außerhalb von -9..9.

## MinimumSignificantDigits

Legt die Mindestanzahl signifikanter Stellen fest, ab der in den Modi `FIX` und
`SIG` auf wissenschaftliche Schreibweise umgeschaltet wird. Der Standardwert ist
`3`, d. h. es werden mindestens 3 signifikante Stellen angezeigt.

Der Wert 0 entspricht dem Verhalten der HP-Rechner vor dem HP Prime. Zum
Beispiel wird mit `2 FIX` der Wert `0.055` als `0.06` und `0.0055` als `0.01`
angezeigt.

Ein höherer Wert schaltet auf wissenschaftliche Schreibweise um, damit
mindestens die angegebene Anzahl von Stellen angezeigt wird. Ist der Wert z. B.
`1`, wird mit `2 FIX` der Wert `0.055` weiterhin als `0.06`, `0.0055` aber als
`5.50E-3` angezeigt. Ist der Wert `2`, wird `0.055` als `5.5E-2` angezeigt. Die
Einstellung `1` entspricht dem Verhalten des HP Prime.

Der Wert `-1` bedeutet, dass der Modus `FIX` bei negativen Exponenten nie in die
wissenschaftliche Schreibweise wechseln soll. In diesem Fall wird `0.00055` als
`0.00` angezeigt. Das entspricht der Darstellung älterer HP-Rechner.


## TrailingDecimal

Zeigt ein nachgestelltes Dezimaltrennzeichen an, um Dezimalzahlen von Ganzzahlen zu unterscheiden. Mit dieser Einstellung wird `1.0` als `1.` angezeigt. Abschalten lässt sich das mit [NoTrailingDecimal](#NoTrailingDecimal).


## NoTrailingDecimal

Blendet das nachgestellte Dezimaltrennzeichen bei Dezimalwerten ohne Nachkommaanteil aus. In diesem Modus werden `1.0` und `1` gleich angezeigt, obwohl die interne Darstellung verschieden ist: Ersteres ist ein Gleitkommawert, Letzteres ein ganzzahliger Wert.

## FancyExponent

Zeigt den Exponenten im wissenschaftlichen Modus in einer ansprechenden Darstellung an, die optisch der üblichen mathematischen Schreibweise ähnelt.

## ClassicExponent

Zeigt den Exponenten im wissenschaftlichen Modus ähnlich wie die klassischen HP48-Rechner an, z. B. `1.23E-4`.

## LeadingZero

Zeigt bei Dezimalwerten kleiner als eins eine führende Null an, d. h. `0.5` statt
`.5`. Das entspricht der Darstellung der meisten HP-Rechner, mit der bemerkenswerten
Ausnahme der RPL-Rechner im Modus ` STD `.

## NoLeadingZero

Zeigt bei Dezimalwerten kleiner als eins keine führende Null an, d. h. `.5` statt
`0.5`. Das entspricht der Darstellung von Zahlen auf HP-RPL-Rechnern im Modus
` STD `.

## MixedFractions

Zeigt Brüche bei Bedarf als gemischte Brüche an, z. B. erscheint `3/2` als `1 1/2`.

## ImproperFractions

Zeigt Brüche als unechte Brüche an, z. B. erscheint `3/2` als `3/2` und nicht als `1 1/2`.

## SmallFractions

Zeigt Brüche mit kleineren Zeichen an, z. B. `¹²/₄₃`

## BigFractions

Zeigt Brüche mit normalen Zeichen an, z. B. `¹²/₄₃`

## ModernBasedNumbers

Zeigt Zahlen mit Basis in der modernen DB48x-Syntax an, d. h. `#12AB₁₆` für
Hexadezimalzahlen auf dem Stack und `16#12AB` in der Befehlszeile.
Das Gegenteil ist `CompatibleBasedNumbers`.

## CompatibleBasedNumbers

Zeigt Zahlen mit Basis in der HP-Syntax an, d. h. `#12ABh` für Hexadezimalzahlen.
Das Gegenteil ist `ModernBasedNumbers`.

# Einstellungen für die Datumsanzeige

Diese Einstellungen legen fest, wie Datumsangaben angezeigt werden, sowohl in
der Statuszeile als auch bei Datumsobjekten wie `20261217_date`. Das Format
setzt sich aus vier unabhängigen Teilen zusammen: dem Trennzeichen, der
Reihenfolge von Tag, Monat und Jahr, dem Monat als Name oder Zahl und der
Anzeige des Wochentags.

Dieselben Einstellungen gibt es im Menü `Setup` unter `Status bar`. Dort
schaltet der Eintrag `Date` der Reihe nach durch die Reihenfolgen.

Die deutsche Schreibweise `17.12.2026` erhält man zum Beispiel mit:

```rpl
HideDayOfWeek HideMonthName DateDot
20261217_date →Text
ShowDayOfWeek ShowMonthName DateSlash
@ Expecting "17.12.2026"
```

Die Schreibweise nach ISO 8601, `2026-12-17`, erhält man mit:

```rpl
HideDayOfWeek HideMonthName YearFirst MonthBeforeDay DateDash
20261217_date →Text
ShowDayOfWeek ShowMonthName YearLast DayBeforeMonth DateSlash
@ Expecting "2026-12-17"
```

In beiden Beispielen wählt die erste Zeile das Format, die zweite zeigt ein
Datum in diesem Format, und die letzte Zeile stellt die Standardeinstellungen
wieder her.

## DateSlash

Trennt die Teile eines Datums mit `/`, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung.

## DateDash

Trennt die Teile eines Datums mit `-`, etwa `Thu 17-Dec-2026`.

## DateDot

Trennt die Teile eines Datums mit `.`, etwa `Thu 17.Dec.2026`.

## DateSpace

Trennt die Teile eines Datums mit einem Leerzeichen, etwa `Thu 17 Dec 2026`.

## DayBeforeMonth

Zeigt den Tag vor dem Monat, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung und das Gegenteil von `MonthBeforeDay`.

## MonthBeforeDay

Zeigt den Monat vor dem Tag, etwa `Thu Dec/17/2026`.
Das Gegenteil ist `DayBeforeMonth`.

## YearLast

Zeigt das Jahr nach Tag und Monat, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung und das Gegenteil von `YearFirst`.

## YearFirst

Zeigt das Jahr vor Tag und Monat. Zusammen mit `MonthBeforeDay` ergibt das
`Thu 2026/Dec/17`, zusammen mit `DayBeforeMonth` `Thu 2026/17/Dec`.
Das Gegenteil ist `YearLast`.

## ShowMonthName

Zeigt den Monat als abgekürzten Namen, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung und das Gegenteil von `HideMonthName`.

## HideMonthName

Zeigt den Monat als Zahl, etwa `Thu 17/12/2026`.
Das Gegenteil ist `ShowMonthName`.

## ShowDayOfWeek

Zeigt den Wochentag vor dem Datum, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung und das Gegenteil von `HideDayOfWeek`.

## HideDayOfWeek

Zeigt keinen Wochentag, etwa `17/Dec/2026`.
Das Gegenteil ist `ShowDayOfWeek`.

## FourDigitYear

Zeigt das Jahr vierstellig, etwa `Thu 17/Dec/2026`.
Das ist die Standardeinstellung und das Gegenteil von `TwoDigitYear`.

## TwoDigitYear

Zeigt das Jahr zweistellig, etwa `Thu 17/Dec/26`.
Das Gegenteil ist `FourDigitYear`.

## ShowDate

Zeigt das Datum in der Statuszeile. Das ist die Standardeinstellung und das
Gegenteil von `HideDate`. Die Anzeige von Datumsobjekten auf dem Stack ändert
sich dadurch nicht.

## HideDate

Zeigt kein Datum in der Statuszeile. Das Gegenteil ist `ShowDate`.

# Polynomeinstellungen

Einstellungen für `PRoot`, `PCoef`, `PEval`, `Zeros` und verwandte
Polynombefehle. Die numerischen Grenzen gelten für Koeffizientenvektoren, in
Polynome umgewandelte Ausdrücke und die interne Nullstellensuche. Einen neuen
Wert in der Befehlszeile zuweisen (z. B. `200 MaxPolynomialDegree`) oder nach
Tests mit `{ MaxPolynomialDegree } Purge Std` die Standardwerte wiederherstellen.

## NewStylePolynomials

Verwendet DB48X-Polynomobjekte für polynomorientierte Befehle, deren Ergebnis ein
Polynom in einer Variablen ist (typischerweise `X` aus `AlgebraVariable`).

Ist dieses Flag aktiv (Standard), liefert `PCoef` ein aus den gegebenen
Nullstellen gebildetes Polynom. Koeffizientenvektoren in absteigender
Gradreihenfolge – die Form, die `PEval`, `PRoot` und verwandte Befehle erwarten –
erhält man mit `ToArray` aus diesem Polynom oder indem man den Vektor direkt
aufbaut.

`PRoot`, `PCoef` und `PEval` akzeptieren als Eingabe ein Koeffizienten-Array,
eine Liste, ein Polynom oder einen Ausdruck in einer Variablen; Eingaben, die
keine Vektoren sind, werden intern in einen Koeffizientenvektor umgewandelt.

Das Gegenteil ist [CompatiblePolynomials](#compatiblepolynomials).

## CompatiblePolynomials

Verwendet Koeffizientenvektoren im HP-Stil für Befehle zu Nullstellen und
Koeffizienten von Polynomen.

Ist dieses Flag aktiv, liefert `PCoef` wie klassische RPL-Rechner ein
Koeffizienten-Array in absteigender Gradreihenfolge. `PRoot` akzeptiert weiterhin
Arrays, Listen und Polynome; mit `ToPolynomial` lässt sich ein
Koeffizientenvektor für symbolische Berechnungen in ein Polynomobjekt umwandeln.

Das Gegenteil ist [NewStylePolynomials](#newstylepolynomials).

## MaxPolynomialDegree

Maximaler Grad, den `PRoot`, `PCoef`, `PEval`, `Zeros` und die
Koeffizientenumwandlung (`ToPolynomial`, `ToArray` auf ein Polynom) akzeptieren.
Der Wert ist die höchste Potenz im Polynom (z. B. hat `[ 1 2 1 ]` den Grad 2).

Bereich 5 bis 100.000; Standard 100. Eingaben mit mehr als
`MaxPolynomialDegree + 1` Koeffizienten führen zu einem Dimensionsfehler.

## MaxLaguerreIterations

Maximale Anzahl von Iterationen des Laguerre-Verfahrens je Nullstelle, wenn
`PRoot` oder `Zeros` numerisch nach Nullstellen sucht (nach den Formeln für
niedrige Grade und der Suche nach rationalen Nullstellen).

Bereich 5 bis 1000; Standard 80. Ein höherer Wert kann bei schwierigen Polynomen
zur Konvergenz verhelfen; ein niedrigerer Wert führt in pathologischen Fällen
schneller zum Abbruch.

## MaxRootDivisor

Größte Ganzzahl, die als möglicher Teiler getestet wird, wenn `PRoot` oder
`Zeros` nach rationalen Nullstellen sucht (über die Teiler des Absolutglieds).

Bereich 5 bis 100.000.000; Standard 1.000.000. Größere Werte erlauben mehr exakte
rationale Nullstellen bei Polynomen mit großem Absolutglied, kosten aber mehr
Rechenzeit.

## ShowAsDecimal

Zeigt Ganzzahlen wie `25` und Brüche wie `3/2` als Dezimalwerte an.
Dadurch wirkt die Formatierung mit `FIX` oder `SCI` auch auf Ganzzahlen und
Brüche. Liegt z. B. `25` auf dem Stack, wird es nach `2 FIX` als `25.00`
angezeigt.

Das Gegenteil ist `ShowIntegersAndFractions`.

## ShowIntegersAndFractions

Zeigt Ganzzahlen wie `25` und Brüche wie `3/2` unverändert an.
Mit dieser Einstellung wird `25` nach `2 FIX` als `25` und nicht als `25.00`
angezeigt.

# Zifferngruppierung und Abstände in der Anzeige

DB48X kann Ziffern ähnlich wie die kaufmännischen HP-Rechner (z. B. HP17B)
gruppieren. Die DB48X-Variante ist über das `SeparatorModesMenu` vollständig
konfigurierbar.

## SeparatorModesMenu

Dieses Menü enthält die Konfiguration der Trennzeichen bei der Anzeige von Zahlen.

## MantissaSpacing

Legt die Gruppierung für den ganzzahligen Teil der Mantisse fest.

Der Standardwert ist `3`, d. h. nach jeder dritten Ziffer wird ein Trennzeichen
eingefügt. `123456789` erscheint als `123 456 789`. Nach `4 MantissaSpacing`
erscheint es als `1 2345 6789`. Der Wert `0` schaltet die Gruppierung ab.

## FractionSpacing

Legt die Gruppierung für den Nachkommateil der Mantisse fest.

Der Standardwert ist `5`, d. h. nach jeder fünften Ziffer wird ein Trennzeichen
eingefügt. `1.23456789` erscheint als `1.23456 789`. Nach `3 FractionSpacing`
erscheint es als `1.234 567 89`. Der Wert `0` schaltet die Gruppierung ab.

## BasedSpacing

Legt die Gruppierung für Zahlen mit Basis fest.

Der Standardwert ist `4`, d. h. nach jeder vierten Ziffer wird ein Trennzeichen
eingefügt. `#1234ABCDE` erscheint als `#1 234A BCDE₁₆`.
Nach `2 BasedSpacing` erscheint es als `#1 23 4A BC DE₁₆`.
Der Wert `0` schaltet die Gruppierung ab.

## NumberSpaces

Trennt Zifferngruppen mit schmalen Leerzeichen. Das ist die Standardeinstellung.

Zum Beispiel wird `1234.567890123` als `1 234.56789 012` angezeigt.

## NumberDotOrComma

Trennt Zifferngruppen mit Punkten, wenn `DecimalComma` aktiv ist, und mit
Kommas, wenn `DecimalDot` aktiv ist.

Zum Beispiel wird `1234.567890123` als `1,234.56789,012` angezeigt, wenn das
Dezimaltrennzeichen `.` ist, und als `1.234,56789.012`, wenn es `,` ist.

## NumberTicks

Trennt Zifferngruppen mit Hochkommas `’`.

Zum Beispiel wird `1234.567890123` als `1’234’567’890’123` angezeigt.

## NumberUnderscore

Trennt Zifferngruppen mit Unterstrichen `_`.

Zum Beispiel wird `1234.567890123` als `1_234_567_890_123` angezeigt.


## DecimalDot

Wählt den Punkt als Dezimaltrennzeichen, z. B. `1.23`

## DecimalComma

Wählt das Komma als Dezimaltrennzeichen, z. B. `1,23`


# Winkeleinstellungen

Der Winkelmodus bestimmt, wie der Rechner Winkelargumente interpretiert und wie
er Winkelergebnisse liefert.

DB48X hat vier Winkelmodi:

* [Degrees](#Degrees): Ein Vollkreis hat 360 Grad
* [Radians](#Radians): Ein Vollkreis hat 2π Radiant
* [Grads](#Grads): Ein Vollkreis hat 400 Gon
* [PiRadians](#PiRadians): Radiant als Vielfaches von π

## Degrees

Wählt Grad als Winkeleinheit. Ein Vollkreis hat 360 Grad.

## Radians

Wählt Radiant (Bogenmaß) als Winkeleinheit. Ein Vollkreis hat 2π Radiant,
und der Winkel wird als Zahlenwert angezeigt.

## Grads

Wählt Gon (Neugrad) als Winkeleinheit. Ein Vollkreis hat 400 Gon.

## PiRadians

Wählt Vielfache von π als Winkeleinheit. Ein Vollkreis hat 2π Radiant und wird
als Vielfaches von π angezeigt.

## SetAngleUnits

Ist diese Einstellung aktiv, liefern die inversen trigonometrischen Funktionen
`asin`, `acos` und `atan` einen Wert mit einer Einheit, die dem aktuellen
`AngleMode` entspricht. So bleiben auf dem Stack Werte erhalten, die den
Winkelmodus bewahren, mit dem sie berechnet wurden. Die gegenteilige Einstellung
ist `NoAngleUnits`.

`sin`, `cos` und `tan` berechnen ihren Wert unabhängig von dieser Einstellung
anhand der Einheit. Anders gesagt: `30_° SIN` ergibt immer `0.5`, auch im Modus
`Rad` oder `Grad`.

## NoAngleUnits

Dies ist die gegenteilige Einstellung zu `SetAngleUnits`. Inverse
trigonometrische Funktionen verhalten sich wie beim ursprünglichen HP-48 und
liefern einen Zahlenwert, der vom aktuellen Winkelmodus abhängt.


# Befehlsanzeige

DB48X kann Befehle entweder in einer kurzen, traditionellen Schreibweise
anzeigen, die meist mit der Schreibweise der HP-48-Serie übereinstimmt, oder in
einer alternativen längeren Schreibweise. Zum Beispiel heißt der Befehl zum
Speichern eines Werts in einer Variablen beim HP-48 `STO` und kann bei DB48X auch
`Store` geschrieben werden.

Bei Befehlen spielt Groß-/Kleinschreibung keine Rolle, und unabhängig vom
Anzeigemodus werden alle Schreibweisen als Eingabe akzeptiert.

DB48X hat vier Modi für die Schreibweise von Befehlen:

* [Lowercase](#LowerCase): Anzeige als ` sto `
* [Uppercase](#UpperCase): Anzeige als `STO`
* [Capitalized](#Capitalized): Anzeige als ` Sto `
* [LongForm](#LongForm): Anzeige als `Store`

Es gibt vier entsprechende Einstellungen für die Anzeige eines Variablennamens
wie `varName`:

* [LowercaseNames](#LowerCaseNames): Anzeige als ` varname `
* [UppercaseNames](#UpperCaseNames): Anzeige als ` VARNAME `
* [CapitalizedNames](#CapitalizedNames): Anzeige als ` VarName `
* [LongFormNames](#LongFormNames): Anzeige als `varName`


## LowerCase

Zeigt Befehle in der Kurzform in Kleinbuchstaben an, z. B. ` sto `.

## UpperCase

Zeigt Befehle in der Kurzform in Großbuchstaben an, z. B. `STO`.

## Capitalized

Zeigt Befehle in der Kurzform mit großem Anfangsbuchstaben an, z. B. ` Sto `.

## LongForm

Zeigt Befehle in der Langform an, z. B. `Store`.

## LowerCaseNames

Zeigt Namen in Kleinbuchstaben an, z. B. erscheint `varName` als ` varname `.

## UpperCaseNames

Zeigt Namen in Großbuchstaben an, z. B. erscheint `varName` als ` VARNAME `.

## CapitalizedNames

Zeigt Namen mit großem Anfangsbuchstaben an, z. B. erscheint `varName` als ` VarName `.

## LongFormNames

Zeigt Namen in der Langform an, z. B. erscheint `varName` als `varName`.



# Genauigkeitseinstellungen

## Precision

Legt die Standard-Rechengenauigkeit als Anzahl von Dezimalstellen fest. Zum
Beispiel sorgt `7 Precision` für mindestens 7 Dezimalstellen bei Berechnungen,
und `1.0 3 /` ergibt dann `0.3333333`.

DB48X unterstützt eine beliebige Genauigkeit für [Dezimalzahlen](#decimal-numbers),
begrenzt nur durch Speicher, Rechenleistung und die Größe der eingebauten
Konstanten, die für die Berechnung transzendenter Funktionen benötigt werden.

## SolverImprecision

Legt die Anzahl der Stellen fest, die beim Lösen ignoriert werden können. Der
Standardwert ist 6, d. h. bei einer aktuellen Genauigkeit von 24 wird nur auf
18 Stellen genau gelöst (24-6).

Siehe auch `IntegrationImprecision`

## MaxNumberBits

Legt die maximale Anzahl von Bits für Zahlen fest.

Operationen mit großen Ganzzahlen können sehr lange dauern, insbesondere ihre
Anzeige auf dem Stack. Mit dem Standardwert von 1024 Bit lässt sich `100!`
berechnen, die Berechnung von `200!` führt jedoch zum Fehler
`Number is too big`. Mit einem höheren Wert für `MaxNumberBits`, etwa
`2048 MaxNumberBits`, lässt es sich trotzdem berechnen.

Die Einstellung gilt für die ganzzahligen Bestandteile einer Zahl, also getrennt
für Zähler und Nenner eines Bruchs bzw. für Real- und Imaginärteil einer
komplexen Zahl. Eine komplexe Zahl aus zwei Brüchen kann daher bis zum Vierfachen
der hier angegebenen Bitzahl belegen.

## MaxFactorsBits

Maximale Bitanzahl für Ganzzahlen, die von den Primzahlbefehlen akzeptiert
werden: `IsPrime`, `Factors`, `NextPr` und `PrevPr`.

Der Wert kann zwischen 64 und 1024 Bit liegen (Standard 160). Ganzzahlen über
dieser Grenze lösen den Fehler `Number is too big` aus. Ein höherer Wert erlaubt
das Faktorisieren größerer Zahlen, erhöht aber Speicherbedarf und Rechenzeit für
Pollards Rho-Methode und den Miller-Rabin-Test. Ein niedrigerer Wert kann eine
übermäßige CPU-Last bei großen Eingaben verhindern.

## MaxFactorIterations

Maximale Anzahl der Iterationen von Pollards Rho-Methode je Versuch beim
Faktorisieren von Ganzzahlen mit `Factors`.

Der Wert kann zwischen 1024 und 16.777.216 liegen (Standard 4.194.304). Wird
innerhalb dieser Grenze bei einem Rho-Versuch kein Faktor gefunden, probiert der
Algorithmus den nächsten zufälligen Startpunkt. Sind alle Versuche erschöpft,
wird der Fehler `Bad argument
value` gemeldet. Ein niedrigerer Wert beschleunigt das Erkennen eines Fehlschlags
bei schwer faktorisierbaren Zahlen (z. B. Produkten zweier großer Primzahlen);
ein höherer Wert erlaubt das Faktorisieren schwierigerer Semiprimzahlen auf
Kosten längerer Laufzeit.

## SolverIterations

Anzahl der Versuche des Lösers, eine Lösung zu finden.

## SolverImprecision

Vom Löser tolerierte relative Ungenauigkeit

## SolverShuffles

Anzahl der Male, die der Löser den Testvektor um Fehler und Singularitäten herum
umverteilt.


## MathModesMenu

Das `MathModesMenu` steuert Einstellungen für mathematische Berechnungen.

* `SymbolicResults`
* `AutoSimplify`


# Basiseinstellungen

Ganzzahlige Werte lassen sich in verschiedenen Basen darstellen:

* [Binär](#Binary) ist Basis 2
* [Oktal](#Octal) ist Basis 8
* [Dezimal](#Decimal) ist Basis 10
* [Hexadezimal](#Hexadecimal) ist Basis 16

## Binary

Wählt die Basis 2

## Octal

Wählt die Basis 8

## Decimal

Wählt die Basis 10

## Hexadecimal

Wählt die Basis 16

## Base

Wählt eine beliebige Basis für Berechnungen

## WordSize

Speichert die aktuelle [Wortgröße](#wordsize) in Bit. Die Wortgröße wird für
Operationen mit Zahlen mit Basis verwendet. Der Wert muss größer als 1 sein; die
Anzahl der Bits ist nur durch Speicher und Rechenleistung begrenzt.

## RecallWordSize

Liefert die aktuelle [Wortgröße](#wordsize) in Bit.


# Feinabstimmung von Befehlen

Mit verschiedenen Einstellungen lassen sich bestimmte Befehle feinabstimmen.
Siehe auch `IntegrationIterations` und [Polynomeinstellungen](#polynomeinstellungen).

## MaxRewrites

Legt die maximale Anzahl von Umschreibungen in einer Gleichung fest.

[Umschreibungen von Gleichungen](#rewrite) können in Endlosschleifen geraten,
z. B. kann `'X+Y' 'A+B'
'B+A' rewrite` nie enden, da es die Terme immer wieder umschreibt. Diese
Einstellung gibt an, wie viele Umschreibversuche unternommen werden, bevor ein
Fehler gemeldet wird.

## →QIterations

Legt die maximale Anzahl von Iterationen bei der Umwandlung eines Dezimalwerts
in einen Bruch fest. Zum Beispiel ergibt `1 →FracIterations 3.1415926 →Frac` den
Wert `22/7`, während `3 →FracIterations 3.1415926 →Frac` den Wert `355/113`
ergibt.

## →QDigits

Legt die maximale Anzahl von Genauigkeitsstellen bei der Umwandlung eines
Dezimalwerts in einen Bruch fest. Zum Beispiel ergibt
`2 →FracDigits 3.1415926 →Frac` den Wert `355/113`.

## →QπMaxPrime

Legt die größte Primzahl fest, die beim Herausziehen quadratischer Faktoren
während der Umwandlung mit [→Qπ](#toqπ) verwendet wird. Bei der Umwandlung einer
Dezimalzahl in eine rationale Form mit den Faktoren π, √*n*, ln oder *e*
quadriert der Algorithmus den Wert, wandelt ihn in einen Bruch um und zieht dann
Quadratzahlen aus Zähler und Nenner heraus. Diese Einstellung begrenzt, welche
Primzahlen ausprobiert werden (2 bis 10000, Standard 100). Kleinere Werte
beschleunigen die Umwandlung auf DM32/DM42, verfehlen dafür aber manche
√*n*-Vereinfachungen bei Zahlen, deren Quadrat große Primfaktoren hat.


# Benutzeroberfläche

Verschiedene Aspekte der Benutzeroberfläche lassen sich anpassen, darunter das
Aussehen der Softmenüs. Menüs können ein- oder dreizeilig angezeigt werden, mit
18 (mit Shift) oder 6 (flach) Funktionen pro Seite, und es gibt zwei visuelle
Themen für die Beschriftungen: abgerundet oder eckig.

## Header

Der Befehl `Header` aktualisiert eine spezielle Variable, die ebenfalls `Header`
heißt.

Ist diese Variable vorhanden, muss ihre Auswertung etwas grafisch Darstellbares
ergeben, entweder direkt ein Grafikobjekt oder einen (ggf. mehrzeiligen) Text.

Ist ein eigener Header angegeben, wird der normale Inhalt der Kopfzeile, also
Datum, Uhrzeit und Name der Zustandsdatei, nicht mehr angezeigt. Statusanzeigen
(Annunciators) und Batteriestatus werden jedoch weiterhin darübergelegt.

Der Programmierer muss sicherstellen, dass das Header-Programm an diesen Stellen
keine wichtigen Daten zeichnet und sich „gut benimmt“, also z. B. nichts auf dem
Stack zurücklässt. Erzeugt das Header-Programm einen Fehler, kann dieser den
normalen Betrieb des Rechners stören.

Das folgende Beispiel zeigt in einer zweizeiligen Kopfzeile die aktuelle Uhrzeit,
den aktuellen Pfad, das Datum und den freien Speicher, mit einem
`CustomHeaderRefresh` von 10 Sekunden.

```rpl
« TIME " " PATH TAIL TOTEXT + + "
" + DATE + " Mem: " + MEM + »
HEADER
10000 CustomHeaderRefresh
```

## CustomHeaderRefresh

Diese Einstellung gibt an, wie oft ein benutzerdefinierter `Header` ausgewertet
wird. Das Zeitintervall wird in Millisekunden angegeben.

## ThreeRowsMenus

Zeigt Menüs auf bis zu drei Zeilen an, wobei die Funktionen mit Shift und
doppeltem Shift über der primären Menüfunktion angezeigt werden.

## SingleRowMenus

Zeigt Menüs auf einer einzigen Zeile an; die Beschriftungen wechseln mit Shift.

## FlatMenus

Zeigt Menüs auf einer einzigen Zeile an, flach auf mehrere Seiten verteilt.

## RoundedMenus

Zeigt Menüs mit abgerundeten schwarzen oder weißen Reitern an.

## SquareMenus

Zeigt Menüs mit eckigen weißen Reitern an.

## CursorBlinkRate

Legt die Blinkfrequenz des Cursors in Millisekunden fest, zwischen 50 ms
(20 Blinkvorgänge pro Sekunde) und 5000 ms (Blinken alle 5 Sekunden).

## ShowBuiltinUnits

Zeigt die eingebauten Einheiten im `UnitsMenu` auch dann an, wenn eine
Einheitendatei geladen wurde.

## HideBuiltinUnits

Blendet die eingebauten Einheiten im `UnitsMenu` aus, wenn eine Einheitendatei
geladen wurde. Kann die Einheitendatei nicht geladen werden, erscheinen die
eingebauten Einheiten trotzdem.

## MultiLineResult

Zeigt das Ergebnis (Ebene 1 des Stacks) mehrzeilig an.
Das Gegenteil ist [SingleLineResult](#singlelineresult).
Die übrigen Stack-Ebenen werden durch [MultiLineStack](#multilinestack) gesteuert.

## SingleLineResult

Zeigt das Ergebnis (Ebene 1 des Stacks) einzeilig an.
Das Gegenteil ist [MultiLineResult](#multilineresult).
Die übrigen Stack-Ebenen werden durch [SingleLineStack](#singlelinestack) gesteuert.

## MultiLineStack

Zeigt die Stack-Ebenen nach der ersten mehrzeilig an.
Das Gegenteil ist [SingleLineStack](#singlelinestack).
Die übrigen Stack-Ebenen werden durch [MultiLineResult](#multilineresult) gesteuert.

## SingleLineStack

Zeigt die Stack-Ebenen nach der ersten einzeilig an.
Das Gegenteil ist [MultiLineStack](#multilinestack).
Die übrigen Stack-Ebenen werden durch [SingleLineResult](#singlelineresult) gesteuert.

## GraphicResultDisplay

Zeigt die erste Stack-Ebene (Ergebnis) bei Objekten wie Ausdrücken oder Matrizen
grafisch an. Diese Einstellung kann gegenüber reiner Textdarstellung die
CPU-Auslastung erhöhen und die Batterielaufzeit verkürzen.

Das Gegenteil ist [TextResultDisplay](#textresultdisplay)

## TextResultDisplay

Zeigt die erste Stack-Ebene (Ergebnis) als reinen Text an.

Das Gegenteil ist [TextResultDisplay](#textresultdisplay)

## GraphicStackDisplay

Zeigt die Stack-Ebenen über der ersten bei Objekten wie Ausdrücken oder Matrizen
grafisch an. Diese Einstellung kann gegenüber reiner Textdarstellung die
CPU-Auslastung erhöhen und die Batterielaufzeit verkürzen.

Das Gegenteil ist [TextStackDisplay](#textstackdisplay)

## TextStackDisplay

Zeigt die Stack-Ebenen über der ersten als reinen Text an.

Das Gegenteil ist [GraphicStackDisplay](#graphicstackdisplay)

## AutoScaleStack

Verkleinert bei [grafischer Ergebnisanzeige](#graphicresultdisplay) automatisch
die Schriftgröße, damit die Stack-Elemente passen. Diese Einstellung kann
gegenüber einer Darstellung in fester Größe die CPU-Auslastung erhöhen und die
Batterielaufzeit verkürzen.

Das Gegenteil ist [NoStackAutoScale](#nostackautoscale).


## NoStackAutoScale

Verkleinert bei [grafischer Ergebnisanzeige](#graphicresultdisplay) die
Schriftgröße nicht automatisch, damit die Stack-Elemente passen.

Das Gegenteil ist [AutoScaleStack](#autoscalestack).

## MaximumShowWidth

Maximale Anzahl horizontaler Pixel für die Anzeige eines Objekts mit
[Show](#show).

## MaximumShowHeight

Maximale Anzahl vertikaler Pixel für die Anzeige eines Objekts mit [Show](#show).

## EditorWrapColumn

Spalte, ab der der Editor lange Codezeilen umbricht.
Der Umbruch erfolgt am Ende eines Objekts, nicht mitten darin.

## TabWidth

Breite eines Tabulators im Editor in Pixeln.

## ExitKeepsMenu

Standardmäßig löscht die Taste `EXIT` außerhalb der Bearbeitung das aktuelle Menü.
Ist `ExitKeepsMenu` gesetzt, löscht die Taste `EXIT` das Menü nicht.

## ExitClearsMenu

Stellt das Standardverhalten wieder her, bei dem `EXIT` außerhalb der Bearbeitung
das aktuelle Menü löscht.

## ShowEmptyMenu

Zeigt leere Menüeinträge an. Wählt man z. B. das `VariablesMenu`, obwohl keine
Variable definiert ist, erscheint ein leeres Menü.

## HideEmptyMenu

Stellt das Standardverhalten wieder her, bei dem leere Menüeinträge nicht
angezeigt werden, sodass mehr Platz für die Stack-Anzeige bleibt.

## ExplicitConstants

Verlangt eine explizite Markierung, um eine Konstante aus der
Konstantenbibliothek zu kennzeichnen.
Das Gegenteil ist `AutomaticConstants`

## AutomaticConstants

Erkennt beim Parsen Konstanten aus der Konstantenbibliothek auch ohne explizite
Konstantenmarkierung `Ⓒ`. Zum Beispiel wird `G` als `ⒸG` geparst.

Anders als bei Symbolen oder Befehlen wird bei Konstanten stets zwischen Groß-
und Kleinschreibung unterschieden, da es Konstanten gibt, die sich nur darin
unterscheiden, etwa `ⒸG` (Gravitationskonstante) und `Ⓒg`
(Fallbeschleunigung auf der Erde).

Existiert beim Parsen eine globale Variable gleichen Namens, hat diese Vorrang
vor der Konstanten. Namen in einfachen Anführungszeichen wie `'c'` beziehen sich
immer auf Variablen, ebenso Namen mit dem Präfix `Ⓥ`.

Das Gegenteil ist `ExplicitConstants`

## ExplicitXLibs

Verlangt eine explizite Markierung, um ein Bibliothekselement aus der Bibliothek
zu kennzeichnen.
Das Gegenteil ist `AutomaticConstants`

## AutomaticXLibs

Erkennt beim Parsen Bibliothekseinträge auch ohne explizite
Bibliotheksmarkierung `Ⓛ`.

```rpl
AutomaticXlibs
```

Mit dieser Einstellung funktioniert ein benannter Bibliothekseintrag wie
`SiDensity` wie ein eingebauter Befehl und ruft den von der Bibliothek
bereitgestellten Eintrag `SiDensity` auf.


```rpl
255_°C SiDensity
@ Expecting 5.11894 93475 7⁳¹⁴ (cm↑3)⁻¹
```

Das Flag `AutomaticXLibs` ist das Gegenteil von `ExplicitXLibs`:

```rpl
ExplicitXLibs
```

Mit `ExplicitXLibs` erzeugt die Eingabe von `'SiDensity'` einfach einen Namen:

```rpl
SiDensity
@ Expecting 'SiDensity'
```


# Statistikeinstellungen

## LinearFitSums

Ist diese Einstellung aktiv, arbeiten Statistikfunktionen, die Summen liefern,
etwa `ΣXY` oder `ΣX²`, ohne Anpassung der Daten, d. h. so, als wäre das
Regressionsmodell in `ΣParameters` `LinearFit`.

## CurrentFitSums

Ist diese Einstellung aktiv, passen Statistikfunktionen, die Summen liefern, etwa
`ΣXY` oder `ΣX²`, ihre Eingabe an das aktuelle Regressionsmodell in der
speziellen Variablen `ΣParameters` an, so wie es für `LinearRegression` nötig
ist.

## RandomGeneratorBits

Legt die Anzahl der vom ACORN-Zufallszahlengenerator erzeugten Zufallsbits fest,
zwischen 32 und 4096 Bit. Der Standardwert ist 128 Bit. Ein kleinerer Wert
verbraucht weniger Speicher und beschleunigt die Berechnungen, allerdings sind
dann manche Stellen der erzeugten Zahlen möglicherweise nicht ausreichend
zufällig. Umgekehrt erhöht ein größerer Wert die echte Zufälligkeit der erzeugten
Zahlen und sollte verwendet werden, wenn man Zufallszahlen mit höherer
[Genauigkeit](#precision) als den standardmäßigen 24 Stellen benötigt.

Bei einem Wert von 64 enthalten die erzeugten Zufallszahlen z. B. sehr oft Nullen
nach der 12. Stelle. Das liegt daran, dass 64 Zufallsbits nur 20 Dezimalstellen
entsprechen, also weniger als die standardmäßige 24-stellige Genauigkeit von
DB48X.

## RandomGeneratorOrder

Legt die Ordnung des ACORN-Zufallszahlengenerators fest, also den Wert, der in
der ACORN-Dokumentation `k` heißt. Das ist die Anzahl der zwischen den
Erzeugungen aufbewahrten Startwerte. Ein höherer Wert benötigt mehr Speicher und
Rechenzeit, erzeugt aber Zufallszahlen höherer Qualität. Bei DB48X kann die
ACORN-Ordnung zwischen 10 und 256 liegen. Der Standardwert ist 32.


# Kompatibilitätseinstellungen

Verschiedene Einstellungen steuern die Kompatibilität von DB48X mit verschiedenen Klassen von HP-Rechnern.

## DetailedTypes

Der Befehl `Type` liefert detaillierte DB48X-Typwerte, die alle DB48X-Objekttypen
unterscheiden können, z. B. Objekte in Polar- und kartesischer Form oder die drei
internen Darstellungen von Dezimalzahlen. Die gelieferten Werte sind alle
negativ, was sie von den RPL-Standardwerten unterscheidet und es erlaubt, Code zu
schreiben, der sowohl die kompatiblen als auch die detaillierten Werte
akzeptiert.

Das Gegenteil ist [CompatibleTypes](#compatibletypes).

## CompatibleTypes

Der Befehl `Type` liefert Werte, die den auf Seite 3-262 des HP50G Advanced
Reference Manual dokumentierten Werten so nahe wie möglich kommen. Das Gegenteil
ist [NativeTypes](#nativetypes).

## CompatibleGROBs

Ist dieses Flag gesetzt, erzeugen Grafikoperationen HP48-kompatible GROB-Objekte.
HP-kompatible Objekte belegen etwas mehr Speicher. Das Gegenteil ist
`PackedBitmaps`.

## PackedBitmaps

Ist dieses Flag gesetzt, erzeugen Grafikoperationen DB48x-Grafikobjekte, die
etwas kompakter und effizienter sind als HP-Grafikobjekte, insbesondere wenn die
Breite kein Vielfaches von 8 ist. Stellt man z. B. die Zahl 32 im HP-Format dar,
belegt sie 328 Byte, im DB48x-Format nur 281 Byte. Das Gegenteil ist
`CompatibleGROBs`.

## NumberedVariables

Dieses Flag aktiviert nummerierte Variablen, ähnlich wie bei früheren RPN-Rechnern. Ist die Einstellung aktiv, speichert z. B. `2.5 0 STO` den Wert 2,5 im nummerierten Register `0`.

## NoNumberedVariables

Dieses Flag deaktiviert nummerierte Variablen und verhält sich eher wie RPL-Rechner. Ist die Einstellung aktiv, erzeugt z. B. `2.5 0 STO` den Fehler `Invalid name`.

## IgnoreSymbolCase

Ignoriert Groß-/Kleinschreibung bei Symbolen, d. h. die Variablen `X` und `x` sind identisch.
Das unterscheidet sich von der Funktionsweise von RPL auf HP-Rechnern.

## DistinguishSymbolCase

Unterscheidet Groß-/Kleinschreibung bei Symbolen, d. h. die Variablen `X` und `x` sind verschieden.
So funktioniert RPL auf HP-Rechnern.


## ListAsProgram

Ist diese Einstellung gesetzt, verhält sich DB48X wie der HP48S und spätere
HP-Geräte und wertet Listen aus, als wären sie Programme. Zum Beispiel liefert
`{ 1 2 + } EVAL` den Wert `3`. Standard ist [ListAsData](#listasdata).

## ListAsData

Ist diese Einstellung gesetzt, verhält sich DB48X wie der HP28 und wertet Listen
als Daten aus. Zum Beispiel liefert `{ 1 2 + } EVAL` die Liste `{ 1 2 + }`.


## KillOnError

Ein Fehler beendet das Programm, ohne die Möglichkeit zu geben, das Problem zu
debuggen. Zum Debuggen muss das Programm mit `Debug` gestartet und dann der
Befehl `Continue` verwendet werden.


## DebugOnError

Ein Fehler während eines Programms startet den Debugger, sodass man das Problem
beheben kann, bevor die Ausführung fortgesetzt wird. Das ist die
Standardeinstellung.


## TruthLogicForIntegers

Ist dieses Flag gesetzt, liefern [logische Operationen](#logical-operations) wie
`and` oder `not` auf Ganzzahlen angewendet `True` oder `False`, zur
Kompatibilität mit den HP-Implementierungen von RPL.

Die gegenteilige Einstellung ist `BitwiseLogicForIntegers`.

## BitwiseLogicForIntegers

Ist dieses Flag gesetzt, liefern [logische Operationen](#logical-operations) wie
`and` oder `not` auf Ganzzahlen angewendet ein bitweises numerisches Ergebnis,
was von den HP-Implementierungen von RPL abweicht.

Die gegenteilige Einstellung ist `TruthLogicForIntegers`.

## ListRecursionDepth

Diese Einstellung legt die Rekursionstiefe für `Map`, `Reduce` oder `Filter` fest.
Standardmäßig ist sie auf `1` gesetzt, d. h. die Rekursion gilt nur für die
oberste Ebene der Liste. Das entspricht der Funktionsweise von `Map`, `Reduce` und
`Filter` in den meisten Programmiersprachen.

Mit einem Wert größer als `1` lässt sich über die erste Ebene hinaus rekursiv
arbeiten. Beim HP50G wird `Map` rekursiv auf alle Ebenen angewendet. Das erreicht
man, indem man `ListRecursionDepth` auf `0` setzt.


# Auswertungseinstellungen

Die folgenden Einstellungen betreffen die Auswertung von Programmen und Objekten.

## SaveLastArguments

Speichert bei interaktiver Auswertung von Befehlen die letzten Argumente.
Abgeschaltet wird dies mit `NoLastArguments`.

Das Speichern von Argumenten während der Programmausführung wird durch eine
eigene Einstellung gesteuert, `ProgramLastArguments`.

## NoLastArguments

Schaltet das Speichern der letzten Argumente bei interaktiver Auswertung von
Befehlen ab.

## ProgramLastArguments

Speichert die letzten Argumente während der Programmausführung. Das kann die
Leistung beeinträchtigen und ist standardmäßig abgeschaltet
(`NoProgramLastArguments`).

## NoProgramLastArguments

Schaltet das Speichern von Befehlsargumenten während der Programmausführung ab.
Ist `SaveLastArguments` gesetzt, werden die Argumente interaktiver Befehle
weiterhin gespeichert.

## MaxNameChainLength

Maximale Länge einer Namenskette bei der Auswertung.

Ein Name, dessen Auswertung wieder einen Namen ergibt, bildet eine Namenskette.
Bei der Auswertung von Namen prüft der Rechner, ob man zum ursprünglichen Namen
zurückkehrt, was auf eine unendliche Rekursion hinweist. Außerdem begrenzt er die
Anzahl der auf diese Weise verfolgten Namen auf den Wert von
`MaxNameChainLength` (standardmäßig 32).

Damit werden unendliche Rekursionen in Programmen (wenn ein Name auf sich selbst
verweist) oder ineffiziente Programmierung erkannt (wenn das Programm auf sehr
langen Namensketten beruht, die der Programmierer vermutlich vereinfachen kann).

## MaxCallRecursion

Maximale Tiefe rekursiver Aufrufe

Die Einstellung `MaxCallRecursion` begrenzt die Anzahl erlaubter rekursiver
Aufrufe, damit ein fehlerhaftes RPL-Programm unterbrochen wird, bevor es den
gesamten Speicher verbraucht

## MaxStackDepth

Maximale Stack-Tiefe bei rekursiven Funktionsaufrufen

Ruft sich eine Funktion rekursiv selbst auf, legt sie Argumente auf den Stack.
Ist die Abbruchbedingung nicht korrekt, endet dies womöglich erst, wenn der
Speicher erschöpft ist, was lange dauern kann. Als Schutz vor unbegrenzter
Rekursion prüfen Funktionsaufrufe, ob die Stack-Tiefe eine bestimmte Schwelle
überschreitet, und lehnen den Aufruf dann mit der Meldung `Stack is too deep` ab.

# Plot-Einstellungen

Die folgenden Einstellungen betreffen das Zeichnen von Plots

## GraphingTimeLimit

Maximale Zeit in Millisekunden für die grafische Darstellung eines Objekts.
Standard ist 250 ms.

## ShowTimeLimit

Maximale Zeit in Millisekunden für die Darstellung eines Objekts mit dem Befehl
`Show`. Standard ist 10000 (10 s)

## ResultGraphingTimeLimit

Maximale Zeit für die grafische Darstellung des Ergebnisses (Ebene 1 des Stacks).
Standardwert ist 1500 (1,5 s)

## StackGraphingTimeLimit

Maximale Zeit für die Darstellung der Stack-Ebenen über Ebene 1. Standardwert ist
250 ms.

## TextRenderingSizeLimit

Größengrenze in Byte für Objekte, die auf dem Stack dargestellt werden. Größere Objekte werden auf dem Stack etwa als
`Large text (399 bytes)` angezeigt.

## GraphRenderingSizeLimit

Größengrenze in Byte für Objekte, die auf dem Stack grafisch dargestellt werden.
Größere Objekte werden als Text angezeigt.


## XYPlotBins

Anzahl der Felder (Bins) beim Zeichnen von XY-Plots (z. B. `TruthPlot`), wenn
`Resolution` auf dem Standardwert `0` steht.


## StatsPlotBins

Anzahl der Klassen (Bins) beim Zeichnen statistischer Plots (z. B. `BarPlot`),
wenn `Resolution` auf dem Standardwert `0` steht.


# Zustände

Der Rechner kann seinen Zustand in Dateien mit der Endung `.48S` speichern und
daraus wiederherstellen. Diese Funktion ist über das Menü `Setup` (Shift-`0`)
erreichbar.

In Zustandsdateien werden folgende Informationen gespeichert:

* Globale Variablen
* Stack-Inhalt
* Einstellungen
