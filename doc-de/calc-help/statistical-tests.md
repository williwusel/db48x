# Statistische Tests

Der Bereich StatTests der Funktionsbibliothek macht aus der Student-, der
Chi-Quadrat- und der Fisher-Verteilung die Tests, die damit tatsächlich
durchgeführt werden. Die Grundlagen waren bereits vorhanden: ΣData und seine
Summen, LR, Corr auf der einen Seite und die drei oberen Verteilungsränder UTPT,
UTPC und UTPF auf der anderen. Was fehlte, war die Brücke – welche Teststatistik
zu bilden und welcher Verteilungsrand abzulesen ist.

Die Einträge sind nach der zugrunde liegenden Verteilung gruppiert, und so merkt
man sie sich auch: Ein Vergleich von Mittelwerten ist ein Student-Test, eine
Häufigkeit oder eine Varianz ein Chi-Quadrat-Test, ein Varianzverhältnis ein
Fisher-Test.

**Was sie liefern.** Die Teststatistik, ihre Freiheitsgrade und den p-Wert, mit
Tag, jeweils in einer Stack-Ebene. **Kein Urteil.** Ein Test entscheidet nicht; er
misst, wie überraschend die Daten wären, wenn die Nullhypothese zuträfe. Ob 0,035
klein genug ist, ist eine Frage der Kosten eines Irrtums, und die gehört dem
Menschen, nicht dem Rechner. Die folgenden Beispiele sagen, was die Zahl bei den
üblichen Schwellen bedeutet und wo sich die Antwort ändern würde.

**Was sie entgegennehmen.** Zusammenfassende Kennzahlen – eine Anzahl, einen
Mittelwert, eine Standardabweichung –, denn diese liest man aus einer Tabelle oder
einem Bericht ab. Wie im Bereich Probability können die Werte einzeln oder in
einer Liste der richtigen Länge übergeben werden, und die Länge wird geprüft,
bevor irgendetwas berechnet wird. Drei Einträge benötigen die Daten selbst und
sagen das auch: `Chi2GOF` nimmt zwei Listen, `Chi2Indep` eine Matrix, `Anova1`
eine Liste von Listen. Zwei weitere nehmen gar nichts entgegen und lesen das
aktuelle ΣData: `TTestLR` und `FTestLR`.

Bei den Student-Tests ist der p-Wert zweiseitig, da die übliche Frage lautet, ob
sich zwei Dinge unterscheiden, und nicht, welches größer ist; für eine einseitige
Frage halbiert man ihn. Beim Chi-Quadrat-Test und bei der Varianzanalyse ist er
der obere Verteilungsrand, die einzige Richtung, in die diese Tests zeigen können.

**Wie man den p-Wert liest.** Er ist die Wahrscheinlichkeit, Daten zu beobachten,
die mindestens so extrem sind wie die vorliegenden, **falls H₀ zuträfe**. Vorab
legt man eine Schwelle α fest, und die Regel ist kurz:

* **p < α** – H₀ verwerfen und zugunsten von H₁ schließen. Die Daten wären
  überraschend, wenn H₀ gälte.
* **p ≥ α** – H₀ **nicht** verwerfen. Das ist nicht dasselbe wie der Schluss, H₀
  sei wahr: Ein Test, der nichts sieht, betrachtet vielleicht zu wenige
  Beobachtungen. Das Fehlen eines Beweises ist kein Beweis des Fehlens.

Diese Asymmetrie ist die ganze Disziplin der Übung. Ein Test kann überführen; er
kann nicht freisprechen.

α = 0,05 ist eine **Konvention, kein Gesetz** – sie geht auf eine Bemerkung
Fishers zurück und auf die Tabellen, die sich 1925 drucken ließen. Man wählt α
danach, was die beiden möglichen Fehler kosten: eine wahre H₀ zu verwerfen
(Fehlalarm, Fehler 1. Art) gegenüber einer falschen H₀, die nicht verworfen wird
(übersehener Effekt, Fehler 2. Art). Ein Suchtest, der nichts übersehen darf,
verlangt ein großzügiges α; eine Behauptung, deren Umsetzung teuer wird, verlangt
0,01 oder weniger. Man legt α **vor** dem Blick auf die Daten fest – die Schwelle
nachträglich so zu wählen, dass die Antwort passt, ist die älteste Art, sich mit
Statistik selbst zu täuschen.

