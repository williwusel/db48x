# Unsicherheit

Der Bereich Uncertainty der Funktionsbibliothek arbeitet mit Messwerten und ihren
Unsicherheiten. Der Rechner kennt bereits vier Schreibweisen dafür, und sie sagen
nicht dasselbe aus:

* **Grenzen** – `a…b`, `a±b`, `a±p%`: Der wahre Wert liegt mit Sicherheit
  irgendwo im Intervall. Es wird keine Verteilung angenommen; das liefern eine
  Toleranz, eine Auflösung oder eine Sicherheitsmarge.
* **Statistik** – `a±σb`: Der Wert ist normalverteilt mit der Standardabweichung
  `b`. Das liefern eine wiederholte Messung oder ein Messunsicherheitsbudget nach
  GUM.

Die Kernarithmetik pflanzt beide bereits durch eine einzelne Operation fort.
Dieser Bereich ergänzt, was der Kern dem Benutzer überlässt, angefangen mit dem
Runden eines Ergebnisses für die Darstellung.


## UncertaintyLibrary

Werkzeuge für Messwerte und ihre Unsicherheiten, ob als Grenzen (`a…b`, `a±b`,
`a±p%`) oder als Standardabweichung (`a±σb`) geschrieben.

* [Rounding](#roundinglibrary) – ein Ergebnis mit den Stellen darstellen, die
  seine Unsicherheit rechtfertigt: [SciRngRnd](#scirngrnd), und als Text
  [SciRngText](#scirngtext) (`12.35±0.10`) oder
  [SciRngParen](#scirngparen) (`12.35(10)`).
* [TypeB](#typeblibrary) – eine Auflösung, eine Toleranz oder eine angegebene
  Unsicherheit in eine Standardunsicherheit umwandeln: [ResN0→σR](#resn0→σr)
  führt Schritt für Schritt durch die Wahl, [Bound→σ](#bound→σ) und
  [ResN0](#resn0) erledigen dasselbe vom Stack aus.
* [Compare](#comparelibrary) – stimmen zwei Messungen überein? [ΔConcord](#Δconcord)
  für Grenzen, [σConcord](#σconcord) für Standardabweichungen, [RngRel](#rngrel)
  für die Lage zweier Intervalle auf der Zahlengeraden.
* [Functions](#functionslibrary) – Unsicherheiten durch eine Funktion
  fortpflanzen, die mit x oder x1, x2 … geschrieben ist, gefolgt von ihren Werten:
  [σRf](#σrf) und [σRFxjxi](#σrfxjxi), und für Intervalle [ΔRf](#Δrf),
  [ΔRFxjxi](#Δrfxjxi) und [Exmnf](#exmnf); [Cycling](#cycling) liefert die
  anderen Schreibweisen eines Werts.
* [Applications](#applicationslibrary) – durchgerechnete Beispiele für den ganzen
  Bereich: [Projectile](#projectilelibrary), in acht Schritten.
* [Monte Carlo](#monte-carlolibrary) – Unsicherheiten durch ein beliebiges Modell
  mittels Zufallsziehungen fortpflanzen, mit beliebiger Verteilung für jede
  Eingangsgröße: [MCPropagate](#mcpropagate).

Korrelationen werden durch zwei globale Variablen angegeben. `ρij` enthält einen
Koeffizienten für alle Paare oder die vollständige Korrelationsmatrix, für die
Funktionen mehrerer Variablen: σRFxjxi und MCPropagate. `ρ` enthält einen
einzelnen Koeffizienten zwischen zwei Werten, für die Arithmetik des Rechners mit
`a±σb`-Werten, wie in `10±σ1 12±σ1 +`, und für σConcord. Ohne sie sind die Werte
unabhängig; nach Gebrauch löschen, sonst wirken sie sich auf spätere Rechnungen
aus.


## RoundingLibrary

Ein Ergebnis wie `12.34563±0.02347` behauptet mehr, als irgendjemand gemessen hat:
Die letzten Stellen des Werts liegen weit unterhalb seiner eigenen Unsicherheit.
Die hier befolgte Regel ist die von NIST und GUM (JCGM 100:2008, §7.2.6)
empfohlene:

* die **Unsicherheit auf zwei signifikante Stellen** runden;
* den **Wert auf dieselbe Dezimalstelle** wie die gerundete Unsicherheit runden.

So wird `12.34563±0.02347` zu `12.346±0.023`, und `123456.7±789.1` wird zu
`123460±790`. Zwei Stellen statt einer, weil das Runden von 0,15 auf eine Stelle
den Wert um ein Drittel verändern würde.

Der Wert wird nach der Unsicherheit gerundet, da das Runden der Unsicherheit sie in
die nächste Dekade verschieben kann: 0,0996 wird zu 0,10, was den Wert auf zwei
Dezimalstellen festlegt, nicht auf drei.

Eine Null ist in diesen Ergebnissen signifikant: `12.35±0.10` besagt, dass die
Unsicherheit auf das Hundertstel bekannt ist. Eine Zahl kann diese Null nicht
tragen – 0,10 und 0,1 sind für den Rechner dieselbe Zahl.
[SciRngRnd](#scirngrnd) liefert Zahlen zum Weiterrechnen; [SciRngText](#scirngtext)
liefert dasselbe Ergebnis als Text, einschließlich der Nullen, für einen Bericht
oder eine Beschriftung; [SciRngParen](#scirngparen) schreibt es in der
Kurzschreibweise von GUM und CODATA, `12.35(10)`.

Nach SciRngRnd von Jean Wilson (2025–2026).


## SciRngRnd

Rundet einen Messwert und seine Unsicherheit nach der NIST-Regel: die Unsicherheit
auf zwei signifikante Stellen, den Wert auf dieselbe Dezimalstelle. Regel und
Begründung siehe Rounding.

Akzeptiert jeden Intervalltyp und liefert denselben Typ zurück, einschließlich
Einheiten:

* `a±b`, `a±σb` – die Unsicherheit ist `b`;
* `a…b` – die Unsicherheit ist die halbe Breite, und die Grenzen werden über die
  Mitte gerundet;
* `a±p%` – der Wert wird anhand seiner absoluten Unsicherheit gerundet, der
  Prozentsatz selbst auf zwei signifikante Stellen;
* zwei Werte `X` `U` auf dem Stack – gelesen als `X±U`. Tragen beide Einheiten,
  wird `U` zuerst in der Einheit von `X` ausgedrückt.

Eine Unsicherheit von null lässt den Wert unverändert: Dann sagt nichts aus,
welche Stellen bedeutsam sind.

Stack: ein Intervall oder `X` `U`.

**1)**

```rpl
12.34563±0.02347 ⓁSciRngRnd
@ Expecting 12.346±0.023
```

**2)**

```rpl
12.3456±σ0.0234_m ⓁSciRngRnd
@ Expecting 12.346±σ0.023 m
```

**3)**

```rpl
12.3456±1.5% ⓁSciRngRnd
@ Expecting 12.35±1.5%
```

**4)** Ein Wert in Metern und eine Unsicherheit in Zentimetern:

```rpl
12.3456_m 2.34_cm ⓁSciRngRnd
@ Expecting 12.346±0.023 m
```

Erreicht das Runden der Unsicherheit die nächste Dekade, folgt ihr der Wert – und
das Ergebnis zeigt, warum es SciRngText gibt: Die Unsicherheit 0,10 wird als 0,1
angezeigt.

**5)**

```rpl
12.3456±0.0996 ⓁSciRngRnd
@ Expecting 12.35±0.1
```

Siehe auch: [Rounding](#roundinglibrary), [SciRngText](#scirngtext).


## SciRngText

Das Ergebnis von SciRngRnd als Text, mit den abschließenden Nullen, die durch das
Runden signifikant werden und die eine Zahl nicht tragen kann. Die
Anzeigeeinstellungen werden nicht verändert. Für einen Bericht, eine Beschriftung
oder eine gedruckte Tabelle verwenden; zum Weiterrechnen SciRngRnd verwenden. Ohne
Einheit lässt sich der Text mit STR→ wieder als Zahl einlesen; die Einheit wird
nach einem einfachen Leerzeichen geschrieben, wie in einem Bericht, und lässt sich
nicht wieder einlesen.

Stack: ein Intervall oder `X` `U`, wie bei SciRngRnd.

**1)**

```rpl
12.3456±0.0996 ⓁSciRngText
@ Expecting "12.35±0.10"
```

**2)**

```rpl
12.2…12.5678 ⓁSciRngText
@ Expecting "12.20…12.56"
```

**3)**

```rpl
2±0.0234 ⓁSciRngText
@ Expecting "2.000±0.023"
```

**4)**

```rpl
12.3456±σ0.0996_m ⓁSciRngText
@ Expecting "12.35±σ0.10 m"
```

Siehe auch: [SciRngRnd](#scirngrnd).

## SciRngParen

Das Ergebnis von SciRngRnd in Kurzschreibweise, der Form, die der GUM
(JCGM 100:2008, §7.2.2) und die CODATA-Tabellen verwenden: Die Ziffern in Klammern
sind die Unsicherheit, in Einheiten der letzten Stelle des Werts. `1.456±0.023`
wird `1.456(23)` geschrieben; die Newtonsche Gravitationskonstante erscheint in
den CODATA-Tabellen als `6.67430(15)×10⁻¹¹`.

Erreicht die Unsicherheit die Zehner, sind die letzten Stellen des Werts nicht
mehr signifikant, und `123460(79)` wäre mehrdeutig; eine Zehnerpotenz hält es dann
eindeutig, `1.2346(79)×10⁵`. Eine Unsicherheit von null ergibt nur den Wert.

**Konventionsgemäß bezeichnen die Klammern eine Standardunsicherheit σ.** Für
`a±σb` sagt die Schreibweise genau, was der Wert ist. Für Grenzen, `a±b`, `a…b`
oder `a±p%`, schreibt der Eintrag die halbe Breite auf dieselbe Weise, doch ein
Leser wird sie für eine Standardabweichung halten: Das neben dem Wert vermerken
oder stattdessen SciRngText verwenden.

Das Ergebnis ist Text, wie bei SciRngText; die Anzeigeeinstellungen werden nicht
verändert.

Stack: ein Intervall oder `X` `U`, wie bei SciRngRnd.

**1)**

```rpl
1.456±σ0.023 ⓁSciRngParen
@ Expecting "1.456(23)"
```

**2)**

```rpl
6.67430±σ0.00015 ⓁSciRngParen
@ Expecting "6.67430(15)"
```

**3)**

```rpl
12.3456±σ0.0996_m ⓁSciRngParen
@ Expecting "12.35(10) m"
```

**4)**

```rpl
123456.7±σ789.1 ⓁSciRngParen
@ Expecting "1.2346(79)×10⁵"
```

Siehe auch: [SciRngRnd](#scirngrnd), [SciRngText](#scirngtext).

## TypeBLibrary

Eine Standardunsicherheit, die anders als aus der Streuung wiederholter Ablesungen
gewonnen wird, nennt der GUM eine Ermittlung nach **Typ B** (JCGM 100:2008, §4.3):
die Auflösung einer Anzeige, die Teilung einer Skala, die Toleranz eines
Herstellers, eine in einem Zertifikat angegebene Unsicherheit. Was man kennt, ist
eine Grenze; was die Fortpflanzung braucht, ist eine Standardabweichung. Um vom
einen zum anderen zu kommen, braucht es eine Verteilung: Die Grenze sagt, wo der
Wert liegen kann, die Verteilung sagt, wie er darin verteilt ist.

* [ResN0→σR](#resn0→σr) fragt nach der Ablesung, der Herkunft der Grenze und der
  Verteilung und liefert dann `x±σu`.
* [Bound→σ](#bound→σ) führt die Umrechnung vom Stack aus durch, für Programme.
* [ResN0](#resn0) ermittelt die Auflösung einer Ablesung aus ihren signifikanten
  Nullen.

Jeder Faktor stammt aus dem Bereich Probability: die Standardabweichung der
gewählten Verteilung zwischen den Grenzen (ihr Sx-Eintrag) oder das Quantil, das
ein Vertrauensniveau in einen Erweiterungsfaktor umwandelt (ihr Q-Eintrag). Die
Rechteckverteilung ergibt das vertraute a/√3, die Dreieckverteilung a/√6, die
U-Verteilung a/√2; eine Normalverteilung bei 95 % ergibt U/1,96, eine
Student-Verteilung mit 10 Freiheitsgraden U/2,228.

Eine Digitalanzeige, die die letzte Stelle δ zeigt, sagt nicht, dass der Wert
innerhalb von ±δ liegt, sondern innerhalb von **±δ/2**: Die Ablesung wurde
gerundet. Die Standardunsicherheit ist dann δ/√12, nicht δ/√3.

Nach ResN0→σR von Jean Wilson (2025–2026).


## ResN0→σR

Eine geführte Umwandlung einer Ablesung in einen Wert mit seiner
Standardunsicherheit. Sie stellt drei Fragen. Eine bereits auf dem Stack liegende
Zahl wird als Antwort auf die erste angeboten, die mit ENTER ergänzt oder
bestätigt wird.

1. **Der Wert, wie das Instrument ihn anzeigt.** Mit seinen Nullen und seiner
   Einheit eintippen – `9.000_kg`, `16.00_mm`, `7.00E3`. Der Rechner würde 9.000
   als 9 speichern; hier eingetippt, wird er als Text aufbewahrt, sodass die
   gemessenen Nullen mitgezählt werden. Nur eine Ganzzahl wie `7000` ist
   mehrdeutig: Der Bildschirm fragt dann, wie viele ihrer abschließenden Nullen
   signifikant sind, und eine Taste von 0 bis 3 beantwortet das. Wer `7.000E3`
   oder `7000.` mit Punkt eintippt, sagt es im Voraus.
2. **Woher die Grenze kommt** – eine Taste von 1 bis 4: eine Digitalanzeige
   (± eine halbe letzte Stelle), eine Skala mit Teilung (± ein halber kleinster
   Teilstrich, nach dem gefragt wird), eine angegebene Toleranz ±a (oder zwei
   Werte, wenn die Grenzen ungleich sind) oder eine erweiterte Unsicherheit ±U bei
   einem Vertrauensniveau p.
3. **Die Verteilung** – eine Taste von 0 bis 9, unter den passenden: innerhalb von
   Grenzen Rechteck-, Dreieck-, Dreieckverteilung mit anderem Modalwert,
   U-Verteilung, Beta- oder an den Grenzen gestutzte Normalverteilung; für eine
   erweiterte Unsicherheit Normal-, Student-, Rayleigh- oder
   Lognormalverteilung. Es wird nach den Parametern gefragt, die eine Verteilung
   benötigt.

Liefert `x±σu`, wobei x der Mittelwert der Verteilung ist – die Ablesung selbst,
außer bei den asymmetrischen. Jede andere Taste bricht ab.

Dieselbe Arbeit, ohne die Fragen, erledigen [ResN0](#resn0) und
[Bound→σ](#bound→σ).


## Bound→σ

Standardunsicherheit aus einer Grenze, für eine gegebene Verteilung – die
Rechnung hinter ResN0→σR, für Programme.

Stack: `X`, `A`, `law`, `P`.

* `X` – der Wert, mit oder ohne Einheit.
* `A` – die halbe Breite a der Grenzen oder `{ a- a+ }`, wenn sie unterhalb und
  oberhalb von X ungleich sind; in einer beliebigen mit X verträglichen Einheit.
  Für die Verteilungen 7 bis 0 die erweiterte Unsicherheit U.
* `law` – 1 Rechteck, 2 Dreieck, 3 Dreieck mit Modalwert, 4 U-Verteilung,
  5 Beta, 6 gestutzte Normalverteilung, 7 Normal, 8 Student, 9 Rayleigh,
  0 Lognormal.
* `P` – eine Liste der Parameter, die die Verteilung braucht: `{ mode }` für 3,
  `{ α β }` für 5, `{ k }` für 6 (die Grenzen bei k Standardabweichungen,
  standardmäßig 2), `{ p }` für 7, 9 und 0, `{ ν p }` für 8. Das Niveau p ist
  standardmäßig 0,95 und der Modalwert X. `{ }` angeben, wenn nichts benötigt
  wird.

Die Verteilungen 7 und 8 lesen ±U als zweiseitiges Intervall mit der
Wahrscheinlichkeit p, wie es ein Zertifikat tut; die Verteilungen 9 und 0 lesen
X+U als einseitiges Quantil p, da der Wert ein Betrag oder positiv ist.

**1)** Eine Anzeige zeigt 9.000 kg: Die Grenze ist ±0,0005 kg, und eine gerundete
Ablesung ist rechteckverteilt:

```rpl
9._kg 0.0005_kg 1 { } ⓁBound→σ
@ Expecting 9.±σ2.88675 13459 5⁳⁻⁴ kg
```

**2)** Ein Zertifikat gibt ±0,2 bei 95 % mit 10 Freiheitsgraden an:

```rpl
10. 0.2 8 { 10 0.95 } ⓁBound→σ
@ Expecting 10.±σ8.97610 12794⁳⁻²
```

**3)** Ungleiche Grenzen verschieben den Wert in die Mitte des Intervalls:

```rpl
10. { 0.1 0.3 } 1 { } ⓁBound→σ
@ Expecting 10.1±σ0.11547 00538 38
```

Siehe auch: [ResN0→σR](#resn0→σr).

## ResN0

Die Auflösung einer Ablesung: die Einheit ihrer letzten signifikanten Stelle, wenn
N ihrer abschließenden Nullen signifikant sind. Ein Rechner speichert 9.000 kg als
9 kg; N gibt an, wie viele Nullen das Instrument tatsächlich angezeigt hat.

Stack: `X`, `N` – oder `{ X N }`.

**1)**

```rpl
9._kg 3 ⓁResN0
@ Expecting 0.001 kg
```

**2)**

```rpl
7000. 2 ⓁResN0
@ Expecting 10.
```

Ein Wert von null hat keine signifikante Stelle, von der aus gezählt werden
könnte: Seine Auflösung direkt eintippen.

## CompareLibrary

Stimmen zwei Messungen derselben Größe überein? Die Frage hat zwei Formen, und sie
dürfen nicht verwechselt werden.

* Bei **Grenzen** – `a…b`, `a±b`, `a±p%` – liegt der wahre Wert irgendwo innerhalb
  jedes Intervalls, die Frage ist also geometrisch: Berühren sich die Intervalle,
  und wie weit? Das ist [ΔConcord](#Δconcord), und [RngRel](#rngrel) für die
  bloße Lagebeziehung.
* Bei **Standardabweichungen** – `a±σb` – sind die Balken keine Grenzen: Der Wert
  liegt in einem von drei Fällen außerhalb von ±σ. Die Frage ist statistisch: Ist
  die Differenz D = Y − X mit null vereinbar? Das ist [σConcord](#σconcord).

±σ-Balken als Grenzen zu lesen ist ein klassischer Fehler. 10±σ1 und 12,2±σ1
berühren sich nicht, und doch beträgt die Differenz nur 1,56 Standardabweichungen
von D, und p = 0,12: Die beiden Messungen sind bei jeder üblichen Schwelle
vereinbar. Zwei ±σ-Balken, die sich gerade berühren, ergeben p = 0,16; für
Unvereinbarkeit bei 5 % braucht es eine Lücke von etwa 0,77σ zwischen den Balken.
Deshalb weist ΔConcord `a±σb`-Werte zurück und σConcord Grenzen.

Nach Concord von Jean Wilson (2025).


## ΔConcord

Zeichnet zwei begrenzte Intervalle X und Y im selben Maßstab mit ihrer
Schnittmenge und gibt an, welchen Anteil jedes Intervalls sie abdeckt und wie die
Intervalle auf der Zahlengeraden zueinander liegen. Y wird zuerst in der Einheit
von X ausgedrückt.

Stack: `X`, `Y` – jeweils `a…b`, `a±b`, `a±p%` oder eine einfache Zahl.

Liefert, mit Tag: `X∩Y` (ein Bereich oder `"∅"`, wenn sie sich nicht berühren),
den Anteil von X und den Anteil von Y, den die Schnittmenge abdeckt, in Prozent,
und die Lagebeziehung, wie RngRel sie benennt. Die Zeichnung bleibt auf dem
Bildschirm, bis eine Taste gedrückt wird.

**1)**

```rpl
1…3 2…4 ⓁΔConcord
```

Liefert `X∩Y:2…3`, `X%:50`, `Y%:50` und `rel:"X overlaps Y"`.

**2)** Eine auf ±0,0023 g gemessene Masse gegen einen auf ±0,005 g angegebenen
Referenzwert, beide in Gramm:

```rpl
5.3617±0.0023_g 5.360±0.005_g ⓁΔConcord
```

Das erste Intervall liegt innerhalb des zweiten: `X∩Y:5.3594…5.364 g`, `X%:100`,
`Y%:46`, `rel:"X containedBy Y"`.


**3)** Zufällige Paare sind eine gute Übung. Dies zieht zwei Intervalle zwischen
−100 und 100 und vergleicht sie; mehrmals ausführen oder DemoΔConcord in
Applications/Demos drücken:

```rpl
-100 100 RANDOM -100 100 RANDOM DUP2 MIN UNROT MAX →Range
-100 100 RANDOM -100 100 RANDOM DUP2 MIN UNROT MAX →Range
ⓁΔConcord
```

Siehe auch: [RngRel](#rngrel).

## σConcord

Sind zwei Messungen X = a±σb und Y = c±σd vereinbar? Die Antwort wird an ihrer
Differenz D = Y − X abgelesen, die normalverteilt ist mit dem Mittelwert
d = c − a und der Standardabweichung

σD = √(σX² + σY² − 2ρ·σX·σY)

wobei ρ die globale Variable `ρ` ist, die auch die Arithmetik des Rechners für
korrelierte Werte verwendet (0, wenn sie nicht existiert). Der Eintrag zeichnet
die Verteilung von D, markiert die Null und schattiert die beiden
Verteilungsränder jenseits von ±|d| um d: Ihre Fläche ist der p-Wert.

Stack: `X`, `Y` – jeweils `a±σb` oder eine einfache Zahl, die als exakt gilt.

Liefert, mit Tag: `d`, `σD`, `z` = |d|/σD und `p` = 2·UTPN(0,1,z), die
Wahrscheinlichkeit einer mindestens so großen Differenz, falls beide dasselbe
messen. Es gibt kein Urteil: Die Schwelle gehört dem Benutzer. Ein kleines p sagt,
dass die Messungen nicht übereinstimmen; ein großes p beweist nicht, dass sie
übereinstimmen – es sagt, dass die Daten sie nicht unterscheiden können.

**1)**

```rpl
10±σ1 12.2±σ1 ⓁσConcord
```

Liefert `d:2.2`, `σD:1.41421 35623 7`, `z:1.55563 49186 1` und
`p:0.11979 49304 26`.

**2)** Die beiden ±σ-Balken berühren sich nicht, und doch ist p = 0,12. Mit einer
Korrelation von 0,5 ist die Differenz besser bekannt, und dieselbe Lücke wiegt
schwerer:

```rpl
0.5 'ρ' STO 10±σ1 12.2±σ1 ⓁσConcord
```

Jetzt `σD:1`, `z:2.2` und `p:0.02780 68950 27`. Danach `ρ` löschen, sonst wirkt
es sich auch auf die Arithmetik jedes unsicheren Werts aus.

**3)** Auch zufällige Messungen sind eine gute Übung. Dies zieht zwei Messungen
desselben wahren Werts 10 mit Standardabweichungen zwischen 0,5 und 2; mehrmals
ausführen oder DemoσConcord in Applications/Demos drücken. Etwa einer von zwanzig
Durchläufen ergibt p < 0,05, obwohl beide dasselbe messen:

```rpl
'ρ' PURGE
0.5 2 RANDOM 2 Round DUP 10 SWAP ⓁNormlRand 2 Round SWAP →σRange
0.5 2 RANDOM 2 Round DUP 10 SWAP ⓁNormlRand 2 Round SWAP →σRange
ⓁσConcord
```


## RngRel

Wie zwei begrenzte Intervalle X und Y auf der Zahlengeraden zueinander liegen:
einer der dreizehn Fälle der Intervallalgebra nach Allen, die die Norm
IEEE 1788-2015 für Intervallarithmetik den *overlap*-Zustand nennt, geliefert als
Satz, der die Richtung angibt: `"X overlaps Y"`, `"X metBy Y"`. Für jedes Paar
trifft genau ein Fall zu, was die Mehrdeutigkeit von < zwischen Intervallen
vermeidet.

| Fall | X = [a₁, a₂], Y = [b₁, b₂] |
|---|---|
| before | a₂ < b₁ |
| meets | a₂ = b₁ |
| overlaps | a₁ < b₁ < a₂ < b₂ |
| starts | a₁ = b₁, a₂ < b₂ |
| containedBy | b₁ < a₁, a₂ < b₂ |
| finishes | b₁ < a₁, a₂ = b₂ |
| equals | a₁ = b₁, a₂ = b₂ |
| finishedBy | a₁ < b₁, a₂ = b₂ |
| contains | a₁ < b₁, b₂ < a₂ |
| startedBy | a₁ = b₁, b₂ < a₂ |
| overlappedBy | b₁ < a₁ < b₂ < a₂ |
| metBy | a₁ = b₂ |
| after | b₂ < a₁ |

Ein Punktintervall nimmt den ersten passenden Fall, in der Reihenfolge equals,
before, after, starts, finishes, meets, dann die übrigen.

Stack: `X`, `Y` – jeweils `a…b`, `a±b`, `a±p%` oder eine einfache Zahl; Y wird in
der Einheit von X ausgedrückt. `a±σb`-Werte werden zurückgewiesen, wie bei
ΔConcord.

**1)**

```rpl
1…3 2…4 ⓁRngRel
@ Expecting "X overlaps Y"
```

**2)**

```rpl
1…3_m 100…300_cm ⓁRngRel
@ Expecting "X equals Y"
```

**3)**

```rpl
2 1…3 ⓁRngRel
@ Expecting "X containedBy Y"
```


## Monte CarloLibrary

Ist das Modell nicht linear, sind die Eingangsgrößen nicht normalverteilt oder ist
das Ergebnis nicht symmetrisch, ist die übliche Fortpflanzungsformel nur eine
Näherung. Die Monte-Carlo-Methode zieht zufällige Werte der Eingangsgrößen,
berechnet das Modell für jede Ziehung und liest das Ergebnis an den erhaltenen
Werten ab.

* [MCPropagate](#mcpropagate): der Mittelwert, die Standardunsicherheit und das
  95-%-Überdeckungsintervall eines Modells mit mehreren Eingangsgrößen, jede mit
  eigener Verteilung.

## MCPropagate

Fortpflanzung der Unsicherheit mit der Monte-Carlo-Methode, wie in Supplement 1
zum GUM (JCGM 101:2008) beschrieben.

Dies ist eine leichte Version dessen, was die NIST Uncertainty Machine tut. Diese
zieht 100 000 bis 5 Millionen Werte, was ein Rechner nicht leisten kann.
MCPropagate ist für einige Tausend Ziehungen gedacht, am besten auf dem Simulator,
einem Telefon oder einem Computer ausgeführt. Dafür kann jede Eingangsgröße jeder
der 30 Verteilungen des Bereichs Probability folgen, wo die Uncertainty Machine 16
anbietet.

Stack: F Vars Vals M ▶ N, das 95-%-Intervall, Y±σu. F ist das Modell, ein
Ausdruck in den in Vars aufgeführten Namen oder ein Programm, das je
Eingangsgröße einen Wert vom Stack nimmt. Vals führt die Eingangsgrößen in
derselben Reihenfolge auf, und M ist die Anzahl der Ziehungen. M kann entfallen,
F Vars Vals: Dann werden 2 000 Ziehungen durchgeführt, die die
Standardunsicherheit auf etwa 2 % liefern, in wenigen Sekunden auf dem Simulator
oder einem Telefon und in etwa einer Minute auf einem Rechner.

Der Typ jeder Eingangsgröße bestimmt ihre Verteilung:

* eine Standardabweichung wie 10±σ1: normalverteilt;
* Grenzen wie 9…11, 10±1 oder 10±10%: rechteckverteilt zwischen den Grenzen, die
  übliche Wahl für eine Ermittlung nach Typ B;
* ein Programm, das eine Ziehung liefert, wie « 10 1 ⓁLgNrmRand »: jede beliebige
  Verteilung; jede Verteilung des Bereichs Probability hat eine solche
  Rand-Funktion;
* eine einfache Zahl: ein exakter Wert.

Eingangsgrößen können Einheiten tragen. Sie sind unabhängig, es sei denn, eine
globale Variable ρij enthält Korrelationen, wie bei σRFxjxi: einen Koeffizienten
für alle Paare oder die vollständige Korrelationsmatrix, in der Reihenfolge von
Vals. Normalverteilte Eingangsgrößen werden dann exakt über den Cholesky-Faktor
von ρij korreliert; durch Grenzen gegebene über eine Gauß-Copula, wie in der NIST
Uncertainty Machine. Eine durch ein Programm gegebene Eingangsgröße zieht selbst
und kann nicht korreliert werden. Eine Matrix, die nicht symmetrisch ist oder die
keine Menge von Größen haben könnte, wird zurückgewiesen.

Die Ergebnisse sind die Anzahl der verwendeten Ziehungen mit dem Tag N; das
95-%-Überdeckungsintervall (Normalnäherung, Mittelwert ± 1,96 σ) mit dem Tag 95%;
und in der ersten Ebene der Mittelwert und die Standardabweichung der Ziehungen
als Y±σu. Mittelwert und Varianz werden mit dem Online-Algorithmus von Welford
berechnet, der O(1) Speicher benötigt.

Mit M = 0 hält MCPropagate von selbst an, wenn Mittelwert und Unsicherheit auf
zwei signifikante Stellen der Unsicherheit stabil sind, nach 20 000 Ziehungen oder
nach einer Minute, je nachdem, was zuerst eintritt. Eine Verteilung mit langem
Ausläufer wird vielleicht nie stabil: N gibt dann an, wo angehalten wurde.

Jeder Durchlauf liefert ein leicht anderes Ergebnis, und daran beurteilt man die
Stabilität. Die folgenden Beispiele setzen zuerst den Startwert des
Zufallsgenerators, damit sie immer dasselbe Ergebnis liefern; für den echten
Einsatz diese Zeile weglassen.

**1)** Eine Verteilung allein: Das Modell ist die Variable selbst. Eine
Rechteckverteilung zwischen 9 und 11 hat den Mittelwert 10 und die
Standardabweichung 1/√3 = 0,577:

```rpl
12345 RDZ
'x' { x } { '9…11' } →Num 2000 ⓁMCPropagate
@ Expecting 10.02378 18042±σ0.58487 21349 4
```

**2)** Die Summe zweier normalverteilter Eingangsgrößen. Das exakte Ergebnis ist
30±σ2,236:

```rpl
12345 RDZ
'a+b' { a b } { 10±σ1 20±σ2 } 2000 ⓁMCPropagate
@ Expecting 30.12500 40006±σ2.24588 10666 3
```

**3)** Das Produkt einer rechteckverteilten und einer normalverteilten
Eingangsgröße:

```rpl
12345 RDZ
'a*b' { a b } { '9…11' 10±σ1 } →Num 2000 ⓁMCPropagate
@ Expecting 100.26278 5406±σ11.39132 08051
```

**4)** Eingangsgrößen mit Einheiten: ein Widerstand aus einer Spannung und einem
Strom.

```rpl
12345 RDZ
'V/I' { V I } { '10±σ0.1_V' '5±σ0.05_A' } →Num 2000 ⓁMCPropagate
@ Expecting 1.99888 76261 4±σ2.86028 04379 6⁳⁻² V/A
```

**5)** Ein nicht lineares Modell. Für das Quadrat einer um null zentrierten
normalverteilten Eingangsgröße liefert die Fortpflanzungsformel 0±σ0, da die
Ableitung dort null ist. Der wahre Mittelwert ist 1, die Standardabweichung 1,414,
und das Intervall ist alles andere als symmetrisch:

