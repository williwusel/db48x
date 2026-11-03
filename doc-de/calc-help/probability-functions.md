# Wahrscheinlichkeitsfunktionen

Der Bereich Probability der Funktionsbibliothek enthält die dreißig Verteilungen
der Gleichungsbibliothek, ein Untermenü je Verteilung, als gewöhnliche Funktionen,
die aus einem Programm aufgerufen werden können. Jede Verteilung bietet ihre
Dichte, ihre Verteilungsfunktion, den oberen Verteilungsrand, das Quantil, eine
Zufallsziehung, ihre beiden Momente und zwei Einträge, die mit Namen statt mit
bloßen Zahlen antworten.

Es gibt sie, weil ein Gleichungssystem nicht immer das ist, was man will: Einen
innerhalb einer Rechnung benötigten Wert erhält man leichter aus einer Funktion als
durch Lösen, und das Quantil einer diskreten Verteilung lässt sich durch Lösen gar
nicht ermitteln, da eine Treppe keine Steigung hat, der der Löser folgen könnte.

Die Parameter kommen zuerst auf den Stack, in der Reihenfolge, in der die
Gleichungsbibliothek sie aufführt, und das veränderliche Argument zuletzt – X für
die drei direkten Funktionen, eine Wahrscheinlichkeit für das Quantil. Die beiden
Momentfunktionen und die Ziehung nehmen nur die Parameter entgegen, da sie nur von
diesen abhängen.

**Tags und die beiden Einträge, die sie verwenden.** Eine Verteilung mit fünf
Parametern hinterlässt fünf bloße Zahlen auf dem Stack, und nichts sagt, welche
welche ist. `<Law>Args` gibt ihnen ihre Namen zurück: `0 1 -1 2 0.5 ⓁNormTruncArgs`
liefert `x0:0 sc:1 Xmin:-1 Xmax:2 X:0.5`.

Args beschriftet; es ruft nichts ab. Eine Verteilungsfunktion verbraucht ihre
Argumente wie jede andere, daher findet ein unmittelbar danach aufgerufenes Args
nichts mehr zum Beschriften und meldet Too few arguments. Undo bringt die Werte
zurück, und beide gehören zusammen:

    0 ENTER 1 ENTER 1.5 ENTER
    ⓁNormlPDF       liefert 0.12951 75956 66
    Undo            bringt 0, 1 und 1.5 zurück
    ⓁNormlArgs      liefert μ:0 sx:1 X:1.5

Das funktioniert mit selbst eingegebenen Werten, Zeile für Zeile. Es funktioniert
nicht mit einem aus dieser Hilfe übertragenen Beispiel: Der ganze Block gelangt auf
einmal in den Editor und läuft als eine einzige Befehlszeile, und der Stack wird
einmal pro Befehlszeile gesichert, daher gibt es zwischen den Werten und dem
Ergebnis nichts, wohin Undo zurückkehren könnte. Auch kann nichts in RPL eine
Sicherung erzwingen – sie ist eine Geste des Editors, nicht der Sprache.

**Die Argumente selbst abrufen.** `LastArguments` meldet als Liste, was ein Aufruf
verbraucht hat, und funktioniert anders als Undo auch innerhalb einer einzigen
Befehlszeile – einschließlich eines aus dieser Hilfe übertragenen Blocks:

```rpl
0 1 1.5 ⓁNormlPDF LastArguments
@ Expecting { 0 1 1.5 }
```

Die Dichte bleibt darunter auf dem Stack.

**Einzeln oder gebündelt.** Jeder Eintrag akzeptiert seine Argumente auf beide
Arten: fünf bloße Zahlen oder eine Liste von fünf. So lässt sich die Liste
weitergeben und benennen:

```rpl
0 1 1.5 ⓁNormlPDF LastArguments ⓁNormlArgs
@ Expecting X:1.5
```

μ:0 und sx:1 bleiben darunter. Unter einem Namen gespeichert, dient dasselbe Bündel
jedem Eintrag dieser Verteilung – `'P' STO`, dann `P ⓁNormlCDF`, `P ⓁNormlQ`.

Eine Liste wird vor der Verwendung auf ihre Länge geprüft, was bei bloßen Werten
nicht möglich ist. Ein Bündel falscher Größe meldet das und bleibt auf dem Stack,
damit man es anders verwenden kann, statt verbraucht zu werden, um etwas zu
berechnen, wonach niemand gefragt hat.

`<Law>Mu`, `<Law>Sx` und `<Law>Rand` nehmen nur die Parameter entgegen, daher
akzeptieren sie ein Bündel ihrer eigenen Größe oder eines, das ein Element länger
ist, und lassen das abschließende veränderliche Argument fallen. Aus einem mit
`ⓁNormlPDF` berechneten Punkt kann daher gezogen werden, ohne etwas neu einzutippen:

```rpl
0 1 1.5 ⓁNormlPDF LastArguments ⓁNormlArgs 3 →List
@ Expecting { μ:0 sx:1 X:1.5 }
```

Das funktioniert nur, weil die Parameter zuerst und das veränderliche Argument
zuletzt kommen, sodass das überzählige Element immer das zu verwerfende ist. Alles
Kürzere oder um mehr als eins Längere wird unter Nennung des Namens zurückgewiesen.

Deshalb enden die Einträge damit, ihre eigenen Argumente auf den Stack zu legen und
wieder zu verwerfen. Ohne diesen Abschluss meldet `LastArguments` den letzten intern
vom Programm berechneten Wert – einen Ausdruck voller `LocalVariable0` – statt
dessen, was der Aufrufer übergeben hat. Das ist Issue #1738. `PhitMu`, `PhitSx` und
`PhitRand` nehmen keine Argumente entgegen, daher gibt es für sie nichts zu melden.

`<Law>All` geht weiter und beantwortet in einem einzigen Aufruf alles über einen
Punkt, auf dieselbe Weise mit Tags versehen – Verteilungsfunktion, Dichte, oberer
Verteilungsrand, Mittelwert und Standardabweichung.

Werte mit Tag werden überall in diesem Bereich akzeptiert: Jeder Eintrag entfernt
die Tags von seinen Argumenten, bevor er sie verwendet, sodass eine beschriftete
Reihe direkt wieder übergeben werden kann. `50 10 5 1 ⓁHyperArgs ⓁHyperCDF` liefert
0,74189 99792 33, genau wie der Aufruf ohne Beschriftung.

**Die Momente sind der Grund, diese Einträge einer Tabelle vorzuziehen.**
Mittelwert und Standardabweichung werden aus den Parametern berechnet statt
nachgeschlagen, was den Bereich für die Fortpflanzung von Unsicherheiten brauchbar
macht: Mittelwert und Standardabweichung einer gestutzten Normalverteilung sind
nicht die der Normalverteilung, aus der sie geschnitten wurde, und die beiden
Funktionen sagen das. Wo eine Verteilung keine Momente hat, liefert die Funktion
die Konstante für undefiniert statt einer plausiblen Zahl – Cauchy ist der Fall,
auf den es ankommt.

**Wie die Quantile ermittelt werden.** Neun Verteilungen haben eine geschlossene
Umkehrfunktion und verwenden sie: Expon, Weibl, Rayleigh, Logis, Pareto, UnifCont,
GEV, Bernoulli und UnifDis. Diese sind exakt und sofort verfügbar. Sechzehn
verwenden Bisektion über ein Intervall, das den ganzen Träger einschließt, und
dann zwei Newton-Schritte mit der Dichte als Ableitung; sie können nicht scheitern,
da eine monotone Funktion von null bis eins konstruktionsbedingt eingeschlossen
ist. Die übrigen fünf sind diskret und summieren die Wahrscheinlichkeitsfunktion,
bis sie die geforderte Wahrscheinlichkeit erreicht.

Chi2, Gamma und Beta hatten früher keine geschlossene Verteilungsfunktion, wurden
bei jedem Schritt integriert und kosteten Sekunden. Sie rufen jetzt die
Grundfunktionen GammaP und BetaI auf und antworten wie die meisten anderen in etwa
einer Zehntelsekunde. Student und Fisher sind mit rund vier Zehnteln die
langsamsten.

**Aus einer Verteilung ziehen.** `<Law>Rand` nimmt nur die Parameter entgegen und
liefert eine Ziehung. Es arbeitet durch Inversion: Eine gleichverteilte
Zufallszahl wird dem eigenen Quantil der Verteilung übergeben, sodass nichts Neues
über die Verteilung angenommen wird und jede bereits in das Quantil eingebaute
Absicherung weiterhin gilt. Die Kosten sind daher die Kosten dieses Quantils.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen.
Die Beispiele in diesem Bereich verwenden alle den Startwert 42, weshalb sich ihre
Ergebnisse überhaupt prüfen lassen; ohne Startwert liefert jeder Durchlauf etwas
anderes. Um mehrere Ziehungen zu sammeln, den Aufruf in eine Schleife setzen:
`42 rdz 1 5 START 0 1 ⓁNormlRand NEXT 5 →List` liefert fünf
standardnormalverteilte Zufallszahlen.

Bei den sieben diskreten Verteilungen liefert das Quantil die kleinste ganze Zahl
m, für die CDF(m) mindestens die angegebene Wahrscheinlichkeit ist, wie es qbinom in
R tut.