Zwei Fehlinterpretationen verdienen Erwähnung. Der p-Wert ist **nicht** die
Wahrscheinlichkeit, dass H₀ wahr ist; er wird unter der Annahme von H₀ berechnet
und fragt nach den Daten, nicht umgekehrt. Und ein statistisch signifikantes
Ergebnis ist deshalb noch nicht bedeutsam: Bei hinreichend großer Stichprobe
überschreitet auch ein belanglos kleiner Unterschied jede Schwelle. Man sollte
neben dem p-Wert auch die Teststatistik lesen.

**Ein Wort zu den Beispielen.** Jedes endet mit `3 →List` oder `4 →List`. Das ist
ein Kunstgriff dieser Dokumentation, die einen einzelnen Wert zum Prüfen braucht,
und **nicht einzutippen**: Über die Tastatur aufgerufen, legt ein Eintrag seine
Ergebnisse jeweils in eine eigene Stack-Ebene, und genau das will man. Tippt man
es trotzdem, kostet das mehr als eine seltsame Anzeige – →List wird zum letzten
Befehl, der eine Stelligkeit angibt, sodass LastArguments meldet, was →List
verbraucht hat (die Ergebnisse und die Anzahl), statt was der Test verbraucht hat.
Ruft man den Test allein auf, antwortet LastArguments mit der Liste seiner eigenen
Argumente, die auch die Args-Einträge akzeptieren.


## StatTestsLibrary