```rpl
12345 RDZ
'x^2' { x } { 0±σ1 } 2000 ⓁMCPropagate
@ Expecting 0.97201 48896 25±σ1.40367 28151 1
```

**6)** Eine beliebige Verteilung über ihr Ziehungsprogramm: hier eine
Lognormalverteilung. Die Ziehungsprogramme sind langsamer als die normal- und
rechteckverteilten Eingangsgrößen, etwa 60 Ziehungen pro Sekunde auf dem
Simulator:

```rpl
12345 RDZ
'x' { x } { « 0 1 ⓁLgNrmRand » } 500 ⓁMCPropagate
@ Expecting 1.88793 72628 2±σ2.38766 59582 6
```

Dieselbe Verteilung erhält man viel schneller als Exponentialfunktion einer
normalverteilten Eingangsgröße, mit dem Modell 'exp(x)' und der Eingangsgröße
0±σ1.

**7)** Automatischer Halt, mit M = 0. Hier ist das Ergebnis nach 8 500 Ziehungen
stabil:

```rpl
12345 RDZ
'a+b' { a b } { 10±σ1 20±σ2 } 0 ⓁMCPropagate
@ Expecting 30.03900 15233±σ2.25391 96331 3
```

**8)** Korrelierte Eingangsgrößen: der Vergleichsverlust bei der Kalibrierung
eines Mikrowellen-Leistungsmessers aus JCGM 101 (9.4), δY = X1² + X2², mit
x1 = 0,010, x2 = 0, u = 0,005 für beide und einer Korrelation von 0,9. Die
Fortpflanzungsformel ergibt 1,0×10⁻⁴; das Supplement findet mit der
Monte-Carlo-Methode und einer Million Ziehungen 1,21×10⁻⁴, und 2 000 Ziehungen
liefern das auf wenige Prozent genau:

```rpl
0.9 'ρij' STO 12345 RDZ
'a^2+b^2' { a b } { 0.010±σ0.005 0±σ0.005 } 2000 ⓁMCPropagate
'ρij' PURGE
@ Expecting 1.49769 28210 1⁳⁻⁴±σ1.25092 01608 2⁳⁻⁴
```

**9)** Ohne M: 2 000 Ziehungen, die Summe aus Beispiel 2:

```rpl
12345 RDZ
'a+b' { a b } { 10±σ1 20±σ2 } ⓁMCPropagate
@ Expecting 30.12500 40006±σ2.24588 10666 3
```

Ein als Programm gegebenes Modell nimmt seine Werte vom Stack, und die Namensliste
ist leer: « * » { } { 10±σ1 '4±0.5' } →Num 1000 ⓁMCPropagate.

Ein Modell, das eine Konstante enthält, wie 'm*Ⓒg*h', wird durch Einsetzen
ausgewertet, was langsamer ist.

Siehe auch: die Rand-Funktionen des Bereichs Probability und die
Rounding-Funktionen zur Darstellung des Ergebnisses.


## FunctionsLibrary

Funktionen unsicherer Werte und von Intervallen, ohne dass eine Liste aufgebaut
werden muss: Die Funktion wird mit den Namen x oder x1, x2, … geschrieben, und ihre
Werte folgen ihr auf dem Stack. Standardunsicherheiten werden nach dem
Fortpflanzungsgesetz des GUM (JCGM 100:2008, Abschnitt 5) fortgepflanzt,
Intervalle durch eine Suche nach dem globalen Minimum und Maximum der Funktion.