Diese Einträge liegen auf dem Datenträger des Rechners, unter Probability im Menü
LIB: Die Dateien sind library/Probability/*.48s, und config/library.csv deklariert
sie. Sie kosten daher überhaupt keinen Programmspeicher.

## ProbabilityLibrary

Dreißig Verteilungen, je ein Untermenü, mit Dichte, Verteilungsfunktion, oberem
Verteilungsrand, Quantil, einer Zufallsziehung, den beiden Momenten und zwei
Einträgen, die mit Namen statt mit bloßen Zahlen antworten.

Die Parameter kommen zuerst und das veränderliche Argument zuletzt, einzeln oder
in einer Liste der richtigen Länge gebündelt, deren Länge geprüft wird, bevor
irgendetwas berechnet wird.

Ein erstes Untermenü, [LawDemos](#lawdemoslibrary), zeigt die Verteilungen an
Zufallsziehungen in Aktion.

Drei dieser Verteilungen sind nicht nur Modelle, sondern Messinstrumente:
[Student](#studentlibrary) misst Mittelwerte, [Chi2](#chi2library) misst
Häufigkeiten und Varianzen, und [Fisher](#fisherlibrary) vergleicht Varianzen. Die
Tests, die sie verwenden, stehen im Bereich StatTests – siehe
[StatTests](#stattestslibrary).

## LawDemosLibrary

Demonstrationen der Verteilungen an Zufallsziehungen, bei jedem Tastendruck ein
neuer Fall. Mit RDZ den Startwert des Generators setzen, um einen zu wiederholen.

* DemoHisto: eine zufällige oder die angegebene Verteilung, ihr Histogramm und ihre
  Dichte.
* DemoWalk: eine Brownsche Bewegung und ein Lévy-Flug nebeneinander.
* DemoMarkov: eine Markow-Kette, ihr Pfad und ihre stationäre Verteilung.


## DemoHisto

Eine zufällig unter neun gewählte Verteilung – Norml, LgNrm, Expon, Weibl, TriSym,
UShape, Rayleigh, Logis und Chi2 – mit zufälligen Parametern, oder die auf dem
Stack angegebene Verteilung:

* ein Verteilungsname allein, etwa `"UShape"`: diese Verteilung mit zufälligen
  Parametern. `"Gamma"` und `"Beta"` werden ebenfalls akzeptiert, aber nie zufällig
  gewählt: Ihre Ziehungen durch Inversion sind langsam (etwa 20 Sekunden für Gamma
  im Simulator, auf einem Rechner weit länger);
* eine Liste `{ law { parameters } }`, etwa `{ "Expon" { 1.2 } }`: diese Verteilung
  mit diesen Parametern. Jede Verteilung des Menüs Probability mit einem Rand- und
  einem PDF-Eintrag eignet sich.

Dreihundert Werte werden mit dem Rand-Eintrag der Verteilung in ΣData gezogen, ihr
Histogramm wird von HistogramPlot grau gezeichnet, in 25 Klassen unabhängig von der
Einstellung StatsPlotBins, und die Dichte der Verteilung wird von FunctionPlot
schwarz darüber gezeichnet, auf die Häufigkeiten skaliert: die Anzahl der Ziehungen
mal die Breite einer Klasse mal die Dichte. Die Verteilung und ihre Parameter stehen
darüber und werden mit dem Tag `law` auf dem Stack zurückgegeben. Die Ziehungen
bleiben in ΣData, für Average oder StandardDeviation.

Manche Verteilungen ziehen auf einem Rechner langsam: Norml, LgNrm, UShape oder
Chi2 bräuchten auf einem DM32 mehrere Minuten für 300 Ziehungen. Die Ziehungen
enden daher nach etwa 30 Sekunden, mit mindestens 30 davon, und die Klassen richten
sich nach ihrer Anzahl: 25 Klassen für 300 Ziehungen, 8 für 30. Die Anzahl der
Ziehungen steht über dem Diagramm. Um unabhängig von der Zeit die 300 Ziehungen zu
erhalten, eine von 0 verschiedene Zahl in der globalen Variablen ExtendedTrials
speichern, zum Beispiel 1 'ExtendedTrials' Sto; sie löschen, um zur Zeitgrenze
zurückzukehren. Im Simulator oder auf einem Telefon ziehen alle Verteilungen ihre
300 Werte in wenigen Sekunden.

Für eine neue Verteilung erneut drücken: Das mit Tag versehene Ergebnis des vorigen
Durchlaufs wird nicht als Argument genommen. Um dieselbe Verteilung mit neuen
Ziehungen zu wiederholen, zuerst das Tag entfernen.

**1)** Eine zufällige Verteilung, mit dem Startwert reproduzierbar:

```rpl
1 RDZ ⓁDemoHisto
```

**2)** Eine namentlich gewählte Verteilung mit zufälligen Parametern:

```rpl
"UShape" ⓁDemoHisto
```

**3)** Eine Verteilung und ihre Parameter:

```rpl
{ "Expon" { 1.2 } } ⓁDemoHisto
```

**4)** Dieselbe Verteilung zweimal, mit neuen Ziehungen:

```rpl
1 RDZ ⓁDemoHisto DeleteTag ⓁDemoHisto
```

Die Balken schwanken um die Kurve: Bei 300 Ziehungen enthält eine Klasse, die
12 Werte enthalten sollte, etwa 12 ± 3,5, die Quadratwurzel aus 12. Mit den
wenigeren Ziehungen einer langsamen Verteilung auf einem Rechner schwanken die
Balken stärker. Mehr Ziehungen bringen das Histogramm näher an die Dichte, mit
1/√N. Die Arcussinus-Verteilung (UShape) mit ihren zwei Spitzen an den Enden und
die Exponentialverteilung mit ihrem langen Ausläufer sind die eindrucksvollsten.


## DemoWalk

Zwei Irrfahrten in der Ebene, jeweils 200 Schritte, in gleichverteilt zufälligen
Richtungen und mit derselben mittleren Schrittlänge 3. Jede Irrfahrt wird auf ihr
eigenes Feld skaliert, und ihr Start ist durch ein kleines Quadrat markiert.

* Links werden die Schritte aus Expon mit der Rate 1/3 gezogen: eine Brownsche
  Bewegung, die Irrfahrt des Betrunkenen aus den Lehrbüchern. Karl Pearson stellte
  das Problem 1905 in *Nature*, und Lord Rayleigh beantwortete es in der folgenden
  Woche.
* Rechts werden die Schritte aus Pareto mit dem Exponenten `α = 1.2` und dem
  Minimum `xm = 3(α-1)/α = 0.5` gezogen. Für α < 2 ist die Varianz der Schritte
  unendlich: Das ist ein Lévy-Flug. Häufungen kurzer Schritte werden durch seltene
  lange Sprünge verbunden, und der längste Schritt allein kann einen großen Teil
  des Wegs ausmachen.

Unter jedem Feld steht der Anteil des ganzen Wegs, den der längste Schritt
ausmacht; beide Anteile werden mit Tag zurückgegeben. Ein anderer Exponent kann auf
dem Stack angegeben werden, mit `1 < α ≤ 3`; jedes andere Objekt bleibt unberührt.
Mit wachsendem α nähert sich der Lévy-Flug der Brownschen Bewegung an.

Lévy-Flüge wurden in der Ökologie berühmt, als Viswanathan und Mitautoren
(*Nature*, 1996) sie in den Flügen umherstreifender Albatrosse fanden und
argumentierten, sie seien die beste Suchstrategie nach spärlicher Beute. Edwards
und Mitautoren (*Nature*, 2007) zeigten, dass die langen Flüge vor allem von der Art
herrührten, wie die auf dem Wasser verbrachte Zeit gezählt worden war. Die Hypothese
ist weiterhin umstritten: Humphries und Mitautoren (*Nature*, 2010) fanden
Lévy-Muster bei Haien und Thunfischen, wo Beute spärlich ist, und Brownsche, wo sie
reichlich vorhanden ist.

**1)** Eine Irrfahrt und ein Flug:

```rpl
1 RDZ ⓁDemoWalk
```

**2)** Derselbe Startwert, ein leichterer Verteilungsrand:

```rpl
1 RDZ 1.9 ⓁDemoWalk
```

**3)** Mit `α = 3` ist die Varianz endlich, und der Flug ist eine Irrfahrt:

```rpl
1 RDZ 3 ⓁDemoWalk
```


## DemoMarkov

Eine Markow-Kette: Der nächste Zustand hängt nur vom gegenwärtigen ab, über eine
Matrix von Übergangswahrscheinlichkeiten `P`, wobei `P(i,j)` die Wahrscheinlichkeit
ist, von Zustand `i` in Zustand `j` überzugehen, und jede Zeile die Summe 1 hat.

Standardmäßig eine Volkswirtschaft mit drei Zuständen, Wachstum (G), Stagnation (S)
und Rezession (R), von Quartal zu Quartal:

| Von → nach | G    | S    | R    |
|-----------|------|------|------|
| G         | 0.85 | 0.10 | 0.05 |
| S         | 0.30 | 0.55 | 0.15 |
| R         | 0.20 | 0.30 | 0.50 |

Diese Wahrscheinlichkeiten dienen nur der Veranschaulichung und sind nicht aus Daten
geschätzt. Hamilton (*Econometrica*, 1989) machte solche Regimewechselmodelle zu
einem klassischen Werkzeug der Konjunkturforschung.

Zweihundert Quartale werden ab Zustand 1 simuliert und als Stufen gezeichnet.
Darunter wird der Anteil der in jedem Zustand verbrachten Zeit (graue Balken) mit
der stationären Verteilung π (schwarze Linien) verglichen, der Lösung von `π·P = π`
mit `Σπ = 1`, hier durch Lösen eines linearen Gleichungssystems gefunden. Über einen
langen Zeitraum streben die Anteile gegen π, unabhängig vom Anfangszustand: Das ist
der Ergodensatz für Markow-Ketten. Beide werden mit den Tags `observed` und
`stationary` zurückgegeben.

Eine andere quadratische Übergangsmatrix kann auf dem Stack angegeben werden; ihre
Zustände werden dann durchnummeriert.

**1)** Die Standard-Volkswirtschaft:

```rpl
1 RDZ ⓁDemoMarkov
```

**2)** Zwei Zustände; die stationäre Verteilung ist (5/6, 1/6):

```rpl
1 RDZ [[ 0.9 0.1 ][ 0.5 0.5 ]] ⓁDemoMarkov
```

**3)** Vier Zustände in einer Reihe, jeder geht nur in seine Nachbarn über:

```rpl
1 RDZ
[[ 0.7 0.2 0.1 0 ][ 0.2 0.6 0.2 0 ][ 0 0.2 0.6 0.2 ][ 0 0 0.3 0.7 ]]
ⓁDemoMarkov
```


## NormlLibrary

Die Normalverteilung, die Referenz, an der die anderen gemessen werden: der
Grenzwert, gegen den eine Summe vieler kleiner unabhängiger Ursachen strebt,
unabhängig von deren eigenen Verteilungen. Ihre beiden Parameter sind ihre beiden
Momente, was hier für fast keine andere Verteilung gilt.

Parameter: `μ`, `sx`, dann der Punkt.

Einträge: NormlPDF, NormlCDF, NormlCDFc, NormlQ, NormlRand, NormlArgs, NormlAll.

Sie ist auch die Verteilung hinter den Student-Tests – siehe [StudentTests](#studenttestslibrary).

## LgNrmLibrary

Eine Größe, deren **Logarithmus** normalverteilt ist – das, was man erhält, wenn
Ursachen sich multiplizieren statt sich zu addieren. Partikelgrößen, Einkommen,
Ausfallzeiten. Vorsicht bei den Parametern: μl und σl sind Mittelwert und
Standardabweichung des Logarithmus, nicht der Größe.

Parameter: `μl`, `σl`, dann der Punkt.

Einträge: LgNrmPDF, LgNrmCDF, LgNrmCDFc, LgNrmQ, LgNrmRand, LgNrmMu, LgNrmSx, LgNrmArgs, LgNrmAll.

## ExponLibrary

Wartezeit bei konstanter Ausfallrate: Die Chance auf das Ereignis in der nächsten
Minute hängt nicht davon ab, wie lange man schon gewartet hat. Sie ist die
**einzige** stetige Verteilung mit dieser Eigenschaft, und das macht sie zum
Standardmodell einer Lebensdauer ohne Verschleiß und ohne Frühausfälle.

Parameter: `λ`, dann der Punkt.

Einträge: ExponPDF, ExponCDF, ExponCDFc, ExponQ, ExponRand, ExponMu, ExponSx, ExponArgs, ExponAll.

## WeiblLibrary

Wartezeit bei **nicht** konstanter Ausfallrate – das Arbeitspferd der
Zuverlässigkeitstechnik. Die Form sh gibt den Bereich an: unter 1 fällt die
Ausfallrate (Frühausfälle), bei 1 ist es genau die Exponentialverteilung, über 1
steigt sie (Verschleiß).

Parameter: `sh`, `λ`, dann der Punkt.

Einträge: WeiblPDF, WeiblCDF, WeiblCDFc, WeiblQ, WeiblRand, WeiblMu, WeiblSx, WeiblArgs, WeiblAll.

## RayleighLibrary

Die Länge eines zweidimensionalen Vektors, dessen beide Komponenten unabhängig
normalverteilt mit derselben Standardabweichung sind: Windgeschwindigkeit aus ihren
Komponenten, radialer Fehler eines Schusses, Amplitude eines Signals mit zufälliger
Phase.

Parameter: `s`, dann der Punkt.

Einträge: RayleighPDF, RayleighCDF, RayleighCDFc, RayleighQ, RayleighRand, RayleighMu, RayleighSx, RayleighArgs, RayleighAll.

## LogisLibrary

Geformt wie die Normalverteilung, aber mit schwereren Verteilungsrändern, und
anders als diese mit einer geschlossenen Verteilungsfunktion – weshalb
Wachstumskurven und logistische Regression sie verwenden. Zu beachten: s ist ein
Skalenparameter, nicht die Standardabweichung; diese beträgt sπ/√3.

Parameter: `μ`, `s`, dann der Punkt.

Einträge: LogisPDF, LogisCDF, LogisCDFc, LogisQ, LogisRand, LogisSx, LogisArgs, LogisAll.

## ParetoLibrary

Das Potenzgesetz: wenige sehr große Werte und eine Menge kleiner. Der Exponent ap
entscheidet, was überhaupt existiert – der Mittelwert ist unendlich, wenn ap ≤ 1,
und die Varianz, wenn ap ≤ 2. Diese Ergebnisse sind als Aussage über das Modell zu
lesen, nicht als Mangel der Arithmetik.

Parameter: `xm`, `ap`, dann der Punkt.

Einträge: ParetoPDF, ParetoCDF, ParetoCDFc, ParetoQ, ParetoRand, ParetoMu, ParetoSx, ParetoArgs, ParetoAll.

## CauchLibrary

Das Verhältnis zweier unabhängiger Normalverteilungen. Sie hat **weder Mittelwert
noch Varianz**: Der Durchschnitt von tausend Ziehungen ist nicht besser als eine
einzelne Ziehung, und die üblichen Tests sind auf sie nicht anwendbar. Sie steht
hier ebenso sehr als Warnung wie als Modell.

Parameter: `x0`, `sc`, dann der Punkt.

Einträge: CauchPDF, CauchCDF, CauchCDFc, CauchQ, CauchRand, CauchMu, CauchSx, CauchArgs, CauchAll.

## UnifContLibrary

Gleiche Dichte über ein Intervall – der Rohstoff der Simulation, da eine
gleichverteilte Zufallszahl, durch das Quantil einer beliebigen Verteilung
geschickt, eine Ziehung aus dieser Verteilung liefert. Genau so funktioniert jeder
Rand-Eintrag dieses Bereichs.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: UnifContPDF, UnifContCDF, UnifContCDFc, UnifContQ, UnifContRand, UnifContMu, UnifContSx, UnifContArgs, UnifContAll.

## TriSymLibrary

Die symmetrische Dreieckverteilung, die Summe zweier Gleichverteilungen. Dient als
grober Ersatz für die Normalverteilung, wenn nur ein Minimum, ein Maximum und eine
Mitte bekannt sind.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: TriSymPDF, TriSymCDF, TriSymCDFc, TriSymQ, TriSymRand, TriSymMu, TriSymSx, TriSymArgs, TriSymAll.

## Chi2Library

Die Summe von df quadrierten standardnormalverteilten Größen – und damit die
Verteilung einer geschätzten Varianz. Sie macht aus einer Stichproben-
Standardabweichung eine Aussage über die Grundgesamtheit.

Parameter: `df`, dann der Punkt.

Einträge: Chi2PDF, Chi2CDF, Chi2CDFc, Chi2Q, Chi2Rand, Chi2Mu, Chi2Sx, Chi2Args, Chi2All.

Sie ist auch die Verteilung hinter den Chi-Quadrat-Tests – siehe [Chi2Tests](#chi2testslibrary).

## BetaLibrary

Auf dem Intervall von null bis eins definiert, was sie zur natürlichen Verteilung
eines Anteils macht. Ihre beiden Formparameter a und b biegen sie in fast jede Form:
gleichförmig, glockenförmig, U-förmig oder eine Spitze an einem der beiden Enden.

Parameter: `a`, `b`, dann der Punkt.

Einträge: BetaPDF, BetaCDF, BetaCDFc, BetaQ, BetaRand, BetaMu, BetaSx, BetaArgs, BetaAll.

## PhitLibrary

Die Standardnormalverteilung, μ = 0 und sx = 1 – die tabellierte. Sie nimmt **keinen
Parameter**, nur den Punkt, weshalb ihre Einträge Mu, Sx und Rand überhaupt nichts
entgegennehmen.

Kein Parameter: nur der Punkt.

Einträge: PhitPDF, PhitCDF, PhitCDFc, PhitQ, PhitRand, PhitMu, PhitSx, PhitArgs, PhitAll.

## TriRightLibrary

Eine Dreieckverteilung, deren Modalwert an ihrem Maximum liegt: steigende Dichte,
abruptes Ende. Dreipunktschätzungen in der Projektplanung, bei denen der
optimistische Fall auch der wahrscheinlichste ist.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: TriRightPDF, TriRightCDF, TriRightCDFc, TriRightQ, TriRightRand, TriRightMu, TriRightSx, TriRightArgs, TriRightAll.

## TriLeftLibrary

Eine Dreieckverteilung, deren Modalwert an ihrem Minimum liegt: das Spiegelbild von
TriRight, für den Fall, dass das pessimistische Ende das wahrscheinlichste ist und
ein langer Ausläufer zum optimistischen hin reicht.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: TriLeftPDF, TriLeftCDF, TriLeftCDFc, TriLeftQ, TriLeftRand, TriLeftMu, TriLeftSx, TriLeftArgs, TriLeftAll.

## TriAsymLibrary

Die allgemeine Dreieckverteilung, mit dem Modalwert xp irgendwo zwischen den beiden
Grenzen. Die ehrliche Form einer Dreipunktschätzung – Minimum, Maximum,
wahrscheinlichster Wert –, wenn nichts weiter bekannt ist.

Parameter: `Xmin`, `Xmax`, `xp`, dann der Punkt.

Einträge: TriAsymPDF, TriAsymCDF, TriAsymCDFc, TriAsymQ, TriAsymRand, TriAsymMu, TriAsymSx, TriAsymArgs, TriAsymAll.

## UShapeLibrary

Dichte an **beiden** Rändern am höchsten und in der Mitte am niedrigsten: die
Verteilung einer Größe, die ihre Zeit nahe ihren Extremen verbringt, wie die zu
zufälligen Zeitpunkten erfasste Position eines Pendels.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: UShapePDF, UShapeCDF, UShapeCDFc, UShapeQ, UShapeRand, UShapeMu, UShapeSx, UShapeArgs, UShapeAll.

## GEVLibrary

Die Verteilung von **Maxima**: Unabhängig von der zugrunde liegenden Verteilung
strebt das Größte vieler Ziehungen gegen diese. Der Formparameter xi wählt die
Familie – Gumbel bei null, Fréchet darüber, umgekehrte Weibull darunter. Das
Werkzeug der Hochwasser- und Böenbemessung.

Parameter: `x0`, `sc`, `xi`, dann der Punkt.

Einträge: GEVPDF, GEVCDF, GEVCDFc, GEVQ, GEVRand, GEVMu, GEVSx, GEVArgs, GEVAll.

## BernoulliLibrary

Ein Versuch, ein Erfolg oder ein Misserfolg. Der Baustein, aus dem Binom, Geom und
NegBinom aufgebaut sind.

Parameter: `p`, dann der Punkt.

Einträge: BernoulliPDF, BernoulliCDF, BernoulliCDFc, BernoulliQ, BernoulliRand, BernoulliMu, BernoulliSx, BernoulliArgs, BernoulliAll.

## BinomLibrary

Die Anzahl der Erfolge in nt unabhängigen Versuchen mit der Wahrscheinlichkeit p.
Zu beachten: Ihr Quantil ist eine Treppe, weshalb es durch Summation und nicht mit
einem Löser berechnet wird – eine Stufe hat keine Steigung, der man folgen könnte.

Parameter: `nt`, `p`, dann der Punkt.

Einträge: BinomPDF, BinomCDF, BinomCDFc, BinomQ, BinomRand, BinomMu, BinomSx, BinomArgs, BinomAll.

## PoissLibrary

Seltene Ereignisse in einem festen Zeitfenster, wenn sie unabhängig mit konstanter
Rate eintreffen: Ihr Mittelwert und ihre Varianz sind beide λ, was der schnellste
Test dafür ist, ob reale Zählungen überhaupt Poisson-verteilt sind.

Parameter: `λ`, dann der Punkt.

Einträge: PoissPDF, PoissCDF, PoissCDFc, PoissQ, PoissRand, PoissMu, PoissSx, PoissArgs, PoissAll.

## GeomLibrary

Die Anzahl der Versuche bis zum ersten Erfolg. Die diskrete gedächtnislose
Verteilung – das Gegenstück zur Exponentialverteilung und wie diese gleichgültig
dagegen, wie lange man schon gewartet hat.

Parameter: `p`, dann der Punkt.

Einträge: GeomPDF, GeomCDF, GeomCDFc, GeomQ, GeomRand, GeomMu, GeomSx, GeomArgs, GeomAll.

## HyperLibrary

Ziehen **ohne** Zurücklegen: Ks günstige Elemente unter Np, von denen nd gezogen
werden. Binom gälte, wenn die gezogenen Elemente zurückgelegt würden. Der
Unterschied ist von Bedeutung, wenn die Stichprobe einen merklichen Anteil der
Grundgesamtheit ausmacht.

Parameter: `Np`, `Ks`, `nd`, dann der Punkt.

Einträge: HyperPDF, HyperCDF, HyperCDFc, HyperQ, HyperRand, HyperMu, HyperSx, HyperArgs, HyperAll.

## UnifDisLibrary

Gleich wahrscheinliche ganze Zahlen zwischen zwei Grenzen – der Würfel, die
Lotterie, der zufällige Index.

Parameter: `Xmin`, `Xmax`, dann der Punkt.

Einträge: UnifDisPDF, UnifDisCDF, UnifDisCDFc, UnifDisQ, UnifDisRand, UnifDisMu, UnifDisSx, UnifDisArgs, UnifDisAll.

## GammaLibrary

Die Wartezeit bis zum a-ten Ereignis eines Poisson-Prozesses, also die Summe von a
Exponentialverteilungen. Mit a = 1 ist sie die Exponentialverteilung, und mit einem
halbzahligen Formparameter ist sie die verkleidete Chi-Quadrat-Verteilung.

Parameter: `a`, `sc`, dann der Punkt.

Einträge: GammaPDF, GammaCDF, GammaCDFc, GammaQ, GammaRand, GammaMu, GammaSx, GammaArgs, GammaAll.

## NormTruncLibrary

Eine auf ein Intervall beschränkte und neu normierte Normalverteilung. Das, was man
braucht, wenn eine Größe im Prinzip normalverteilt ist, aber nicht negativ werden
oder eine Toleranz nicht überschreiten kann.

Parameter: `x0`, `sc`, `Xmin`, `Xmax`, dann der Punkt.

Einträge: NormTruncPDF, NormTruncCDF, NormTruncCDFc, NormTruncQ, NormTruncRand, NormTruncMu, NormTruncSx, NormTruncArgs, NormTruncAll.

## NegBinomLibrary

Die Anzahl der Versuche bis zum rs-ten Erfolg. Mit reellem rs auch als
überdispersierte Poisson-Verteilung verwendet – Zählungen, deren Varianz ihren
Mittelwert übersteigt.

Parameter: `rs`, `p`, dann der Punkt.

Einträge: NegBinomPDF, NegBinomCDF, NegBinomCDFc, NegBinomQ, NegBinomRand, NegBinomMu, NegBinomSx, NegBinomArgs, NegBinomAll.

## StudentLibrary

Die Normalverteilung mit **geschätzter** statt bekannter Standardabweichung. Die
zusätzliche Unsicherheit verbreitert die Verteilungsränder, und df bestimmt, wie
stark: Bei df = 30 liegt sie bereits nahe an der Normalverteilung, bei df = 2 hat
sie kaum eine Varianz.

Parameter: `df`, dann der Punkt.

Einträge: StudentPDF, StudentCDF, StudentCDFc, StudentQ, StudentRand, StudentMu, StudentSx, StudentArgs, StudentAll.

Sie ist auch die Verteilung hinter den Student-Tests – siehe [StudentTests](#studenttestslibrary).

## FisherLibrary

Das Verhältnis zweier Chi-Quadrat-Größen, jede durch ihre Freiheitsgrade geteilt –
also die Verteilung eines **Varianzverhältnisses** und die Grundlage der
Varianzanalyse.

Parameter: `dfn`, `dfd`, dann der Punkt.

Einträge: FisherPDF, FisherCDF, FisherCDFc, FisherQ, FisherRand, FisherMu, FisherSx, FisherArgs, FisherAll.

Sie ist auch die Verteilung hinter den darauf aufbauenden Tests – siehe [FisherTests](#fishertestslibrary).

## LevyLibrary

Eine stabile Verteilung mit einem so schweren Verteilungsrand, dass ihr Mittelwert
unendlich ist. Sie ist die Verteilung des Zeitpunkts, zu dem eine Brownsche Bewegung
erstmals ein Niveau erreicht, und sie tritt überall auf, wo sich eine Summe von
Größen mit schweren Verteilungsrändern weigert, normalverteilt zu werden.

Parameter: `x0`, `sc`, dann der Punkt.

Einträge: LevyPDF, LevyCDF, LevyCDFc, LevyQ, LevyRand, LevyMu, LevySx, LevyArgs, LevyAll.


## NormlPDF

Dichte der Verteilung Norml an der Stelle X. Stack: `μ`, `sx`, `X` – oder `{ μ sx X }`.

![Normalverteilung](img/Norml_Distribution.bmp)

```rpl
0 1 1.5 ⓁNormlPDF
@ Expecting 0.12951 75956 66
```

## NormlCDF

Verteilungsfunktion von Norml: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `μ`, `sx`, `X` – oder `{ μ sx X }`.

```rpl
0 1 1.5 ⓁNormlCDF
@ Expecting 0.93319 27987 31
```

## NormlCDFc

Oberer Verteilungsrand von Norml, das Komplement seiner Verteilungsfunktion. Stack: `μ`, `sx`, `X` – oder `{ μ sx X }`.

```rpl
0 1 1.5 ⓁNormlCDFc
@ Expecting 0.06680 72012 69
```

## NormlQ

Quantil von Norml: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `μ`, `sx`, `p` – oder `{ μ sx p }`.

```rpl
0 1 0.933192798731 ⓁNormlQ
@ Expecting 1.5
```

## NormlRand

Zufallsziehung aus der Verteilung Norml. Eine gleichverteilte Zufallszahl wird gezogen und an NormlQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `μ`, `sx` – oder `{ μ sx }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁNormlRand
@ Expecting 0.44143 17567 34
```

## NormlArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Norml. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `μ`, `sx`, `X` – oder `{ μ sx X }`.

```rpl
0 1 1.5 ⓁNormlArgs 3 →List
@ Expecting { μ:0 sx:1 X:1.5 }
```

## NormlAll

Alles, was Norml über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `μ`, `sx`, `X` – oder `{ μ sx X }`.

```rpl
0 1 1.5 ⓁNormlAll 5 →List
@ Expecting { CDF:0.93319 27987 31 PDF:0.12951 75956 66 CDFc:0.06680 72012 69 μ:0 sx:1 }
```

## LgNrmPDF

Dichte der Verteilung LgNrm an der Stelle X. Stack: `μl`, `σl`, `X` – oder `{ μl σl X }`.

![Lognormalverteilung](img/LgNrm_Distribution.bmp)

```rpl
0 1 1.5 ⓁLgNrmPDF
@ Expecting 0.24497 36517 11
```

## LgNrmCDF

Verteilungsfunktion von LgNrm: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `μl`, `σl`, `X` – oder `{ μl σl X }`.

```rpl
0 1 1.5 ⓁLgNrmCDF
@ Expecting 0.65743 21694 85
```

## LgNrmCDFc

Oberer Verteilungsrand von LgNrm, das Komplement seiner Verteilungsfunktion. Stack: `μl`, `σl`, `X` – oder `{ μl σl X }`.

```rpl
0 1 1.5 ⓁLgNrmCDFc
@ Expecting 0.34256 78305 15
```

## LgNrmQ

Quantil von LgNrm: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `μl`, `σl`, `p` – oder `{ μl σl p }`.

```rpl
0 1 0.657432169485 ⓁLgNrmQ
@ Expecting 1.5
```

## LgNrmMu

Mittelwert der Verteilung LgNrm, allein aus ihren Parametern berechnet. Stack: `μl`, `σl` – oder `{ μl σl }`.

```rpl
0 1 ⓁLgNrmMu
@ Expecting 1.64872 12707
```

## LgNrmSx

Standardabweichung der Verteilung LgNrm, allein aus ihren Parametern berechnet. Stack: `μl`, `σl` – oder `{ μl σl }`.

```rpl
0 1 ⓁLgNrmSx
@ Expecting 2.16119 74159
```

## LgNrmRand

Zufallsziehung aus der Verteilung LgNrm. Eine gleichverteilte Zufallszahl wird gezogen und an LgNrmQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `μl`, `σl` – oder `{ μl σl }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁLgNrmRand
@ Expecting 1.55493 19097 6
```

## LgNrmArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von LgNrm. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `μl`, `σl`, `X` – oder `{ μl σl X }`.

```rpl
0 1 1.5 ⓁLgNrmArgs 3 →List
@ Expecting { μl:0 σl:1 X:1.5 }
```

## LgNrmAll

Alles, was LgNrm über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `μl`, `σl`, `X` – oder `{ μl σl X }`.

```rpl
0 1 1.5 ⓁLgNrmAll 5 →List
@ Expecting { CDF:0.65743 21694 85 PDF:0.24497 36517 11 CDFc:0.34256 78305 15 μ:1.64872 12707 sx:2.16119 74159 }
```

## ExponPDF

Dichte der Verteilung Expon an der Stelle X. Stack: `λ`, `X` – oder `{ λ X }`.

![Exponentialverteilung](img/Expon_Distribution.bmp)

```rpl
2 0.5 ⓁExponPDF
@ Expecting 0.73575 88823 43
```

## ExponCDF

Verteilungsfunktion von Expon: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
2 0.5 ⓁExponCDF
@ Expecting 0.63212 05588 29
```

## ExponCDFc

Oberer Verteilungsrand von Expon, das Komplement seiner Verteilungsfunktion. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
2 0.5 ⓁExponCDFc
@ Expecting 0.36787 94411 71
```

## ExponQ

Quantil von Expon: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `λ`, `p` – oder `{ λ p }`.

```rpl
2 0.632120558829 ⓁExponQ
@ Expecting 0.50000 00000 01
```

## ExponMu

Mittelwert der Verteilung Expon, allein aus ihren Parametern berechnet. Stack: `λ` – oder `{ λ }`.

```rpl
2 ⓁExponMu
@ Expecting 0.5
```

## ExponSx

Standardabweichung der Verteilung Expon, allein aus ihren Parametern berechnet. Stack: `λ` – oder `{ λ }`.

```rpl
2 ⓁExponSx
@ Expecting 0.5
```

## ExponRand

Zufallsziehung aus der Verteilung Expon. Eine gleichverteilte Zufallszahl wird gezogen und an ExponQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `λ` – oder `{ λ }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 2 ⓁExponRand
@ Expecting 0.55516 49946 83
```

## ExponArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Expon. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
2 0.5 ⓁExponArgs 2 →List
@ Expecting { λ:2 X:0.5 }
```

## ExponAll

Alles, was Expon über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
2 0.5 ⓁExponAll 5 →List
@ Expecting { CDF:0.63212 05588 29 PDF:0.73575 88823 43 CDFc:0.36787 94411 71 μ:0.5 sx:0.5 }
```

## WeiblPDF

Dichte der Verteilung Weibl an der Stelle X. Stack: `sh`, `λ`, `X` – oder `{ sh λ X }`.

![Weibull-Verteilung](img/Weibl_Distribution.bmp)

```rpl
2 1 1 ⓁWeiblPDF
@ Expecting 0.73575 88823 43
```

## WeiblCDF

Verteilungsfunktion von Weibl: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `sh`, `λ`, `X` – oder `{ sh λ X }`.

```rpl
2 1 1 ⓁWeiblCDF
@ Expecting 0.63212 05588 29
```

## WeiblCDFc

Oberer Verteilungsrand von Weibl, das Komplement seiner Verteilungsfunktion. Stack: `sh`, `λ`, `X` – oder `{ sh λ X }`.

```rpl
2 1 1 ⓁWeiblCDFc
@ Expecting 0.36787 94411 71
```

## WeiblQ

Quantil von Weibl: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `sh`, `λ`, `p` – oder `{ sh λ p }`.

```rpl
2 1 0.632120558829 ⓁWeiblQ
@ Expecting 1.
```

## WeiblMu

Mittelwert der Verteilung Weibl, allein aus ihren Parametern berechnet. Stack: `sh`, `λ` – oder `{ sh λ }`.

```rpl
2 1 ⓁWeiblMu
@ Expecting 0.88622 69254 53
```

## WeiblSx

Standardabweichung der Verteilung Weibl, allein aus ihren Parametern berechnet. Stack: `sh`, `λ` – oder `{ sh λ }`.

```rpl
2 1 ⓁWeiblSx
@ Expecting 0.46325 13751 76
```

## WeiblRand

Zufallsziehung aus der Verteilung Weibl. Eine gleichverteilte Zufallszahl wird gezogen und an WeiblQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `sh`, `λ` – oder `{ sh λ }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 2 1 ⓁWeiblRand
@ Expecting 1.05372 19696 7
```

## WeiblArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Weibl. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `sh`, `λ`, `X` – oder `{ sh λ X }`.

```rpl
2 1 1 ⓁWeiblArgs 3 →List
@ Expecting { sh:2 λ:1 X:1 }
```

## WeiblAll

Alles, was Weibl über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `sh`, `λ`, `X` – oder `{ sh λ X }`.

```rpl
2 1 1 ⓁWeiblAll 5 →List
@ Expecting { CDF:0.63212 05588 29 PDF:0.73575 88823 43 CDFc:0.36787 94411 71 μ:0.88622 69254 53 sx:0.46325 13751 76 }
```

## RayleighPDF

Dichte der Verteilung Rayleigh an der Stelle X. Stack: `s`, `X` – oder `{ s X }`.

![Rayleigh-Verteilung](img/Rayleigh_Distribution.bmp)

```rpl
1 1 ⓁRayleighPDF
@ Expecting 0.60653 06597 13
```

## RayleighCDF

Verteilungsfunktion von Rayleigh: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `s`, `X` – oder `{ s X }`.

```rpl
1 1 ⓁRayleighCDF
@ Expecting 0.39346 93402 87
```

## RayleighCDFc

Oberer Verteilungsrand von Rayleigh, das Komplement seiner Verteilungsfunktion. Stack: `s`, `X` – oder `{ s X }`.

```rpl
1 1 ⓁRayleighCDFc
@ Expecting 0.60653 06597 13
```

## RayleighQ

Quantil von Rayleigh: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `s`, `p` – oder `{ s p }`.

```rpl
1 0.393469340287 ⓁRayleighQ
@ Expecting 0.99999 99999 99
```

## RayleighMu

Mittelwert der Verteilung Rayleigh, allein aus ihren Parametern berechnet. Stack: `s` – oder `{ s }`.

```rpl
1 ⓁRayleighMu
@ Expecting 1.25331 41373 2
```

## RayleighSx

Standardabweichung der Verteilung Rayleigh, allein aus ihren Parametern berechnet. Stack: `s` – oder `{ s }`.

```rpl
1 ⓁRayleighSx
@ Expecting 0.65513 63775 62
```

## RayleighRand

Zufallsziehung aus der Verteilung Rayleigh. Eine gleichverteilte Zufallszahl wird gezogen und an RayleighQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `s` – oder `{ s }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 1 ⓁRayleighRand
@ Expecting 1.49018 79004 8
```

## RayleighArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Rayleigh. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `s`, `X` – oder `{ s X }`.

```rpl
1 1 ⓁRayleighArgs 2 →List
@ Expecting { s:1 X:1 }
```

## RayleighAll

Alles, was Rayleigh über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `s`, `X` – oder `{ s X }`.

```rpl
1 1 ⓁRayleighAll 5 →List
@ Expecting { CDF:0.39346 93402 87 PDF:0.60653 06597 13 CDFc:0.60653 06597 13 μ:1.25331 41373 2 sx:0.65513 63775 62 }
```

## LogisPDF

Dichte der Verteilung Logis an der Stelle X. Stack: `μ`, `s`, `X` – oder `{ μ s X }`.

![Logistische Verteilung](img/Logis_Distribution.bmp)

```rpl
0 1 1 ⓁLogisPDF
@ Expecting 0.19661 19332 41
```

## LogisCDF

Verteilungsfunktion von Logis: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `μ`, `s`, `X` – oder `{ μ s X }`.

```rpl
0 1 1 ⓁLogisCDF
@ Expecting 0.73105 85786 3
```

## LogisCDFc

Oberer Verteilungsrand von Logis, das Komplement seiner Verteilungsfunktion. Stack: `μ`, `s`, `X` – oder `{ μ s X }`.

```rpl
0 1 1 ⓁLogisCDFc
@ Expecting 0.26894 14213 7
```

## LogisQ

Quantil von Logis: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `μ`, `s`, `p` – oder `{ μ s p }`.

```rpl
0 1 0.73105857863 ⓁLogisQ
@ Expecting 1.
```

## LogisSx

Standardabweichung der Verteilung Logis, allein aus ihren Parametern berechnet. Stack: `μ`, `s` – oder `{ μ s }`.

```rpl
0 1 ⓁLogisSx
@ Expecting 1.81379 93642 3
```

## LogisRand

Zufallsziehung aus der Verteilung Logis. Eine gleichverteilte Zufallszahl wird gezogen und an LogisQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `μ`, `s` – oder `{ μ s }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁLogisRand
@ Expecting 0.71067 26414 26
```

## LogisArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Logis. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `μ`, `s`, `X` – oder `{ μ s X }`.

```rpl
0 1 1 ⓁLogisArgs 3 →List
@ Expecting { μ:0 s:1 X:1 }
```

## LogisAll

Alles, was Logis über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `μ`, `s`, `X` – oder `{ μ s X }`.

```rpl
0 1 1 ⓁLogisAll 5 →List
@ Expecting { CDF:0.73105 85786 3 PDF:0.19661 19332 41 CDFc:0.26894 14213 7 μ:0 sx:1.81379 93642 3 }
```

## ParetoPDF

Dichte der Verteilung Pareto an der Stelle X. Stack: `xm`, `ap`, `X` – oder `{ xm ap X }`.

![Pareto-Verteilung](img/Pareto_Distribution.bmp)

```rpl
1 3 2 ⓁParetoPDF
@ Expecting 0.1875
```

## ParetoCDF

Verteilungsfunktion von Pareto: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `xm`, `ap`, `X` – oder `{ xm ap X }`.

```rpl
1 3 2 ⓁParetoCDF
@ Expecting 0.875
```

## ParetoCDFc

Oberer Verteilungsrand von Pareto, das Komplement seiner Verteilungsfunktion. Stack: `xm`, `ap`, `X` – oder `{ xm ap X }`.

```rpl
1 3 2 ⓁParetoCDFc
@ Expecting 0.125
```

## ParetoQ

Quantil von Pareto: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `xm`, `ap`, `p` – oder `{ xm ap p }`.

```rpl
1 3 0.875 ⓁParetoQ
@ Expecting 2.
```

## ParetoMu

Mittelwert der Verteilung Pareto, allein aus ihren Parametern berechnet. Stack: `xm`, `ap` – oder `{ xm ap }`.

Das Potenzgesetz hat einen schweren Verteilungsrand, daher existiert der Mittelwert
nur oberhalb eines bestimmten Exponenten. Für `ap>1` ist er `ap*xm/(ap-1)`; bei
`ap≤1` divergiert das Integral, und der Eintrag antwortet mit der Konstanten für
unendlich statt mit einer bedeutungslosen Zahl.

```rpl
1 3 ⓁParetoMu
@ Expecting 1.5
```

## ParetoSx

Standardabweichung der Verteilung Pareto, allein aus ihren Parametern berechnet. Stack: `xm`, `ap` – oder `{ xm ap }`.

Drei Bereiche, wie im Abschnitt der Gleichungsbibliothek. Für `ap>2` ist die
Standardabweichung der unten stehende Wert. Für `1<ap≤2` ist der Mittelwert
endlich, aber das Varianzintegral divergiert, daher lautet die Antwort die
Konstante für unendlich. Für `ap≤1` ist schon der Mittelwert unendlich, und es gibt
nichts, wovon eine Abweichung gebildet werden könnte: Die Antwort ist die Konstante
für undefiniert, was nicht dasselbe ist wie unendlich.

```rpl
1 3 ⓁParetoSx
@ Expecting 0.86602 54037 84
```

## ParetoRand

Zufallsziehung aus der Verteilung Pareto. Eine gleichverteilte Zufallszahl wird gezogen und an ParetoQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `xm`, `ap` – oder `{ xm ap }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 1 3 ⓁParetoRand
@ Expecting 1.44789 38691
```

## ParetoArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Pareto. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `xm`, `ap`, `X` – oder `{ xm ap X }`.

```rpl
1 3 2 ⓁParetoArgs 3 →List
@ Expecting { xm:1 ap:3 X:2 }
```

## ParetoAll

Alles, was Pareto über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `xm`, `ap`, `X` – oder `{ xm ap X }`.

```rpl
1 3 2 ⓁParetoAll 5 →List
@ Expecting { CDF:0.875 PDF:0.1875 CDFc:0.125 μ:1.5 sx:0.86602 54037 84 }
```

## CauchPDF

Dichte der Verteilung Cauch an der Stelle X. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

![Cauchy-Verteilung](img/Cauch_Distribution.bmp)

```rpl
0 1 1 ⓁCauchPDF
@ Expecting 0.15915 49430 92
```

## CauchCDF

Verteilungsfunktion von Cauch: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁCauchCDF
@ Expecting 0.75
```

## CauchCDFc

Oberer Verteilungsrand von Cauch, das Komplement seiner Verteilungsfunktion. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁCauchCDFc
@ Expecting 0.25
```

## CauchQ

Quantil von Cauch: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `x0`, `sc`, `p` – oder `{ x0 sc p }`.

```rpl
0 1 0.75 ⓁCauchQ
@ Expecting 1.
```

## CauchMu

Mittelwert der Verteilung Cauch, allein aus ihren Parametern berechnet. Stack: `x0`, `sc` – oder `{ x0 sc }`.

```rpl
0 1 ⓁCauchMu
@ Expecting 'Undefined'
```

## CauchSx

Standardabweichung der Verteilung Cauch, allein aus ihren Parametern berechnet. Stack: `x0`, `sc` – oder `{ x0 sc }`.

```rpl
0 1 ⓁCauchSx
@ Expecting 'Undefined'
```

## CauchRand

Zufallsziehung aus der Verteilung Cauch. Eine gleichverteilte Zufallszahl wird gezogen und an CauchQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `x0`, `sc` – oder `{ x0 sc }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁCauchRand
@ Expecting 0.59373 19743 47
```

## CauchArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Cauch. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁCauchArgs 3 →List
@ Expecting { x0:0 sc:1 X:1 }
```

## CauchAll

Alles, was Cauch über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁCauchAll 5 →List
@ Expecting { CDF:0.75 PDF:0.15915 49430 92 CDFc:0.25 μ:'Undefined' sx:'Undefined' }
```

## UnifContPDF

Dichte der Verteilung UnifCont an der Stelle X. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![Stetige Gleichverteilung](img/UnifCont_Distribution.bmp)

```rpl
0 1 0.4 ⓁUnifContPDF
@ Expecting 1
```

## UnifContCDF

Verteilungsfunktion von UnifCont: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.4 ⓁUnifContCDF
@ Expecting 0.4
```

## UnifContCDFc

Oberer Verteilungsrand von UnifCont, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.4 ⓁUnifContCDFc
@ Expecting 0.6
```

## UnifContQ

Quantil von UnifCont: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
0 1 0.4 ⓁUnifContQ
@ Expecting 0.4
```

## UnifContMu

Mittelwert der Verteilung UnifCont, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁUnifContMu
@ Expecting 0.5
```

## UnifContSx

Standardabweichung der Verteilung UnifCont, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁUnifContSx
@ Expecting 0.28867 51345 95
```

## UnifContRand

Zufallsziehung aus der Verteilung UnifCont. Eine gleichverteilte Zufallszahl wird gezogen und an UnifContQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁUnifContRand
@ Expecting 0.67054 97719 36
```

## UnifContArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von UnifCont. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.4 ⓁUnifContArgs 3 →List
@ Expecting { Xmin:0 Xmax:1 X:0.4 }
```

## UnifContAll

Alles, was UnifCont über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.4 ⓁUnifContAll 5 →List
@ Expecting { CDF:0.4 PDF:1 CDFc:0.6 μ:0.5 sx:0.28867 51345 95 }
```

## TriSymPDF

Dichte der Verteilung TriSym an der Stelle X. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![Symmetrische Dreieckverteilung](img/TriSym_Distribution.bmp)

```rpl
0 1 0.3 ⓁTriSymPDF
@ Expecting 1.2
```

## TriSymCDF

Verteilungsfunktion von TriSym: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.3 ⓁTriSymCDF
@ Expecting 0.18
```

## TriSymCDFc

Oberer Verteilungsrand von TriSym, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.3 ⓁTriSymCDFc
@ Expecting 0.82
```

## TriSymQ

Quantil von TriSym: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
0 1 0.18 ⓁTriSymQ
@ Expecting 0.3
```

## TriSymMu

Mittelwert der Verteilung TriSym, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁTriSymMu
@ Expecting 0.5
```

## TriSymSx

Standardabweichung der Verteilung TriSym, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁTriSymSx
@ Expecting 0.20412 41452 32
```

## TriSymRand

Zufallsziehung aus der Verteilung TriSym. Eine gleichverteilte Zufallszahl wird gezogen und an TriSymQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁTriSymRand
@ Expecting 0.59413 65820 48
```

## TriSymArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von TriSym. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.3 ⓁTriSymArgs 3 →List
@ Expecting { Xmin:0 Xmax:1 X:0.3 }
```

## TriSymAll

Alles, was TriSym über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.3 ⓁTriSymAll 5 →List
@ Expecting { CDF:0.18 PDF:1.2 CDFc:0.82 μ:0.5 sx:0.20412 41452 32 }
```

## Chi2PDF

Dichte der Verteilung Chi2 an der Stelle X. Stack: `df`, `X` – oder `{ df X }`.

![Chi-Quadrat-Verteilung](img/Chi2_Distribution.bmp)

```rpl
4 3 ⓁChi2PDF
@ Expecting 0.16734 76201 11
```

## Chi2CDF

Verteilungsfunktion von Chi2: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 3 ⓁChi2CDF
@ Expecting 0.44217 45996 29
```

## Chi2CDFc

Oberer Verteilungsrand von Chi2, das Komplement seiner Verteilungsfunktion. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 3 ⓁChi2CDFc
@ Expecting 0.55782 54003 71
```

## Chi2Q

Quantil von Chi2: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `df`, `p` – oder `{ df p }`.

```rpl
4 0.442174599629 ⓁChi2Q
@ Expecting 3.
```

## Chi2Mu

Mittelwert der Verteilung Chi2, allein aus ihren Parametern berechnet. Stack: `df` – oder `{ df }`.

```rpl
4 ⓁChi2Mu
@ Expecting 4
```

## Chi2Sx

Standardabweichung der Verteilung Chi2, allein aus ihren Parametern berechnet. Stack: `df` – oder `{ df }`.

```rpl
4 ⓁChi2Sx
@ Expecting 2.82842 71247 5
```

## Chi2Rand

Zufallsziehung aus der Verteilung Chi2. Eine gleichverteilte Zufallszahl wird gezogen und an Chi2Q übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `df` – oder `{ df }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 4 ⓁChi2Rand
@ Expecting 4.61219 78103 9
```

## Chi2Args

Beschriftet eine Reihe von Werten mit den Parameternamen von Chi2. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 3 ⓁChi2Args 2 →List
@ Expecting { df:4 X:3 }
```

## Chi2All

Alles, was Chi2 über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 3 ⓁChi2All 5 →List
@ Expecting { CDF:0.44217 45996 29 PDF:0.16734 76201 11 CDFc:0.55782 54003 71 μ:4 sx:2.82842 71247 5 }
```

## BetaPDF

Dichte der Verteilung Beta an der Stelle X. Stack: `a`, `b`, `X` – oder `{ a b X }`.

![Betaverteilung](img/Beta_Distribution.bmp)

```rpl
2 3 0.4 ⓁBetaPDF
@ Expecting 1.728
```

## BetaCDF

Verteilungsfunktion von Beta: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `a`, `b`, `X` – oder `{ a b X }`.

```rpl
2 3 0.4 ⓁBetaCDF
@ Expecting 0.5248
```

## BetaCDFc

Oberer Verteilungsrand von Beta, das Komplement seiner Verteilungsfunktion. Stack: `a`, `b`, `X` – oder `{ a b X }`.

```rpl
2 3 0.4 ⓁBetaCDFc
@ Expecting 0.4752
```

## BetaQ

Quantil von Beta: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `a`, `b`, `p` – oder `{ a b p }`.

```rpl
2 3 0.5248 ⓁBetaQ
@ Expecting 0.4
```

## BetaMu

Mittelwert der Verteilung Beta, allein aus ihren Parametern berechnet. Stack: `a`, `b` – oder `{ a b }`.

```rpl
2 3 ⓁBetaMu
@ Expecting 0.4
```

## BetaSx

Standardabweichung der Verteilung Beta, allein aus ihren Parametern berechnet. Stack: `a`, `b` – oder `{ a b }`.

```rpl
2 3 ⓁBetaSx
@ Expecting 0.2
```

## BetaRand

Zufallsziehung aus der Verteilung Beta. Eine gleichverteilte Zufallszahl wird gezogen und an BetaQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `a`, `b` – oder `{ a b }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 2 3 ⓁBetaRand
@ Expecting 0.48882 28829 11
```

## BetaArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Beta. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `a`, `b`, `X` – oder `{ a b X }`.

```rpl
2 3 0.4 ⓁBetaArgs 3 →List
@ Expecting { a:2 b:3 X:0.4 }
```

## BetaAll

Alles, was Beta über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `a`, `b`, `X` – oder `{ a b X }`.

```rpl
2 3 0.4 ⓁBetaAll 5 →List
@ Expecting { CDF:0.5248 PDF:1.728 CDFc:0.4752 μ:0.4 sx:0.2 }
```

## PhitPDF

Dichte der Verteilung Phit an der Stelle X. Stack: `X` – oder `{ X }`.

![Standardnormalverteilung](img/Phit_Distribution.bmp)

```rpl
1 ⓁPhitPDF
@ Expecting 0.24197 07245 19
```

## PhitCDF

Verteilungsfunktion von Phit: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `X` – oder `{ X }`.

```rpl
1 ⓁPhitCDF
@ Expecting 0.84134 47460 69
```

## PhitCDFc

Oberer Verteilungsrand von Phit, das Komplement seiner Verteilungsfunktion. Stack: `X` – oder `{ X }`.

```rpl
1 ⓁPhitCDFc
@ Expecting 0.15865 52539 31
```

## PhitQ

Quantil von Phit: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `p` – oder `{ p }`.

```rpl
0.841344746069 ⓁPhitQ
@ Expecting 1.
```

## PhitMu

Mittelwert der Verteilung Phit, allein aus ihren Parametern berechnet. Stack: nothing.

```rpl
ⓁPhitMu
@ Expecting 0
```

## PhitSx

Standardabweichung der Verteilung Phit, allein aus ihren Parametern berechnet. Stack: nothing.

```rpl
ⓁPhitSx
@ Expecting 1
```

## PhitRand

Zufallsziehung aus der Verteilung Phit. Eine gleichverteilte Zufallszahl wird gezogen und an PhitQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: nothing.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz ⓁPhitRand
@ Expecting 0.44143 17567 34
```

## PhitArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Phit. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `X` – oder `{ X }`.

```rpl
1 ⓁPhitArgs 1 →List
@ Expecting { X:1 }
```

## PhitAll

Alles, was Phit über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `X` – oder `{ X }`.

```rpl
1 ⓁPhitAll 5 →List
@ Expecting { CDF:0.84134 47460 69 PDF:0.24197 07245 19 CDFc:0.15865 52539 31 μ:0 sx:1 }
```

## TriRightPDF

Dichte der Verteilung TriRight an der Stelle X. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![Rechte Dreieckverteilung](img/TriRight_Distribution.bmp)

```rpl
0 3 2 ⓁTriRightPDF
@ Expecting 0.44444 44444 44
```

## TriRightCDF

Verteilungsfunktion von TriRight: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 2 ⓁTriRightCDF
@ Expecting 0.44444 44444 44
```

## TriRightCDFc

Oberer Verteilungsrand von TriRight, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 2 ⓁTriRightCDFc
@ Expecting 0.55555 55555 56
```

## TriRightQ

Quantil von TriRight: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
0 3 0.444444444444 ⓁTriRightQ
@ Expecting 2.
```

## TriRightMu

Mittelwert der Verteilung TriRight, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 3 ⓁTriRightMu
@ Expecting 2
```

## TriRightSx

Standardabweichung der Verteilung TriRight, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 3 ⓁTriRightSx
@ Expecting 0.70710 67811 87
```

## TriRightRand

Zufallsziehung aus der Verteilung TriRight. Eine gleichverteilte Zufallszahl wird gezogen und an TriRightQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 3 ⓁTriRightRand
@ Expecting 2.45661 31049 5
```

## TriRightArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von TriRight. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 2 ⓁTriRightArgs 3 →List
@ Expecting { Xmin:0 Xmax:3 X:2 }
```

## TriRightAll

Alles, was TriRight über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 2 ⓁTriRightAll 5 →List
@ Expecting { CDF:0.44444 44444 44 PDF:0.44444 44444 44 CDFc:0.55555 55555 56 μ:2 sx:0.70710 67811 87 }
```

## TriLeftPDF

Dichte der Verteilung TriLeft an der Stelle X. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![Linke Dreieckverteilung](img/TriLeft_Distribution.bmp)

```rpl
0 3 1 ⓁTriLeftPDF
@ Expecting 0.44444 44444 44
```

## TriLeftCDF

Verteilungsfunktion von TriLeft: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 1 ⓁTriLeftCDF
@ Expecting 0.55555 55555 56
```

## TriLeftCDFc

Oberer Verteilungsrand von TriLeft, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 1 ⓁTriLeftCDFc
@ Expecting 0.44444 44444 44
```

## TriLeftQ

Quantil von TriLeft: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
0 3 0.555555555556 ⓁTriLeftQ
@ Expecting 1.
```

## TriLeftMu

Mittelwert der Verteilung TriLeft, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 3 ⓁTriLeftMu
@ Expecting 1
```

## TriLeftSx

Standardabweichung der Verteilung TriLeft, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 3 ⓁTriLeftSx
@ Expecting 0.70710 67811 87
```

## TriLeftRand

Zufallsziehung aus der Verteilung TriLeft. Eine gleichverteilte Zufallszahl wird gezogen und an TriLeftQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 3 ⓁTriLeftRand
@ Expecting 1.27806 73495 8
```

## TriLeftArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von TriLeft. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 1 ⓁTriLeftArgs 3 →List
@ Expecting { Xmin:0 Xmax:3 X:1 }
```

## TriLeftAll

Alles, was TriLeft über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 3 1 ⓁTriLeftAll 5 →List
@ Expecting { CDF:0.55555 55555 56 PDF:0.44444 44444 44 CDFc:0.44444 44444 44 μ:1 sx:0.70710 67811 87 }
```

## TriAsymPDF

Dichte der Verteilung TriAsym an der Stelle X. Stack: `Xmin`, `Xmax`, `xp`, `X` – oder `{ Xmin Xmax xp X }`.

![Asymmetrische Dreieckverteilung](img/TriAsym_Distribution.bmp)

```rpl
0 3 1 0.8 ⓁTriAsymPDF
@ Expecting 0.53333 33333 33
```

## TriAsymCDF

Verteilungsfunktion von TriAsym: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `xp`, `X` – oder `{ Xmin Xmax xp X }`.

```rpl
0 3 1 0.8 ⓁTriAsymCDF
@ Expecting 0.21333 33333 33
```

## TriAsymCDFc

Oberer Verteilungsrand von TriAsym, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `xp`, `X` – oder `{ Xmin Xmax xp X }`.

```rpl
0 3 1 0.8 ⓁTriAsymCDFc
@ Expecting 0.78666 66666 67
```

## TriAsymQ

Quantil von TriAsym: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `xp`, `p` – oder `{ Xmin Xmax xp p }`.

```rpl
0 3 1 0.213333333333 ⓁTriAsymQ
@ Expecting 0.79999 99999 99
```

## TriAsymMu

Mittelwert der Verteilung TriAsym, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax`, `xp` – oder `{ Xmin Xmax xp }`.

```rpl
0 3 1 ⓁTriAsymMu
@ Expecting 1.33333 33333 3
```

## TriAsymSx

Standardabweichung der Verteilung TriAsym, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax`, `xp` – oder `{ Xmin Xmax xp }`.

```rpl
0 3 1 ⓁTriAsymSx
@ Expecting 0.62360 95644 62
```

## TriAsymRand

Zufallsziehung aus der Verteilung TriAsym. Eine gleichverteilte Zufallszahl wird gezogen und an TriAsymQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax`, `xp` – oder `{ Xmin Xmax xp }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 3 1 ⓁTriAsymRand
@ Expecting 1.59404 78783 5
```

## TriAsymArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von TriAsym. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `xp`, `X` – oder `{ Xmin Xmax xp X }`.

```rpl
0 3 1 0.8 ⓁTriAsymArgs 4 →List
@ Expecting { Xmin:0 Xmax:3 xp:1 X:0.8 }
```

## TriAsymAll

Alles, was TriAsym über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `xp`, `X` – oder `{ Xmin Xmax xp X }`.

```rpl
0 3 1 0.8 ⓁTriAsymAll 5 →List
@ Expecting { CDF:0.21333 33333 33 PDF:0.53333 33333 33 CDFc:0.78666 66666 67 μ:1.33333 33333 3 sx:0.62360 95644 62 }
```

## UShapePDF

Dichte der Verteilung UShape an der Stelle X. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![U-Verteilung](img/UShape_Distribution.bmp)

```rpl
0 1 0.25 ⓁUShapePDF
@ Expecting 0.73510 51938 96
```

## UShapeCDF

Verteilungsfunktion von UShape: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.25 ⓁUShapeCDF
@ Expecting 0.33333 33333 33
```

## UShapeCDFc

Oberer Verteilungsrand von UShape, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.25 ⓁUShapeCDFc
@ Expecting 0.66666 66666 67
```

## UShapeQ

Quantil von UShape: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
0 1 0.333333333333 ⓁUShapeQ
@ Expecting 0.25
```

## UShapeMu

Mittelwert der Verteilung UShape, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁUShapeMu
@ Expecting 0.5
```

## UShapeSx

Standardabweichung der Verteilung UShape, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
0 1 ⓁUShapeSx
@ Expecting 0.35355 33905 93
```

## UShapeRand

Zufallsziehung aus der Verteilung UShape. Eine gleichverteilte Zufallszahl wird gezogen und an UShapeQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁUShapeRand
@ Expecting 0.75526 36472 52
```

## UShapeArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von UShape. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.25 ⓁUShapeArgs 3 →List
@ Expecting { Xmin:0 Xmax:1 X:0.25 }
```

## UShapeAll

Alles, was UShape über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
0 1 0.25 ⓁUShapeAll 5 →List
@ Expecting { CDF:0.33333 33333 33 PDF:0.73510 51938 96 CDFc:0.66666 66666 67 μ:0.5 sx:0.35355 33905 93 }
```

## GEVPDF

Dichte der Verteilung GEV an der Stelle X. Stack: `x0`, `sc`, `xi`, `X` – oder `{ x0 sc xi X }`.

![Verallgemeinerte Extremwertverteilung](img/GEV_Distribution.bmp)

```rpl
0 1 0.2 1 ⓁGEVPDF
@ Expecting 0.22406 77286 51
```

## GEVCDF

Verteilungsfunktion von GEV: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `x0`, `sc`, `xi`, `X` – oder `{ x0 sc xi X }`.

```rpl
0 1 0.2 1 ⓁGEVCDF
@ Expecting 0.66906 26526 68
```

## GEVCDFc

Oberer Verteilungsrand von GEV, das Komplement seiner Verteilungsfunktion. Stack: `x0`, `sc`, `xi`, `X` – oder `{ x0 sc xi X }`.

```rpl
0 1 0.2 1 ⓁGEVCDFc
@ Expecting 0.33093 73473 32
```

## GEVQ

Quantil von GEV: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `x0`, `sc`, `xi`, `p` – oder `{ x0 sc xi p }`.

```rpl
0 1 0.2 0.669062652668 ⓁGEVQ
@ Expecting 1.
```

## GEVMu

Mittelwert der Verteilung GEV, allein aus ihren Parametern berechnet. Stack: `x0`, `sc`, `xi` – oder `{ x0 sc xi }`.

```rpl
0 1 0.2 ⓁGEVMu
@ Expecting 0.82114 85686 27
```

## GEVSx

Standardabweichung der Verteilung GEV, allein aus ihren Parametern berechnet. Stack: `x0`, `sc`, `xi` – oder `{ x0 sc xi }`.

```rpl
0 1 0.2 ⓁGEVSx
@ Expecting 1.82867 04356 7
```

## GEVRand

Zufallsziehung aus der Verteilung GEV. Eine gleichverteilte Zufallszahl wird gezogen und an GEVQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `x0`, `sc`, `xi` – oder `{ x0 sc xi }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 0.2 ⓁGEVRand
@ Expecting 1.00665 16184 9
```

## GEVArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von GEV. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `xi`, `X` – oder `{ x0 sc xi X }`.

```rpl
0 1 0.2 1 ⓁGEVArgs 4 →List
@ Expecting { x0:0 sc:1 xi:0.2 X:1 }
```

## GEVAll

Alles, was GEV über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `xi`, `X` – oder `{ x0 sc xi X }`.

```rpl
0 1 0.2 1 ⓁGEVAll 5 →List
@ Expecting { CDF:0.66906 26526 68 PDF:0.22406 77286 51 CDFc:0.33093 73473 32 μ:0.82114 85686 27 sx:1.82867 04356 7 }
```

## BernoulliPDF

Wahrscheinlichkeitsfunktion der Verteilung Bernoulli an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `p`, `X` – oder `{ p X }`.

![Bernoulli-Verteilung](img/Bernoulli_Distribution.bmp)

```rpl
0.3 0 ⓁBernoulliPDF
@ Expecting 0.7
```

## BernoulliCDF

Verteilungsfunktion von Bernoulli: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 0 ⓁBernoulliCDF
@ Expecting 0.7
```

## BernoulliCDFc

Oberer Verteilungsrand von Bernoulli, das Komplement seiner Verteilungsfunktion. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 0 ⓁBernoulliCDFc
@ Expecting 0.3
```

## BernoulliQ

Quantil von Bernoulli: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `p`, `prob` – oder `{ p prob }`.

```rpl
0.3 0.7 ⓁBernoulliQ
@ Expecting 0
```

## BernoulliMu

Mittelwert der Verteilung Bernoulli, allein aus ihren Parametern berechnet. Stack: `p` – oder `{ p }`.

```rpl
0.3 ⓁBernoulliMu
@ Expecting 0.3
```

## BernoulliSx

Standardabweichung der Verteilung Bernoulli, allein aus ihren Parametern berechnet. Stack: `p` – oder `{ p }`.

```rpl
0.3 ⓁBernoulliSx
@ Expecting 0.45825 75694 96
```

## BernoulliRand

Zufallsziehung aus der Verteilung Bernoulli. Eine gleichverteilte Zufallszahl wird gezogen und an BernoulliQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `p0` – oder `{ p0 }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0.3 ⓁBernoulliRand
@ Expecting 0
```

## BernoulliArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Bernoulli. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 0 ⓁBernoulliArgs 2 →List
@ Expecting { p:0.3 X:0 }
```

## BernoulliAll

Alles, was Bernoulli über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 0 ⓁBernoulliAll 5 →List
@ Expecting { CDF:0.7 PDF:0.7 CDFc:0.3 μ:0.3 sx:0.45825 75694 96 }
```

## BinomPDF

Wahrscheinlichkeitsfunktion der Verteilung Binom an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `nt`, `p`, `X` – oder `{ nt p X }`.

![Binomialverteilung](img/Binom_Distribution.bmp)

```rpl
20 0.3 8 ⓁBinomPDF
@ Expecting 0.11439 67397 05
```

## BinomCDF

Verteilungsfunktion von Binom: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `nt`, `p`, `X` – oder `{ nt p X }`.

```rpl
20 0.3 8 ⓁBinomCDF
@ Expecting 0.88666 85371 23
```

## BinomCDFc

Oberer Verteilungsrand von Binom, das Komplement seiner Verteilungsfunktion. Stack: `nt`, `p`, `X` – oder `{ nt p X }`.

```rpl
20 0.3 8 ⓁBinomCDFc
@ Expecting 0.11333 14628 77
```

## BinomQ

Quantil von Binom: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `nt`, `p`, `prob` – oder `{ nt p prob }`.

```rpl
20 0.3 0.886668537123 ⓁBinomQ
@ Expecting 8
```

## BinomMu

Mittelwert der Verteilung Binom, allein aus ihren Parametern berechnet. Stack: `nt`, `p` – oder `{ nt p }`.

```rpl
20 0.3 ⓁBinomMu
@ Expecting 6.
```

## BinomSx

Standardabweichung der Verteilung Binom, allein aus ihren Parametern berechnet. Stack: `nt`, `p` – oder `{ nt p }`.

```rpl
20 0.3 ⓁBinomSx
@ Expecting 2.04939 01531 9
```

## BinomRand

Zufallsziehung aus der Verteilung Binom. Eine gleichverteilte Zufallszahl wird gezogen und an BinomQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `nt`, `p0` – oder `{ nt p0 }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 20 0.3 ⓁBinomRand
@ Expecting 7
```

## BinomArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Binom. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `nt`, `p`, `X` – oder `{ nt p X }`.

```rpl
20 0.3 8 ⓁBinomArgs 3 →List
@ Expecting { nt:20 p:0.3 X:8 }
```

## BinomAll

Alles, was Binom über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `nt`, `p`, `X` – oder `{ nt p X }`.

```rpl
20 0.3 8 ⓁBinomAll 5 →List
@ Expecting { CDF:0.88666 85371 23 PDF:0.11439 67397 05 CDFc:0.11333 14628 77 μ:6. sx:2.04939 01531 9 }
```

## PoissPDF

Wahrscheinlichkeitsfunktion der Verteilung Poiss an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `λ`, `X` – oder `{ λ X }`.

![Poisson-Verteilung](img/Poiss_Distribution.bmp)

```rpl
10 10 ⓁPoissPDF
@ Expecting 0.12511 00357 21
```

## PoissCDF

Verteilungsfunktion von Poiss: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
10 10 ⓁPoissCDF
@ Expecting 0.58303 97501 93
```

## PoissCDFc

Oberer Verteilungsrand von Poiss, das Komplement seiner Verteilungsfunktion. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
10 10 ⓁPoissCDFc
@ Expecting 0.41696 02498 07
```

## PoissQ

Quantil von Poiss: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `λ`, `p` – oder `{ λ p }`.

```rpl
10 0.583039750193 ⓁPoissQ
@ Expecting 11
```

## PoissMu

Mittelwert der Verteilung Poiss, allein aus ihren Parametern berechnet. Stack: `λ` – oder `{ λ }`.

```rpl
10 ⓁPoissMu
@ Expecting 10
```

## PoissSx

Standardabweichung der Verteilung Poiss, allein aus ihren Parametern berechnet. Stack: `λ` – oder `{ λ }`.

```rpl
10 ⓁPoissSx
@ Expecting 3.16227 76601 7
```

## PoissRand

Zufallsziehung aus der Verteilung Poiss. Eine gleichverteilte Zufallszahl wird gezogen und an PoissQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `lb` – oder `{ lb }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 10 ⓁPoissRand
@ Expecting 11
```

## PoissArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Poiss. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
10 10 ⓁPoissArgs 2 →List
@ Expecting { λ:10 X:10 }
```

## PoissAll

Alles, was Poiss über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `λ`, `X` – oder `{ λ X }`.

```rpl
10 10 ⓁPoissAll 5 →List
@ Expecting { CDF:0.58303 97501 93 PDF:0.12511 00357 21 CDFc:0.41696 02498 07 μ:10 sx:3.16227 76601 7 }
```

## GeomPDF

Wahrscheinlichkeitsfunktion der Verteilung Geom an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `p`, `X` – oder `{ p X }`.

![Geometrische Verteilung](img/Geom_Distribution.bmp)

```rpl
0.3 3 ⓁGeomPDF
@ Expecting 0.147
```

## GeomCDF

Verteilungsfunktion von Geom: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 3 ⓁGeomCDF
@ Expecting 0.657
```

## GeomCDFc

Oberer Verteilungsrand von Geom, das Komplement seiner Verteilungsfunktion. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 3 ⓁGeomCDFc
@ Expecting 0.343
```

## GeomQ

Quantil von Geom: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `p`, `prob` – oder `{ p prob }`.

```rpl
0.3 0.657 ⓁGeomQ
@ Expecting 3
```

## GeomMu

Mittelwert der Verteilung Geom, allein aus ihren Parametern berechnet. Stack: `p` – oder `{ p }`.

```rpl
0.3 ⓁGeomMu
@ Expecting 3.33333 33333 3
```

## GeomSx

Standardabweichung der Verteilung Geom, allein aus ihren Parametern berechnet. Stack: `p` – oder `{ p }`.

```rpl
0.3 ⓁGeomSx
@ Expecting 2.78886 67551 1
```

## GeomRand

Zufallsziehung aus der Verteilung Geom. Eine gleichverteilte Zufallszahl wird gezogen und an GeomQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `p0` – oder `{ p0 }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0.3 ⓁGeomRand
@ Expecting 4
```

## GeomArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Geom. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 3 ⓁGeomArgs 2 →List
@ Expecting { p:0.3 X:3 }
```

## GeomAll

Alles, was Geom über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `p`, `X` – oder `{ p X }`.

```rpl
0.3 3 ⓁGeomAll 5 →List
@ Expecting { CDF:0.657 PDF:0.147 CDFc:0.343 μ:3.33333 33333 3 sx:2.78886 67551 1 }
```

## HyperPDF

Wahrscheinlichkeitsfunktion der Verteilung Hyper an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `Np`, `Ks`, `nd`, `X` – oder `{ Np Ks nd X }`.

![Hypergeometrische Verteilung](img/Hyper_Distribution.bmp)

```rpl
50 10 5 1 ⓁHyperPDF
@ Expecting 0.43133 71972 29
```

## HyperCDF

Verteilungsfunktion von Hyper: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Np`, `Ks`, `nd`, `X` – oder `{ Np Ks nd X }`.

```rpl
50 10 5 1 ⓁHyperCDF
@ Expecting 0.74189 99792 33
```

## HyperCDFc

Oberer Verteilungsrand von Hyper, das Komplement seiner Verteilungsfunktion. Stack: `Np`, `Ks`, `nd`, `X` – oder `{ Np Ks nd X }`.

```rpl
50 10 5 1 ⓁHyperCDFc
@ Expecting 0.25810 00207 67
```

## HyperQ

Quantil von Hyper: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Np`, `Ks`, `nd`, `p` – oder `{ Np Ks nd p }`.

```rpl
50 10 5 0.741899979233 ⓁHyperQ
@ Expecting 1
```

## HyperMu

Mittelwert der Verteilung Hyper, allein aus ihren Parametern berechnet. Stack: `Np`, `Ks`, `nd` – oder `{ Np Ks nd }`.

```rpl
50 10 5 ⓁHyperMu
@ Expecting 1
```

## HyperSx

Standardabweichung der Verteilung Hyper, allein aus ihren Parametern berechnet. Stack: `Np`, `Ks`, `nd` – oder `{ Np Ks nd }`.

```rpl
50 10 5 ⓁHyperSx
@ Expecting 0.85714 28571 43
```

## HyperRand

Zufallsziehung aus der Verteilung Hyper. Eine gleichverteilte Zufallszahl wird gezogen und an HyperQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Np`, `Ks`, `nd` – oder `{ Np Ks nd }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 50 10 5 ⓁHyperRand
@ Expecting 1
```

## HyperArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Hyper. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Np`, `Ks`, `nd`, `X` – oder `{ Np Ks nd X }`.

```rpl
50 10 5 1 ⓁHyperArgs 4 →List
@ Expecting { Np:50 Ks:10 nd:5 X:1 }
```

## HyperAll

Alles, was Hyper über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Np`, `Ks`, `nd`, `X` – oder `{ Np Ks nd X }`.

```rpl
50 10 5 1 ⓁHyperAll 5 →List
@ Expecting { CDF:0.74189 99792 33 PDF:0.43133 71972 29 CDFc:0.25810 00207 67 μ:1 sx:0.85714 28571 43 }
```

## UnifDisPDF

Wahrscheinlichkeitsfunktion der Verteilung UnifDis an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

![Diskrete Gleichverteilung](img/UnifDis_Distribution.bmp)

```rpl
1 6 3 ⓁUnifDisPDF
@ Expecting 0.16666 66666 67
```

## UnifDisCDF

Verteilungsfunktion von UnifDis: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
1 6 3 ⓁUnifDisCDF
@ Expecting 0.5
```

## UnifDisCDFc

Oberer Verteilungsrand von UnifDis, das Komplement seiner Verteilungsfunktion. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
1 6 3 ⓁUnifDisCDFc
@ Expecting 0.5
```

## UnifDisQ

Quantil von UnifDis: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `Xmin`, `Xmax`, `p` – oder `{ Xmin Xmax p }`.

```rpl
1 6 0.5 ⓁUnifDisQ
@ Expecting 3
```

## UnifDisMu

Mittelwert der Verteilung UnifDis, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
1 6 ⓁUnifDisMu
@ Expecting 3.5
```

## UnifDisSx

Standardabweichung der Verteilung UnifDis, allein aus ihren Parametern berechnet. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

```rpl
1 6 ⓁUnifDisSx
@ Expecting 1.70782 51276 6
```

## UnifDisRand

Zufallsziehung aus der Verteilung UnifDis. Eine gleichverteilte Zufallszahl wird gezogen und an UnifDisQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `Xmin`, `Xmax` – oder `{ Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 1 6 ⓁUnifDisRand
@ Expecting 5
```

## UnifDisArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von UnifDis. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
1 6 3 ⓁUnifDisArgs 3 →List
@ Expecting { Xmin:1 Xmax:6 X:3 }
```

## UnifDisAll

Alles, was UnifDis über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `Xmin`, `Xmax`, `X` – oder `{ Xmin Xmax X }`.

```rpl
1 6 3 ⓁUnifDisAll 5 →List
@ Expecting { CDF:0.5 PDF:0.16666 66666 67 CDFc:0.5 μ:3.5 sx:1.70782 51276 6 }
```

## GammaPDF

Dichte der Verteilung Gamma an der Stelle X. Stack: `a`, `sc`, `X` – oder `{ a sc X }`.

![Gammaverteilung](img/Gamma_Distribution.bmp)

```rpl
2 3 3 ⓁGammaPDF
@ Expecting 0.12262 64803 9
```

## GammaCDF

Verteilungsfunktion von Gamma: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `a`, `sc`, `X` – oder `{ a sc X }`.

```rpl
2 3 3 ⓁGammaCDF
@ Expecting 0.26424 11176 57
```

## GammaCDFc

Oberer Verteilungsrand von Gamma, das Komplement seiner Verteilungsfunktion. Stack: `a`, `sc`, `X` – oder `{ a sc X }`.

```rpl
2 3 3 ⓁGammaCDFc
@ Expecting 0.73575 88823 43
```

## GammaQ

Quantil von Gamma: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `a`, `sc`, `p` – oder `{ a sc p }`.

```rpl
2 3 0.264241117657 ⓁGammaQ
@ Expecting 3.
```

## GammaMu

Mittelwert der Verteilung Gamma, allein aus ihren Parametern berechnet. Stack: `a`, `sc` – oder `{ a sc }`.

```rpl
2 3 ⓁGammaMu
@ Expecting 6
```

## GammaSx

Standardabweichung der Verteilung Gamma, allein aus ihren Parametern berechnet. Stack: `a`, `sc` – oder `{ a sc }`.

```rpl
2 3 ⓁGammaSx
@ Expecting 4.24264 06871 2
```

## GammaRand

Zufallsziehung aus der Verteilung Gamma. Eine gleichverteilte Zufallszahl wird gezogen und an GammaQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `a`, `sc` – oder `{ a sc }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 2 3 ⓁGammaRand
@ Expecting 6.91829 67155 8
```

## GammaArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Gamma. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `a`, `sc`, `X` – oder `{ a sc X }`.

```rpl
2 3 3 ⓁGammaArgs 3 →List
@ Expecting { a:2 sc:3 X:3 }
```

## GammaAll

Alles, was Gamma über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `a`, `sc`, `X` – oder `{ a sc X }`.

```rpl
2 3 3 ⓁGammaAll 5 →List
@ Expecting { CDF:0.26424 11176 57 PDF:0.12262 64803 9 CDFc:0.73575 88823 43 μ:6 sx:4.24264 06871 2 }
```

## NormTruncPDF

Dichte der Verteilung NormTrunc an der Stelle X. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `X` – oder `{ x0 sc Xmin Xmax X }`.

![Gestutzte Normalverteilung](img/NormTrunc_Distribution.bmp)

```rpl
0 1 -1 2 0.5 ⓁNormTruncPDF
@ Expecting 0.43008 50759 23
```

## NormTruncCDF

Verteilungsfunktion von NormTrunc: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `X` – oder `{ x0 sc Xmin Xmax X }`.

```rpl
0 1 -1 2 0.5 ⓁNormTruncCDF
@ Expecting 0.65088 04213 37
```

## NormTruncCDFc

Oberer Verteilungsrand von NormTrunc, das Komplement seiner Verteilungsfunktion. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `X` – oder `{ x0 sc Xmin Xmax X }`.

```rpl
0 1 -1 2 0.5 ⓁNormTruncCDFc
@ Expecting 0.34911 95786 63
```

## NormTruncQ

Quantil von NormTrunc: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `p` – oder `{ x0 sc Xmin Xmax p }`.

```rpl
0 1 -1 2 0.650880421337 ⓁNormTruncQ
@ Expecting 0.50000 00000 01
```

## NormTruncMu

Mittelwert der Verteilung NormTrunc, allein aus ihren Parametern berechnet. Stack: `x0`, `sc`, `Xmin`, `Xmax` – oder `{ x0 sc Xmin Xmax }`.

```rpl
0 1 -1 2 ⓁNormTruncMu
@ Expecting 0.22963 71790 91
```

## NormTruncSx

Standardabweichung der Verteilung NormTrunc, allein aus ihren Parametern berechnet. Stack: `x0`, `sc`, `Xmin`, `Xmax` – oder `{ x0 sc Xmin Xmax }`.

```rpl
0 1 -1 2 ⓁNormTruncSx
@ Expecting 0.72094 55868 59
```

## NormTruncRand

Zufallsziehung aus der Verteilung NormTrunc. Eine gleichverteilte Zufallszahl wird gezogen und an NormTruncQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `x0`, `sc`, `Xmin`, `Xmax` – oder `{ x0 sc Xmin Xmax }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 -1 2 ⓁNormTruncRand
@ Expecting 0.54628 12417 04
```

## NormTruncArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von NormTrunc. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `X` – oder `{ x0 sc Xmin Xmax X }`.

```rpl
0 1 -1 2 0.5 ⓁNormTruncArgs 5 →List
@ Expecting { x0:0 sc:1 Xmin:-1 Xmax:2 X:0.5 }
```

## NormTruncAll

Alles, was NormTrunc über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `Xmin`, `Xmax`, `X` – oder `{ x0 sc Xmin Xmax X }`.

```rpl
0 1 -1 2 0.5 ⓁNormTruncAll 5 →List
@ Expecting { CDF:0.65088 04213 37 PDF:0.43008 50759 23 CDFc:0.34911 95786 63 μ:0.22963 71790 91 sx:0.72094 55868 59 }
```

## NegBinomPDF

Wahrscheinlichkeitsfunktion der Verteilung NegBinom an der Stelle X: die Wahrscheinlichkeit genau dieses Werts. Stack: `rs`, `p`, `X` – oder `{ rs p X }`.

![Negative Binomialverteilung](img/NegBinom_Distribution.bmp)

```rpl
3 0.5 2 ⓁNegBinomPDF
@ Expecting 0.1875
```

## NegBinomCDF

Verteilungsfunktion von NegBinom: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `rs`, `p`, `X` – oder `{ rs p X }`.

```rpl
3 0.5 2 ⓁNegBinomCDF
@ Expecting 0.5
```

## NegBinomCDFc

Oberer Verteilungsrand von NegBinom, das Komplement seiner Verteilungsfunktion. Stack: `rs`, `p`, `X` – oder `{ rs p X }`.

```rpl
3 0.5 2 ⓁNegBinomCDFc
@ Expecting 0.5
```

## NegBinomQ

Quantil von NegBinom: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `rs`, `p`, `prob` – oder `{ rs p prob }`.

```rpl
3 0.5 0.5 ⓁNegBinomQ
@ Expecting 2
```

## NegBinomMu

Mittelwert der Verteilung NegBinom, allein aus ihren Parametern berechnet. Stack: `rs`, `p` – oder `{ rs p }`.

```rpl
3 0.5 ⓁNegBinomMu
@ Expecting 3.
```

## NegBinomSx

Standardabweichung der Verteilung NegBinom, allein aus ihren Parametern berechnet. Stack: `rs`, `p` – oder `{ rs p }`.

```rpl
3 0.5 ⓁNegBinomSx
@ Expecting 2.44948 97427 8
```

## NegBinomRand

Zufallsziehung aus der Verteilung NegBinom. Eine gleichverteilte Zufallszahl wird gezogen und an NegBinomQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `rs`, `p0` – oder `{ rs p0 }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 3 0.5 ⓁNegBinomRand
@ Expecting 4
```

## NegBinomArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von NegBinom. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `rs`, `p`, `X` – oder `{ rs p X }`.

```rpl
3 0.5 2 ⓁNegBinomArgs 3 →List
@ Expecting { rs:3 p:0.5 X:2 }
```

## NegBinomAll

Alles, was NegBinom über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `rs`, `p`, `X` – oder `{ rs p X }`.

```rpl
3 0.5 2 ⓁNegBinomAll 5 →List
@ Expecting { CDF:0.5 PDF:0.1875 CDFc:0.5 μ:3. sx:2.44948 97427 8 }
```

## StudentPDF

Dichte der Verteilung Student an der Stelle X. Stack: `df`, `X` – oder `{ df X }`.

![Student-t-Verteilung](img/Student_Distribution.bmp)

```rpl
4 1 ⓁStudentPDF
@ Expecting 0.21466 25258 4
```

## StudentCDF

Verteilungsfunktion von Student: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 1 ⓁStudentCDF
@ Expecting 0.81304 95168 5
```

## StudentCDFc

Oberer Verteilungsrand von Student, das Komplement seiner Verteilungsfunktion. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 1 ⓁStudentCDFc
@ Expecting 0.18695 04831 5
```

## StudentQ

Quantil von Student: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `df`, `p` – oder `{ df p }`.

```rpl
4 0.81304951685 ⓁStudentQ
@ Expecting 1.
```

## StudentMu

Mittelwert der Verteilung Student, allein aus ihren Parametern berechnet. Stack: `df` – oder `{ df }`.

```rpl
4 ⓁStudentMu
@ Expecting 0
```

## StudentSx

Standardabweichung der Verteilung Student, allein aus ihren Parametern berechnet. Stack: `df` – oder `{ df }`.

```rpl
4 ⓁStudentSx
@ Expecting 1.41421 35623 7
```

## StudentRand

Zufallsziehung aus der Verteilung Student mit der Polarmethode nach Bailey: Zwei gleichverteilte Zufallszahlen U und V in (−1, 1) mit W = U² + V² < 1 ergeben die exakte Ziehung U·√(df·(W^(−2/df) − 1)/W). Das ist viel schneller als die Inversion über StudentQ, was für die Monte-Carlo-Methode (MCPropagate) wichtig ist. Stack: `df` – oder `{ df }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 4 ⓁStudentRand
@ Expecting 1.21429 99670 5
```

## StudentArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Student. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 1 ⓁStudentArgs 2 →List
@ Expecting { df:4 X:1 }
```

## StudentAll

Alles, was Student über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `df`, `X` – oder `{ df X }`.

```rpl
4 1 ⓁStudentAll 5 →List
@ Expecting { CDF:0.81304 95168 5 PDF:0.21466 25258 4 CDFc:0.18695 04831 5 μ:0 sx:1.41421 35623 7 }
```

## FisherPDF

Dichte der Verteilung Fisher an der Stelle X. Stack: `dfn`, `dfd`, `X` – oder `{ dfn dfd X }`.

![Fisher-F-Verteilung](img/Fisher_Distribution.bmp)

```rpl
4 6 1 ⓁFisherPDF
@ Expecting 0.41472
```

## FisherCDF

Verteilungsfunktion von Fisher: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `dfn`, `dfd`, `X` – oder `{ dfn dfd X }`.

```rpl
4 6 1 ⓁFisherCDF
@ Expecting 0.5248
```

## FisherCDFc

Oberer Verteilungsrand von Fisher, das Komplement seiner Verteilungsfunktion. Stack: `dfn`, `dfd`, `X` – oder `{ dfn dfd X }`.

```rpl
4 6 1 ⓁFisherCDFc
@ Expecting 0.4752
```

## FisherQ

Quantil von Fisher: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `dfn`, `dfd`, `p` – oder `{ dfn dfd p }`.

```rpl
4 6 0.5248 ⓁFisherQ
@ Expecting 1.
```

## FisherMu

Mittelwert der Verteilung Fisher, allein aus ihren Parametern berechnet. Stack: `dfn`, `dfd` – oder `{ dfn dfd }`.

```rpl
4 6 ⓁFisherMu
@ Expecting 1.5
```

## FisherSx

Standardabweichung der Verteilung Fisher, allein aus ihren Parametern berechnet. Stack: `dfn`, `dfd` – oder `{ dfn dfd }`.

```rpl
4 6 ⓁFisherSx
@ Expecting 2.12132 03435 6
```

## FisherRand

Zufallsziehung aus der Verteilung Fisher. Eine gleichverteilte Zufallszahl wird gezogen und an FisherQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `dfn`, `dfd` – oder `{ dfn dfd }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 4 6 ⓁFisherRand
@ Expecting 1.43440 36535 5
```

## FisherArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Fisher. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `dfn`, `dfd`, `X` – oder `{ dfn dfd X }`.

```rpl
4 6 1 ⓁFisherArgs 3 →List
@ Expecting { dfn:4 dfd:6 X:1 }
```

## FisherAll

Alles, was Fisher über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Das Beispiel sammelt sie in einer Liste, damit sie hier geprüft werden können; über die Tastatur kommen sie einzeln in je eine Stack-Ebene. Stack: `dfn`, `dfd`, `X` – oder `{ dfn dfd X }`.

```rpl
4 6 1 ⓁFisherAll 5 →List
@ Expecting { CDF:0.5248 PDF:0.41472 CDFc:0.4752 μ:1.5 sx:2.12132 03435 6 }
```

## LevyPDF

Dichte der Verteilung Levy an der Stelle X. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

![Lévy-Verteilung](img/Levy_Distribution.bmp)

```rpl
0 1 1 ⓁLevyPDF
@ Expecting 0.24197 07245 19
```

## LevyCDF

Verteilungsfunktion von Levy: die Wahrscheinlichkeit, X nicht zu überschreiten. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁLevyCDF
@ Expecting 0.31731 05078 63
```

## LevyCDFc

Oberer Verteilungsrand von Levy, das Komplement seiner Verteilungsfunktion. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁLevyCDFc
@ Expecting 0.68268 94921 37
```

## LevyQ

Quantil von Levy: der Wert, unterhalb dessen die Wahrscheinlichkeit gleich der angegebenen ist. Stack: `x0`, `sc`, `p` – oder `{ x0 sc p }`.

Der Verteilungsrand ist schwer, daher steigt das Quantil steil an: Der Median liegt bei etwa 2,2, aber neun Zehntel der Masse liegen unter 63.

```rpl
0 1 0.5 ⓁLevyQ
@ Expecting 2.19810 93383 2
```

## LevyMu

Mittelwert der Verteilung Levy. Er ist unendlich: Die Verteilung hat keinen Mittelwert, und der Eintrag sagt das mit der Konstanten für unendlich, statt eine Zahl zu liefern. Stack: `x0`, `sc` – oder `{ x0 sc }`.

```rpl
0 1 ⓁLevyMu
@ Expecting 9.99999⁳⁹⁹⁹⁹⁹⁹
```

## LevySx

Standardabweichung der Verteilung Levy. Aus demselben Grund unendlich wie der Mittelwert. Stack: `x0`, `sc` – oder `{ x0 sc }`.

```rpl
0 1 ⓁLevySx
@ Expecting 9.99999⁳⁹⁹⁹⁹⁹⁹
```

## LevyRand

Zufallsziehung aus der Verteilung Levy. Eine gleichverteilte Zufallszahl wird gezogen und an LevyQ übergeben, sodass die Ziehung durch Inversion der Verteilung folgt. Stack: `x0`, `sc` – oder `{ x0 sc }`.

Mit RDZ den Startwert des Generators setzen, um eine Folge reproduzierbar zu machen; ohne Startwert liefert jeder Durchlauf etwas anderes.

```rpl
42 rdz 0 1 ⓁLevyRand
@ Expecting 5.52609 18603 8
```

## LevyArgs

Beschriftet eine Reihe von Werten mit den Parameternamen von Levy. Nimmt dieselben Argumente entgegen wie die übrigen Einträge und gibt sie sofort mit ihren Namen versehen zurück – von sich aus ruft es nichts ab; um zu sehen, was ein Aufruf verbraucht hat, verwendet man daher `LastArguments` unmittelbar davor – die gemeldete Liste wird hier ebenso akzeptiert wie einzelne Werte – oder zuerst Undo und dann dies. Das Beispiel sammelt das Ergebnis in einer Liste, damit es hier geprüft werden kann; über die Tastatur kommen die Werte einzeln in je eine Stack-Ebene. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁLevyArgs 3 →List
@ Expecting { x0:0 sc:1 X:1 }
```

## LevyAll

Alles, was Levy über einen Punkt zu sagen hat, mit Tag: Verteilungsfunktion, Dichte, oberer Verteilungsrand, Mittelwert und Standardabweichung. Stack: `x0`, `sc`, `X` – oder `{ x0 sc X }`.

```rpl
0 1 1 ⓁLevyAll 5 →List
@ Expecting { CDF:0.31731 05078 63 PDF:0.24197 07245 19 CDFc:0.68268 94921 37 μ:9.99999⁳⁹⁹⁹⁹⁹⁹ sx:9.99999⁳⁹⁹⁹⁹⁹⁹ }
```