Elf Tests auf Basis der Student-, Chi-Quadrat- und Fisher-Verteilung, in drei
Untermenüs: [StudentTests](#studenttestslibrary) vergleicht Mittelwerte,
[Chi2Tests](#chi2testslibrary) behandelt Häufigkeiten und Varianzen,
[FisherTests](#fishertestslibrary) vergleicht Varianzen und führt die
Varianzanalyse durch. Ein viertes Untermenü, [TestDemos](#testdemoslibrary),
führt einen Test mit Zufallsstichproben durch, um das Risiko α und die Teststärke
in Aktion zu zeigen.

Jeder Eintrag liefert die Teststatistik, ihre Freiheitsgrade und den p-Wert, mit
Tag, und **kein Urteil**. Die Regel ist kurz, und ihre beiden Hälften sind nicht
symmetrisch:

* **p < α** – H₀ verwerfen, zugunsten von H₁ schließen.
* **p ≥ α** – H₀ **nicht** verwerfen. Das ist nicht dasselbe, wie sie zu belegen:
  Ein Test, der nichts sieht, betrachtet vielleicht zu wenige Beobachtungen.

Ein Test kann überführen; er kann nicht freisprechen.

α = 0,05 ist eine **Konvention, kein Gesetz**. Man wählt α danach, was die beiden
Fehler kosten – Fehlalarm gegenüber übersehenem Effekt – und legt es **vor** dem
Blick auf die Daten fest. Die Schwelle nachträglich so zu wählen, dass die Antwort
passt, ist die älteste Art, sich mit Statistik selbst zu täuschen.

Zwei Fehlinterpretationen verdienen Erwähnung. Der p-Wert ist **nicht** die
Wahrscheinlichkeit, dass H₀ wahr ist: Er wird unter der Annahme von H₀ berechnet
und fragt nach den Daten, nicht umgekehrt. Und statistische Signifikanz ist nicht
Bedeutsamkeit – bei hinreichend großer Stichprobe überschreitet auch ein
belanglos kleiner Unterschied jede Schwelle. Man sollte neben dem p-Wert auch die
Teststatistik lesen.

Die Argumente folgen der Konvention des Bereichs Probability: einzeln oder in
einer Liste der richtigen Länge, deren Länge geprüft wird, bevor irgendetwas
berechnet wird. In den Beispielen sammelt ein abschließendes →List die Ergebnisse,
damit ein Wert geprüft werden kann; es ist nicht einzutippen.


## StudentTestsLibrary

Tests zum Vergleich von Mittelwerten, wenn die Standardabweichung der
Grundgesamtheit unbekannt ist und aus der Stichprobe geschätzt wird – das
unterscheidet sie vom Normalverteilungstest (Gauß-Test). Welchen man wählt:

* eine Stichprobe gegen einen Referenzwert – [TTest1](#ttest1);
* zwei unabhängige Stichproben – [TTest2](#ttest2), wenn ihre Varianzen als
  gleich angenommen werden dürfen, sonst [TTestW](#ttestw). Im Zweifel TTestW
  verwenden: Eine gemeinsame Varianz anzunehmen, die es nicht gibt, ist der übliche
  Fehler, und zur Prüfung gibt es [FTestVar](#ftestvar);
* dieselben Probanden zweimal gemessen – [TTestP](#ttestp), niemals TTest2;
* die Steigung einer Regression – [TTestLR](#ttestlr).

Alle liefern einen zweiseitigen p-Wert; für eine einseitige Frage halbiert man ihn.
Was dieser p-Wert aussagt und was nicht, steht unter [StatTests](#stattestslibrary).


## Chi2TestsLibrary

Tests für Häufigkeiten und für die Varianz. Die Teststatistik ist eine Summe
quadrierter Abweichungen, geteilt durch den Erwartungswert, und der p-Wert ist der
obere Verteilungsrand – die einzige Richtung, in die diese Tests zeigen können.

* beobachtete Häufigkeiten gegen eine theoretische Verteilung – [Chi2GOF](#chi2gof);
* zwei qualitative Merkmale in einer Kontingenztafel – [Chi2Indep](#chi2indep),
  das auch den Homogenitätstest beantwortet, da die Rechnung dieselbe ist;
* eine Varianz gegen einen Sollwert – [Chi2Var](#chi2var).

Die übliche Bedingung für die ersten beiden ist eine erwartete Häufigkeit von
mindestens fünf in jeder Zelle. Der dritte reagiert ungewöhnlich empfindlich auf
Abweichungen von der Normalverteilung, stärker als die Mittelwerttests.

Wie man den p-Wert liest, steht unter [StatTests](#stattestslibrary).


## FisherTestsLibrary

Tests auf Basis eines Varianzverhältnisses.

* zwei Varianzen gegeneinander – [FTestVar](#ftestvar), die größere zuerst;
* drei oder mehr Gruppenmittelwerte zugleich – [Anova1](#anova1), das die Frage
  einmal stellt, statt mehrere Student-Tests mit je eigenem Fehlalarmrisiko
  durchzuführen;
* die Regression als Ganzes – [FTestLR](#ftestlr), das bei einer einfachen
  Regression nur [TTestLR](#ttestlr) in anderer Schreibweise ist: F ist genau t².

Die Varianzanalyse sagt, dass sich die Gruppen unterscheiden, nie welche. Dafür
vergleicht man anschließend Paare – und bedenkt, dass mehrere Vergleiche genau das
Risiko erhöhen, das Anova1 kontrollieren sollte.

Wie man den p-Wert liest, steht unter [StatTests](#stattestslibrary).


## TTest1

**t**-Test für eine Stichprobe: Ist der Mittelwert einer Stichprobe mit einem
Referenzwert vereinbar? Er wird verwendet, wenn die Standardabweichung der
Grundgesamtheit unbekannt ist und aus der Stichprobe selbst geschätzt wird – der
übliche Fall, und das, was **t** vom Normalverteilungstest unterscheidet.

* **H₀**: μ = μ₀, die Stichprobe stammt aus einer Grundgesamtheit, deren Mittelwert der Referenzwert ist.
* **H₁**: μ ≠ μ₀.

Bedingungen: eine Zufallsstichprobe und entweder eine annähernd normalverteilte
Grundgesamtheit oder eine Stichprobe, die groß genug ist, dass ihr Mittelwert
normalverteilt ist.

t = (x̄ − μ₀) / (s/√n), mit n − 1 Freiheitsgraden.
Stack: `n`, `xbar`, `s`, `mu0` – oder `{ n xbar s mu0 }`.

**Beispiel.** Eine Abfüllmaschine ist auf 500 mL eingestellt. Sechzehn Flaschen
werden gemessen: Mittelwert 498,2 mL, Standardabweichung 3,1 mL. Weicht die
Maschine vom Sollwert ab?

```rpl
{ 16 498.2 3.1 500 } ⓁTTest1 3 →List
@ Expecting { t:-2.32258 06451 6 df:15 p:0.03467 53357 28 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,035 liegt unter 0,05: Auf dem Fünfprozentniveau ist der Unterschied
signifikant, H₀ wird verworfen, die Maschine füllt zu wenig ab. Auf dem
Einprozentniveau ist er es nicht – 0,035 > 0,01 –, und die Belege reichen für
einen Schluss nicht aus. Dass das Urteil von der Schwelle abhängt, ist genau der
Grund, warum dieser Eintrag einen p-Wert liefert.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## TTest1Args

Beschriftet eine Reihe von Werten mit den Parameternamen von `TTest1`. Er nimmt
dasselbe entgegen wie der Test und gibt es benannt zurück; so sieht man, was ein
Aufruf verbraucht hat: LastArguments unmittelbar davor oder Undo und dann dies.
Stack: `n`, `xbar`, `s`, `mu0` – oder `{ n xbar s mu0 }`.

```rpl
{ 16 498.2 3.1 500 } ⓁTTest1Args 4 →List
@ Expecting { n:16 xbar:498.2 s:3.1 mu0:500 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## TTest2

Zwei unabhängige Stichproben unter der Annahme, dass beide Grundgesamtheiten
dieselbe Varianz haben (gepoolter **t**-Test). Die Varianz wird einmal aus beiden
Stichproben geschätzt, weshalb er der trennschärfere der beiden ist, wenn die
Annahme zutrifft – und irreführend, wenn nicht. Zur Prüfung gibt es `FTestVar`,
für den Fall, dass sie nicht zutrifft, `TTestW`.

* **H₀**: μ₁ = μ₂.
* **H₁**: μ₁ ≠ μ₂.

Bedingungen: zwei unabhängige Zufallsstichproben, annähernd normalverteilte
Grundgesamtheiten und vergleichbare Varianzen.

s²ₚ = ((n₁−1)s₁² + (n₂−1)s₂²)/(n₁+n₂−2), t = (x̄₁ − x̄₂)/√(s²ₚ(1/n₁ + 1/n₂)),
mit n₁ + n₂ − 2 Freiheitsgraden.
Stack: `n1`, `xbar1`, `s1`, `n2`, `xbar2`, `s2` – oder dieselben sechs in einer Liste.

**Beispiel.** Eine behandelte Gruppe von zwölf hat den Mittelwert 102,4 bei einer
Standardabweichung von 4,1; eine Kontrollgruppe von fünfzehn hat den Mittelwert
98,7 bei 3,6. Verändert die Behandlung den Mittelwert?

```rpl
{ 12 102.4 4.1 15 98.7 3.6 } ⓁTTest2 3 →List
@ Expecting { t:2.49561 73768 5 df:25 p:0.01953 43252 08 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,020 verwirft H₀ auf dem Fünfprozentniveau und bleibt auch bei 2,5 Prozent
signifikant. Zum Vergleich unten `TTestW` mit denselben Daten: Der Schluss gilt in
beiden Fällen, das ist der angenehme Fall.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## TTest2Args

Beschriftet eine Reihe von Werten mit den Parameternamen von `TTest2`.
Stack: `n1`, `xbar1`, `s1`, `n2`, `xbar2`, `s2` – oder dieselben sechs in einer Liste.

```rpl
{ 12 102.4 4.1 15 98.7 3.6 } ⓁTTest2Args 6 →List
@ Expecting { n1:12 xbar1:102.4 s1:4.1 n2:15 xbar2:98.7 s2:3.6 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## TTestW

Zwei unabhängige Stichproben **ohne** Annahme gleicher Varianzen – der
Welch-Test. Er nimmt dieselben sechs Zahlen wie `TTest2` entgegen und
unterscheidet sich nur darin, wie er sie gewichtet, und in den Freiheitsgraden,
die keine ganze Zahl mehr sind.

* **H₀**: μ₁ = μ₂.
* **H₁**: μ₁ ≠ μ₂.

Er ist vorzuziehen, wann immer die Varianzen sichtbar ungleich sind oder die
Stichproben sehr unterschiedlich groß. Eine gemeinsame Varianz anzunehmen, die es
nicht gibt, ist der häufigste Fehler bei Zweistichprobentests.

t = (x̄₁ − x̄₂)/√(s₁²/n₁ + s₂²/n₂), mit den Freiheitsgraden nach Welch–Satterthwaite
(s₁²/n₁ + s₂²/n₂)² / ((s₁²/n₁)²/(n₁−1) + (s₂²/n₂)²/(n₂−1)).
Stack: `n1`, `xbar1`, `s1`, `n2`, `xbar2`, `s2` – oder dieselben sechs in einer Liste.

**Beispiel.** Dieselben beiden Gruppen wie bei `TTest2`.

```rpl
{ 12 102.4 4.1 15 98.7 3.6 } ⓁTTestW 3 →List
@ Expecting { t:2.45857 57854 8 df:22.13696 48467 p:2.22338 52905 6⁳⁻² }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

Die Freiheitsgrade betragen 22,14 statt 25, und der p-Wert steigt von 0,020 auf
0,022 – der Preis dafür, nicht anzunehmen, was nicht geprüft wurde. Hier verwerfen
beide H₀ auf dem Fünfprozentniveau. Widersprechen sich die beiden, vertraut man
diesem.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## TTestWArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von `TTestW`.
Stack: `n1`, `xbar1`, `s1`, `n2`, `xbar2`, `s2` – oder dieselben sechs in einer Liste.

```rpl
{ 12 102.4 4.1 15 98.7 3.6 } ⓁTTestWArgs 6 →List
@ Expecting { n1:12 xbar1:102.4 s1:4.1 n2:15 xbar2:98.7 s2:3.6 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## TTestP

Verbundene (gepaarte) Stichproben: dieselben Probanden zweimal gemessen, vorher und
nachher. Getestet wird der Mittelwert der **Differenzen**, nicht die Differenz der
Mittelwerte – daher nimmt der Eintrag die Anzahl, die mittlere Differenz und die
Standardabweichung der Differenzen entgegen, also die Kennzahlen einer einzigen
Stichprobe.

* **H₀**: Die mittlere Differenz ist null.
* **H₁**: Sie ist es nicht.

Die Paarung macht den Test trennscharf: Jeder Proband ist seine eigene Kontrolle,
und die Streuung zwischen den Probanden fällt heraus. Gepaarte Daten niemals an
`TTest2` übergeben.

t = d̄/(s_d/√n), mit n − 1 Freiheitsgraden.
Stack: `n`, `dbar`, `sd` – oder `{ n dbar sd }`.

**Beispiel.** Zehn Patienten werden vor und nach einer Diät gewogen. Die mittlere
Veränderung beträgt −1,85 kg bei einer Standardabweichung von 2,34 kg. Hat die Diät
etwas bewirkt?

```rpl
{ 10 -1.85 2.34 } ⓁTTestP 3 →List
@ Expecting { t:-2.50009 13125 3 df:9 p:0.03385 67547 17 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,034 verwirft H₀ auf dem Fünfprozentniveau: Die Abnahme ist größer, als es
die Streuung zufällig hervorbringen würde. Dieselben 1,85 kg bei zehn
*ungepaarten* Patienten würden viel weniger aussagen, weil die Streuung zwischen
den Menschen sie überdecken würde.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## TTestPArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von `TTestP`.
Stack: `n`, `dbar`, `sd` – oder `{ n dbar sd }`.

```rpl
{ 10 -1.85 2.34 } ⓁTTestPArgs 3 →List
@ Expecting { n:10 dbar:-1.85 sd:2.34 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## TTestLR

Ist die Steigung der linearen Regression von null verschieden? Der Eintrag nimmt
kein Argument entgegen und liest das aktuelle ΣData, dieselben Daten, mit denen LR
arbeitet; üblicherweise füllt man also ΣData mit Σ+ oder STOΣ und ruft dann dies
auf.

* **H₀**: Die Steigung ist null – x sagt nichts über y aus.
* **H₁**: Sie ist es nicht.

Bedingungen: die üblichen der linearen Regression – ein linearer Zusammenhang und
Residuen mit konstanter Streuung, annähernd normalverteilt.

Mit Sₓₓ = Σx² − (Σx)²/n usw., b = Sₓᵧ/Sₓₓ und s²ₑ = (Sᵧᵧ − bSₓᵧ)/(n−2) ist die
Teststatistik t = b/√(s²ₑ/Sₓₓ) mit n − 2 Freiheitsgraden.

**Beispiel.** Sechs Punkte, die fast auf einer Geraden ansteigen.

```rpl
[[ 1 2.1 ][ 2 3.9 ][ 3 6.2 ][ 4 7.8 ][ 5 10.3 ][ 6 11.7 ]] STOΣ
ⓁTTestLR 3 →List
@ Expecting { t:32.28943 99071 df:4 p:5.48450 3526⁳⁻⁶ }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p beträgt fünf Millionstel: Eine so deutliche Steigung würde der Zufall fast nie
hervorbringen. LR liefert für dieselben Daten eine Steigung von etwa 1,966 –
dieser Eintrag sagt, wie belastbar diese Zahl ist.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## FTestLR

Gesamtsignifikanz der linearen Regression auf ΣData: Erklärt das Modell einen
echten Anteil der Varianz von y? Wie `TTestLR` nimmt es kein Argument entgegen.

* **H₀**: Das Modell erklärt nichts.
* **H₁**: Es erklärt etwas.

F = b²Sₓₓ/s²ₑ mit 1 und n − 2 Freiheitsgraden.

**Beispiel.** Dieselben sechs Punkte.

```rpl
[[ 1 2.1 ][ 2 3.9 ][ 3 6.2 ][ 4 7.8 ][ 5 10.3 ][ 6 11.7 ]] STOΣ
ⓁFTestLR 4 →List
@ Expecting { F:1 042.60792 952 df1:1 df2:4 p:5.48450 3526⁳⁻⁶ }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

Bei einer einfachen Regression sind dieser Test und `TTestLR` derselbe Test in
zwei Schreibweisen: F ist genau t², und die beiden p-Werte stimmen bis zur letzten
Stelle überein. Der Unterschied wird erst bei mehreren Prädiktoren real, wo F nach
dem Modell als Ganzem und jedes t nach einem einzelnen Koeffizienten fragt.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## Chi2GOF

Anpassungstest: Folgen die beobachteten Häufigkeiten den erwarteten? Nimmt zwei
Listen gleicher Länge entgegen – zuerst die beobachteten, dann die erwarteten – und
weist sie zurück, wenn die Längen verschieden sind.

* **H₀**: Die Häufigkeiten folgen der erwarteten Verteilung.
* **H₁**: Sie tun es nicht.

Bedingungen: Häufigkeiten, keine Messwerte, und ausreichend große Erwartungswerte –
die übliche Regel ist mindestens fünf in jeder Zelle. Die Anzahl der Freiheitsgrade
ist k − 1; für jeden aus denselben Daten geschätzten Parameter zieht man einen
weiteren ab, was dieser Eintrag nicht wissen kann und dem Benutzer überlässt.

χ² = Σ (O − E)²/E.

**Beispiel.** Ein Würfel wird sechzigmal geworfen und ergibt 8, 12, 9, 14, 7, 10.
Ist er gezinkt?

```rpl
{ 8 12 9 14 7 10 } { 10 10 10 10 10 10 } ⓁChi2GOF 3 →List
@ Expecting { chi2:3.4 df:5 p:0.63856 99231 04 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,64: Ein fairer Würfel erzeugt eine so große Abweichung etwa zwei von drei
Malen. Nichts deutet hier auf eine Manipulation hin. Ein großer p-Wert ist kein
Beweis der Fairness – sechzig Würfe können eine kleine Verzerrung schlicht nicht
erkennen.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## Chi2Indep

Unabhängigkeit zweier qualitativer Merkmale anhand einer Kontingenztafel, die als
Matrix der beobachteten Häufigkeiten übergeben wird. Die erwartete Häufigkeit
einer Zelle ist ihre Zeilensumme mal ihre Spaltensumme geteilt durch die
Gesamtsumme – das, was Unabhängigkeit vorhersagen würde.

* **H₀**: Die beiden Merkmale sind unabhängig.
* **H₁**: Sie hängen zusammen.

Dieselbe Rechnung beantwortet den **Homogenitätstest** – ob mehrere Stichproben aus
derselben Grundgesamtheit stammen –, der sich von der Unabhängigkeit in der Art
der Datenerhebung unterscheidet, nicht in der Rechnung.

χ² = ΣΣ (O − E)²/E, mit (r − 1)(c − 1) Freiheitsgraden.

**Beispiel.** Zwei Gruppen und drei Vorlieben: 30, 20, 50 in der ersten Zeile und
20, 30, 30 in der zweiten.

```rpl
[[ 30 20 50 ][ 20 30 30 ]] ⓁChi2Indep 3 →List
@ Expecting { chi2:6.8625 df:2 p:0.03234 64823 89 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,032 verwirft die Unabhängigkeit auf dem Fünfprozentniveau: Vorliebe und
Gruppe hängen zusammen. Der Test sagt, dass sie zusammenhängen, nie wie – dazu
schaut man in die Tafel, wo die erste Gruppe die dritte Spalte und die zweite
Gruppe die zweite Spalte bevorzugt.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## Chi2Var

Varianz einer normalverteilten Grundgesamtheit gegen einen Sollwert. Der Test, den
ein Maschinenbediener will, wenn der Mittelwert stimmt, die Streuung aber
verdächtig ist.

* **H₀**: σ = σ₀.
* **H₁**: σ ≠ σ₀.

Dieser Test reagiert ungewöhnlich empfindlich auf Abweichungen von der
Normalverteilung – stärker als die Mittelwerttests –, daher macht ihn eine
sichtbar schiefe Stichprobe unzuverlässig.

χ² = (n−1)s²/σ₀², mit n − 1 Freiheitsgraden. Der gelieferte p-Wert ist der obere
Verteilungsrand und beantwortet die Frage „Ist die Streuung größer als der
Sollwert?“; für die zweiseitige Frage verdoppelt man den kleineren der beiden
Verteilungsränder.
Stack: `n`, `s`, `sigma0` – oder `{ n s sigma0 }`.

**Beispiel.** Zwanzig Teile zeigen eine Standardabweichung von 5,6 μm, wo der
Prozess 4,5 μm einhalten soll.

```rpl
{ 20 5.6 4.5 } ⓁChi2Var 3 →List
@ Expecting { chi2:29.42419 75309 df:19 p:0.05959 90104 14 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,060, knapp über fünf Prozent. Der Prozess sieht schlechter aus als sein
Sollwert, aber noch nicht nachweisbar – die ehrliche Antwort ist, mehr Teile zu
messen, statt über die Schwelle zu streiten.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## Chi2VarArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von `Chi2Var`.
Stack: `n`, `s`, `sigma0` – oder `{ n s sigma0 }`.

```rpl
{ 20 5.6 4.5 } ⓁChi2VarArgs 3 →List
@ Expecting { n:20 s:5.6 sigma0:4.5 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## FTestVar

Gleichheit zweier Varianzen über ihr Verhältnis. Wird oft vor einem
Zweistichproben-**t**-Test durchgeführt, um zwischen `TTest2` und `TTestW` zu
wählen.

* **H₀**: σ₁ = σ₂.
* **H₁**: Sie unterscheiden sich.

**Die größere Varianz zuerst angeben.** Der Eintrag bildet s₁²/s₂² wie angegeben
und liest den oberen Verteilungsrand ab, verdoppelt für die zweiseitige Frage; mit
der kleineren im Zähler wäre der p-Wert bedeutungslos. Wie `Chi2Var` reagiert auch
dieser Test empfindlich auf Abweichungen von der Normalverteilung.

F = s₁²/s₂², mit n₁ − 1 und n₂ − 1 Freiheitsgraden.
Stack: `n1`, `s1`, `n2`, `s2` – oder `{ n1 s1 n2 s2 }`.

**Beispiel.** Sechzehn Messungen streuen mit 7,4, einundzwanzig andere mit 4,9.

```rpl
{ 16 7.4 21 4.9 } ⓁFTestVar 4 →List
@ Expecting { F:2.28071 63681 8 df1:15 df2:20 p:8.63010 89576 4⁳⁻² }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,086: Das Verhältnis ist auf dem Fünfprozentniveau nicht signifikant, die
Annahme gleicher Varianzen von `TTest2` übersteht die Prüfung also – allerdings
liegt 0,086 nahe genug, um sich unwohl zu fühlen, und `TTestW` kostet nichts.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).

## FTestVarArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von `FTestVar`.
Stack: `n1`, `s1`, `n2`, `s2` – oder `{ n1 s1 n2 s2 }`.

```rpl
{ 16 7.4 21 4.9 } ⓁFTestVarArgs 4 →List
@ Expecting { n1:16 s1:7.4 n2:21 s2:4.9 }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

## Anova1

Einfaktorielle Varianzanalyse: Sind drei oder mehr Gruppenmittelwerte gleich?
Nimmt eine Liste von Listen entgegen, eine innere Liste je Gruppe; die Gruppen
müssen nicht gleich groß sein.

* **H₀**: Alle Gruppenmittelwerte sind gleich.
* **H₁**: Mindestens einer unterscheidet sich.

Die Idee ist ein Verhältnis: die Varianz **zwischen** den Gruppenmittelwerten
gegenüber der Varianz **innerhalb** der Gruppen. Stammen die Gruppen wirklich aus
einer Grundgesamtheit, schätzen beide dasselbe, und das Verhältnis liegt nahe eins.

Warum nicht mehrere **t**-Tests? Weil jeder sein eigenes Fehlalarmrisiko trägt, und
drei Tests auf dem Fünfprozentniveau ergeben eine Chance von mehr als eins zu
sieben, falschen Alarm zu schlagen. Die Varianzanalyse stellt die Frage einmal.

F = (SS_B/(k−1)) / (SS_W/(N−k)), mit k − 1 und N − k Freiheitsgraden.

Bedingungen: unabhängige Gruppen, annähernd normalverteilt, mit vergleichbarer
Varianz.

**Beispiel.** Drei Gruppen zu je vier: 5 7 6 9, dann 8 9 11 10, dann 12 10 13 11.

```rpl
{ { 5 7 6 9 } { 8 9 11 10 } { 12 10 13 11 } } ⓁAnova1 4 →List
@ Expecting { F:10.92 df1:2 df2:9 p:3.91811 00516 8⁳⁻³ }
```

Das abschließende →List sammelt die Ergebnisse nur, damit hier ein Wert geprüft werden kann – nicht mittippen: Über die Tastatur aufgerufen, landen sie jeweils in einer eigenen Stack-Ebene, und es würde LastArguments verdrängen.

p = 0,0039 verwirft die Gleichheit deutlich unter einem Prozent. Was er **nicht**
sagt, ist, welche Gruppe sich von welcher unterscheidet – dafür vergleicht man
Paare mit `TTest2` oder `TTestW` und bedenkt, dass mehrere Vergleiche genau das
Risiko erhöhen, das dieser einzelne Test kontrollieren sollte.

Wie dieser p-Wert zu lesen ist und warum α = 0,05 eine Wahl und kein Gesetz ist: siehe [StatTests](#stattestslibrary).


## TestDemosLibrary

Demonstrationen eines Tests mit Zufallsstichproben: Jeder Tastendruck zieht eine
neue Stichprobe von zehn Werten aus einer Normalverteilung mit Standardabweichung 1
und testet ihren Mittelwert mit TTest1 gegen μ₀ = 10. Mit RDZ setzt man den
Startwert des Generators, um eine Stichprobe zu wiederholen.

* DemoTTest1: Der wahre Mittelwert ist 10, also ist H₀ wahr; der Test verwirft sie
  dennoch etwa einmal von zwanzig Malen – das Risiko α eines Fehlalarms.
* DemoTPower: Der wahre Mittelwert ist 10,5, also ist H₀ falsch; der Test erkennt
  das nur etwa drei von zehn Malen – seine Teststärke bei zehn Werten und einer
  Verschiebung um eine halbe Standardabweichung.

Mit demselben Startwert ziehen beide dieselben zehn Werte, um 0,5 verschoben.


## DemoTTest1

Zehn Werte aus einer Normalverteilung mit Mittelwert 10 und Standardabweichung 1,
mit TTest1 gegen μ₀ = 10 getestet. Liefert den Mittelwert, die
Standardabweichung s, die Ergebnisse von TTest1 und ein Urteil bei α = 5 %.

**1)** Meist wird H₀ beibehalten:

```rpl
1 RDZ ⓁDemoTTest1
@ Expecting verdict:"H₀ kept"
```

**2)** Manchmal wird sie verworfen, obwohl sie wahr ist:

```rpl
11 RDZ ⓁDemoTTest1
@ Expecting verdict:"H₀ rejected at 5 %, wrongly"
```

Bei den ersten hundert Startwerten wurde H₀ fünfmal verworfen: 5 %, genau die
Schwelle. Das bedeutet α: die Rate der Fehlalarme, wenn sich nichts geändert hat,
gewählt vor dem Blick auf die Daten.


## DemoTPower

Zehn Werte aus einer Normalverteilung mit Mittelwert 10,5 und Standardabweichung 1,
mit TTest1 gegen μ₀ = 10 getestet: H₀ ist falsch, der Mittelwert hat sich um eine
halbe Standardabweichung verschoben.

**1)** Hier wird die Verschiebung erkannt:

```rpl
1 RDZ ⓁDemoTPower
@ Expecting verdict:"H₀ rejected: the shift is detected"
```

**2)** Hier wird sie übersehen:

```rpl
2 RDZ ⓁDemoTPower
@ Expecting verdict:"H₀ kept: the shift is missed"
```

Bei den ersten hundert Startwerten wurde die Verschiebung 28-mal erkannt, nahe an
den 29 %, die die Theorie liefert: Das ist die Teststärke (Power) des Tests. Ein
Test, der H₀ beibehält, hat nicht gezeigt, dass sich nichts geändert hat; mit zehn
Werten übersieht er eine Verschiebung um eine halbe Standardabweichung sieben von
zehn Malen. Mehr Werte oder eine größere Verschiebung erhöhen die Teststärke.