* [σRf](#σrf): eine zusammengesetzte Funktion einer Variablen, f(x);
* [σRFxjxi](#σrfxjxi): eine Funktion mehrerer, möglicherweise korrelierter
  Variablen, F(x1, x2, …);
* [σROOT](#σroot): die Unbekannten einer beliebigen Simulation der
  Gleichungsbibliothek, aus mit ihrer Unsicherheit gegebenen Eingangsgrößen;
* [ΔROOT](#Δroot): der Wertebereich der Unbekannten einer beliebigen Simulation
  der Gleichungsbibliothek, aus durch Grenzen gegebenen Eingangsgrößen;
* [ΔRf](#Δrf): der Wertebereich einer Funktion einer Variablen über einem
  Intervall;
* [ΔRFxjxi](#Δrfxjxi): der Wertebereich einer Funktion mehrerer Variablen über
  einem Quader;
* [Exmnf](#exmnf): die Zeichnung einer Funktion über einem Intervall, zur Prüfung
  von ΔRf.
* [ExmnFxjxi](#exmnfxjxi) und [ExmnF2D](#exmnf2d): das Profil und der ebene
  Schnitt einer Funktion mehrerer Variablen durch ihre Extrema, zur Prüfung von
  ΔRFxjxi.
* [Cycling](#cycling): die Schreibweisen eines Werts mit Unsicherheit, `a…b`,
  `a±b`, `a±p%` und `a±σb`, einschließlich Einheit, um einen in der falschen Form
  eingetippten Wert zu korrigieren.

Wertet man eine Funktion direkt mit unsicheren Zahlen aus, wird jedes Vorkommen
einer Variablen als neue, unabhängige Variable behandelt: x·x erhält nicht die
Unsicherheit von x², und (x−1)·(x−2)·(x−3) erhält das Doppelte seiner
Unsicherheit. Diese Funktionen zählen jede Variable einmal.

Das Fortpflanzungsgesetz ist eine Näherung erster Ordnung, gut, wenn die Funktion
über die Unsicherheiten hinweg nahezu linear ist. Andernfalls liefert die
Monte-Carlo-Methode von [MCPropagate](#mcpropagate) das Referenzergebnis; der
Vergleich beider ist die von Supplement 1 zum GUM empfohlene Prüfung.

Nach den Funktionen σRf, σRFx2x1, σRFxjxi, ΔRf und Exmnf aus Jean Wilsons
„Proposition for interval implementation in the RPL environment“ (2025).


## σRf

Die Unsicherheit einer zusammengesetzten Funktion einer Variablen.

Stack: 'f(x)' X ▶ Y±σu, wobei f ein Ausdruck im Namen x ist und X sein Wert a±σb,
mit oder ohne Einheiten.

Der Beitrag von x ist die Ableitung von f mal der Standardabweichung, gewonnen
durch zentrale Fünf-Punkt-Differenzen am Wert mit seiner Einheit, mit einer
Schrittweite von σ/1000: Er ergibt sich in der Einheit von f, funktioniert mit
jeder Funktion, Konstante oder Einheit und auch bei x = 0.

**1)** Die Gammafunktion bei 7±σ0,05. Die exakte Unsicherheit ist
Γ(7)·ψ(7)·0,05 = 720 × 1,87278 43351 × 0,05 = 67,42023 60636, wobei
ψ(7) = −γ + 1 + 1/2 + 1/3 + 1/4 + 1/5 + 1/6 die Digammafunktion ist:

```rpl
'tgamma(x)' 7.0±σ0.05 ⓁσRf
@ Expecting 720.±σ67.42023 60635
```

**2)** Ein Polynom nahe einer seiner Nullstellen. Direkt mit 2,755±σ0,05
ausgewertet, erhält es etwa das Doppelte dieser Unsicherheit, da seine drei
Faktoren als unabhängig behandelt werden:

```rpl
'(x-1)*(x-2)*(x-3)' 2.755±σ0.05 ⓁσRf
@ Expecting -0.32463 1125±σ0.03550 375
```

**3)** Die Differenz einer Größe mit sich selbst ist exakt null:

```rpl
'x-x' 2.0±σ0.05_m ⓁσRf
@ Expecting 0±σ0. m
```


## σRFxjxi

Die Unsicherheit einer Funktion mehrerer Variablen.

Stack: 'F' Xn … X2 X1 ▶ Y±σu, wobei F ein Ausdruck in den Namen x1, x2, … xn ist
und jedes Xj der Wert von xj: a±σb oder eine einfache Zahl für einen exakten Wert,
mit oder ohne Einheiten. X1 liegt in der ersten Ebene, wie bei einer von rechts
gelesenen Formel.

Die Variablen sind unabhängig, es sei denn, eine globale Variable ρij enthält
entweder einen Korrelationskoeffizienten für alle Paare oder die vollständige
Korrelationsmatrix, in der Reihenfolge x1 … xn. Die Beiträge cj, Ableitung mal
Standardabweichung, werden als u² = Σ ci·cj·ρij kombiniert. Die Variable ρij
bleibt im aktuellen Verzeichnis und gilt für die nächsten Aufrufe: nach Gebrauch
löschen, wie es die Beispiele tun.

Dank an Ed van Gasteren, dessen Programm Propagate und dessen Diskussionen zu
dieser Funktion geführt haben.

**1)** Eine Masse aus einer Längendichte und einer Länge, mit Einheiten:

```rpl
'x2*x1' 2.5±σ0.5_g/cm 2.0±σ0.2_cm ⓁσRFxjxi
@ Expecting 5.±σ1.11803 39887 5 g
```

**2)** Drei vollständig korrelierte Längen, etwa mit demselben Maßstab gemessen:
Die Unsicherheiten addieren sich, statt sich quadratisch zu kombinieren.

```rpl
1 'ρij' Sto
'x3+x2+x1' 1.2±σ0.002 2.5±σ0.005 1.600±σ0.012 ⓁσRFxjxi
'ρij' Purge
@ Expecting 5.3±σ0.019
```

**3)** Zwei mit 0,5 korrelierte Variablen, als Matrix angegeben: Die Unsicherheit
ist √(1² + 2² + 2·0,5·1·2) = √7:

```rpl
[[ 1 0.5 ] [ 0.5 1 ]] 'ρij' Sto
'x2+x1' 10±σ1 20±σ2 ⓁσRFxjxi
'ρij' Purge
@ Expecting 30±σ2.64575 13110 6
```

**4)** Die potentielle Energie einer entlang einer Schräge angehobenen Masse, mit
einer Konstanten und einem Winkel in Grad:

```rpl
'x3*Ⓒg*x2*sin(x1)' 2±σ0.01_kg 10±σ0.1_m 30±σ0.5_° ⓁσRFxjxi
@ Expecting 98.0665±σ1.84371 03556 2 kg·m↑2/s↑2
```

Dieselben Funktionen nehmen bei MCPropagate die Namen und die Werte als Listen
entgegen: 'x2*x1' { x2 x1 } { 2.5±σ0.5 2.0±σ0.2 } 0 ⓁMCPropagate.


## σROOT

Die Unsicherheit der von ROOT gefundenen Unbekannten, für jede beliebige
Simulation der Gleichungsbibliothek.

Stack: 'ROOT(Ⓔname;[unknowns];[guesses])' ▶ { y1:Y1±σu1 … }, der Aufruf von
ROOT, genau wie in den Beispielen der Gleichungsbibliothek in Anführungszeichen
gesetzt.

Vor dem Aufruf den bekannten Variablen wie üblich ihre Werte geben, aber mit ihrer
Unsicherheit: a±σb für eine Standardunsicherheit oder Grenzen a…b, a±b oder a±p%,
wenn nur die Grenzen bekannt sind. Grenzen werden als Rechteckverteilung mit der
Standardabweichung Breite/√12 aufgefasst, wie es Bound→σ tut. Einheiten sind
willkommen.

σROOT findet diese Variablen im aktuellen Verzeichnis, führt ROOT mit jeder in
ihrer Mitte aus, verschiebt dann jede nacheinander um ±σ/100 und führt ROOT erneut
aus. Die Differenzen ergeben den Beitrag jeder Eingangsgröße zu jeder Unbekannten,
kombiniert wie bei σRFxjxi: u² = Σ ci·ck·ρik. Die Eingangsgrößen sind unabhängig,
es sei denn, die globale Variable ρij enthält einen Koeffizienten für alle Paare
oder eine Liste von Paaren nach Namen, { { x y ρ } … }, wobei die übrigen Paare 0
sind; da σROOT die Eingangsgrößen selbst findet, wird eine Matrix, deren
Reihenfolge unbekannt wäre, zurückgewiesen. Bei n unsicheren Eingangsgrößen läuft
ROOT 1 + 2n-mal: Bruchteile einer Sekunde auf dem Simulator. Es funktioniert auch,
wenn sich eine Unbekannte nicht isolieren lässt, da die Ableitungen über den Löser
gebildet werden.

Danach erhält jede Eingangsgröße ihren unsicheren Wert zurück, und jede Unbekannte
enthält ihren zentralen Wert. Die Unbekannten werden vor jedem Durchlauf gelöscht,
damit ROOT immer von den Schätzwerten ausgeht: Ein zweites ROOT mit bereits
vorhandenen Unbekannten löst diese nicht immer erneut.

Das Ergebnis ist eine Standardunsicherheit ±σ, auch wenn die Eingangsgrößen
Grenzen sind; für den Wertebereich jeder Unbekannten siehe ΔROOT. Für die Form der
Verteilung des Ergebnisses siehe DemoPendulum, das sie mit der Monte-Carlo-Methode
zeichnet.

**1)** Das einfache Pendel, dessen Amplitude nur zwischen 60° und 80° bekannt ist:
die vier Unbekannten, jede mit ihrer Unsicherheit. Treal stimmt mit σRFxjxi
überein, angewandt auf die ausgeschriebene Formel.

```rpl
15±σ0.1_cm 'L' Sto  '60…80_°' →Num 'θmax' Sto
'ROOT(ⒺSimple Pendulum;[ω;Treal;T;f];[1_(r/s);1_s;1_s;1_Hz])' ⓁσROOT
@ Expecting { ω:8.08564 57173 6±σ0.02695 21524 66 r/s Treal:0.85638 34442 86±σ1.45730 83375 9⁳⁻² s T:0.77707 89775 87±σ2.59026 32600 6⁳⁻³ s f:1.28687 04840 1±σ4.28956 82919 4⁳⁻³ Hz }
```

**2)** Das Pendel umgekehrt: aus einer gemessenen Periode seine Amplitude. θmax
steckt in einer Reihe in sin²(θmax/2) und lässt sich nicht isolieren: ROOT findet
es, und σROOT seine Unsicherheit. Die Länge trägt 1,15° bei und die Periode nur
0,40°: Um die Amplitude besser zu kennen, misst man die Länge besser.

```rpl
15±σ0.1_cm 'L' Sto  0.8564±σ0.001_s 'Treal' Sto
'ROOT(ⒺSimple Pendulum;[ω;θmax;T;f];[1_(r/s);50_°;1_s;1_Hz])' ⓁσROOT 2 Get
@ Expecting θmax:70.00668 81164±σ1.22184 90395 5 °
```

**3)** Ein Laborversuch: ein unbekannter Kondensator, aus der Spannung über ihm
nach einer Ladezeit t über einen Widerstand R. Der Widerstand ist nur durch seine
Toleranz bekannt, 5 %, eine Grenze; die übrigen Eingangsgrößen werden gemessen. C
steckt in einer Exponentialfunktion. Die Toleranz von R überwiegt: Mit einem
1-%-Widerstand sinkt die Unsicherheit von C von 1,51 μF auf 0,55 μF, ohne
besseres Voltmeter oder bessere Uhr.

```rpl
0_V 'Vi' Sto  10±σ0.02_V 'Vf' Sto  100±5%_Ω 'R' Sto  2±σ0.01_ms 't' Sto  3.30±σ0.02_V 'V' Sto
'ROOT(ⒺRC Transient;[C];[10_μF])' ⓁσROOT
@ Expecting { C:49.94037 53622±σ1.51471 94838 9 μF }
```

**4)** Derselbe Kondensator mit einem 1-%-Widerstand, wobei Vf und V am selben
Voltmeter abgelesen werden: Ein Fehler seiner Kalibrierung verschiebt beide in
dieselbe Richtung, eine Korrelation von 0,9. C hängt von ihrem Verhältnis ab,
daher hebt sich der gemeinsame Fehler teilweise auf, und die Unsicherheit von C
sinkt von 0,547 μF auf 0,466 μF. ρij bleibt im Verzeichnis und gilt für die
nächsten Aufrufe: nach Gebrauch löschen.

```rpl
0_V 'Vi' Sto  10±σ0.02_V 'Vf' Sto  100±1%_Ω 'R' Sto  2±σ0.01_ms 't' Sto  3.30±σ0.02_V 'V' Sto
{ { Vf V 0.9 } } 'ρij' Sto
'ROOT(ⒺRC Transient;[C];[10_μF])' ⓁσROOT
'ρij' Purge
@ Expecting { C:49.94037 53622±σ0.46565 38593 03 μF }
```

Diese Ergebnisse wurden gegen eine unabhängige Rechnung in doppelter Genauigkeit
und gegen Monte-Carlo-Durchläufe mit 100 000 oder mehr Ziehungen geprüft:
θmax = 70,0067±σ1,2218° (Monte Carlo: 1,2194°).

Siehe auch: [ΔROOT](#Δroot), [DemoPendulum](#dmopendulum).


## ΔROOT

Der Wertebereich der von ROOT gefundenen Unbekannten, für jede beliebige
Simulation der Gleichungsbibliothek: Intervallarithmetik durch den Löser.

Stack: 'ROOT(Ⓔname;[unknowns];[guesses])' ▶ { y1:lo1…hi1 … }, der Aufruf von
ROOT, genau wie in den Beispielen der Gleichungsbibliothek in Anführungszeichen
gesetzt.

Vor dem Aufruf den bekannten Variablen ihre Grenzen geben: a…b, a±b oder a±p%.
Ein Wert a±σb wird als die Grenzen a±√3·b der Rechteckverteilung mit derselben
Standardabweichung aufgefasst, die Umkehrung dessen, was Bound→σ tut. Nur die
Variablen der Gleichungen sind Eingangsgrößen; Einheiten sind willkommen.

ΔROOT führt ROOT auf einem Gitter über dem Quader der Eingangsgrößen aus: bis zu
drei Eingangsgrößen jeweils an ihrer unteren Grenze, ihrer Mitte und ihrer oberen
Grenze, 3ⁿ Durchläufe; darüber hinaus an den Ecken des Quaders und in seiner
Mitte, 2ⁿ + 1 Durchläufe, was die Zeit auf einem Rechner vertretbar hält. Um
unabhängig von der Zahl der Eingangsgrößen mit dem vollen Gitter von 3ⁿ
Durchläufen innerhalb des Quaders zu suchen, eine von 0 verschiedene Zahl in der
globalen Variablen ΔROOTFullGrid speichern, zum Beispiel 1 'ΔROOTFullGrid' Sto;
sie löschen, um zu den Ecken zurückzukehren. Bei fünf Eingangsgrößen sind das 243
Durchläufe statt 33. Es behält den kleinsten und den größten Wert jeder
Unbekannten. Ändert sich jede Unbekannte mit jeder Eingangsgröße monoton, liegen
ihre Extremwerte an Ecken des Quaders, und der Wertebereich ist exakt. Wird ein
Extremwert nur innerhalb des Quaders erreicht, lautet das Tag dieser Unbekannten
"(inner extremum?)": Der wahre Wertebereich kann breiter sein, und ein kleinerer
Quader oder Exmnf auf die Gleichung angewandt gibt Aufschluss.

Danach erhält jede Eingangsgröße ihren Wert zurück, und jede Unbekannte enthält
ihren Wert in der Mitte des Quaders.

**1)** Das einfache Pendel mit einer Amplitude zwischen 60° und 80°: Die reale
Periode liegt zwischen ihren Werten an den beiden Enden. ω, T und f hängen nicht
von der Amplitude ab.

```rpl
15_cm 'L' Sto  '60…80_°' →Num 'θmax' Sto
'ROOT(ⒺSimple Pendulum;[ω;Treal;T;f];[1_(r/s);1_s;1_s;1_Hz])' ⓁΔROOT
@ Expecting { ω:8.08564 57173 6…8.08564 57173 6 r/s Treal:0.83393 48521 94…0.88361 42622 96 s T:0.77707 89775 87…0.77707 89775 87 s f:1.28687 04840 1…1.28687 04840 1 Hz }
```

**2)** Der Kondensator von σROOT, jetzt mit Grenzen: die Versorgungsspannung auf
±0,05 V bekannt, der Widerstand auf 5 %, die Spannung zwischen 3,28 V und 3,32 V
abgelesen. Die Kapazität liegt garantiert im gefundenen Wertebereich.

```rpl
0_V 'Vi' Sto  10±0.05_V 'Vf' Sto  100±5%_Ω 'R' Sto  2_ms 't' Sto  '3.28…3.32_V' →Num 'V' Sto
'ROOT(ⒺRC Transient;[C];[10_μF])' ⓁΔROOT
@ Expecting { C:46.91904 5145…53.28814 92172 μF }
```

**3)** Die Grenze der Methode: die Reichweite eines zwischen 35° und 65°
abgeschossenen Projektils. Die Reichweite ist bei 45° am größten, innerhalb des
Quaders; das Gitter sieht 35°, 50° und 65° und findet seinen größten Wert bei 50°,
1 224 ft, während die wahre größte Reichweite 1 243 ft beträgt. Das Tag warnt
davor.

```rpl
0_ft 'x0' Sto  0_ft 'y0' Sto  200_ft/s 'v0' Sto  10_s 't' Sto  '35…65_°' →Num 'θ0' Sto
'ROOT(ⒺProjectile Motion;[R;vcx;vcy;x;y;hmax;tf];[1_ft;1_ft/s;1_ft/s;1_ft;1_ft;1_ft;1_s])' ⓁΔROOT 1 Get
@ Expecting R (inner extremum?):952.37556 6631…1 224.35042 8 ft
```

Die Wertebereiche der ersten beiden Beispiele wurden auf einem Gitter mit elf
Stufen je Eingangsgröße geprüft: Sie sind auf die angezeigten Stellen exakt.

Siehe auch: [Exmnf](#exmnf), [σROOT](#σroot).


## ΔRf

Intervallarithmetik für eine zusammengesetzte Funktion einer Variablen: der
kleinste und der größte Wert von f über einem Intervall.

Stack: 'f(x)' X ▶ f(X), wobei f ein Ausdruck im Namen x ist und X ein Intervall
a…b, a±b oder a±p%, mit oder ohne Einheiten. Das Ergebnis hat die Form von X,
außer dass a±p% a±b ergibt.

Wertet man f direkt auf einem Intervall aus, zählt jedes Vorkommen von x als neue
Variable, und das Ergebnis kann viel zu breit werden. ΔRf sucht stattdessen das
globale Minimum und Maximum von f über X: f wird an 65 über X verteilten Punkten
einschließlich der Enden ausgewertet, und jedes lokale Maximum oder Minimum dieser
Werte wird durch einen Goldener-Schnitt-Suchlauf verfeinert. Ein Extremum, das
schmaler als 1/64 von X ist, könnte übersehen werden; Exmnf zeichnet die Funktion
zur Prüfung.

**1)** Ein Polynom mit drei Vorkommen von x. Direkt auf 1…3 ausgewertet, ergibt es
−4…4, da seine Faktoren als unabhängig gelten; der wahre Wertebereich ist
±2/(3√3):

```rpl
'(x-1)*(x-2)*(x-3)' '1…3' →Num ⓁΔRf
@ Expecting -0.38490 01794 6…0.38490 01794 6
```

**2)** Ein Maximum innerhalb des Intervalls: sin erreicht 1 bei π/2.

```rpl
'sin(x)' 1.5±0.15_r ⓁΔRf
@ Expecting 0.98786 16789 13±0.01213 83210 87
```

**3)** Ein Minimum innerhalb des Intervalls, bei x = 0:

```rpl
'exp(x^2)' 0.5±0.9 ⓁΔRf
@ Expecting 4.04966 35325 8±3.04966 35325 8
```

**4)** Eine Funktion, die an ihrem Minimum nicht differenzierbar ist:

```rpl
'abs(x^3)' -0.25±0.35 ⓁΔRf
@ Expecting 0.108±0.108
```

**5)** Mit Einheiten:

```rpl
'x^4' 1.10±1.15_m ⓁΔRf
@ Expecting 12.81445 3125±12.81445 3125 m↑4
```

**6)** Ein in Prozent angegebenes Intervall ergibt a±b:

```rpl
'x^2' '10±10%' →Num ⓁΔRf
@ Expecting 101±20
```


## Exmnf

Eine Funktion über einem Intervall untersuchen: Exmnf zeichnet f über X, mit dem
von ΔRf gefundenen kleinsten und größten Wert als gestrichelte Linien, und lässt
das Ergebnis von ΔRf auf dem Stack.

Stack: 'f(x)' X ▶ f(X), wie bei ΔRf.

Die Kurve verwendet 161 Punkte. Jede gestrichelte Linie sollte die Kurve berühren;
eine Linie, die das nicht tut, oder eine Spitze der Kurve jenseits einer Linie
würde ein Extremum zeigen, das ΔRf übersehen hat. Der höchste und der tiefste
Punkt der Kurve sind durch ausgefüllte Dreiecke ▲ ▼ markiert, die übrigen lokalen
Maxima und Minima durch hohle, jeweils auf ihren Punkt zentriert.

**1)** Das Polynom aus dem ersten Beispiel von ΔRf, mit seinen beiden Extrema
innerhalb des Intervalls:

```rpl
'(x-1)*(x-2)*(x-3)' '1…3' →Num ⓁExmnf
```

**2)** Eine Potenz mit Einheiten:

```rpl
'x^4' 1.10±1.15_m ⓁExmnf
```

**Eine Spitze, schmaler als die Abtastung.** Keine Suche kann ein Extremum
garantieren, das schmaler ist als ihre Schritte. Diese Funktion steigt sanft von 1
auf 1,9, mit einer Spitze der Höhe 3 und der Breite 0,008 bei x = 2,37:

**3)** Über 0…3 fallen die 161 Punkte der Kurve auf die Flanke der Spitze und
zeigen sie als kleinen Zacken, durch hohle Dreiecke markiert, aber ΔRf übersieht
sie: Die gestrichelte Linie des Maximums bleibt bei 1,9, unterhalb des Zackens.

```rpl
'1+x^2/10+3*exp(-((x-2.37)/0.004)^2)' '0…3' →Num ⓁExmnf
```

**4)** Ein Zacken, den die gestrichelten Linien nicht erklären, verlangt einen
genaueren Blick. Über 2,3…2,45, um den Zacken herum, wird die Spitze vollständig
gezeichnet, und ΔRf findet das wahre Maximum, 4,56:

```rpl
'1+x^2/10+3*exp(-((x-2.37)/0.004)^2)' '2.3…2.45' →Num ⓁExmnf
```

Bei einem breiten Intervall sowohl die Zeichnung als auch die Zahlen untersuchen
und das Intervall um alles herum eingrenzen, was sie nicht erklären.


## ΔRFxjxi

Intervallarithmetik für eine Funktion mehrerer Variablen: der kleinste und der
größte Wert von F über einem Quader, jede Variable in ihrem eigenen Intervall.

Stack: 'F' Xn … X2 X1 ▶ F(X), wobei F ein Ausdruck in den Namen x1 … xn ist und
jedes Xj ein Intervall a…b, a±b oder a±p% oder eine einfache Zahl für einen
exakten Wert, mit oder ohne Einheiten. X1 liegt in der ersten Ebene, wie bei
σRFxjxi. Das Ergebnis ist a…b, wenn alle Intervalle a…b sind, andernfalls a±b.

F wird zuerst an den 2ⁿ Ecken des Quaders ausgewertet. Eine Koordinatensuche
startet dann von der Mitte und von der besten Ecke aus und verbessert Minimum und
Maximum Variable für Variable über ihr ganzes Intervall, bis sich nichts mehr
verbessert. So wird ein Extremum innerhalb des Quaders, auf einer Fläche oder auf
einer Kante gefunden, eines je Unterraum, was kleine Intervalle verlangen. Es ist
eine Suche, kein Beweis: Eine Funktion mit vielen Extrema über einem breiten
Quader könnte eines verbergen.

**1)** Zwei Vorkommen von x1. Direkt ausgewertet ergibt x1·x2 − x1 auf x1 = 1…2
und x2 = 0…3 den Bereich −2…5; der wahre Wertebereich ist −2…4:

```rpl
'x1*x2-x1' 1.5±1.5 1.5±0.5 ⓁΔRFxjxi
@ Expecting 1.±3.
```

**2)** Ein Minimum innerhalb des Quaders, bei x1 = 1 und x2 = 2:

```rpl
'(x1-1)^2+(x2-2)^2' 2±1 1±1 ⓁΔRFxjxi
@ Expecting 1±1
```

**3)** Ein Maximum auf einer Kante, bei x1 = 0,5 und x2 = 1:

```rpl
'x1*(1-x1)+x2' 0.5±0.5 0.5±0.5 ⓁΔRFxjxi
@ Expecting 0.625±0.625
```

**4)** Kleine Intervalle um einen Punkt, an dem F sich langsam ändert:

```rpl
'(x1-1)*(x2-2)*(x1+x2-3)' 2.5±0.1 1.5±0.1 ⓁΔRFxjxi
@ Expecting 0.28±0.152
```

**5)** Mit Einheiten und einem Winkel in Grad:

```rpl
'x2*sin(x1)' 10±1_m 30±5_° ⓁΔRFxjxi
@ Expecting 5.05645 25777 6±1.25288 82221 m
```


## ExmnFxjxi

Eine Funktion mehrerer Variablen über einem Quader untersuchen: das Profil von F
entlang der Strecke, die ihr globales Minimum mit ihrem globalen Maximum
verbindet.

Stack: 'F' Xn … X2 X1 ▶ F(X), wie bei ΔRFxjxi, dessen Ergebnis auf dem Stack
bleibt.

Minimum und Maximum werden wie bei ΔRFxjxi gefunden; die sie verbindende Strecke
legt die n−1 übrigen Freiheitsgrade fest, und F wird an 161 ihrer Punkte
gezeichnet, vom Minimum links zum Maximum rechts. Die Werte und Punkte beider
Extrema stehen darunter, als { x1 … xn }. Minimum und Maximum an den Enden sind
durch ausgefüllte Dreiecke ▼ ▲ markiert, die lokalen Extrema entlang des Profils
durch hohle.

**1)** Ein Maximum auf einer Kante des Quaders:

```rpl
'x1*(1-x1)+x2' 0.5±0.5 0.5±0.5 ⓁExmnFxjxi
```

**2)** Mehrere Extrema innerhalb eines breiten Quaders: Das Minimum −1 wird bei
x1 = 3π/2 gefunden, das Maximum 1 bei x1 = π/2, beide mit x2 = 0:

```rpl
'sin(x1)*cos(x2)' 3±3_r 3±3_r ⓁExmnFxjxi
```

**3)** Robustheit: eine Erhebung und eine Senke genau auf dem Weg vom Minimum zum
Maximum. Das Profil zeigt beide mit ihren hohlen Markierungen, und doch behält die
Suche die globalen Extrema bei (0, 0) und (3, 3):

```rpl
'(x1^2+x2^2)/10+0.4*exp(-((x1-1)^2+(x2-1)^2)/0.1)-0.4*exp(-((x1-2)^2+(x2-2)^2)/0.1)' 1.5±1.5 1.5±1.5 ⓁExmnFxjxi
```


## ExmnF2D

Eine Funktion mehrerer Variablen über einem Quader untersuchen: der ebene Schnitt,
der ihr globales Minimum und ihr globales Maximum enthält.

Stack: 'F' Xn … X2 X1 ▶ F(X), wie bei ΔRFxjxi, dessen Ergebnis auf dem Stack
bleibt; mindestens zwei Variablen müssen Intervalle sein.

Jede Variable wird auf ihr Intervall skaliert, sodass der Quader zu einem Würfel
wird. Der Schnitt ist die Ebene, die die Strecke vom Minimum zum Maximum und die
Richtung der an dieser Strecke am wenigsten beteiligten Variablen enthält, die in
der letzten Zeile genannt wird; die übrigen Freiheitsgrade werden durch die Ebene
festgelegt. Sieben Höhenlinien bei 1/8, 2/8 … 7/8 des Wegs vom Minimum zum Maximum
zeigen die Form von F wie auf einer Landkarte: dicht beieinander, wo F sich schnell
ändert. Auch der Rand des Quaders wird gezeichnet.
Minimum und Maximum sind durch ausgefüllte Dreiecke ▼ ▲ markiert, verbunden durch
die Strecke, die ExmnFxjxi zeichnet. Ein Gitterpunkt, der höher oder tiefer liegt
als seine acht Nachbarn, wird durch ein hohles, nach oben oder unten zeigendes
Dreieck markiert: die lokalen Gipfel und Mulden des Schnitts, die zeigen, ob ein
Ring von Höhenlinien eine Erhebung oder eine Senke umschließt. Es werden etwa
tausend Werte von F berechnet: einige Sekunden auf dem Simulator.

**1)** Ein Minimum innerhalb des Quaders, ein Maximum an einer Ecke:

```rpl
'(x1-1)^2+(x2-2)^2' 2±1 1±1 ⓁExmnF2D
```

**2)** Drei Variablen: Der Schnitt schneidet den Würfel entlang eines Vielecks:

```rpl
'x3*(x1-1)^2+x2' 1±0.5 0.5±0.5 1±1 ⓁExmnF2D
```

**3)** Ein Sattel über einem in x1 längeren Quader: das Minimum −1 bei x1 = 0,
x2 = ±1, das Maximum 2,25 bei x1 = ±1,5, x2 = 0, und Hyperbeln dazwischen:

```rpl
'x1^2-x2^2' 0±1 0±1.5 ⓁExmnF2D
```

**4)** Eine Erhebung: das Maximum 1 im Ursprung, innerhalb des Quaders, mit Kreisen
darum, und das Minimum an einer entfernten Ecke:

```rpl
'exp(-(x1^2+x2^2))' 0.5±1.5 0±1.5 ⓁExmnF2D
```

**5)** Robustheit: dieselbe Erhebung und Senke wie in Beispiel 3 von ExmnFxjxi.
Die Höhenlinien umringen beide auf der Strecke, und hohle Dreiecke markieren
Erhebung und Senke. Die Suche findet dennoch das globale Minimum bei (0, 0) und das
globale Maximum 1,8 bei (3, 3):

```rpl
'(x1^2+x2^2)/10+0.4*exp(-((x1-1)^2+(x2-1)^2)/0.1)-0.4*exp(-((x1-2)^2+(x2-2)^2)/0.1)' 1.5±1.5 1.5±1.5 ⓁExmnF2D
```

**Eine verborgene Spitze, in zwei Schritten.** Eine schmale Spitze der Höhe 3 steht
bei x1 = 2,5, x2 = 1,9, nicht weit von der Ecke (3, 3), auf einem sanften Anstieg
von 1 auf 1,9:

**6)** Über dem ganzen Quader 0…3 × 0…3 übersieht die Suche die Spitze und liefert
das Maximum 1,9 an der Ecke (3, 3). Die Zeichnung nicht: Ringe von Höhenlinien
nahe dem Maximum, mit einem hohlen Dreieck in ihrer Mitte, zeigen einen Gipfel,
den die Zahlen nicht erklären.

```rpl
'1+x1*x2/10+3*exp(-((x1-2.5)^2+(x2-1.9)^2)/0.03)' 1.5±1.5 1.5±1.5 ⓁExmnF2D
```

**7)** Ein kleinerer Quader, auf das hohle Dreieck zentriert, x1 = 2,5±0,3 und
x2 = 1,9±0,3, angegeben als X2 X1: Die Spitze liegt jetzt in Reichweite der Suche,
und das wahre Maximum erscheint, 4,475 bei (2,5, 1,9):

```rpl
'1+x1*x2/10+3*exp(-((x1-2.5)^2+(x2-1.9)^2)/0.03)' 1.9±0.3 2.5±0.3 ⓁExmnF2D
```

Die Suche startet von der Mitte und von der besten Ecke des Quaders aus, Variable
für Variable; ein im Vergleich zum Quader schmaler Gipfel abseits der Linien, denen
sie folgt, kann ihr entgehen. Erscheint ein hohles Dreieck abseits der
ausgefüllten oder Ringe von Höhenlinien, die die Zahlen nicht erklären, einen
kleineren Quader darum untersuchen.


## Cycling

Einem Wert mit Unsicherheit seine nächste Schreibweise geben, unter Beibehaltung
seiner Einheit:

`a…b` → `c±d` → `c±p%` → `c±σd` → `a…b`

mit c = (a + b)/2, d = (b − a)/2 und p = 100·d/|c|.

Die ersten drei Schreibweisen geben dieselben Grenzen an: Der Übergang von einer
zur anderen ist eine Äquivalenz, nichts geht verloren oder kommt hinzu.

Die beiden Schritte zu und von `c±σd` sind anderer Art. Sie behalten dieselben
Ziffern, ändern aber ihre Bedeutung: Eine Grenze wird zu einer
Standardabweichung oder umgekehrt. Ihr Ergebnis trägt zur Erinnerung das Tag
`non-equivalent:`. Sie dienen dazu, einen in der falschen Form eingetippten Wert
zu korrigieren, `10±1` statt `10±σ1` oder umgekehrt, nicht dazu, eines ins andere
umzurechnen. Eine Grenze und eine Standardabweichung sind nicht dasselbe: Der wahre
Wert liegt in einem von drei Fällen außerhalb von ±σ. Um eine Grenze in eine
Standardabweichung umzuwandeln, muss eine Verteilung gewählt werden, bei einer
Rechteckverteilung wird die halbe Breite durch √3 geteilt: Das erledigt Bound→σ.

Der Befehl Cycle (EEX) wandelt `a…b`, `a±b` und `a±p%` ebenfalls ineinander um,
jedoch nicht, wenn der Wert eine Einheit trägt; Cycling tut es.

**1)** Von Grenzen zu Mitte und halber Breite:

```rpl
9…11 ⓁCycling
@ Expecting 10±1
```

**2)** Von einer halben Breite zu einem Prozentsatz:

```rpl
10±1 ⓁCycling
@ Expecting 10±10%
```

**3)** Von einem Prozentsatz zu einer Standardabweichung mit denselben Ziffern, als
nicht äquivalent markiert:

```rpl
10±10% ⓁCycling
@ Expecting non-equivalent:10±σ1
```

**4)** Ein als Standardabweichung eingetippter, aber als Grenzen gemeinter Wert:

```rpl
10±σ1 ⓁCycling
@ Expecting non-equivalent:9…11
```

**5)** Mit einer Einheit:

```rpl
1.0…2.0_m ⓁCycling
@ Expecting 1.5±0.5 m
```

**6)** Vier Tastendrücke bringen die Grenzen zurück, als nicht äquivalent markiert,
da der Zyklus über eine Standardabweichung lief:

```rpl
1.0…2.0_m ⓁCycling ⓁCycling ⓁCycling ⓁCycling
@ Expecting non-equivalent:1.…2. m
```

Siehe auch: [Bound→σ](#bound→σ).


## ApplicationsLibrary

Durchgerechnete Beispiele für den ganzen Bereich, nach Teil 2, Applications, aus
Jean Wilsons „Proposition for interval implementation in the RPL environment“
(2025). Jedes Untermenü enthält durchgerechnete Beispiele oder Demonstrationen.

* [GUMS1](#gums1library): die vier Beispiele aus Supplement 1 zum GUM
  (JCGM 101:2008), mit der Fortpflanzungsformel und mit Monte Carlo.
* [Demos](#demoslibrary): Befehle des Bereichs, mit zufälligen Eingangsgrößen
  ausgeführt, bei jedem Tastendruck ein neuer Fall.
* [Projectile](#projectilelibrary): ein Projektilversuch in acht Schritten, von der
  Ermittlung der Messungen nach Typ B bis zur Monte-Carlo-Methode.
* [EqDemos](#eqdemoslibrary): Gleichungen der Gleichungsbibliothek mit unsicheren
  Eingangsgrößen, mit der Monte-Carlo-Methode und mit der Fortpflanzungsformel.
* [Labs](#labslibrary): Laborübungen mit eigenen Gleichungen, die der
  Gleichungsbibliothek über `config/equations.csv` hinzugefügt werden.


## DemosLibrary

Demonstrationen: Jede Taste führt einen Befehl des Bereichs mit zufällig
gezogenen Eingangsgrößen aus, sodass jeder Tastendruck einen neuen Fall zeigt. Mit
RDZ den Startwert des Generators setzen, um dieselbe Folge zu wiederholen.

* DemoΔConcord: zwei begrenzte Intervalle, mit ΔConcord verglichen;
* DemoσConcord: zwei Messungen derselben Größe, mit σConcord verglichen.
* DemoExmnF2D: eine zufällige schmale Spitze, mit ExmnF2D untersucht.


## DemoΔConcord

Zieht zwei zufällige Intervalle zwischen −100 und 100 und vergleicht sie mit
ΔConcord: die Zeichnung, die Schnittmenge, die abgedeckten Anteile und die
Lagebeziehung. Für ein neues Paar die Taste erneut drücken; nach wenigen
Tastendrücken zeigen sich die meisten der dreizehn Lagebeziehungen von RngRel,
mit Ausnahme der seltenen (meets, starts, equals …).

**1)** Ein Paar, mit seinem Startwert reproduzierbar:

```rpl
42 RDZ ⓁDemoΔConcord
```

**2)** Dann beliebig viele neue Paare:

```rpl
ⓁDemoΔConcord
```


## DemoσConcord

Zwei Messungen desselben wahren Werts 10. Jede hat eine zwischen 0,5 und 2
gezogene Standardabweichung und einen Wert, der aus der Normalverteilung um 10 mit
dieser Standardabweichung gezogen wird, wie bei einer echten Messung. σConcord
sagt dann, ob die Differenz mit null vereinbar ist.

Da beide dasselbe messen, ist p zwischen 0 und 1 gleichverteilt: Es fällt etwa bei
einem von zwanzig Tastendrücken unter 0,05 und bei einem von hundert unter 0,01,
obwohl nichts falsch ist. Das bedeutet eine Schwelle von 5 %, und deshalb beweist
ein einzelnes kleines p allein keine Unstimmigkeit.

**1)** Ein Paar, mit seinem Startwert reproduzierbar:

```rpl
42 RDZ ⓁDemoσConcord
```

**2)** Dann beliebig viele neue Paare:

```rpl
ⓁDemoσConcord
```


## DemoExmnF2D

Eine schmale Spitze an einer zufälligen Stelle des Quaders 0…3 × 0…3, mit einer
zufälligen Höhe zwischen 1 und 3 und einer zufälligen Breite, auf einem sanften
Anstieg von 1 auf 1,9: 1 + x1·x2/10 + h·exp(−((x1 − a)² + (x2 − b)²)/w). ExmnF2D
untersucht sie, und die Demonstration liefert unter ihrem Ergebnis den Gipfel
(a, b), das wahre Maximum 1 + a·b/10 + h und ob die Suche es gefunden hat.

**1)** Eine übersehene Spitze: Die Suche liefert den Eckwert 1,9, aber die
Höhenlinien umringen den Gipfel, und ein hohles Dreieck markiert ihn.

```rpl
1 RDZ ⓁDemoExmnF2D
```

**2)** Eine gefundene Spitze, nahe der Mitte des Quaders:

```rpl
4 RDZ ⓁDemoExmnF2D
```

Bei vierzig Tastendrücken fand die Suche sechs Spitzen, etwa eine von sechs. Sie
startet von der Mitte und von der besten Ecke aus und folgt achsenparallelen
Linien: Sie findet die Spitzen nahe diesen Linien. Die übrigen gehen nicht
verloren: Sie zeigen sich als Ringe von Höhenlinien mit einem hohlen Dreieck in der
Mitte, und ein kleinerer Quader darum findet sie, wie in den Beispielen 6) und 7)
von ExmnF2D.


## GUMS1Library

Die vier durchgerechneten Beispiele aus Supplement 1 zum GUM, JCGM 101:2008
(Abschnitt 9), vom BIPM mit ihren Daten und Ergebnissen veröffentlicht. Jedes wird
zweimal gelöst: mit dem Fortpflanzungsgesetz der Unsicherheit, wie es der GUM tut
(σRFxjxi), und mit der Monte-Carlo-Methode des Supplements (MCPropagate). Der
Vergleich beider mit den veröffentlichten Tabellen validiert beide, und jedes
Beispiel lehrt, wann man der ersten Methode trauen darf.

* [S1Additive](#s1additive): das additive Modell (9.2);
* [S1Mass](#s1mass): die Massekalibrierung (9.3), bei der die Fortpflanzungsformel
  die Unsicherheit um 40 % unterschätzt;
* [S1Power](#s1power): der Vergleichsverlust bei der Kalibrierung eines
  Mikrowellen-Leistungsmessers (9.4), bei dem sie 0 liefert, mit und ohne
  Korrelation;
* [S1Gauge](#s1gauge): die Kalibrierung eines Endmaßes (9.5), neun
  Eingangsgrößen und fünf Arten von Verteilungen.
* [S1Converge](#s1converge): wie sich das Monte-Carlo-Ergebnis mit wachsender Zahl
  der Ziehungen einpendelt, mit 1/√M.

Das Supplement verwendet 10⁵ bis 10⁶ Ziehungen, die folgenden Seiten 1 000 bis
2 000, damit jedes Beispiel in Sekunden läuft: Ihre Monte-Carlo-Ergebnisse liegen
wenige Prozent von den veröffentlichten entfernt. Mit 10 000 Ziehungen liefert
DB48x:

| Beispiel | Fortpflanzungsformel, u | Monte Carlo, u | JCGM 101, Monte Carlo |
|---|---|---|---|
| 9.2 normalverteilte Eingangsgrößen | 2 | 2.006 | 2.00 |
| 9.2 rechteckverteilte Eingangsgrößen | 2 | 2.015 | 2.00 |
| 9.2 eine dominierende Eingangsgröße | 10.15 | 10.23 | 10.1–10.2 |
| 9.3 Masse | 0.0539 mg | 0.0744 mg | 0.0754 mg |
| 9.4, x1 = 0.010 | 100 × 10⁻⁶ | 112 × 10⁻⁶ | 112 × 10⁻⁶ |
| 9.4, x1 = 0.010, r = 0.9 | 100 × 10⁻⁶ | 120 × 10⁻⁶ | 121 × 10⁻⁶ |
| 9.5 Endmaß | 32.1 nm | 35.7 nm | 36 nm |


## S1Additive

JCGM 101, 9.2: das additive Modell Y = X1 + X2 + X3 + X4, mit unabhängigen
Eingangsgrößen mit Erwartungswert 0. Die exakte Antwort ist bekannt, was es zum
Test der Methode selbst macht.

**1)** Vier normalverteilte Eingangsgrößen mit Standardabweichung 1: Die
Fortpflanzungsformel liefert u = 2.

```rpl
'x1+x2+x3+x4' 0±σ1 0±σ1 0±σ1 0±σ1 ⓁσRFxjxi
@ Expecting 0±σ2.
```

**2)** Die Monte-Carlo-Methode stimmt überein; das Supplement gibt 0,00±σ2,00 und
das 95-%-Intervall [−3,92; 3,92] an:

```rpl
12345 RDZ
'a+b+c+d' { a b c d } { 0±σ1 0±σ1 0±σ1 0±σ1 } ⓁMCPropagate
@ Expecting 0.06171 38856 39±σ2.00826 44578 6
```

**3)** Vier rechteckverteilte Eingangsgrößen mit Standardabweichung 1, zwischen
−√3 und √3. Die Fortpflanzungsformel ist dieselbe, u = 2; das exakte
95-%-Intervall ist [−3,88; 3,88], etwas schmaler als das gaußsche:

```rpl
12345 RDZ
'a+b+c+d' { a b c d }
{ 0±1.73205080757 0±1.73205080757 0±1.73205080757 0±1.73205080757 } ⓁMCPropagate
@ Expecting -0.01433 08706 8±σ1.98765 66807 8
```

**4)** Dasselbe, mit einer vierten, zehnmal breiteren Eingangsgröße. Die
Fortpflanzungsformel liefert u = 10,15 und mit k = 1,96 das Intervall ±19,9:

```rpl
'x1+x2+x3+x4' 0±σ10 0±σ1 0±σ1 0±σ1 ⓁσRFxjxi
@ Expecting 0±σ10.14889 15651
```

**5)** Die Monte-Carlo-Methode findet wie das Supplement das Intervall ±17,0:
Dominiert eine rechteckverteilte Eingangsgröße, ist das Ergebnis nicht
normalverteilt, und das gaußsche Intervall ist viel zu breit.

```rpl
12345 RDZ
'a+b+c+d' { a b c d }
{ 0±1.73205080757 0±1.73205080757 0±1.73205080757 0±17.3205080757 } ⓁMCPropagate
@ Expecting 0.15361 87355 27±σ10.24279 74855
```

## S1Mass

JCGM 101, 9.3: Ein Gewichtstück W mit der Nennmasse 100 g wird gegen ein
Referenzgewichtstück R kalibriert, in Luft der Dichte ρa; der Auftrieb hängt von
den Dichten ρW und ρR der beiden Gewichtstücke ab. Die Abweichung von der
Nennmasse ist

δm = (mR + δmR)·(1 + (ρa − ρa0)·(1/ρW − 1/ρR)) − 100 000 mg

mit ρa0 = 1,2 kg/m³, mR = 100 000±σ0,050 mg, δmR = 1,234±σ0,020 mg und
rechteckverteilten Dichten: ρa zwischen 1,1 und 1,3, ρW zwischen 7 000 und 9 000,
ρR zwischen 7 950 und 8 050 kg/m³ (Tabelle 5 des Supplements).

**1)** Die Fortpflanzungsformel liefert u = 0,0539 mg, wie das
GUM-Unsicherheitsverfahren des Supplements (Tabelle 6):

```rpl
'(x1+x2)*(1+(x3-1.2)*(1/x4-1/x5))-100000'
8000±σ28.8675134595 8000±σ577.350269190 1.2±σ0.0577350269190 1.234±σ0.020 100000±σ0.050
ⓁσRFxjxi
@ Expecting 1.234±σ5.38516 48071 3⁳⁻²
```

**2)** Die Monte-Carlo-Methode liefert etwa 0,075 mg; das Supplement findet
0,0754 mg:

```rpl
12345 RDZ
'(m+d)*(1+(densA-1.2)*(1/densW-1/densR))-100000'
{ m d densA densW densR }
{ 100000±σ0.050 1.234±σ0.020 1.2±0.1 8000±1000 8000±50 } ⓁMCPropagate
@ Expecting 1.23850 18718±σ7.61543 94104⁳⁻²
```

Die Fortpflanzungsformel unterschätzt die Unsicherheit um 40 %. An den Schätzwerten
gilt ρa = ρa0, daher sind die Ableitungen von δm nach den drei Dichten alle null: In
erster Ordnung zählen die Dichten nicht. Sie zählen doch, über das Produkt ihrer
Abweichungen, das nur eine Formel zweiter Ordnung oder die Monte-Carlo-Methode
erfasst.


## S1Power

JCGM 101, 9.4: der Vergleichsverlust eines Mikrowellen-Leistungsmessers,
δY = X1² + X2², wobei X1 und X2 Real- und Imaginärteil eines
Reflexionsfaktors sind, normalverteilt, mit x2 = 0 und u(x1) = u(x2) = 0,005
(Tabellen 8 und 9 des Supplements).

**1)** Bei x1 = 0 sind die Ableitungen null, und die Fortpflanzungsformel liefert
eine Unsicherheit von 0, was falsch ist:

```rpl
'x1^2+x2^2' 0±σ0.005 0±σ0.005 ⓁσRFxjxi
@ Expecting 0±σ0.
```

**2)** Die Monte-Carlo-Methode liefert δy ≈ 50×10⁻⁶ und u ≈ 50×10⁻⁶, wie das
Supplement und die exakte Lösung:

```rpl
12345 RDZ
'a^2+b^2' { a b } { 0±σ0.005 0±σ0.005 } ⓁMCPropagate
@ Expecting 5.07012 99776 7⁳⁻⁵±σ5.03014 46082 1⁳⁻⁵
```

**3)** Bei x1 = 0,010 liefert die Fortpflanzungsformel u = 100×10⁻⁶:

```rpl
'x1^2+x2^2' 0±σ0.005 0.010±σ0.005 ⓁσRFxjxi
@ Expecting 0.0001±σ0.0001
```

**4)** Die Monte-Carlo-Methode findet wie das Supplement etwa 112×10⁻⁶:

```rpl
12345 RDZ
'a^2+b^2' { a b } { 0.010±σ0.005 0±σ0.005 } ⓁMCPropagate
@ Expecting 1.50469 96371 1⁳⁻⁴±σ1.14549 79356 9⁳⁻⁴
```

**5)** X1 und X2 mit 0,9 korreliert: Das Supplement findet 121×10⁻⁶ (Tabelle 9).

```rpl
0.9 'ρij' STO 12345 RDZ
'a^2+b^2' { a b } { 0.010±σ0.005 0±σ0.005 } ⓁMCPropagate
'ρij' PURGE
@ Expecting 1.49769 28210 1⁳⁻⁴±σ1.25092 01608 2⁳⁻⁴
```

Die Verteilung von δY ist alles andere als normal: Bei x1 = 0 ist sie eine
χ²-Verteilung mit zwei Freiheitsgraden, die bei 0 beginnt. Das Supplement gibt ihr
kürzestes 95-%-Intervall an, [0; 150]×10⁻⁶; MCPropagate liefert das Intervall, das
auf jeder Seite 2,5 % übrig lässt, theoretisch etwa [1,3; 184]×10⁻⁶. Beide sind
richtig, für zwei verschiedene Definitionen.


## S1Gauge

JCGM 101, 9.5: die Länge eines Endmaßes mit 50 mm Nennlänge, verglichen mit einem
Referenzendmaß, das Beispiel H.1 des GUM selbst. In nm:

δL = Ls + D + d1 + d2 − Ls·(δα·(θ0 + Δ) + αs·δθ) − 50 000 000

mit neun Eingangsgrößen fünf verschiedener Arten (Tabelle 10 des Supplements): Ls,
D, d1 und d2 folgen skalierten und verschobenen t-Verteilungen (StudentRand), αs
ist rechteckverteilt, θ0 normalverteilt, Δ folgt einer Arcussinus-Verteilung
(UShapeRand), und δα und δθ sind rechteckverteilt mit ungenau bekannten Grenzen:
eine halbe Breite, in [w − d, w + d] gezogen, dann ein Wert innerhalb ± dieser
halben Breite gezogen.

**1)** Die Fortpflanzungsformel liefert 838±σ32 nm, wie das Supplement
(Tabelle 11):

```rpl
'x1+x2+x3+x4-x1*(x8*(x6+x7)+x5*x9)-50000000'
0±σ0.0300462 0±σ5.78315E-7 0±σ0.353553390593 -0.1±σ0.2 11.5E-6±σ1.15470053838E-6
0±σ7 0±σ4 215±σ6 50000623±σ25 ⓁσRFxjxi
@ Expecting 838±σ32.13796 12095
```

**2)** Die Monte-Carlo-Methode, mit 1 000 Ziehungen aus Geschwindigkeitsgründen:
Das Supplement findet 838±σ36 nm. Der Unterschied zur Fortpflanzungsformel rührt
von den ausgeprägten Rändern der t-Verteilungen her.

```rpl
12345 RDZ
'gLs+gD+gd1+gd2-gLs*(gDa*(gT0+gDl)+gAs*gDt)-50000000'
{ gLs gD gd1 gd2 gAs gT0 gDl gDa gDt }
{ « 18 ⓁStudentRand 25 * 50000623 + » « 24 ⓁStudentRand 6 * 215 + »
  « 5 ⓁStudentRand 4 * » « 8 ⓁStudentRand 7 * »
  11.5E-6±2E-6 -0.1±σ0.2 « -0.5 0.5 ⓁUShapeRand »
  « RAND 0.2E-6 * 0.9E-6 + RAND 2 * 1 - * » « RAND 0.05 * 0.025 + RAND 2 * 1 - * » } 1000 ⓁMCPropagate
@ Expecting 838.99938 8993±σ37.24850 82155
```

Mit 10 000 Ziehungen, etwa zwei Minuten auf dem Simulator, lautet das Ergebnis
838,0±σ35,7 nm.


## S1Converge

Wie viele Ziehungen? Die Monte-Carlo-Methode liefert eine Schätzung der
Standardunsicherheit u, die selbst unsicher ist: Für ein nahezu normalverteiltes
Ergebnis beträgt ihre relative Standardabweichung etwa 1/√(2M). Zehnmal mehr
Ziehungen machen sie √10 ≈ 3,2-mal genauer, zum zehnfachen Aufwand.

S1Converge nimmt eine Liste kumulativer Ziehungsanzahlen vom Stack und führt die
Massekalibrierung von S1Mass mit diesen Anzahlen aus. Es zeichnet u(δm) gegen M in
logarithmischem Maßstab, jeden Punkt mit seinem Balken ±u/√(2M). Die beiden Werte
des Supplements sind gestrichelt: 0,0754 mg mit der Monte-Carlo-Methode,
0,0539 mg mit der Formel erster Ordnung. Es liefert die Liste der u-Werte.

S1Converge verwendet den Online-Algorithmus von Welford, um die laufende
Standardabweichung mit O(1) Speicher zu berechnen, und funktioniert daher sogar mit
42 KB verfügbarem Speicher. Das Modell ist eingebettet und wird aus
Geschwindigkeitsgründen in RPN ausgewertet.

Die Konvergenz, mit dem Startwert der Beispiele:

```rpl
{ 10 20 50 100 } ⓁS1Converge
```

Mit 10 Ziehungen ist u eine grobe Schätzung; mit 100 Ziehungen ist u auf etwa 7 %
bekannt: genug, um zu sehen, dass der Wert erster Ordnung 0,0539 mg falsch ist,
nicht genug für zwei Stellen. Für höhere Genauigkeit größere Ziehungsanzahlen
verwenden, etwa `{ 100 1000 10000 }` (etwa 13 Sekunden auf dem Simulator). Mit
10 000 Ziehungen ist u auf 0,7 % bekannt, nahe an den zwei signifikanten Stellen
der veröffentlichten 0,0754 mg. Das ist die Frage, die das adaptive Verfahren des
Supplements beantwortet (7.9): ziehen, bis die gewünschten Stellen stabil sind, was
`MCPropagate` mit M = 0 tut.

Siehe auch: `S1Mass`.


## ProjectileLibrary

Ein durchgerechnetes Beispiel für den ganzen Bereich Uncertainty, nach Teil 2 von
Jean Wilsons „Proposition for interval implementation in the RPL environment“
(2025). Eine Federkanone schießt eine Glasmurmel auf ein Ziel in gleicher Höhe,
8 m entfernt. Jeder Schritt ist ein kleines Experiment mit eigenem
Unsicherheitsbudget, auf eigener Seite und unter eigener Taste; die Ergebnisse der
vorigen Schritte stehen in seinen Rechnungen, sodass jeder Schritt für sich allein
ausgeführt werden kann.

* [Step A](#stepa): die Masse der Murmel;
* [Step B](#stepb): die Federkonstante;
* [Step C](#stepc): die Abschussgeschwindigkeit;
* [Step D](#stepd): der Abschusswinkel;
* [Step E](#stepe): die Höhe des Laserpointers;
* [Step F](#stepf): ein realistischeres Experiment, mit Reibung und Verlusten;
* [Step G](#stepg): dasselbe Ergebnis, aus den Messungen selbst.
* [Step H](#steph): Modellvalidierung, die Vorhersagen gegen die Schüsse.

In jedem Schritt werden dieselben Werkzeuge in derselben Reihenfolge verwendet:

* die Ermittlung der Daten nach Typ B: Eine Auflösung oder eine Toleranz ist eine
  Grenze, also eine Rechteckverteilung mit der Standardabweichung Grenze/√3
  (Bound→σ);
* das Fortpflanzungsgesetz mit unabhängigen Eingangsgrößen, ρ = 0, der
  physikalische Fall: Zwei Eingangsgrößen sind nur korreliert, wenn ihre Messungen
  eine gemeinsame Fehlerursache haben, nicht wegen der Form der Formel (σRFxjxi);
* die Einschließung durch Korrelationen, die kleinste und die größte Unsicherheit,
  die Korrelationen ergeben könnten;
* Intervallarithmetik auf Intervallen von einer Standardabweichung, wie im
  Dokument von 2025, die die Einschließung enthält (ΔRFxjxi);
* die Monte-Carlo-Methode, die keine Linearisierung benötigt (MCPropagate);
* das Runden des Ergebnisses und sein Vergleich mit einem Referenzwert, falls es
  einen gibt (SciRngRnd, σConcord).

Die Daten sind die von 2025. Drei Ermittlungen nach Typ B ändern sich: Beim
Durchmesser in Schritt A wurde die Auflösung durch √3 geteilt statt der halben
Auflösung verwendet, und die Toleranzen der Schritte B, D und E wurden als
Standardabweichungen statt als Grenzen gelesen.


## StepA

Schritt A: die Masse der Murmel, M = ρ·(4/3)·π·(D/2)³, mit einem Durchmesser
D = 16,000 mm, abgelesen an einer Messschraube mit der Auflösung 0,001 mm, einer
Dichte ρ = 2,500 g/cm³, bekannt auf eine Einheit ihrer letzten Stelle, und einer
Referenzmasse Mref = 5,36±σ0,01 g.

**1)** Der Durchmesser: Seine letzte Stelle ist eine Auflösung, die Grenze ist die
Hälfte davon.

```rpl
16_mm 0.0005_mm 1 { } ⓁBound→σ
@ Expecting 16.±σ2.88675 13459 5⁳⁻⁴ mm
```

**2)** Die Masse, Eingangsgrößen unabhängig:

```rpl
'x2*4/3*Ⓒπ*(x1/2)^3' 2.5±σ0.001_g/cm^3 16±σ0.00028867513459_mm ⓁσRFxjxi
1_g Convert
@ Expecting 5.36165 14621 3±σ2.16420 64708 4⁳⁻³ g
```

**3)** Die Einschließung durch Korrelationen, ρ = −1:

```rpl
-1 'ρij' Sto
'x2*4/3*Ⓒπ*(x1/2)^3' 2.5±σ0.001_g/cm^3 16±σ0.00028867513459_mm ⓁσRFxjxi
1_g Convert 'ρij' Purge
@ Expecting 5.36165 14621 3±σ1.85445 26865 8⁳⁻³ g
```

**4)** und ρ = +1:

```rpl
1 'ρij' Sto
'x2*4/3*Ⓒπ*(x1/2)^3' 2.5±σ0.001_g/cm^3 16±σ0.00028867513459_mm ⓁσRFxjxi
1_g Convert 'ρij' Purge
@ Expecting 5.36165 14621 3±σ2.43486 84831 2⁳⁻³ g
```

**5)** Intervallarithmetik:

```rpl
'x2*4/3*Ⓒπ*(x1/2)^3' 2.5±0.001_g/cm^3 16±0.00028867513459_mm ⓁΔRFxjxi
1_g Convert
@ Expecting 5.36165 15834 5±2.43486 84852 5⁳⁻³ g
```

**6)** Die Monte-Carlo-Methode, der Durchmesser rechteckverteilt:

```rpl
12345 RDZ
'r*4/3*Ⓒπ*(d/2)^3' { r d } { '2.5±σ0.001_g/cm^3' '15.9995…16.0005_mm' } →Num
ⓁMCPropagate 1_g Convert
@ Expecting 5.36170 70590 3±σ2.14913 26272 8⁳⁻³ g
```

**7)** Gerundet beträgt die Masse 5,3617±σ0,0022 g:

```rpl
5.3616514621±σ0.0021642064708_g ⓁSciRngRnd
@ Expecting 5.3617±σ0.0022 g
```

**8)** Sie stimmt mit dem Referenzwert überein:

```rpl
5.3617±σ0.0022_g 5.36±σ0.01_g ⓁσConcord
```


## StepB

Schritt B: die Federkonstante. Die Feder speichert U = 0,22 J, wenn sie um
x = 15,00 cm zusammengedrückt wird, abgelesen an einem Maßstab mit
Millimeterteilung: k = 2·U/x². Ihr Referenzwert ist 20 N/m mit einer Toleranz von
±2,5 %, einer Grenze.

**1)** Die Stauchung, auf den Millimeter abgelesen:

```rpl
15_cm 0.05_cm 1 { } ⓁBound→σ
@ Expecting 15.±σ2.88675 13459 5⁳⁻² cm
```

**2)** Der Referenzwert, ±2,5 % als Grenze gelesen: 20±σ0,29 N/m, nicht
20±σ0,5 N/m.

```rpl
20_N/m 0.5_N/m 1 { } ⓁBound→σ
@ Expecting 20.±σ0.28867 51345 95 N/m
```

**3)** Die Federkonstante, Eingangsgrößen unabhängig:

```rpl
'2*x2/x1^2' 0.22±σ0.00001_J 15±σ0.028867513459_cm ⓁσRFxjxi 1_N/m Convert
@ Expecting 19.55555 55556±σ0.07527 46168 82 N/m
```

**4)** Die Einschließung, ρ = −1:

```rpl
-1 'ρij' Sto
'2*x2/x1^2' 0.22±σ0.00001_J 15±σ0.028867513459_cm ⓁσRFxjxi
1_N/m Convert 'ρij' Purge
@ Expecting 19.55555 55556±σ0.07615 82573 15 N/m
```

**5)** und ρ = +1:

```rpl
1 'ρij' Sto
'2*x2/x1^2' 0.22±σ0.00001_J 15±σ0.028867513459_cm ⓁσRFxjxi
1_N/m Convert 'ρij' Purge
@ Expecting 19.55555 55556±σ0.07438 04795 38 N/m
```

**6)** Intervallarithmetik:

```rpl
'2*x2/x1^2' 0.22±0.00001_J 15±0.028867513459_cm ⓁΔRFxjxi 1_N/m Convert
@ Expecting 19.55577 62622±0.07615 88247 46 N/m
```

**7)** Die Monte-Carlo-Methode:

```rpl
12345 RDZ
'2*u/x^2' { u x } { '0.22±σ0.00001_J' '14.95…15.05_cm' } →Num
ⓁMCPropagate 1_N/m Convert
@ Expecting 19.55534 095±σ0.07717 42988 1 N/m
```

**8)** 19,556±σ0,075 N/m liegt 1,5 Standardabweichungen der Differenz unter dem
Referenzwert: vereinbar.

```rpl
19.556±σ0.075_N/m 20±σ0.29_N/m ⓁσConcord
```


## StepC

Schritt C: die Abschussgeschwindigkeit. Die gesamte Energie der Feder wird zu
kinetischer Energie der Murmel: v = √(2·K/m), mit K = U = 0,22 J.

Aus Schritt A: m = 0,0053616514621±σ0,0000021642064708 kg.

**1)** Die Geschwindigkeit, Eingangsgrößen unabhängig:

```rpl
'√(2*x2/x1)' 0.22±σ0.00001_J 0.0053616514621±σ0.0000021642064708_kg
ⓁσRFxjxi 1_m/s Convert
@ Expecting 9.05893 30239 4±σ1.83985 45958 4⁳⁻³ m/s
```

**2)** Die Einschließung, ρ = −1:

```rpl
-1 'ρij' Sto
'√(2*x2/x1)' 0.22±σ0.00001_J 0.0053616514621±σ0.0000021642064708_kg
ⓁσRFxjxi 1_m/s Convert 'ρij' Purge
@ Expecting 9.05893 30239 4±σ2.03418 36042 1⁳⁻³ m/s
```

**3)** und ρ = +1:

```rpl
1 'ρij' Sto
'√(2*x2/x1)' 0.22±σ0.00001_J 0.0053616514621±σ0.0000021642064708_kg
ⓁσRFxjxi 1_m/s Convert 'ρij' Purge
@ Expecting 9.05893 30239 4±σ1.62241 39213⁳⁻³ m/s
```

**4)** Intervallarithmetik:

```rpl
'√(2*x2/x1)' 0.22±0.00001_J 0.0053616514621±0.0000021642064708_kg
ⓁΔRFxjxi 1_m/s Convert
@ Expecting 9.05893 36166 4±2.03418 38025 4⁳⁻³ m/s
```


## StepD

Schritt D: der Abschusswinkel. Die Murmel muss bei R = 8,00 m landen, das Ziel
akzeptiert ±2 %, eine Grenze: θ = ½·asin(R·g/v²).

Aus Schritt C: v = 9,0589330239±σ0,0018398545958 m/s.

**1)** Die Reichweite, ±2 % als Grenze gelesen:

```rpl
8_m 0.16_m 1 { } ⓁBound→σ
@ Expecting 8.±σ0.09237 60430 7 m
```

**2)** Der Winkel, Eingangsgrößen unabhängig:

```rpl
'0.5*asin(x2*Ⓒg/x1^2)' 8±σ0.0923760430707_m 9.0589330239±σ0.0018398545958_m/s
ⓁσRFxjxi
@ Expecting 36.46990 40743±σ1.07860 45787 °
```

**3)** Intervallarithmetik:

```rpl
'0.5*asin(x2*Ⓒg/x1^2)' 8±0.0923760430707_m 9.0589330239±0.0018398545958_m/s
ⓁΔRFxjxi
@ Expecting 36.54274 28944±1.12547 27707 6 °
```

**4)** Die Monte-Carlo-Methode zeigt, was die Linearisierung übersieht: Ihr
Mittelwert liegt 0,05° höher, etwa das Dreifache ihres eigenen Standardfehlers, und
ihre Unsicherheit ist 3 % größer. Der Arcussinus ist über den Bereich von R
gekrümmt.

```rpl
12345 RDZ
'0.5*asin(r*Ⓒg/v^2)' { r v } { '7.84…8.16_m' '9.0589330239±σ0.0018398545958_m/s' } →Num
5000 ⓁMCPropagate
@ Expecting 36.51925 9431±σ1.11125 26992 5 °
```


## StepE

Schritt E: die Höhe des Laserpointers. Der Winkel wird mit einem Laser
eingestellt, der auf eine Markierung in x = 2,000 m Entfernung zeigt, innerhalb
von ±0,1 %, einer Grenze, in der Höhe y = x·tanθ.

Aus Schritt D: θ = 36,4699040743±σ1,0786045787°.

**1)** Die Entfernung, ±0,1 % als Grenze gelesen:

```rpl
2_m 0.002_m 1 { } ⓁBound→σ
@ Expecting 2.±σ1.15470 05383 8⁳⁻³ m
```

**2)** Die Höhe, Eingangsgrößen unabhängig:

```rpl
'x2*tan(x1)' 2±σ0.0011547005384_m 36.4699040743±σ1.0786045787_° ⓁσRFxjxi
@ Expecting 1.47829 70171 1±σ5.82265 98490 7⁳⁻² m
```

**3)** Intervallarithmetik:

```rpl
'x2*tan(x1)' 2±0.0011547005384_m 36.4699040743±1.0786045787_° ⓁΔRFxjxi
@ Expecting 1.47914 11034 3±0.05909 24630 35 m
```

**4)** Die Monte-Carlo-Methode:

```rpl
12345 RDZ
'd*tan(t)' { d t } { '1.998…2.002_m' '36.4699040743±σ1.0786045787_°' } →Num
ⓁMCPropagate
@ Expecting 1.48055 71150 4±σ0.05788 01664 32 m
```

**5)** Gerundet muss der Laser in 1,478±σ0,058 m Höhe zeigen:

```rpl
1.4782970171±σ0.058226598491_m ⓁSciRngRnd
@ Expecting 1.478±σ0.058 m
```


## StepF

Schritt F: ein realistischeres Experiment. Welche Stauchung x der Feder ergibt die
Geschwindigkeit aus Schritt C, wenn die Murmel zusätzlich Energie durch Reibung im
Lauf verliert (μk = 0,5±σ0,005), darin ansteigt und nur einen Anteil
f = 0,95±σ0,019 der Energie als Translation behält? Die Energiebilanz ergibt

x = m·g/k·(sin θ + μk·cos θ) + 1/k·√((m·g)²·(sin θ + μk·cos θ)² + 2·k·K/f)

mit x1 = m, x2 = k, x3 = θ, x4 = μk, x5 = K und x6 = f. Dieser Schritt ist in
SI-Einheiten ohne Einheitenobjekte geschrieben, außer dem Winkel: Bei sechs
Variablen machen Einheiten die Rechnungen etwa fünfzigmal langsamer.

Aus Schritt A: m = 0,0053616514621±σ0,0000021642064708 kg; aus Schritt B:
k = 19,5555555556±σ0,075274616882 N/m; aus Schritt D:
θ = 36,4699040743±σ1,0786045787°.

**1)** Die Stauchung, Eingangsgrößen unabhängig:

```rpl
'x1*9.80665/x2*(sin(x3)+x4*cos(x3))+1/x2*√((x1*9.80665)^2*(sin(x3)+x4*cos(x3))^2+2*x2*x5/x6)'
0.95±σ0.019 0.22±σ0.00001 0.5±σ0.005 36.4699040743±σ1.0786045787_° 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi
@ Expecting 0.15659 93648 36±σ1.56925 12210 7⁳⁻³
```

**2)** Das Dokument von 2025 wählte ρ51 = ρ52 = ρ65 = +1 und ρ54 = −1. Das ist keine
mögliche Korrelationsmatrix, und σRFxjxi weist sie zurück: Wäre K vollständig mit
m, k und f korreliert, wären diese drei vollständig miteinander korreliert,
während die Matrix sagt, sie seien unabhängig. Ein Koeffizient für alle Paare kann
nicht unter −1/(n−1) liegen, hier −0,2. Mit ρ = +1 für alle Paare:

```rpl
1 'ρij' Sto
'x1*9.80665/x2*(sin(x3)+x4*cos(x3))+1/x2*√((x1*9.80665)^2*(sin(x3)+x4*cos(x3))^2+2*x2*x5/x6)'
0.95±σ0.019 0.22±σ0.00001 0.5±σ0.005 36.4699040743±σ1.0786045787_° 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi 'ρij' Purge
@ Expecting 0.15659 93648 36±σ1.80367 32962⁳⁻³
```

**3)** Die größte Unsicherheit, die Korrelationen ergeben können, ist die, bei der
sich alle Beiträge addieren: Die Intervallarithmetik liefert sie.

```rpl
'x1*9.80665/x2*(sin(x3)+x4*cos(x3))+1/x2*√((x1*9.80665)^2*(sin(x3)+x4*cos(x3))^2+2*x2*x5/x6)'
0.95±0.019 0.22±0.00001 0.5±0.005 36.4699040743±1.0786045787_° 19.5555555556±0.075274616882 0.0053616514621±0.0000021642064708
ⓁΔRFxjxi
@ Expecting 0.15662 58788 25±1.88751 71425 7⁳⁻³
```

**4)** Die Monte-Carlo-Methode:

```rpl
12345 RDZ
'm*9.80665/k*(sin(t)+u*cos(t))+1/k*√((m*9.80665)^2*(sin(t)+u*cos(t))^2+2*k*e/f)'
{ m k t u e f }
{ 0.0053616514621±σ0.0000021642064708 19.5555555556±σ0.075274616882
  '36.4699040743±σ1.0786045787_°' 0.5±σ0.005 0.22±σ0.00001 0.95±σ0.019 } →Num
ⓁMCPropagate
@ Expecting 0.15662 45397 98±σ1.61813 73075 7⁳⁻³
```

**5)** Die Monte-Carlo-Methode mit derselben Korrelation wie in 2), ρ = +1 für alle
Paare:

```rpl
1 'ρij' Sto 12345 RDZ
'm*9.80665/k*(sin(t)+u*cos(t))+1/k*√((m*9.80665)^2*(sin(t)+u*cos(t))^2+2*k*e/f)'
{ m k t u e f }
{ 0.0053616514621±σ0.0000021642064708 19.5555555556±σ0.075274616882
  '36.4699040743±σ1.0786045787_°' 0.5±σ0.005 0.22±σ0.00001 0.95±σ0.019 } →Num
ⓁMCPropagate 'ρij' Purge
@ Expecting 0.15664 39577 78±σ1.77935 81418 4⁳⁻³
```

Beide Methoden finden, dass eine Korrelation von +1 zwischen allen
Eingangsgrößen die Unsicherheit der Stauchung von 1,62 mm auf etwa 1,8 mm erhöhen
würde: 1,80 mit der Fortpflanzungsformel, 1,78 mit Monte Carlo. Anders als der
Winkel in Schritt D ist die Stauchung über den Bereich ihrer Eingangsgrößen nahezu
linear, und die Fortpflanzungsformel genügt hier.

Die Stauchung muss 15,66±σ0,16 cm betragen, nicht die 15,00 cm aus Schritt B: Die
Reibung, der Anstieg und der Anteil f kosten 0,66 cm Stauchung, etwa vier
Standardabweichungen. Das Experiment kann mit dieser Einstellung wiederholt
werden.


## StepG

Schritt G: dieselbe Stauchung, aus den Messungen selbst. Die sechs Variablen aus
Schritt F sind nicht alle Messungen: k, θ und v wurden in den Schritten B bis D aus
derselben Energie U = K und derselben Masse m berechnet. Ihre Fehler sind aus
einem realen Grund korreliert, einer gemeinsamen Ursache, und es muss kein ρij
geschätzt werden, wenn x als Funktion der sieben Messungen geschrieben wird, die
unabhängig sind: x1 = D, x2 = ρ, x3 = U, x4 = die Stauchung x0 aus Schritt B,
x5 = R, x6 = μk und x7 = f, mit m = ρ·(4/3)·π·(D/2)³, k = 2·U/x0² und
θ = ½·asin(R·g·m/(2·U)).

**1)** Die Stauchung aus den Messungen:

```rpl
'(x2*4/3*Ⓒπ*(x1/2)^3)*9.80665/(2*x3/x4^2)*(sin(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3)))+x6*cos(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3))))+1/(2*x3/x4^2)*√(((x2*4/3*Ⓒπ*(x1/2)^3)*9.80665)^2*(sin(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3)))+x6*cos(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3))))^2+2*(2*x3/x4^2)*x3/x7)'
0.95±σ0.019 0.5±σ0.005 8±σ0.0923760430707 0.15±σ0.00028867513459 0.22±σ0.00001 2500±σ1 0.016±σ0.00000028867513459
ⓁσRFxjxi
@ Expecting 0.15659 93648 36±σ1.56924 37991⁳⁻³
```

**2)** Dasselbe wie in Schritt F: Bei einer auf 10⁻⁵ J bekannten Energie wiegen die
Korrelationen nichts. Eine Federkanone liefert eher etwa 2 %. Mit
U = K = 0,22±σ0,0044 J findet die Rechnung aus Schritt F, die K als unabhängig von
k und θ behandelt, eine viel größere Unsicherheit:

```rpl
'x1*9.80665/x2*(sin(x3)+x4*cos(x3))+1/x2*√((x1*9.80665)^2*(sin(x3)+x4*cos(x3))^2+2*x2*x5/x6)'
0.95±σ0.019 0.22±σ0.0044 0.5±σ0.005 36.4699040743±σ1.0786045787_° 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi
@ Expecting 0.15659 93648 36±σ2.19778 08296 2⁳⁻³
```

**3)** während sich die Rechnung aus den Messungen kaum bewegt:

```rpl
'(x2*4/3*Ⓒπ*(x1/2)^3)*9.80665/(2*x3/x4^2)*(sin(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3)))+x6*cos(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3))))+1/(2*x3/x4^2)*√(((x2*4/3*Ⓒπ*(x1/2)^3)*9.80665)^2*(sin(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3)))+x6*cos(0.5*asin(x5*9.80665*(x2*4/3*Ⓒπ*(x1/2)^3)/(2*x3))))^2+2*(2*x3/x4^2)*x3/x7)'
0.95±σ0.019 0.5±σ0.005 8±σ0.0923760430707 0.15±σ0.00028867513459 0.22±σ0.0044 2500±σ1 0.016±σ0.00000028867513459
ⓁσRFxjxi
@ Expecting 0.15659 93648 36±σ1.57240 83931 7⁳⁻³
```

Die Energie geht in k, K und θ ein, und ihre Wirkungen heben sich fast auf: Wer
diese Korrelation ignoriert, überschätzt die Unsicherheit um 40 %. Der Rückgriff
auf unabhängige Messungen ist der richtige Weg, um durch eine Kette von Rechnungen
fortzupflanzen.


## StepH

Schritt H: Modellvalidierung. Das Modell sagt voraus, wo die Murmel landet; das
Experiment sagt, wo sie tatsächlich landet. Sind beide vereinbar? Die Kanone wird
eingestellt, zehn Schüsse werden abgegeben, und die Reichweite R jedes Schusses
wird mit einem Maßband auf den Zentimeter gemessen. Der Winkel wird mit dem
Laserpointer aus Schritt E auf ±0,5° eingestellt, eine Grenze, und die Stauchung
mit dem Maßstab aus Schritt B.

Die Reichweite folgt aus der Energie K der Murmel beim Austritt aus dem Lauf:
R = 2·K·sin 2θ/(m·g). Das ideale Modell der Schritte C und D nimmt K = ½·k·x² an;
das realistische Modell aus Schritt F nimmt K = f·(½·k·x² − m·g·(sin θ + μk·cos θ)·x)
an. Die Schüsse streuen von einem zum nächsten um etwa 10 cm.

Aus Schritt A: m = 0,0053616514621±σ0,0000021642064708 kg; aus Schritt B:
k = 19,5555555556±σ0,075274616882 N/m; aus Schritt D: θ = 36,4699040743°; aus
Schritt F: x = 15,66 cm, μk = 0,5±σ0,005 und f = 0,95±σ0,019.

**H-i) Das ideale Modell, bei x = 15,00 cm**

**1)** Das ideale Modell sagt das Ziel voraus, 8 m:

```rpl
'x2*x3^2*sin(2*x4)/(x1*9.80665)'
36.4699040743±σ0.28867513459_° 0.15±σ0.00028867513459 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi
@ Expecting 8.00000 00000 9±σ5.01881 86642 8⁳⁻²
```

**2)** Zehn Schüsse bei 15,00 cm: ihr Mittelwert und seine Standardabweichung s/√n:

```rpl
[[7.42] [7.41] [7.13] [7.31] [7.39] [7.37] [7.23] [7.25] [7.35] [7.21]] 'ΣData' STO
Average SDev 10 √ / →σRange
@ Expecting 7.307±σ0.03091 38588 12
```

**3)** Vorhersage und Beobachtung im Vergleich:

```rpl
8.00000000009±σ0.0501881866428 7.307±σ0.0309138588120 ⓁσConcord
```

Die Schüsse fallen 69 cm zu kurz aus, etwa zwölf Standardabweichungen der
Differenz: p = 6,5·10⁻³². Das ideale Modell wird verworfen. Das realistische
Modell erklärt bei derselben Stauchung die zu kurzen Schüsse:

**4)** Das realistische Modell bei 15,00 cm:

```rpl
'x6*(x2*x3^2-2*x1*9.80665*(sin(x4)+x5*cos(x4))*x3)*sin(2*x4)/(x1*9.80665)'
0.95±σ0.019 0.5±σ0.005 36.4699040743±σ0.28867513459_° 0.15±σ0.00028867513459 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi
@ Expecting 7.32849 85110 7±σ0.15380 86796 2
```

**H-ii) Das realistische Modell, bei x = 15,66 cm**

**5)** Bei der in Schritt F berechneten Stauchung sagt das realistische Modell 8 m
voraus:

```rpl
'x6*(x2*x3^2-2*x1*9.80665*(sin(x4)+x5*cos(x4))*x3)*sin(2*x4)/(x1*9.80665)'
0.95±σ0.019 0.5±σ0.005 36.4699040743±σ0.28867513459_° 0.1566±σ0.00028867513459 19.5555555556±σ0.075274616882 0.0053616514621±σ0.0000021642064708
ⓁσRFxjxi
@ Expecting 8.00006 60455 6±σ0.16765 20304 97
```

**6)** Zehn Schüsse bei 15,66 cm:

```rpl
[[7.98] [7.83] [8.00] [7.87] [8.01] [8.14] [8.14] [8.12] [7.83] [8.06]] 'ΣData' STO
Average SDev 10 √ / →σRange
@ Expecting 7.998±σ3.83492 72048 7⁳⁻²
```

**7)** Vorhersage und Beobachtung im Vergleich:

```rpl
8.00006604556±σ0.167652030497 7.998±σ0.0383492720487 ⓁσConcord
```

Die Differenz beträgt zwei Millimeter, p liegt nahe bei 1: Das realistische Modell
wird bestätigt. Seine Vorhersage ist weniger genau als die ideale, vor allem wegen
des nur auf 2 % bekannten Anteils f: Eine solche Schussreihe ist auch eine
Möglichkeit, f besser zu messen.

**Umrahmen die Vorhersagen die Schüsse?** Die Vorhersage ±2 Standardabweichungen
ist ein Intervall von etwa 95 %. ΔConcord vergleicht es mit dem Bereich der zehn
Schüsse, vom kürzesten bis zum weitesten:

**8)** Das ideale Modell bei 15,00 cm: Kein Schuss liegt im vorhergesagten
Intervall.

```rpl
7.13…7.42 8±0.10037637 ⓁΔConcord
```

**9)** Das realistische Modell bei 15,66 cm: Alle Schüsse liegen darin.

```rpl
7.83…8.14 8.00006604556±0.33530406 ⓁΔConcord
```

Ein Modell wird nie als richtig bewiesen: Es gilt als bestätigt, solange es den
Vergleich übersteht, und ein Test, der ein Modell verwerfen kann wie in H-i, ist
es, der der Übereinstimmung des anderen in H-ii Gewicht verleiht. Der Vergleich
einer Vorhersage mit einer Messung, jede mit ihrer Unsicherheit, ist der Kern der
Validierungsmethoden der Metrologie, etwa des normierten Fehlers Eₙ nach
ISO 13528 und des Validierungsvergleichs nach ASME V&V 20.


## EqDemosLibrary

Gleichungen der Gleichungsbibliothek mit unsicheren Eingangsgrößen. Jede
Eingangsgröße wird aus einer Verteilung gezogen, einer Normalverteilung für einen
Messwert, einer Rechteckverteilung für eine Größe, von der nur bekannt ist, dass
sie innerhalb von Grenzen liegt, und das Ergebnis wird viele Male gezogen: Sein
Histogramm zeigt die Verteilung des Ergebnisses, die die Fortpflanzungsformel von
σRFxjxi in zwei Zahlen zusammenfasst. Eine als Bereich gegebene Eingangsgröße, wie
eine Amplitude zwischen 60° und 80°, wird auf diese Weise zu einer Eingangsgröße
der Gleichung.

* DemoPendulum: die Periode des einfachen Pendels, für kleine und für große
  Amplituden.


## DemoPendulum

Die beiden Perioden von Simple Pendulum in der Gleichungsbibliothek: die Periode
für kleine Amplituden, `T = 2π·√(L/g)`, die die Amplitude ignoriert, und die reale
Periode für eine große Amplitude θmax,
`Treal = T·Σ(x;0;5;c(x)²·sin(θmax/2)^(2x))`, mit `c(x) = (2x)!/(2^x·x!)²`.

Die Länge wird gemessen, `L = 15±σ0.1 cm`, eine Normalverteilung; von der
Amplitude ist nur bekannt, dass sie in einem Bereich von 20° liegt, eine
Rechteckverteilung. Der Bereich wird bei jedem Tastendruck zufällig gezogen, von
0…20° bis 60…80°, oder auf dem Stack als Liste `{ lo hi }` in Grad angegeben;
jedes andere Objekt bleibt unberührt.

Dreihundert Paare (L, θmax) werden gezogen, auf einem Rechner weniger (siehe
unten), und für jedes werden beide Perioden berechnet. Das Histogramm von Treal
wird schwarz gezeichnet, das von T grau darüber, auf derselben Achse, deren Enden
darunter in Sekunden angegeben sind. Darüber stehen Mittelwert und
Standardabweichung jeder Periode sowie Treal nach der Fortpflanzungsformel von
σRFxjxi, mit θmax als Mitte seines Bereichs ±σ seiner Breite/√12. Die
Eingangsgrößen sind unabhängig: Eine von einer anderen Rechnung in diesem oder
einem übergeordneten Verzeichnis hinterlassene Variable ρij wird für σRFxjxi
beiseitegelegt und danach zurückgestellt. Die drei Ergebnisse werden mit Tag
zurückgegeben.

Etwa 2 Sekunden auf dem Simulator. Auf einem Rechner, wo die normalverteilten
Ziehungen von L langsam sind, enden die Ziehungen nach etwa 30 Sekunden, mit
mindestens 30 davon, und die Klassen richten sich nach ihrer Anzahl; die Anzahl
der Ziehungen steht hinter dem Monte-Carlo-Ergebnis. Um unabhängig von der Zeit
die 300 Ziehungen zu erhalten, einige Minuten auf einem DM32, eine von 0
verschiedene Zahl in der globalen Variablen ExtendedTrials speichern, zum Beispiel
1 'ExtendedTrials' Sto; sie löschen, um zur Zeitgrenze zurückzukehren.

**1)** Ein zufälliger Bereich:

```rpl
1 RDZ ⓁDemoPendulum
```

**2)** Kleine Amplituden, 5…15°: Die beiden Histogramme decken sich fast, und T ist
ein gutes Modell.

```rpl
1 RDZ { 5 15 } ⓁDemoPendulum
```

**3)** Große Amplituden, 60…80°: Treal ist um 0,08 s länger als T, das Dreißigfache
der Unsicherheit von T, und sein Histogramm ist nahezu flach.

```rpl
1 RDZ { 60 80 } ⓁDemoPendulum
```

Drei Lehren. Erstens kann der Fehler eines Modells weit größer sein als die
Unsicherheit der Messungen: Keine Sorgfalt beim Messen von L macht T bei 70°
richtig. Zweitens liefert die Fortpflanzungsformel hier nahezu denselben
Mittelwert und dieselbe Standardabweichung wie die Monte-Carlo-Methode, da Treal
über 20° nahezu linear in θmax ist. Drittens liefert sie nicht die Form: Treal erbt
die flache Verteilung von θmax, deren 95-%-Intervall ±1,65σ beträgt, nicht die ±2σ
einer Normalverteilung. Nur die Ziehungen zeigen das.

Siehe auch: [Simple Pendulum](#Simple Pendulum).


## LabsLibrary

Laborübungen, jede mit einer eigenen Gleichung, die nicht in der
Gleichungsbibliothek steht. Eine solche Gleichung wird in der Datei
`config/equations.csv` hinzugefügt, die der Rechner beim Start einliest: Jede
Zeile gibt einen Namen und eine Gleichung an, unter dem Namen eines Abschnitts.
Sie erscheint dann wie die anderen in der Gleichungsbibliothek, als Ⓔname, und der
ganze Bereich Uncertainty ist auf sie anwendbar: ROOT löst sie, σROOT liefert die
Unsicherheit ihrer Unbekannten, ΔROOT deren Wertebereich, und σConcord vergleicht
ein Ergebnis mit einem Referenzwert. Die mit dem Rechner ausgelieferte Datei
enthält einen Abschnitt Labs mit den Gleichungen dieser Übungen, als Vorlage für
eigene.

* Calorimetry: ein Metall an seiner spezifischen Wärmekapazität erkennen.
* WeakAcid: der pH-Wert einer schwachen Säure, und wann die Schulformel versagt.
* BeamYoung: der Elastizitätsmodul eines Stabs aus seiner Durchbiegung.


## Calorimetry

Ein Metall an seiner spezifischen Wärmekapazität erkennen, mit der
Mischungsmethode. Eine Probe der Masse ms wird in siedendem Wasser auf Ts erhitzt
und dann in ein Kalorimeter gegeben, das eine Wassermasse mw bei Tw enthält; die
Mischung stellt sich auf Tf ein. Die von der Probe abgegebene Wärme wird vom Wasser
und vom Kalorimeter mit der Wärmekapazität Ccal aufgenommen:
ms·cs·(Ts − Tf) = (mw·cw + Ccal)·(Tf − Tw). Das ist die Gleichung Calorimetry im
Abschnitt Labs von `config/equations.csv`.

Die Messungen: ms = 100,00 g auf einer Waage, u = 0,01 g; Ts, das siedende Wasser,
zwischen 99,7 °C und 99,9 °C; mw = 200,00 g; Tw = 20,0 °C und Tf = 23,3 °C an einem
Thermometer, u = 0,1 K; Ccal, bekannt zwischen 40 und 60 J/K. Die spezifische
Wärmekapazität von Wasser cw stammt aus der Konstantenbibliothek, ⒸcpH2O, mit ihrer
Standardunsicherheit ⓈcpH2O: →Num liefert ihre Werte, und →σRange verbindet sie.
Die Temperaturen sind in Kelvin angegeben, wie die spezifischen Wärmekapazitäten
der Konstantenbibliothek.

Die Taste Calorimetry führt die ganze Übung aus: Sie speichert die Messungen,
findet cs und seine Unsicherheit mit σROOT, vergleicht es mit den spezifischen
Wärmekapazitäten von Kupfer, Aluminium und Eisen aus der Konstantenbibliothek,
ⒸcpCu, ⒸcpAl und ⒸcpFe, wie es σConcord tut, aber ohne dessen Zeichnung, und
liefert cs, den p-Wert jedes Vergleichs und die auf dem Fünfprozentniveau
vereinbaren Metalle.

**1)** Die ganze Übung:

```rpl
ⓁCalorimetry
@ Expecting metal:"copper"
```

**2)** Schritt für Schritt: die Messungen, dann cs und seine Standardunsicherheit.

```rpl
0.1±σ0.00001_kg 'ms' Sto  '372.85…373.05_K' →Num 'Ts' Sto  0.2±σ0.00001_kg 'mw' Sto
ⒸcpH2O →Num Dup UVAL ⓈcpH2O →Num UVAL →σRange Swap →Unit 'cw' Sto
'40…60_J/K' →Num 'Ccal' Sto  293.15±σ0.1_K 'Tw' Sto  296.45±σ0.1_K 'Tf' Sto
'ROOT(ⒺCalorimetry;[cs];[400_J/(kg*K)])' ⓁσROOT
@ Expecting { cs:382.36862 7451±σ16.93050 00535 J/(kg·K) }
```

**3)** Dieselben Messungen als Grenzen, wobei a±σb als a±√3·b aufgefasst wird:
ΔROOT liefert den Wertebereich von cs. Kupfer, 385 J/(kg·K), liegt darin; Eisen,
450 J/(kg·K), und Aluminium, 902 J/(kg·K), nicht.

```rpl
0.1±σ0.00001_kg 'ms' Sto  '372.85…373.05_K' →Num 'Ts' Sto  0.2±σ0.00001_kg 'mw' Sto
ⒸcpH2O →Num Dup UVAL ⓈcpH2O →Num UVAL →σRange Swap →Unit 'cw' Sto
'40…60_J/K' →Num 'Ccal' Sto  293.15±σ0.1_K 'Tw' Sto  296.45±σ0.1_K 'Tf' Sto
'ROOT(ⒺCalorimetry;[cs];[400_J/(kg*K)])' ⓁΔROOT
@ Expecting { cs:336.94582 2619…429.07956 0365 J/(kg·K) }
```

**4)** Der Vergleich mit Kupfer durch σConcord, das die Verteilung der Differenz D
zeichnet und d, σD, z und p liefert: hier z = 0,16 und p = 0,88.

```rpl
0.1±σ0.00001_kg 'ms' Sto  '372.85…373.05_K' →Num 'Ts' Sto  0.2±σ0.00001_kg 'mw' Sto
ⒸcpH2O →Num Dup UVAL ⓈcpH2O →Num UVAL →σRange Swap →Unit 'cw' Sto
'40…60_J/K' →Num 'Ccal' Sto  293.15±σ0.1_K 'Tw' Sto  296.45±σ0.1_K 'Tf' Sto
'ROOT(ⒺCalorimetry;[cs];[400_J/(kg*K)])' ⓁσROOT 1 Get DeleteTag
ⒸcpCu →Num Dup UVAL ⓈcpCu →Num UVAL →σRange Swap →Unit
ⓁσConcord
```

Drei Lehren. Das Unsicherheitsbudget wird vom Thermometer beherrscht: Jede seiner
beiden Ablesungen trägt etwa 12 J/(kg·K) zu den 17 J/(kg·K) von cs bei, das
Kalorimeter 2,5 und die spezifische Wärmekapazität von Wasser weniger als 0,1. Ein
auf 0,01 K abgelesenes Thermometer würde die Unsicherheit von cs durch sechs
teilen; ein größerer Temperaturanstieg mit weniger Wasser würde ebenfalls helfen.
Weiter ist die Probe mit Kupfer vereinbar und eindeutig weder mit Eisen noch mit
Aluminium; aber vereinbar heißt nicht identifiziert: Zink, dessen spezifische
Wärmekapazität etwa 388 J/(kg·K) beträgt, würde dieselbe Antwort ergeben.
Schließlich bleiben die Variablen ms, Ts, mw, cw, Ccal, Tw und Tf im aktuellen
Verzeichnis: Sie durch eigene Messungen ersetzen und die Schritte erneut
ausführen.

Um eine eigene Gleichung hinzuzufügen, sie in `config/equations.csv` unter einem
Abschnitt nach Wahl mit den Einheiten ihrer Variablen eintragen, wie diese hier:

```
"Labs"

"Calorimetry",  "'(ms_kg)*(cs_(J/(kg*K)))*((Ts_K)-(Tf_K))=((mw_kg)*(cw_(J/(kg*K)))+(Ccal_(J/K)))*((Tf_K)-(Tw_K))'"
```

Siehe auch: [σROOT](#σroot), [ΔROOT](#Δroot), [σConcord](#σconcord).


## WeakAcid

Der pH-Wert einer Lösung von Essigsäure, einer schwachen Säure mit pKa = 4,756 bei
25 °C, durch Verdünnung hergestellt: Ein Volumen V1 einer Maßlösung der
Konzentration C0 wird mit einer Pipette entnommen und in einem Messkolben auf V2
aufgefüllt. Zwei Gleichungen, WeakAcid im Abschnitt Labs von
`config/equations.csv`: die Verdünnung C = C0·V1/V2 und die Ladungsbilanz
[H⁺] = [A⁻] + [OH⁻], die mit h = 10^(−pH), Ka = 10^(−pKa) und Kw = 10^(−pKw)
h = C·Ka/(Ka + h) + Kw/h lautet. In pH geschrieben ist das eine Gleichung, die
gelöst werden muss: ROOT erledigt das. Konzentrationen sind in mol/L angegeben, als
einfache Zahlen.

Die Messungen: C0 = 0,1000 mol/L, u = 0,0002; eine Pipette der Klasse A,
10 mL ± 0,02 mL, und ein Messkolben der Klasse A, 100 mL ± 0,08 mL, zwei
Toleranzen, also Grenzen; pKa = 4,756, u = 0,010, und pKw = 14,00, u = 0,01, aus
Tabellen.

Die Taste WeakAcid zeigt, wo die Lehrbuchformel pH ≈ ½(pKa − log C) gilt: Für
C = 10⁻¹ … 10⁻⁸ mol/L liefert sie eine Zeile je Konzentration, mit dem Tag C=1E-k:
{ pH nach ROOT, pH nach der Formel }. Die letzte Zeile, C=1E-8, liegt in der ersten
Ebene.

**1)** Der exakte pH-Wert und die Formel, von 0,1 bis 10⁻⁸ mol/L:

```rpl
ⓁWeakAcid
@ Expecting C=1E-8:{ 6.978 6.378 }
```

**2)** Die Verdünnung im Labor, 0,01 mol/L: der pH-Wert und seine
Standardunsicherheit, mit σROOT.

```rpl
0.1000±σ0.0002 'C0' Sto  10±0.02_mL 'V1' Sto  100±0.08_mL 'V2' Sto
4.756±σ0.010 'pKa' Sto  14±σ0.01 'pKw' Sto
'ROOT(ⒺWeakAcid;[C;pH];[0.01;3])' ⓁσROOT
@ Expecting { C:0.01±σ2.35513 62310 2⁳⁻⁵ pH:3.38709 33091±σ4.92308 91271 9⁳⁻³ }
```

**3)** Dasselbe als Grenzen, mit ΔROOT:

```rpl
0.1000±σ0.0002 'C0' Sto  10±0.02_mL 'V1' Sto  100±0.08_mL 'V2' Sto
4.756±σ0.010 'pKa' Sto  14±σ0.01 'pKw' Sto
'ROOT(ⒺWeakAcid;[C;pH];[0.01;3])' ⓁΔROOT
@ Expecting { C:9.93747 82832 5⁳⁻³…0.01006 27605 07 pH:3.37722 86399 3…3.39696 39512 8 }
```

**4)** Eine sehr verdünnte Lösung, 10⁻⁶ mol/L: Der pH-Wert beträgt 6,018, wo die
Formel ½(4,756 + 6) = 5,378 liefert.

```rpl
0.0001 'C0' Sto  1_mL 'V1' Sto  100_mL 'V2' Sto  4.756 'pKa' Sto  14 'pKw' Sto
'ROOT(ⒺWeakAcid;[C;pH];[0.000001;6])' Eval
@ Expecting [ C=0.00000 1 pH=6.01835 89947 9 ]
```

**5)** Die Rechnung durch eine Messung geprüft: Ein pH-Meter zeigt 3,40 an, laut
Handbuch auf ±0,02 genau, eine Grenze. ΔConcord vergleicht diese Ablesung mit dem
von ΔROOT gefundenen Bereich des pH-Werts, 3,377…3,397, und zeichnet beide: Sie
überlappen sich, und ihre Schnittmenge deckt 86 % des berechneten Bereichs ab. Die
Messung bestätigt die Rechnung.

```rpl
0.1000±σ0.0002 'C0' Sto  10±0.02_mL 'V1' Sto  100±0.08_mL 'V2' Sto
4.756±σ0.010 'pKa' Sto  14±σ0.01 'pKw' Sto
'ROOT(ⒺWeakAcid;[C;pH];[0.01;3])' ⓁΔROOT 2 Get DeleteTag
3.40±0.02 ⓁΔConcord
```

**6)** Hätte das Messgerät 3,45 ± 0,02 angezeigt, würden sich die beiden Bereiche
nicht berühren: "X before Y". Entweder beträgt der pKa bei der Temperatur der
Lösung nicht 4,756, oder die Lösung wurde nicht wie vorgesehen hergestellt; die
Rechnung allein kann nicht sagen, was zutrifft.

```rpl
0.1000±σ0.0002 'C0' Sto  10±0.02_mL 'V1' Sto  100±0.08_mL 'V2' Sto
4.756±σ0.010 'pKa' Sto  14±σ0.01 'pKw' Sto
'ROOT(ⒺWeakAcid;[C;pH];[0.01;3])' ⓁΔROOT 2 Get DeleteTag
3.45±0.02 ⓁΔConcord
```

Drei Lehren. Das Budget steckt ganz im pKa: Er trägt 0,0049 der 0,0049 des
pH-Werts bei, die Glasgeräte zusammen 0,0005, da der Logarithmus die relativen
Fehler der Volumina abflacht. Um den pH-Wert besser zu kennen, sollte man den pKa
bei der Temperatur der Lösung besser kennen, statt die Volumina feiner zu messen.
Weiter irrt die Lehrbuchformel bis hinunter zu 10⁻³ mol/L um weniger als 0,03,
aber um 0,27 bei 10⁻⁵ und um 0,91 bei 10⁻⁷: Eine verdünnte schwache Säure ist fast
vollständig dissoziiert, und das Wasser liefert dann so viele Ionen wie die Säure.
Der exakte pH-Wert geht nie über 7 hinaus, die Formel schon. Schließlich liefert
eine unabhängige Rechnung in doppelter Genauigkeit denselben pH-Wert und dieselbe
Unsicherheit bis zur letzten angezeigten Stelle.

Die Gleichung dieser Übung in `config/equations.csv`:

```
"WeakAcid",  "{ 'C=C0*(V1_mL)/(V2_mL)' '10^(-pH)=C*10^(-pKa)/(10^(-pKa)+10^(-pH))+10^(-pKw)/10^(-pH)' }"
```

Siehe auch: [Calorimetry](#calorimetry), [σROOT](#σroot), [ΔROOT](#Δroot), [ΔConcord](#Δconcord).


## BeamYoung

Ein Klassiker der Festigkeitslabore: der Elastizitätsmodul E eines Flachstabs aus
seiner Durchbiegung. Der Stab liegt auf zwei Auflagern im Abstand L und trägt eine
Masse m in der Mitte der Spannweite; eine Messuhr liest die Durchbiegung δ in der
Mitte ab. Zwei Gleichungen, BeamYoung im Abschnitt Labs von
`config/equations.csv`: δ = m·g·L³/(48·E·I), mit I = b·h³/12, dem
Flächenträgheitsmoment eines Rechteckquerschnitts der Breite b und der Dicke h.
Die Erdbeschleunigung g stammt aus der Konstantenbibliothek.

Die Messungen an einem Stab aus einem unbekannten Leichtmetall: L = 500 mm mit
einem Maßband, ±0,5 mm, eine Grenze; b = 25,00 mm und h = 3,00 mm mit einem
Messschieber, u = 0,02 mm; m = 0,500 kg, u = 0,001 kg; δ = 3,29 mm mit einer
Messuhr, u = 0,01 mm.

Die Taste BeamYoung führt die ganze Übung aus: Sie speichert die Messungen, findet
E±σ mit σROOT und den Wertebereich von E mit ΔROOT und vergleicht diesen Bereich
mit den üblichen Bereichen aus Handbüchern: Aluminiumlegierungen 68…72 GPa,
Messinge 97…125 GPa, unlegierte Stähle 190…215 GPa. Ein Werkstoff ist vereinbar,
wenn sich die beiden Bereiche berühren. Bei fünf Eingangsgrößen führt ΔROOT ROOT an
den 2⁵ = 32 Ecken des Quaders und in seiner Mitte aus, 33-mal: etwa eine Sekunde
auf dem Simulator, etwa zwanzig Sekunden auf einem Telefon, einige Minuten auf
einem Rechner.

**1)** Die ganze Übung:

```rpl
ⓁBeamYoung
@ Expecting material:"aluminium"
```

**2)** Schritt für Schritt: E und seine Standardunsicherheit, mit σROOT.

```rpl
'500±0.5_mm' →Num 'L' Sto  25±σ0.02_mm 'b' Sto  3±σ0.02_mm 'h' Sto
0.5±σ0.001_kg 'm' Sto  3.29±σ0.01_mm 'δ' Sto
'ROOT(ⒺBeamYoung;[E;I];[50_GPa;50_mm^4])' ⓁσROOT
@ Expecting { E:68.99871 94641±σ1.40878 87031 5 GPa I:56.25±σ1.12589 96419 5 mm↑4 }
```

**3)** Der Wertebereich von E, mit ΔROOT:

```rpl
'500±0.5_mm' →Num 'L' Sto  25±σ0.02_mm 'b' Sto  3±σ0.02_mm 'h' Sto
0.5±σ0.001_kg 'm' Sto  3.29±σ0.01_mm 'δ' Sto
'ROOT(ⒺBeamYoung;[E;I];[50_GPa;50_mm^4])' ⓁΔROOT
@ Expecting { E:65.79463 64935…72.38884 63822 GPa I:54.24858 28957…58.30181 73443 mm↑4 }
```

**4)** Der Wertebereich von E gegen den der Aluminiumlegierungen, mit ΔConcord, das
beide zeichnet: Der Bereich aus dem Handbuch liegt innerhalb des gemessenen.

```rpl
'500±0.5_mm' →Num 'L' Sto  25±σ0.02_mm 'b' Sto  3±σ0.02_mm 'h' Sto
0.5±σ0.001_kg 'm' Sto  3.29±σ0.01_mm 'δ' Sto
'ROOT(ⒺBeamYoung;[E;I];[50_GPa;50_mm^4])' ⓁΔROOT 1 Get DeleteTag
'68…72_GPa' →Num ⓁΔConcord
```

**5)** Die Dicke mit einer Messschraube gemessen, u = 0,002 mm, statt mit einem
Messschieber: Die Unsicherheit von E sinkt von 1,41 GPa auf etwa 0,32 GPa.

```rpl
'500±0.5_mm' →Num 'L' Sto  25±σ0.02_mm 'b' Sto  3±σ0.002_mm 'h' Sto
0.5±σ0.001_kg 'm' Sto  3.29±σ0.01_mm 'δ' Sto
'ROOT(ⒺBeamYoung;[E;I];[50_GPa;50_mm^4])' ⓁσROOT
@ Expecting { E:68.99871 94641±σ0.31527 69128 72 GPa I:56.25±σ0.12116 62081 62 mm↑4 }
```

Drei Lehren. Die Dicke geht in der dritten Potenz ein: Ihre relative Unsicherheit
von 0,7 % wiegt 2,0 % auf E, gegenüber 0,4 % für alle übrigen Eingangsgrößen
zusammen. Sie mit einer Messschraube statt mit einem Messschieber zu messen, teilt
die Unsicherheit von E durch vier; L, m oder δ besser zu messen, würde fast nichts
ändern. Weiter besteht der Stab aus einer Aluminiumlegierung und eindeutig weder
aus Messing noch aus Stahl; aber die Aluminiumlegierungen haben alle nahezu
denselben Modul, und dieses Experiment kann sie nicht unterscheiden. Schließlich
wird E hier aus einer Gleichung gefunden, die sich von Hand lösen ließe,
E = m·g·L³/(4·δ·b·h³): σROOT liefert dasselbe Ergebnis, das diese Formel über
σRFxjxi liefern würde, 69,00 ± 1,41 GPa, eine relative Unsicherheit von 2,04 %.

Die Gleichungen dieser Übung in `config/equations.csv`:

```
"BeamYoung",  "{ '(δ_mm)=(m_kg)*Ⓒg*(L_mm)^3/(48*(E_GPa)*(I_mm^4))' '(I_mm^4)=(b_mm)*(h_mm)^3/12' }"
```

Siehe auch: [Calorimetry](#calorimetry), [WeakAcid](#weakacid), [ΔROOT](#Δroot), [ΔConcord](#Δconcord).
