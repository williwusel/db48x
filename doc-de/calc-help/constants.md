mple # Konstantenbibliothek

Der Rechner DB48X verfügt über eine Bibliothek von Konstanten aus Mathematik,
Physik, Chemie, Astronomie, Werkstoffkunde und Informatik. Die eingebauten
Konstanten können mit der Konfigurationsdatei `config/constants.csv` erweitert
werden.

## Konfigurationsdatei

Mit der Datei `config/constants.csv` können Benutzer eigene Konstanten hinzufügen
oder eingebaute Konstanten überschreiben.

Die erste Spalte wird entweder interpretiert als:
* eine Menübeschriftung (wenn es keine zweite Spalte gibt);
* ein Konstantenname.

Die zweite Spalte wird als Wert der Konstanten interpretiert.

Eine Menühierarchie entsteht, indem in der Menübeschriftung ein Schrägstrich als
Trennzeichen zwischen den Ebenen verwendet wird.

```
"Dates"

"Dates/America"
"IndigenousPeoplesDay",		"14921012_date"
```

Nur die tiefste Menüebene darf Konstanten enthalten. Konstanten auf
Zwischenebenen werden ignoriert.


Der Wert einer Konstanten kann ein einzelner Wert sein, wie oben, oder ein Array
mit folgendem Inhalt:
* Wert;
* Standardunsicherheit;
* relative Unsicherheit;
* optional eine Beschriftung (standardmäßig der Wert).

```
"Sample"

"C1",	"[ 3 0.5 0.16667 aLabel ]"
"C2",	"[ '1+2' 0.5 1/6 ]"
"C3",	"[ v sv 'sv / v' ]"
```

Wie im obigen Beispiel gezeigt, können algebraische Ausdrücke verwendet werden,
die sich auf andere Konstanten beziehen dürfen, solange die Definitionen nicht
zirkulär sind. Zwar kann eine Konstantendefinition benutzerdefinierte Variablen
enthalten, das wird jedoch nicht empfohlen, insbesondere weil der Rechner aus
Leistungsgründen den Wert von Konstanten bei der ersten Verwendung zwischenspeichert.


## Mathematics constants

### π constant

Das Verhältnis zwischen Umfang und Durchmesser eines Kreises.

![Definition von π](img/definition_of_pi.bmp)

### e constant

Die Eulersche Zahl ist die Basis des natürlichen Logarithmus.

![Definition von e](img/definition_of_e.bmp)

### ⅈ constant

Die imaginäre Einheit, für die ⅈ²=-1 gilt.

Das Bild unten zeigt die imaginäre Einheit ⅈ in der komplexen Ebene: Reelle Zahlen
werden üblicherweise auf der waagerechten Achse dargestellt, imaginäre Zahlen auf
der senkrechten Achse.

![Imaginäre Einheit](img/imaginary_unit.bmp)

### ⅉ constant

Eine alternative, oft von Physikern bevorzugte Schreibweise für die imaginäre
Einheit ⅈ, für die ⅉ²=-1 gilt.

### ∞ constant

Unendlich ist etwas, das größer ist als jede natürliche Zahl. Sein Zahlenwert ist
eine beliebig große Zahl, die nicht wirklich unendlich ist.

### ? constant

Die Konstante für undefiniert dient zur Darstellung undefinierter Werte, etwa des
Ergebnisses undefinierter Operationen.

### rad constant

Diese Konstante entspricht einem Radiant.

### twoπ constant

Diese Konstante enthält den Wert des Zweifachen von [π](#π-constant).

### τ constant

Die Kreiskonstante Tau, gleich 2π (etwa 6,28318). Als Alias für
[twoπ](#twoπ-constant) steht Tau für das Verhältnis von Kreisumfang zu Radius.
Manche Mathematiker vertreten die Ansicht, τ sei für viele Formeln natürlicher als
π, besonders in der Trigonometrie und der Winkelmathematik.

### angl constant

Diese Konstante enthält eine halbe Umdrehung, in Grad ausgedrückt.

### −∞ constant

Minus unendlich, das negative Gegenstück zu ∞. Sein Zahlenwert ist eine beliebig
große negative Zahl, die nicht wirklich unendlich ist.

### γ constant

Die Euler-Mascheroni-Konstante ist eine mathematische Konstante mit dem Wert von
etwa 0,5772, die in der Analysis und der Zahlentheorie auftritt, insbesondere in
der Laurent-Entwicklung der Riemannschen Zetafunktion und in Integralen mit dem
natürlichen Logarithmus. Ihre genaue Natur (rational oder irrational) ist bis heute
unbekannt.

### ϕ constant

Der Goldene Schnitt, etwa 1,618033988749895. Er ist die positive Lösung der
Gleichung x² = x + 1, die sich auch als (1 + √5)/2 ausdrücken lässt. Der Goldene
Schnitt tritt häufig in Geometrie, Kunst, Architektur und Natur auf. Er ist die
irrationalste aller irrationalen Zahlen in dem Sinne, dass seine
Kettenbruchentwicklung am langsamsten konvergiert.

### Gⓒ constant

Die Catalansche Konstante, etwa 0,9159655941772191. Diese Konstante tritt in der
Kombinatorik auf und ist als alternierende Summe definiert:
G = 1 - 1/9 + 1/25 - 1/49 + ... = Σ((-1)ⁿ/(2n+1)²). Sie erscheint in
verschiedenen mathematischen Zusammenhängen, darunter bei der Auswertung bestimmter
Integrale und Reihen.

### K₀ constant

Die Chintschin-Konstante, etwa 2,6854520010653. Für fast alle reellen Zahlen strebt
das geometrische Mittel der ersten n Glieder der Kettenbruchdarstellung gegen die
Chintschin-Konstante, wenn n gegen unendlich geht. Das ist ein bemerkenswertes
Ergebnis der Zahlentheorie, entdeckt von Alexander Chintschin.

### Fα constant

Die Feigenbaum-Konstante Alpha, etwa 2,5029078750959. Sie ist das Verhältnis
zwischen den Durchmessern aufeinanderfolgender Kreise im Bifurkationsdiagramm der
logistischen Abbildung. Sie ist eine der beiden Feigenbaum-Konstanten der
Chaostheorie.

### Fδ constant

Die Feigenbaum-Konstante Delta, etwa 4,6692016091030. Sie ist das Grenzverhältnis
jedes Bifurkationsintervalls zum nächsten in der Periodenverdopplungskaskade der
logistischen Abbildung. Zusammen mit Fα tritt diese universelle Konstante in vielen
chaotischen Systemen auf, nicht nur in der logistischen Abbildung.

### δₛ constant

Das Silberne Verhältnis, etwa 2,4142135623731, gleich 1 + √2. Wie der Goldene
Schnitt tritt das Silberne Verhältnis in verschiedenen geometrischen und
mathematischen Zusammenhängen auf. Es ist die positive Lösung von x² = 2x + 1 und
stellt das Seitenverhältnis eines silbernen Rechtecks dar.


## Chemistry constants

### NA constant

Die Avogadro-Konstante ist die Anzahl der Teilchen je Mol.

Seit der Neudefinition des Mols im Jahr 2019 ist die Konstante `NA` daher als
exakter Wert festgelegt. [CODATA](#codata)

### k constant

Die Boltzmann-Konstante ist der Proportionalitätsfaktor, der die mittlere relative
thermische Energie der Teilchen eines Gases mit der thermodynamischen Temperatur
des Gases verknüpft.

Seit der Neudefinition der SI-Einheiten im Jahr 2019 ist die Konstante `k` daher
als exakter Wert festgelegt. [CODATA](#codata)

### Vm constant

Molares Volumen eines idealen Gases bei einer Atmosphäre Druck und 0 °C.

Konventionsgemäß wird es als exaktes Ergebnis von `R·StdT/StdP` gewählt.

### R constant

Die universelle Gaskonstante ist das molare Gegenstück zur Boltzmann-Konstante,
ausgedrückt in Energie je Temperaturschritt je Stoffmenge statt in Energie je
Temperaturschritt je Teilchen.

Seit der Neudefinition der SI-Einheiten im Jahr 2019 ist die Konstante `R` daher
als exakte Größe festgelegt.

Seit der Neudefinition der SI-Einheiten im Jahr 2019 ist die Konstante `σ` als
exaktes Ergebnis festgelegt. [CODATA](#codata)

### F constant

Faraday-Konstante. In der physikalischen Chemie ist die Faraday-Konstante eine
physikalische Konstante, definiert als Quotient aus der gesamten elektrischen
Ladung (`qe`) und der Anzahl (`n`) der Elementarladungsträger in einer beliebigen
Stoffprobe. Sie ist eine exakte Konstante. [CODATA](#codata)

### StdT constant

Standardtemperatur nach der Definition der IUPAC von 1982.

Standardtemperatur und -druck (STP) oder Standardbedingungen für Temperatur und
Druck sind verschiedene genormte Bedingungssätze für experimentelle Messungen, die
Vergleiche zwischen verschiedenen Datensätzen ermöglichen sollen. Die
gebräuchlichsten Normen sind die der International Union of Pure and Applied
Chemistry (IUPAC, von DB48X verwendet) und des National Institute of Standards and
Technology (NIST). Andere Organisationen haben eine Vielzahl weiterer Definitionen
festgelegt. Konventionsgemäß wird der exakte Wert `StdT=273.15_K` gewählt.

### StdP constant

Standarddruck nach der Definition der IUPAC von 1982, entsprechend 1 atm.

Standardtemperatur und -druck (STP) oder Standardbedingungen für Temperatur und
Druck sind verschiedene genormte Bedingungssätze für experimentelle Messungen, die
Vergleiche zwischen verschiedenen Datensätzen ermöglichen sollen. Die
gebräuchlichsten Normen sind die der International Union of Pure and Applied
Chemistry (IUPAC, von DB48X verwendet) und des National Institute of Standards and
Technology (NIST). Andere Organisationen haben eine Vielzahl weiterer Definitionen
festgelegt. Konventionsgemäß wird der exakte Wert `StdP=101.325_kPa` gewählt.

### Mu constant

Molare Massenkonstante, definiert als ein Zwölftel der molaren Masse von
Kohlenstoff-12.

Die molare Masse eines Elements oder einer Verbindung ist seine relative Atommasse
(oder sein Atomgewicht, notiert `Ar`) oder relative Molekülmasse multipliziert mit
der molaren Massenkonstante.

Nach der Revision des SI-Systems von 2019 wurde die
[Avogadro-Konstante](#NA-constant) exakt. Infolgedessen ist die molare
Massenkonstante nicht mehr exakt `1_g/mol`. Aus Gründen der inneren Konsistenz
hängt dieser Wert daher von der Masseneinheit `u` [u-constant](#u-constant) ab und
wird mit folgendem Ausdruck berechnet: `NA·u`. [CODATA](#codata)

### MC12 constant

Molare Masse von Kohlenstoff-12. Seit 1960 ist das Mol die Stoffmenge eines
Systems, das so viele Einzelteilchen enthält, wie Atome in 12 Gramm Kohlenstoff-12
enthalten sind. Seit 2019 hat sich die SI-Definition des Mols so geändert, dass die
molare Masse von Kohlenstoff-12 nahezu, aber nicht mehr exakt 12 g/mol beträgt.
Aus Gründen der inneren Konsistenz hängt dieser Wert daher von der Masseneinheit
`u` [u-constant](#u-constant) ab und wird mit folgendem Ausdruck berechnet:
`12·Mu`. [CODATA](#codata)

### Da constant

Die Dalton-Konstante ist die Masseneinheit, definiert als ein Zwölftel der Masse
eines ungebundenen neutralen Kohlenstoff-12-Atoms im Kern- und elektronischen
Grundzustand und in Ruhe. [CODATA](#codata)

### n0 constant

Die Loschmidt-Konstante oder Loschmidt-Zahl ist die Anzahl der Teilchen (Atome oder
Moleküle) eines idealen Gases je Volumen (die Teilchenzahldichte), üblicherweise
bei Standardtemperatur und -druck angegeben. Seit 2019, mit der Neudefinition des
Mols, wird sie exakt berechnet als: `NA·Vm`. [CODATA](#codata)

### SoR constant

Die Sackur-Tetrode-Konstante gibt die absolute Entropie bei einer absoluten
Temperatur von `T=1_K` und Standard-Atmosphärendruck `StdP` für ein Mol eines
idealen einatomigen Gases an, dessen Teilchen eine Masse gleich der atomaren
Massenkonstante haben.

Diese Konstante wird in der Sackur-Tetrode-Gleichung verwendet, die die Entropie
eines einatomigen idealen Gases durch seinen thermodynamischen Zustand ausdrückt.
[CODATA](#codata)

### kq constant

Diese Konstante drückt das Verhältnis der Boltzmann-Konstante [k](#k-constant) zur
Elementarladung [qe](#qe-constant) aus. Sie hat den exakten Wert `kq=k/qe`.


## Physics constants

### ⅉ constant

In der Physik häufig verwendete Schreibweise für die imaginäre Einheit mit
`ⅉ²=-1`.

### c constant

Lichtgeschwindigkeit im Vakuum, eine universelle physikalische Konstante, die
exakt 299 792 458 Meter pro Sekunde beträgt (durch die Definition des Meters).

Nach der [speziellen Relativitätstheorie](http://en.wikipedia.org/wiki/Special_relativity)
ist `c` die Obergrenze der Geschwindigkeit, mit der sich gewöhnliche Materie oder
Energie (und damit jedes Information tragende Signal) durch den Raum bewegen kann.

Die [Theorie der unvollständigen Messungen](http://physics.dinechin.org) stellt Raum
und Zeit als etwas dar, das für sich allein nicht existiert. Wir leiten sie nur aus
*Messungen* von Abstand und Dauer ab, die mit Photonen vorgenommen werden. Aus
dieser Sicht ist `c` die Grenze dessen, was sich mit Photonen messen lässt. Alles,
was sich schneller als das Licht bewegt, ist von Antimaterie nicht zu
unterscheiden. Das veranschaulicht das (mehr oder weniger) bekannte
Gedankenexperiment der *Fledermaus und des Überschalljets*. Diese kleine
Randbemerkung steht hier nur, weil diese Theorie vom Hauptautor von DB48X stammt.

### G constant

Die Gravitationskonstante ist eine empirische physikalische Konstante, die bei der
Berechnung von Gravitationswirkungen in Sir Isaac Newtons Gravitationsgesetz und in
Albert Einsteins allgemeiner Relativitätstheorie auftritt.

Nach Newtons Gravitationsgesetz ist der Betrag der Anziehungskraft `F` zwischen
zwei Körpern mit jeweils kugelsymmetrischer Dichteverteilung direkt proportional
zum Produkt ihrer Massen `m₁` und `m₂` und umgekehrt proportional zum Quadrat des
Abstands `r`, gerichtet entlang der Verbindungslinie ihrer Schwerpunkte
[CODATA](#codata):

![Newtonsche Gravitation](img/NewtonGravitation.bmp)

### g constant

Erdbeschleunigung, gleichbedeutend mit der Fallbeschleunigung. Ihr Wert ist
konventionsgemäß exakt als `g=9.80665_m/s²` festgelegt. Sie dient auch als
Vergleichseinheit für den geläufigen Begriff der g-Kraft.

### σ constant

Stefan-Boltzmann-Konstante, der Proportionalitätsfaktor im Stefan-Boltzmann-Gesetz,
das die Intensität der von Materie ausgesandten Wärmestrahlung in Abhängigkeit von
deren Temperatur beschreibt.

Für einen idealen Absorber/Strahler oder schwarzen Körper besagt das
Stefan-Boltzmann-Gesetz, dass die gesamte je Flächeneinheit und Zeiteinheit
abgestrahlte Energie (auch spezifische Ausstrahlung genannt) direkt proportional
zur vierten Potenz der Temperatur T des schwarzen Körpers ist: `M°=σ·T⁴`.
[CODATA](#codata)

### ε₀ constant

Die elektrische Feldkonstante, üblicherweise ε₀ geschrieben (gesprochen „Epsilon
null“), ist der Wert der absoluten dielektrischen Permittivität des klassischen
Vakuums. Sie wird auch Permittivität des Vakuums, elektrische Konstante oder
verteilte Kapazität des Vakuums genannt. Sie ist eine ideale (Grund-)
physikalische Konstante. Sie ist ein Maß dafür, wie dicht sich ein elektrisches Feld
als Reaktion auf elektrische Ladungen ausbilden „darf“, und verknüpft die Einheiten
der elektrischen Ladung mit mechanischen Größen wie Länge und Kraft. Ihr Wert hängt
von der magnetischen Feldkonstante `μ0` ab. [CODATA](#codata)

### μ₀ constant

Die magnetische Feldkonstante (auch Permeabilität des Vakuums, magnetische
Konstante) ist die magnetische Permeabilität im klassischen Vakuum. Sie ist eine
physikalische Konstante, üblicherweise μ₀ geschrieben (gesprochen „My null“). Sie
gibt die Stärke des von einem elektrischen Strom erzeugten Magnetfelds an. Ihr Wert
hängt vom Messwert der Feinstrukturkonstante `α` ab. [CODATA](#codata)

### ke constant

Coulomb-Konstante, wie sie im Ausdruck der Coulomb-Kraft auftritt:
`Fe=ke·q1·q2/r^2`. Ihr Wert hängt von der elektrischen Feldkonstante `ε0` ab.
[CODATA](#codata)

### Z₀ constant

Wellenwiderstand des Vakuums, auch Feldwellenwiderstand des freien Raums genannt.

Diese Konstante verknüpft die Beträge des elektrischen und des magnetischen Felds
elektromagnetischer Strahlung, die sich im freien Raum ausbreitet: `Zo=|E|/|H|`.
Ihr Wert hängt von der Feldkonstante `μ0` ab. [CODATA](#codata)

### ε₀q constant

Verhältnis der elektrischen Feldkonstante zur Elementarladung: `ε₀q=ε₀/qe`. Ihre
Unsicherheit ist von `ε0` geerbt. [CODATA](#codata)

### qε₀ constant

Produkt der elektrischen Feldkonstante mit der Elementarladung: `qε₀=ε₀·qe`. Ihre
Unsicherheit ist von `ε0` geerbt. [CODATA](#codata)

### I₀ constant

Die Bezugsschallintensität entspricht dem Pegel der Intensität eines Schalls
bezogen auf einen minimalen Bezugswert, meist in Dezibel `dB` ausgedrückt.
`I₀=1E-12 w/m²` entspricht dann `β=0_dB` in der Definition `β=10·LOG10(I/I₀)`.
Konventionsgemäß hat sie einen exakten Wert.


## Mass constants

Dieser Abschnitt dokumentiert die Massen der Elementarteilchen.

### u constant

Atomare Masseneinheit.

Eine Masseneinheit, definiert als ein Zwölftel der Masse eines ungebundenen
neutralen Kohlenstoff-12-Atoms im Kern- und elektronischen Grundzustand und in
Ruhe. Sie ist eine Nicht-SI-Einheit, die zur Verwendung mit dem SI zugelassen ist.
Sie ist identisch mit dem [Dalton](#dalton constant). [CODATA](#codata)

### uc² constant

Energieäquivalent der atomaren Masseneinheit. Dies ist das Energieäquivalent einer
atomaren Masseneinheit (u) gemäß Einsteins Masse-Energie-Äquivalenz E = mc². Der
Wert wird exakt als `u·c²` berechnet, wobei c die Lichtgeschwindigkeit ist. Diese
Konstante ist nützlich, um in der Kern- und Teilchenphysik zwischen Massen- und
Energieeinheiten umzurechnen, mit einem Wert von etwa 1,492×10⁻¹⁰ J oder etwa
931,5 MeV. [CODATA](#codata)

### me constant

Elektronenmasse. In der Teilchenphysik ist die Elektronenmasse die Masse eines
ruhenden Elektrons, auch invariante Masse des Elektrons genannt, und eine der
Fundamentalkonstanten der Physik. Ihr Wert ist über die relative Atommasse des
Elektrons eng mit der Messung der Masseneinheit verknüpft: `me=u·Ar(e)`, wobei
`Ar(e)`, also [Are](#Are-constant), iterativ durch Frequenzmessungen in einer
Penning-Falle bestimmt wird. Ihr Wert lässt sich auch aus der Feinstrukturkonstante
`α` und der Rydberg-Konstante `R∞` berechnen. [CODATA](#codata)

### mn constant

Messwert der Neutronenmasse. Ihr Wert wird experimentell durch
Massenspektrometrie bestimmt. [CODATA](#codata)

### mp constant

Messwert der Protonenmasse, also des Kerns von Wasserstoff H-1. Ihr Wert wird
durch Teilchen-Driftexperimente bestimmt. [CODATA](#codata)

### mH constant

Messwert der Wasserstoffmasse. Das elektrisch neutrale Wasserstoffatom H-1 enthält
ein einzelnes positiv geladenes Proton im Kern und ein einzelnes negativ geladenes
Elektron, das durch die Coulomb-Kraft an den Kern gebunden ist. Ihr Wert wird
spektrometrisch gemessen.

Ihr Wert lässt sich aus der Berechnung der Ruhemasse des Elektrons `me` und der
Messung der relativen Atommasse des Elektrons `Ar(e)`
[Are-constant](#Are-constant) bestimmen (also der Masse des Elektrons geteilt
durch die atomare Massenkonstante). [CODATA](#codata)

### mD constant

Masse des neutralen Deuteriumatoms, eines stabilen Isotops des Wasserstoffs. Das
elektrisch neutrale Deuteriumatom H-2 (auch schwerer Wasserstoff genannt) enthält
ein einzelnes positiv geladenes Proton und ein Neutron im Kern sowie ein einzelnes
negativ geladenes Elektron, das durch die Coulomb-Kraft an den Kern gebunden ist.
Präzise Messungen von Deuterium werden spektrometrisch gewonnen. [CODATA](#codata)

### mT constant

Masse des neutralen Tritiumatoms, eines instabilen Isotops des Wasserstoffs H-3.
Sein Kern enthält ein einzelnes positiv geladenes Proton und zwei Neutronen,
umgeben von einem einzelnen negativ geladenen Elektron, das durch die Coulomb-Kraft
an den Kern gebunden ist. Seine Masse wird spektrometrisch gemessen.
[CODATA](#codata)

### mHe constant

Masse des neutralen Heliumatoms. Das elektrisch neutrale Heliumatom He-4 enthält
zwei positiv geladene Protonen und zwei Neutronen sowie zwei negativ geladene
Elektronen, die durch die Coulomb-Kraft an den Kern gebunden sind. Seine Masse wird
spektrometrisch gemessen. [CODATA](#codata)

### mμ constant

Masse des Myons, eines instabilen Elementarteilchens ähnlich dem Elektron (beide
zählen zu den Leptonen), mit einer elektrischen Ladung von `−qe` und Spin 1/2, aber
mit einer viel größeren Masse. Seine Masse wird aus der Energieerhaltungsbilanz bei
Paarerzeugungsreaktionen ermittelt. [CODATA](#codata)

### mτ constant

Masse des Tauons, eines Elementarteilchens ähnlich dem Elektron (beide zählen zu
den Leptonen), mit einer elektrischen Ladung von `−qe` und Spin 1/2, aber es ist das
schwerste Lepton. Seine Masse wird aus der Energieerhaltungsbilanz bei
Paarerzeugungsreaktionen ermittelt. [CODATA](#codata)

### mpme constant

Dimensionsloses Verhältnis zwischen der Protonenmasse `mp` und der Elektronenmasse
`me`. Die derzeit genauesten Messungen des Ladung-Masse-Verhältnisses eines Protons
verwenden immer noch ein Magnetfeld wie Thomson, stützen sich aber auf die Messung
von (Zyklotron-)Frequenzen statt auf die Ablenkung. [CODATA](#codata)

### mnmp constant

Verhältnis der Neutronen- zur Protonenmasse. Diese dimensionslose Konstante gibt
das Verhältnis der Neutronenmasse `mn` zur Protonenmasse `mp` an, mit einem Wert von
etwa 1,00137841946. Dieses Verhältnis ist etwas größer als 1, was widerspiegelt,
dass das Neutron etwas schwerer ist als das Proton. Dieser Massenunterschied ist in
der Kernphysik entscheidend und erklärt, warum freie Neutronen instabil sind und mit
einer Halbwertszeit von etwa 10 Minuten einem Betazerfall unterliegen, während in
Kernen gebundene Protonen stabil sind. [CODATA](#codata)

### Are constant

Relative Atommasse des Elektrons. Der experimentelle Wert der relativen Atommasse
des Elektrons ist eine wichtige dimensionslose Konstante (meist `Ar(e)` notiert),
die zur Berechnung des Werts der Masseneinheit `u` [u-constant](#u-constant)
benötigt wird. Nach CODATA 2022 ist sie eine Größe, die iterativ durch
Frequenzmessungen in einer Penning-Falle bestimmt wird. [CODATA](#codata)

### mQtop constant

Das Top-Quark ist das schwerste bekannte Elementarteilchen und zerfällt, bevor es
hadronisieren kann. Seine Masse wird an Teilchenbeschleunigern über die
Rekonstruktion der Zerfallsprodukte gemessen.
[Particle Data Group 2024](#particle-data-group-2024)

### mQbot constant

Masse des Bottom-Quarks (auch Beauty-Quark genannt). Es ist ein schweres Quark,
dessen Masse aus der Quarkonium-Spektroskopie und Gitter-QCD-Rechnungen bestimmt
wird. [Particle Data Group 2024](#particle-data-group-2024)

### mQcha constant

Masse des Charm-Quarks. Ein schweres Quark, dessen Masse aus der
Charmonium-Spektroskopie und QCD-Summenregeln bestimmt wird.
[Particle Data Group 2024](#particle-data-group-2024)

### mQstr constant

Masse des Strange-Quarks. Ein leichtes Quark, dessen Masse aus QCD-Summenregeln und
Gitterrechnungen bestimmt wird. Wert in `MeV/c²`.
[Particle Data Group 2024](#particle-data-group-2024)

### mQdwn constant

Masse des Down-Quarks. Eines der beiden leichtesten Quarks, aus denen gewöhnliche
Materie besteht. Seine Masse wird aus Gitter-QCD-Rechnungen bestimmt. Wert in
`MeV/c²`. [Particle Data Group 2024](#particle-data-group-2024)

### mQup constant

Masse des Up-Quarks. Das leichteste Quark und ein Bestandteil von Protonen und
Neutronen. Seine Masse wird aus Gitter-QCD-Rechnungen bestimmt. Wert in `MeV/c²`.
[Particle Data Group 2024](#particle-data-group-2024)

### mνmax constant

Obere Schranke der Neutrinomasse aus dem KATRIN-Experiment (April 2025),
ausgedrückt in `eV/c²`. Die Neutrinomasse ist von null verschieden, aber extrem
klein; derzeit lassen sich nur obere Schranken messen.
[Particle Data Group 2024](#particle-data-group-2024)

### mνmin constant

Untere Schranke der Neutrinomasse, verträglich mit Experimenten zur
Neutrinooszillation, ausgedrückt in `eV/c²`.
[Particle Data Group 2024](#particle-data-group-2024)

### mHig constant

Kombinierte Messung der Masse des Higgs-Bosons aus den Zerfallskanälen `H → γγ` und
`H → ZZ* → 4ℓ` (4 Leptonen) mit dem ATLAS-Detektor anhand von
Proton-Proton-Kollisionsdaten bei 7, 8 und 13 TeV. [Reference 15](#reference-15)

### mW constant

Die neue CMS-Messung von 2026: Die Masse des W-Bosons gilt als die bisher genaueste
Einzelmessung am LHC, bestätigt das Standardmodell deutlich und verringert die
Wahrscheinlichkeit, dass das Ergebnis von CDF II aus dem Jahr 2022 auf neue Physik
hindeutete. [Reference 16](#reference-16)

### mZ° constant

Der Messwert der Masse des Z°-Bosons wird hauptsächlich mit der Scan-Methode an
e+e−-Beschleunigern (LEP) bestimmt, mittels Resonanz-Scan, Abbildung des
Wirkungsquerschnitts und Breit-Wigner-Anpassung. [Reference 17](#reference-17)


## Electromagnetism constants

### qe constant

Die elektrische Elementarladung ist eine fundamentale physikalische Konstante,
definiert als die elektrische Ladung eines einzelnen Protons oder, gleichwertig, der
Betrag der negativen elektrischen Ladung eines einzelnen Elektrons, das die Ladung
`−qe` trägt.

Im SI-Einheitensystem ist der Wert der Elementarladung exakt als
`qe=1.602176634⁳⁻¹⁹` Coulomb festgelegt. Seit der Neudefinition der
SI-Basiseinheiten im Jahr 2019 werden die sieben SI-Basiseinheiten durch sieben
fundamentale physikalische Konstanten definiert, von denen die Elementarladung eine
ist. Als Folge dieser Änderung unterscheidet sich der Wert dieser Konstanten in
DB48X vom Wert im HP50G, der sie q nannte und den Wert `1.60217733⁳⁻¹⁹` Coulomb
hatte. [CODATA](#codata)

### λ₀ constant

Photonenwellenlänge. Die Photonenenergie kann in jeder Energieeinheit ausgedrückt
werden, etwa in Elektronenvolt (eV) oder Joule (J). Bei Quellen kurzer Wellenlänge
geben Forscher Photonenenergien der Bequemlichkeit halber oft in eV (oder keV für
harte Röntgenstrahlung) an. Die SI-Definition von 1 eV leitet sich aus dem
[definierten Wert der Elektronenladung](#me-constant) ab. Die Photonenenergie `E`
in eV lässt sich aus der Wellenlänge `λ` in nm berechnen als: `E=λ0/λ`. Dies ist
eine exakte Konstante.

### f₀ constant

Photonenfrequenz. Dies ist die exakte Frequenz, die der
[Photonenwellenlänge λ0][#λ₀-constant] zugeordnet ist.

### ge constant

g-Faktor des Elektrons. Er ist eine dimensionslose Größe, die das magnetische
Moment und den Drehimpuls eines Elektrons kennzeichnet. Er ist das Verhältnis des
magnetischen Moments (oder gleichwertig des gyromagnetischen Verhältnisses) des
Elektrons zu dem, das man für ein klassisches Teilchen gleicher Ladung und gleichen
Drehimpulses erwarten würde. Der g-Faktor des Elektrons ist einer der am genauesten
gemessenen Werte der Physik. [CODATA](#codata)

### R∞ constant

Rydberg-Konstante. In der Spektroskopie ist die Rydberg-Konstante eine
physikalische Konstante, die sich auf die elektromagnetischen Spektren eines Atoms
bezieht. Die Konstante trat zuerst als empirischer Anpassungsparameter in der
Rydberg-Formel für die Spektralserien des Wasserstoffs auf, doch Niels Bohr zeigte
später, dass ihr Wert nach seinem Atommodell mit grundlegenderen Konstanten
zusammenhängt. Der Wert der Rydberg-Konstante wird aus Messungen atomarer
Übergangsfrequenzen in drei verschiedenen Atomen abgeleitet (Wasserstoff,
Deuterium und antiprotonisches Helium). [CODATA](#codata)

### qme constant

Verhältnis zwischen der Elektronenladung `qe` und seiner Masse `me`. Die
Unsicherheit von `qme` hängt von der von `me` ab. [CODATA](#codata)

### μe constant

Magnetisches Moment des Elektrons. Das magnetische Moment des Elektrons, genauer
das magnetische Dipolmoment des Elektrons, ist das magnetische Moment eines
Elektrons, das sich aus seinen inneren Eigenschaften Spin und elektrische Ladung
ergibt. Sein Drehimpuls stammt aus zwei Arten von Rotation: Spin und
Bahnbewegung. Daher übt ein äußeres Magnetfeld ein Drehmoment auf das magnetische
Moment des Elektrons aus, das dessen Existenz offenbart. Es ist eine gemessene
Größe. [CODATA](#codata)

### μeμB constant

Verhältnis des magnetischen Moments des Elektrons zum Bohrschen Magneton. Diese
dimensionslose Konstante gibt das Verhältnis des magnetischen Moments des Elektrons
`μe` zum Bohrschen Magneton `μB` an, mit einem Wert von etwa -1,00115965218046. Dass
der Wert sehr nahe bei -1 liegt (aber nicht exakt -1 ist), ist eine Folge von
Korrekturen der Quantenelektrodynamik (QED). Die kleine Abweichung von -1 beruht
auf dem anomalen magnetischen Dipolmoment des Elektrons, das mit außerordentlicher
Genauigkeit berechnet und gemessen wurde und als einer der strengsten Tests der
QED-Theorie dient. [CODATA](#codata)

### μp constant

Magnetisches Moment des Protons. Es ist das magnetische Dipolmoment des Protons,
das sich aus seinen inneren Eigenschaften Spin und elektrische Ladung ergibt. Sein
Drehimpuls stammt aus zwei Arten von Rotation: Spin und Bahnbewegung. Daher übt ein
äußeres Magnetfeld ein Drehmoment auf das magnetische Moment des Protons aus, das
dessen Existenz offenbart. Es ist eine gemessene Größe.

### μn constant

Magnetisches Moment des Neutrons. Es ist das magnetische Dipolmoment des Neutrons,
das sich aus seiner inneren Eigenschaft Spin ergibt. Normalerweise müsste es für
ein elementares neutrales Teilchen wegen der fehlenden Ladung null sein. Dass es
nicht verschwindet, beweist, dass das Neutron ein zusammengesetztes Teilchen ist.
Sein Drehimpuls stammt aus zwei Arten von Rotation: Spin und Bahnbewegung. Daher
übt ein äußeres Magnetfeld ein Drehmoment auf das magnetische Moment des Neutrons
aus, das dessen Existenz offenbart. Es ist eine gemessene Größe. [CODATA](#codata)

### μμ constant

Magnetisches Moment des Myons. Es ist das magnetische Dipolmoment des Myons, das
sich aus seinen inneren Eigenschaften Spin und elektrische Ladung ergibt. Sein
Drehimpuls stammt aus zwei Arten von Rotation: Spin und Bahnbewegung. Daher übt ein
äußeres Magnetfeld ein Drehmoment auf das magnetische Moment des Myons aus, das
dessen Existenz offenbart. Es ist eine gemessene Größe. [CODATA](#codata)

### μB constant

Bohrsches Magneton. In der Atomphysik ist das Bohrsche Magneton eine physikalische
Konstante und die natürliche Einheit für das magnetische Moment eines Elektrons, das
durch seinen Bahn- oder Spindrehimpuls entsteht. In SI-Einheiten hängt das
Bohrsche Magneton von der Elektronenmasse `me` ab. [CODATA](#codata)

### μN constant

Das Kernmagneton ist eine physikalische Konstante des magnetischen Moments. Es ist
die Standardeinheit zur Messung des magnetischen Dipolmoments von Atomkernen und
Nukleonen (Protonen und Neutronen) und dient im Wesentlichen als Maßstab zur
Quantifizierung ihrer magnetischen Stärke. In SI-Einheiten definiert, hängt es vom
Messwert der Protonenmasse `mp` ab. [CODATA](#codata)

### γe constant

Gyromagnetisches Verhältnis des Elektrons. Es ist das Verhältnis des magnetischen
Moments des Elektrons zu seinem Drehimpuls. Es lässt sich verwenden, um die
Präzessionsrichtung und die Resonanzfrequenz eines Elektrons in einem Magnetfeld zu
bestimmen. Sein Wert hängt vom magnetischen Moment des Elektrons `μe` ab.
[CODATA](#codata)

### γp constant

Gyromagnetisches Verhältnis des Protons. Es ist das Verhältnis des magnetischen
Moments des Protons zu seinem Drehimpuls. Es lässt sich verwenden, um die
Präzessionsrichtung und die Resonanzfrequenz eines Protons in einem Magnetfeld zu
bestimmen. Sein Wert hängt vom magnetischen Moment des Protons `μp` ab.
[CODATA](#codata)

### γn constant

Gyromagnetisches Verhältnis des Neutrons. Es ist das Verhältnis des magnetischen
Moments des Neutrons zu seinem Drehimpuls. Es ist eine Kenngröße des Kernspins des
Neutrons, und sein Vorzeichen bestimmt die Präzessionsrichtung. Sein Wert hängt vom
magnetischen Moment des Neutrons `μn` ab. [CODATA](#codata)

### c1 constant

Erste Strahlungskonstante. Diese Konstante tritt im Ausdruck der Strahldichte im
Planckschen Strahlungsgesetz auf: `Bλ(λ;T)=c1/λ^5/EXPM1(c2/λT)`. Sie ist eine
exakte Konstante. [CODATA](#codata)

### c2 constant

Zweite Strahlungskonstante. Diese Konstante tritt im Ausdruck der Strahldichte im
Planckschen Strahlungsgesetz auf: `Bλ(λ;T)=c1/λ^5/EXPM1(c2/λT)`. Sie ist eine
exakte Konstante. [CODATA](#codata)

### c3 constant

Die Wiensche Konstante, auch dritte Strahlungskonstante genannt. In der Physik
besagt das Wiensche Verschiebungsgesetz, dass die Strahlungskurve eines schwarzen
Körpers bei verschiedenen Temperaturen ihr Maximum bei verschiedenen Wellenlängen
erreicht, die umgekehrt proportional zur Temperatur sind. Die Verschiebung dieses
Maximums ist eine direkte Folge des Planckschen Strahlungsgesetzes, das die
spektrale Helligkeit oder Intensität der Strahlung eines schwarzen Körpers als
Funktion der Wellenlänge bei beliebiger Temperatur beschreibt. Es war jedoch
bereits einige Jahre, bevor Max Planck diese allgemeinere Gleichung entwickelte,
vom deutschen Physiker Wilhelm Wien entdeckt worden und beschreibt die gesamte
Verschiebung des Spektrums der Strahlung eines schwarzen Körpers zu kürzeren
Wellenlängen mit steigender Temperatur.

Formal besagt die Wellenlängenform des Wienschen Verschiebungsgesetzes, dass die
spektrale Strahldichte eines schwarzen Körpers je Wellenlängeneinheit ihr Maximum
bei der Wellenlänge `λpeak=c3/T` erreicht, wobei `T` die absolute Temperatur ist.
Aus einem theoretischen Ausdruck (mithilfe der Lambertschen W-Funktion) ist sie eine
exakte Konstante. [CODATA](#codata)

### c3f constant

Die Wiensche Frequenzkonstante ist die Frequenzform der dritten
Strahlungskonstante. In der Physik besagt das Wiensche Verschiebungsgesetz in
Frequenzform, dass die Strahlungskurve eines schwarzen Körpers bei verschiedenen
Temperaturen ihr Maximum bei verschiedenen Frequenzen erreicht, die direkt
proportional zur Temperatur sind. Die Verschiebung dieses Maximums ist eine direkte
Folge des Planckschen Strahlungsgesetzes, das die spektrale Helligkeit oder
Intensität der Strahlung eines schwarzen Körpers als Funktion der Frequenz bei
beliebiger Temperatur beschreibt.

Formal besagt die Frequenzform des Wienschen Verschiebungsgesetzes, dass die
spektrale Strahldichte eines schwarzen Körpers je Frequenzeinheit ihr Maximum bei
der Frequenz `fpeak=Ⓒc3f·T` erreicht, wobei `T` die absolute Temperatur ist. Aus
einem theoretischen Ausdruck (mithilfe der Lambertschen W-Funktion) ist sie eine
exakte Konstante. [CODATA](#codata)

### Rk constant

Von-Klitzing-Konstante. Sie tritt im Ausdruck des Hall-Widerstands `Rxy=Rk/ν`
(`ν` ist entweder eine ganze Zahl oder ein Bruch) des Quanten-Hall-Effekts auf,
einer quantisierten Form des Hall-Effekts, die in zweidimensionalen
Elektronensystemen bei tiefen Temperaturen und starken Magnetfeldern beobachtet
wird. Sie ist eine exakte Konstante. [CODATA](#codata)

### G0 constant

Leitfähigkeitsquantum. Es ist die quantisierte Einheit des elektrischen Leitwerts.
Es wird bei der Messung des Leitwerts eines Quantenpunktkontakts benötigt und
erscheint außerdem explizit in der Landauer-Formel: `G(μ)=G0·ΣTn(μ) sum over n`,
die den elektrischen Leitwert eines Quantenleiters mit seinen Quanteneigenschaften
verknüpft. Es ist eine exakte Konstante. [CODATA](#codata)

### G0F constant

Reduzierte Fermi-Kopplungskonstante. Sie ist eine fundamentale physikalische
Konstante, die die Stärke der schwachen Wechselwirkung angibt, also im Wesentlichen,
wie leicht Teilchen über die schwache Kraft wechselwirken können; ein größerer Wert
bedeutet eine stärkere Wechselwirkung. Sie ist ein Schlüsselparameter im
Standardmodell der Teilchenphysik und dient vor allem zur Berechnung der
Zerfallsraten von Teilchen, die an schwachen Wechselwirkungen wie dem Betazerfall
beteiligt sind. Sie ist eine gemessene Größe. [CODATA](#codata)

### ø constant

Magnetisches Flussquantum. Das (supraleitende) magnetische Flussquantum ist eine
Kombination fundamentaler physikalischer Konstanten: der Planck-Konstante `h` und
der Elektronenladung `qe`. Sein Wert ist daher für jeden Supraleiter derselbe. Es
ist eine exakte Konstante. [CODATA](#codata)

### KJ constant

Josephson-Konstante. Die Josephson-Konstante ist eine Proportionalitätskonstante,
die die Potentialdifferenz über einem Josephson-Kontakt mit der Frequenz der
Einstrahlung verknüpft. Sie ist auch der Kehrwert des magnetischen Flussquantums
`ø`. Sie ist eine exakte Konstante. [CODATA](#codata)

### Kc constant

Zirkulationsquantum. Es stellt die diskrete Einheit der Zirkulation in einer
Supraflüssigkeit dar, das heißt, eine solche Zirkulation um einen Wirbel kann nur
in Vielfachen dieses Werts auftreten. Die Existenz von Quantenwirbeln wurde zuerst
1949 von Lars Onsager im Zusammenhang mit suprafluidem Helium vorhergesagt. Es ist
definiert als das Verhältnis der Planck-Konstante `h` zur Masse des betreffenden
Teilchens `m`, hier als Elektron gewählt. [CODATA](#codata)

## Size constants

Konstanten, die die Größe von Elementarteilchen beschreiben

### re constant

Der klassische Elektronenradius. Über den Bohrschen Radius `a0` hängt er von der
Feinstrukturkonstante `α` ab. [CODATA](#codata)

### rp constant

Ladungsradius des Protons. Ein direktes Maß für den Protonenradius. Seit 2010 wurde
die Messung entweder mit spektroskopischen Methoden an myonischem Wasserstoff und
dann am Deuteriumatom oder mit einem neueren Elektron-Proton-Streuexperiment
durchgeführt. [CODATA](#codata)

### a0 constant

Bohrscher Radius. Der Bohrsche Radius ist eine physikalische Konstante, die etwa dem
wahrscheinlichsten Abstand zwischen Kern und Elektron in einem Wasserstoffatom im
Grundzustand entspricht. Sein Wert hängt von der elektrischen Feldkonstante `ε0`
ab. [CODATA](#codata)


## Scattering constants

Streukonstanten für den Compton-Effekt.

### σe constant

Der Thomson-Wirkungsquerschnitt. Diese Art der Streuung gilt, wenn die Feldenergie
`h·ν` viel kleiner ist als die Ruhemasse des Elektrons `m0·c^2`: Das elektrische
Feld der einfallenden Welle beschleunigt das geladene Zielteilchen, das seinerseits
Strahlung derselben Frequenz `ν` wie die einfallende Welle aussendet, daher die
Streuung der Welle. Über den klassischen Elektronenradius `re` hängt sein Wert von
der Feinstrukturkonstante `α` ab. [CODATA](#codata)

### λc constant

Compton-Wellenlänge des Elektrons. Die Compton-Wellenlänge ist eine
quantenmechanische Eigenschaft eines Teilchens, definiert als die Wellenlänge eines
Photons, dessen Energie gleich der Ruheenergie dieses Teilchens ist (auf Grundlage
der Masse-Energie-Äquivalenz). Die Standard-Compton-Wellenlänge `λ` eines Teilchens
der Masse `m` ist gegeben durch `λ=h/(m·c)`. Da sie hier für das Elektron definiert
ist, hängt sie vom Wert der Elektronenmasse `me` ab. [CODATA](#codata)

### λcp constant

Compton-Wellenlänge des Protons. Die Compton-Wellenlänge ist eine
quantenmechanische Eigenschaft eines Teilchens, definiert als die Wellenlänge eines
Photons, dessen Energie gleich der Ruheenergie dieses Teilchens ist (auf Grundlage
der Masse-Energie-Äquivalenz). Die Standard-Compton-Wellenlänge `λ` eines Teilchens
der Masse `m` ist gegeben durch `λ=h/(m·c)`. Da sie hier für das Proton definiert
ist, hängt sie vom Messwert der Protonenmasse `mp` ab. [CODATA](#codata)

### λcn constant

Compton-Wellenlänge des Neutrons. Die Compton-Wellenlänge ist eine
quantenmechanische Eigenschaft eines Teilchens, definiert als die Wellenlänge eines
Photons, dessen Energie gleich der Ruheenergie dieses Teilchens ist (auf Grundlage
der Masse-Energie-Äquivalenz). Die Standard-Compton-Wellenlänge `λ` eines Teilchens
der Masse `m` ist gegeben durch `λ=h/(m·c)`. Da sie hier für das Neutron definiert
ist, hängt sie vom Messwert der Neutronenmasse `mn` ab. [CODATA](#codata)

### λcμ constant

Compton-Wellenlänge des Myons. Die Compton-Wellenlänge ist eine
quantenmechanische Eigenschaft eines Teilchens, definiert als die Wellenlänge eines
Photons, dessen Energie gleich der Ruheenergie dieses Teilchens ist (auf Grundlage
der Masse-Energie-Äquivalenz). Die Standard-Compton-Wellenlänge `λ` eines Teilchens
der Masse `m` ist gegeben durch `λ=h/(m·c)`. Da sie hier für das Myon definiert
ist, hängt sie vom Messwert der Myonenmasse `mμ` ab. [CODATA](#codata)

### λcτ constant

Compton-Wellenlänge des Tauons. Die Compton-Wellenlänge ist eine
quantenmechanische Eigenschaft eines Teilchens, definiert als die Wellenlänge eines
Photons, dessen Energie gleich der Ruheenergie dieses Teilchens ist (auf Grundlage
der Masse-Energie-Äquivalenz). Die Standard-Compton-Wellenlänge `λ` eines Teilchens
der Masse `m` ist gegeben durch `λ=h/(m·c)`. Da sie hier für das Tauon definiert
ist, hängt sie vom Messwert der Tauonenmasse `mτ` ab. [CODATA](#codata)


## Quantum constants

### h constant

Die Planck-Konstante ist eine fundamentale physikalische Konstante der
Quantenmechanik. Die Energie eines Photons ist gleich seiner Frequenz multipliziert
mit der Planck-Konstante (`E=h·ν`), und die Wellenlänge einer Materiewelle ist
gleich der Planck-Konstante geteilt durch den zugehörigen Teilchenimpuls (`λ=h/p`).
Seit der SI-Neudefinition von 2019 hat sie einen exakten Wert. [CODATA](#codata)

### ℏ constant

Die reduzierte Planck-Konstante ℏ, auch Dirac-Konstante genannt, ist exakt als
`ℏ=h/2π` definiert. [CODATA](#codata)

### α constant

Feinstrukturkonstante. In der Physik ist die Feinstrukturkonstante, auch
Sommerfeldkonstante genannt und üblicherweise mit α (dem griechischen Buchstaben
Alpha) bezeichnet, eine fundamentale physikalische Konstante, die die Stärke der
elektromagnetischen Wechselwirkung zwischen geladenen Elementarteilchen angibt. Sie
wird gemessen, indem man die Rückstoßfrequenz von Atomen wie Cäsium oder Rubidium
beobachtet, wenn sie ein Photon absorbieren, also im Wesentlichen misst, wie stark
die Atome zurückgestoßen werden; dies liefert mit Hochpräzisionsmessungen durch
Techniken wie die Materiewellen-Interferometrie eine genaue Bestimmung des Werts
der Konstanten.

Sie ist eine dimensionslose Größe, unabhängig vom verwendeten Einheitensystem, die
mit der Stärke der Kopplung einer Elementarladung `qe` an das elektromagnetische
Feld zusammenhängt. [CODATA](#codata)

### ΔfCs constant

Hyperfeinübergang von Cäsium (Cs). Es ist der Übergang zwischen den beiden
Hyperfein-Grundzuständen des Cäsiumatoms. Die Frequenz `ΔfCs` dieses Übergangs
dient zur Definition der Sekunde als offizieller Zeiteinheit des Internationalen
Einheitensystems (SI): Eine Sekunde ist daher die Dauer von exakt 9192631770
Perioden dieser Strahlung. Sie stellt den „Takt“ einer äußerst genauen Atomuhr dar,
die auf den Eigenschaften des Cäsiumatoms beruht. Konventionsgemäß ist diese
Konstante exakt. [CODATA](#codata)

### θw constant

Der schwache Mischungswinkel oder Weinberg-Winkel. Er ist ein Parameter der
Weinberg-Salam-Theorie der elektroschwachen Wechselwirkung, die zum Standardmodell
der Teilchenphysik gehört. Er ist der Winkel, um den die spontane Symmetriebrechung
die ursprüngliche Ebene der Vektorbosonen W0 und B0 dreht, wodurch das Z0-Boson und
das Photon entstehen. Sein Wert wird aus der Messung des folgenden dimensionslosen
Parameters für die W- und Z-Bosonen berechnet:
`(sinθw)^2 = 1 - (mW/mZ)^2 = 0.22305 ± 0.00023`. [CODATA](#codata)

### Lpl constant

Planck-Länge. Als Versuch, ein universelles und natürliches Einheitensystem zu
schaffen, sind die Planck-Einheiten Kombinationen grundlegender universeller
Konstanten. Sie ist der kleinste messbare Abstand und kennzeichnet die
Größenordnung, ab der Effekte der Quantengravitation dominieren. Sie ist die
Strecke, die das Licht während einer Planck-Zeit `Tpl` zurücklegt. Ihr Wert hängt
vom Messwert der Gravitationskonstante `G` ab. [CODATA](#codata)

### Tpl constant

Planck-Zeit. Als Versuch, ein universelles und natürliches Einheitensystem zu
schaffen, sind die Planck-Einheiten Kombinationen grundlegender universeller
Konstanten. Sie ist das kürzeste messbare Zeitintervall und von grundlegender
Bedeutung für die Erforschung des Anfangs des Universums. Sie ist die Zeit, die das
Licht benötigt, um eine Planck-Länge `Lpl` zurückzulegen. Ihr Wert hängt vom
Messwert der Gravitationskonstante `G` ab. [CODATA](#codata)

### Mpl constant

Planck-Masse. Als Versuch, ein universelles und natürliches Einheitensystem zu
schaffen, sind die Planck-Einheiten Kombinationen grundlegender universeller
Konstanten. Sie lässt sich als Masse eines Schwarzen Lochs mit einem
Schwarzschild-Radius von 2 Planck-Längen (`rs=2·Lpl`) auffassen; die Mindestmasse
eines Schwarzen Lochs ist die Hälfte der Planck-Masse, wobei Letzteres einen Radius
von einer Planck-Länge hat. Ihr Wert hängt vom Messwert der Gravitationskonstante
`G` ab. [CODATA](#codata)

### Epl constant

Planck-Energie. Als Versuch, ein universelles und natürliches Einheitensystem zu
schaffen, sind die Planck-Einheiten Kombinationen grundlegender universeller
Konstanten. Gemäß der Masse-Energie-Äquivalenz `Epl=Mpl·c^2` ist sie das
Energieäquivalent der Planck-Masse. Sie gilt als die kleinstmögliche
Energieeinheit, die im Rahmen der Quantengravitation theoretisch sinnvoll ist, wo
sowohl Effekte der Quantenmechanik als auch der allgemeinen Relativitätstheorie
bedeutsam werden; und auch als die Energieskala, auf der das Universum vermutlich
zu Zeiten nahe dem Beginn des Urknalls existierte, gekennzeichnet durch extrem hohe
Dichten und Temperaturen. Ihr Wert hängt vom Messwert der Gravitationskonstante `G`
ab. [CODATA](#codata)

### T°pl constant

Planck-Temperatur. Als Versuch, ein universelles und natürliches Einheitensystem zu
schaffen, sind die Planck-Einheiten Kombinationen grundlegender universeller
Konstanten. Sie ist die höchste Temperatur, die die herkömmliche Physik beschreiben
kann. Sie ist eine fundamentale Grenze der Quantenmechanik und gilt als die
Temperatur des Universums während des Urknalls, als Effekte der Quantengravitation
dominierten. Ihr Wert hängt vom Messwert der Gravitationskonstante `G` ab.
[CODATA](#codata)

### qpl constant

Planck-Ladung

Die Planck-Ladung ist die natürliche Einheit der elektrischen Ladung in
Planck-Einheiten, definiert als `qpl=√(4π·ε₀·ℏ·c)`. Ihr Wert hängt von der
elektrischen Feldkonstante `ε0` ab. [CODATA](#codata)

### ppl constant

Planck-Impuls

Der Planck-Impuls ist die natürliche Einheit des Impulses in Planck-Einheiten,
definiert als `ppl=√(ℏ·c³/G)`. Sein Wert hängt von der Gravitationskonstante `G`
ab. [CODATA](#codata)

### Fpl constant

Planck-Kraft

Die Planck-Kraft ist die natürliche Einheit der Kraft in Planck-Einheiten,
definiert als `Fpl=c⁴/G`. Sie ist die in der allgemeinen Relativitätstheorie
postulierte Maximalkraft. Ihr Wert hängt von der Gravitationskonstante `G` ab.
[CODATA](#codata)

### ρvpl constant

Planck-Dichte

Die Planck-Dichte ist die natürliche Einheit der Dichte in Planck-Einheiten,
definiert als `ρvpl=c⁵/(ℏ·G²)`. Ihr Wert hängt von der Gravitationskonstante `G`
ab. [CODATA](#codata)

### Eh constant

Hartree-Energie. Sie ist eine Energieeinheit der Atomphysik und der
Computerchemie, die auch bei Molekülorbitalrechnungen verwendet wird. Sie entspricht
etwa der negativen elektrischen potentiellen Energie eines Elektrons im
Grundzustand eines Wasserstoffatoms und auch etwa dem Doppelten der
Ionisierungsenergie eines Wasserstoffatoms. Ihr Wert hängt vom Messwert der
Rydberg-Konstante `R∞` ab. [CODATA](#codata)


## Astronomy constants

## Mercury constants

### GM☿ constant

Gravitationsparameter des Merkur

Er wird durch Funkverfolgung von Raumsonden gemessen (Mariner 10, MESSENGER).
[Reference 4](#reference-4)

### M☿ constant

Masse des Merkur

Die Masse des Merkur, abgeleitet aus dem Gravitationsparameter `GM☿` und der
gemessenen Gravitationskonstante `G` als `GM☿/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req☿ constant

Äquatorradius des Merkur

Er wird durch Radar-Altimetrie und Aufnahmen von Raumsonden gemessen.
[Reference 22](#reference-22)

### Rp☿ constant

Polradius des Merkur

Auch der Polradius des Merkur wird gemessen; da Merkur im Wesentlichen kugelförmig
ist, sind Äquator- und Polradius innerhalb der Messgenauigkeit gleich.
[Reference 22](#reference-22)

### f☿ constant

Abplattung des Merkur

Die Abplattung des Merkur wird aus den Messungen seines Äquator- und Polradius
berechnet. Wegen der nahezu kugelförmigen Gestalt des Merkur ist dieser Wert
praktisch null. [Reference 22](#reference-22)

### ρv☿ constant

Mittlere Dichte des Merkur

Sie wird aus Messungen seines Gravitationsparameters und seines Volumens
berechnet. Seine hohe Dichte deutet auf einen großen metallischen Kern hin.
[Reference 4](#reference-4) [Reference 22](#reference-22)

### g☿ constant

Oberflächenschwerebeschleunigung des Merkur

Sie wird aus Messungen von `GM☿` und dem Äquatorradius `Req☿` berechnet.
[Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve☿ constant

Fluchtgeschwindigkeit des Merkur

Die Fluchtgeschwindigkeit des Merkur an der Oberfläche am Äquator wird aus
gemessenen Größen berechnet. Sie ist die Mindestgeschwindigkeit, die nötig ist, um
sich von der Anziehungskraft des Merkur zu lösen und nie zurückzukehren.
[Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot☿ constant

Siderische Rotationsperiode des Merkur

Die siderische Rotationsperiode des Merkur ist eine gemessene Größe. Sie ist die
tatsächliche Zeit, die er für eine Drehung um 360° um seine Achse benötigt. Merkur
befindet sich in einer 3:2-Spin-Bahn-Resonanz mit der Sonne und dreht sich bei je
zwei Umläufen dreimal. [Reference 22](#reference-22)

### ωrot☿ constant

Rotationswinkelgeschwindigkeit des Merkur

Die siderische Rotationswinkelgeschwindigkeit des Merkur, berechnet als `2π/Prot☿`
aus der siderischen Rotationsperiode. Die Einheit ist Radiant pro Sekunde (`r/s`).
[Reference 22](#reference-22)

### ϵ☿ constant

Achsneigung des Merkur

Die Achsneigung (Schiefe) des Merkur wird aus Beobachtungen von Raumsonden
gemessen. Der nahezu verschwindende Wert ist mit seiner Spin-Bahn-Resonanz
vereinbar. Sie ist der Winkel der Rotationsachse des Planeten gegenüber seiner
Bahnebene. [Reference 22](#reference-22)

### a☿ constant

Große Halbachse des Merkur

Die große Halbachse der Bahn des Merkur ist eine gemessene Größe. Sie ist die
halbe Länge des größten Durchmessers der elliptischen Bahn und zugleich der mittlere
Abstand von einem der Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e☿ constant

Bahnexzentrizität des Merkur

Die Bahnexzentrizität des Merkur ist eine gemessene Größe; sie ist die größte aller
großen Planeten. Ist sie von 0 verschieden, ist sie ein Maß dafür, wie stark die
elliptische Bahn eines Planeten von einem perfekten Kreis abweicht.
[Reference 23](#reference-23)

### i☿ constant

Bahnneigung des Merkur

Die Bahnneigung des Merkur gegenüber der Ekliptikebene ist ein gemessener Winkel.
[Reference 23](#reference-23)

### Ω☿ constant

Länge des aufsteigenden Knotens des Merkur

Die Länge des aufsteigenden Knotens des Merkur ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Merkur
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω☿ constant

Argument des Perihels des Merkur

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb☿ constant

Umlaufzeit des Merkur

Die siderische Umlaufzeit des Merkur – die Zeit für einen vollständigen Umlauf um
die Sonne. Sie unterscheidet sich von der Rotationsperiode `Prot☿` (der
Eigendrehung). Berechnet aus den Bahnelementen in Kapitel 38 von Meeus und mit JPL
Horizons gegengeprüft. Der gespeicherte Wert ist eine mittlere Umlaufzeit, die als
Näherung der anomalistischen Periode dient, welche die Wiederkehr der von `T₀☿`
gelieferten Periheldurchgänge bestimmt. [Reference 27](#reference-27) [Reference 23](#reference-23)

### T₀☿ constant

Zeitpunkt des Periheldurchgangs des Merkur

Berechnet, nicht gespeichert: `T₀☿` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb☿`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt,
sodass die Konstante als Datum angezeigt wird, aber dem „Jetzt“ folgt. Merkur
durchläuft sein Perihel etwa viermal im Jahr. [Reference 27](#reference-27)


## Venus constants

### GM♀ constant

Gravitationsparameter der Venus

Der Gravitationsparameter der Venus, gemessen durch Funkverfolgung von Raumsonden
(Magellan, Venus Express). [Reference 4](#reference-4)

### M♀ constant

Masse der Venus

Die Masse der Venus, abgeleitet aus dem Gravitationsparameter `GM♀` und der
gemessenen Gravitationskonstante `G` als `GM♀/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req♀ constant

Äquatorradius der Venus

Der Äquatorradius der Venus ist eine gemessene Größe. Venus ist im Wesentlichen
kugelförmig. [Reference 22](#reference-22)

### Rp♀ constant

Polradius der Venus

Der Polradius der Venus ist eine gemessene Größe, im Wesentlichen gleich dem
Äquatorradius. [Reference 22](#reference-22)

### f♀ constant

Abplattung der Venus

Die aus Messungen gewonnene Abplattung der Venus ist angesichts ihrer nahezu
kugelförmigen Gestalt praktisch null. [Reference 22](#reference-22)

### ρv♀ constant

Mittlere Dichte der Venus

Die mittlere Dichte der Venus, berechnet aus Messungen ihres Gravitationsparameters
und ihres Volumens. [Reference 4](#reference-4) [Reference 22](#reference-22)

### g♀ constant

Oberflächenschwerebeschleunigung der Venus

Die Oberflächenschwerebeschleunigung der Venus wird aus Messungen von `GM♀` und
`Req♀` berechnet. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve♀ constant

Fluchtgeschwindigkeit der Venus

Die Fluchtgeschwindigkeit der Venus an der Oberfläche am Äquator wird aus
gemessenen Größen berechnet. Sie ist die Mindestgeschwindigkeit, die nötig ist, um
sich von der Anziehungskraft der Venus zu lösen und nie zurückzukehren.
[Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot♀ constant

Siderische Rotationsperiode der Venus

Gemessen. Die siderische Rotationsperiode der Venus ist die tatsächliche Zeit, die
sie für eine Drehung um 360° um ihre Achse benötigt. Venus rotiert rückläufig
(entgegen ihrer Bahnbewegung), mit einer Rotationsperiode, die länger ist als ihre
Umlaufzeit. [Reference 22](#reference-22)

### ωrot♀ constant

Rotationswinkelgeschwindigkeit der Venus

Die siderische Rotationswinkelgeschwindigkeit der Venus, berechnet als `2π/Prot♀`
aus der siderischen Rotationsperiode. Der Wert ist negativ, weil Venus rückläufig
rotiert (entgegen ihrer Bahnbewegung); die Unsicherheit verwendet den positiven
Betrag. Die Einheit ist Radiant pro Sekunde (`r/s`). [Reference 22](#reference-22)

### ϵ♀ constant

Achsneigung der Venus

Gemessen. Die Achsneigung der Venus. Der Wert nahe 180° spiegelt ihre rückläufige
Rotation wider. Sie ist der Winkel der Rotationsachse des Planeten gegenüber seiner
Bahnebene. [Reference 22](#reference-22)

### a♀ constant

Große Halbachse der Venus

Gemessen. Die große Halbachse der Bahn der Venus ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♀ constant

Bahnexzentrizität der Venus

Gemessen. Die Bahnexzentrizität der Venus, nahezu kreisförmig (daher nahe 0).
[Reference 23](#reference-23)

### i♀ constant

Bahnneigung der Venus

Die Bahnneigung der Venus gegenüber der Ekliptikebene ist ein gemessener Winkel.
[Reference 23](#reference-23)

### Ω♀ constant

Länge des aufsteigenden Knotens der Venus

Die Länge des aufsteigenden Knotens der Venus ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Venus
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♀ constant

Argument des Perihels der Venus

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♀ constant

Umlaufzeit der Venus

Die siderische Umlaufzeit der Venus – die Zeit für einen vollständigen Umlauf um die
Sonne. Sie unterscheidet sich von der Rotationsperiode `Prot♀` (der Eigendrehung).
Berechnet aus den Bahnelementen in Kapitel 38 von Meeus und mit JPL Horizons
gegengeprüft. Der gespeicherte Wert ist eine mittlere Umlaufzeit, die als Näherung
der anomalistischen Periode dient, welche die Wiederkehr der von `T₀♀` gelieferten
Periheldurchgänge bestimmt. [Reference 27](#reference-27) [Reference 23](#reference-23)

### T₀♀ constant

Zeitpunkt des Periheldurchgangs der Venus

Berechnet, nicht gespeichert: `T₀♀` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♀`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Venus durchläuft ihr Perihel etwa zweimal im Jahr. [Reference 27](#reference-27)


## Earth constants

### GM♁ constant

Gravitationsparameter der Erde

Exakter Nominalwert (IAU 2015). Der Gravitationsparameter der Erde. Ein von der IAU
(2015) festgelegter exakter Nominalwert. [Particle Data Group 2023](#particle-data-group-2023)

### M♁ constant

Masse der Erde

Die Masse der Erde, abgeleitet aus dem Gravitationsparameter `GM♁` und der
gemessenen Gravitationskonstante `G` als `GM♁/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Particle Data Group 2023](#particle-data-group-2023) [Reference 5](#reference-5)

### Req♁ constant

Äquatorradius der Erde

Exakter Nominalwert (IAU 2015). Der Äquatorradius der Erde. Ein von der IAU (2015)
festgelegter exakter Nominalwert. [Particle Data Group 2023](#particle-data-group-2023)

### Rp♁ constant

Polradius der Erde

Exakter Nominalwert (IAU 2015). Der Polradius der Erde. Ein von der IAU (2015)
festgelegter exakter Nominalwert. [Particle Data Group 2023](#particle-data-group-2023)

### f♁ constant

Abplattung der Erde

Aus Nominalwerten berechnet. Die Abplattung der Erde, die ihre durch die Rotation
bedingte Äquatorwulst widerspiegelt. Berechnet aus `Req♁` und `Rp♁`. Ist sie größer
als 0, beschreibt sie, wie stark ein Himmelskörper von einer perfekten Kugel
abweicht und ein „abgeplattetes Rotationsellipsoid“ bildet.
[Particle Data Group 2023](#particle-data-group-2023)

### ρv♁ constant

Mittlere Dichte der Erde

Aus Nominalwerten berechnet. Die mittlere Dichte der Erde, berechnet aus ihrem
Gravitationsparameter und ihrem Volumen. [Particle Data Group 2023](#particle-data-group-2023)

### g♁ constant

Oberflächenschwerebeschleunigung der Erde

Aus Nominalwerten berechnet. Die Oberflächenschwerebeschleunigung der Erde am
Äquator, berechnet aus `GM♁` und `Req♁`. [Particle Data Group 2023](#particle-data-group-2023)

### Ve♁ constant

Fluchtgeschwindigkeit der Erde

Aus Nominalwerten berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft der Erde zu
lösen und nie zurückzukehren. [Particle Data Group 2023](#particle-data-group-2023)

### Prot♁ constant

Siderische Rotationsperiode der Erde

Gemessen. Die siderische Rotationsperiode der Erde (ein Sterntag), die Zeit für eine
Umdrehung gegenüber den Fixsternen. [Reference 24](#reference-24)

### ωrot♁ constant

Rotationswinkelgeschwindigkeit der Erde

Die siderische Rotationswinkelgeschwindigkeit der Erde, berechnet als `2π/Prot♁`
aus der siderischen Rotationsperiode. Die Einheit ist Radiant pro Sekunde (`r/s`).
[Reference 24](#reference-24)

### ϵ♁ constant

Achsneigung der Erde

Gemessen. Die Achsneigung der Erde (Schiefe der Ekliptik), die wichtigste Ursache
der Jahreszeiten. Sie ist der Winkel der Rotationsachse des Planeten gegenüber
seiner Bahnebene. [Reference 24](#reference-24)

### a♁ constant

Große Halbachse der Erde

Exakter Nominalwert (per Definition 1 AE). Die große Halbachse der Erdbahn, definiert
als genau 1 Astronomische Einheit (AE). Sie ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Particle Data Group 2023](#particle-data-group-2023)

### e♁ constant

Bahnexzentrizität der Erde

Gemessen. Die Bahnexzentrizität der Erde (gering, da die Bahn nahezu kreisförmig
ist). [Reference 23](#reference-23)

### i♁ constant

Bahnneigung der Erde

Gemessen (Konstante der Bezugsebene

nahe null gegenüber der Ekliptikebene J2000.0).
Die Bahnneigung der Erde wird konventionsgemäß oft gegenüber der Bezugsebene
(praktisch null) definiert, die die Ekliptikebene ist (in diesem Fall ist dieser
Winkel null). [Reference 23](#reference-23)

### Ω♁ constant

Länge des aufsteigenden Knotens der Erde

Die Länge des aufsteigenden Knotens der Erde ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der die Erde
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♁ constant

Argument des Perihels der Erde

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♁ constant

Umlaufzeit der Erde

Die siderische Umlaufzeit der Erde – die Zeit für einen vollständigen Umlauf um die
Sonne. Sie unterscheidet sich von der Rotationsperiode `Prot♁` (dem Sterntag).
Berechnet aus den Bahnelementen in Kapitel 38 von Meeus und mit JPL Horizons
gegengeprüft. Der gespeicherte Wert ist das mittlere (anomalistische) Jahr, mit dem
`T₀♁` zwischen aufeinanderfolgenden Periheldurchgängen vorrückt.
[Reference 27](#reference-27) [Reference 23](#reference-23)

### T₀♁ constant

Zeitpunkt des Periheldurchgangs der Erde

Berechnet, nicht gespeichert: `T₀♁` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♁`, das anomalistische
Jahr) vorrückt und den jüngsten Periheldurchgang am oder vor dem aktuellen Datum
liefert (jedes Jahr Anfang Januar). Die Rechnung erfolgt in der Julianischen
Tageszahl und wird mit `JDN→` in ein Datum umgewandelt. [Reference 27](#reference-27)


### a♁GPS constant

Äquatorradius der Erde (WGS-84)

Die große Halbachse des Referenzellipsoids WGS-84, eine definierende Konstante des
vom GPS verwendeten World Geodetic System 1984. Per Definition exakt.
[WGS-84](#wgs-84)

### f♁GPS constant

Abplattung der Erde (WGS-84)

Die Abplattung des Referenzellipsoids WGS-84, `1/298.257223563`, eine definierende
Konstante. Per Definition exakt. [WGS-84](#wgs-84)

### ω♁GPS constant

Nominelle mittlere Winkelgeschwindigkeit der Erde (WGS-84)

Die nominelle mittlere Winkelgeschwindigkeit der Erde im System WGS-84. Per
Definition exakt und verschieden vom aus `Prot♁` abgeleiteten siderischen Wert
`ωrot♁`. [WGS-84](#wgs-84)

### GM♁GPS constant

Gravitationsparameter der Erde (WGS-84)

Die geozentrische Gravitationskonstante des Systems WGS-84, einschließlich der
Masse der Erdatmosphäre. Per Definition exakt und verschieden vom nominellen Wert
`GM♁` der IAU. [WGS-84](#wgs-84)

### e12♁GPS constant

Quadrat der ersten Exzentrizität der Erde (WGS-84)

Das Quadrat der ersten Exzentrizität des Referenzellipsoids WGS-84, berechnet aus
der Abplattung als `2·f♁GPS−f♁GPS²`. Dies ist eine Exzentrizität des Ellipsoids
(der Form), nicht die Bahnexzentrizität `e♁`. [WGS-84](#wgs-84)

### e22♁GPS constant

Quadrat der zweiten Exzentrizität der Erde (WGS-84)

Das Quadrat der zweiten Exzentrizität des Referenzellipsoids WGS-84, berechnet aus
der ersten als `e12♁GPS/(1−e12♁GPS)`. Eine Exzentrizität des Ellipsoids,
verschieden von der Bahnexzentrizität `e♁`. [WGS-84](#wgs-84)

### Ytrop♁ constant

Tropisches Jahr

Das tropische Jahr (Jahreszeitenjahr), von Äquinoktium zu Äquinoktium, etwa
365,24219 Tage zu J2000. Es unterscheidet sich von `Porb♁` (dem anomalistischen
Jahr, von Perihel zu Perihel, von `T₀♁` verwendet) und von den Kalenderjahren
`YJul♁` und `YGreg♁`. [Reference 24](#reference-24)

### YJul♁ constant

Julianisches Jahr

Das julianische Jahr, genau 365,25 Tage. Es ist das zur Definition des Lichtjahrs
verwendete Jahr. [Reference 24](#reference-24)

### YGreg♁ constant

Mittleres gregorianisches Jahr

Das mittlere Jahr des gregorianischen Kalenders, genau 365,2425 Tage
(365 + 1/4 − 1/100 + 1/400). [Reference 24](#reference-24)


## Moon constants

### GM☽ constant

Gravitationsparameter des Mondes

Gemessen. Der Gravitationsparameter des Mondes, gemessen durch
Lasermessung der Mondentfernung und Funkverfolgung von Raumsonden.
[Reference 4](#reference-4)

### M☽ constant

Masse des Mondes

Die Masse des Mondes, abgeleitet aus dem Gravitationsparameter `GM☽` und der
gemessenen Gravitationskonstante `G` als `GM☽/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req☽ constant

Äquatorradius des Mondes

Gemessen. Der Äquatorradius des Mondes, gemessen durch Laser-Altimetrie (Mission
LRO). [Reference 22](#reference-22)

### Rp☽ constant

Polradius des Mondes

Gemessen. Der Polradius des Mondes. [Reference 22](#reference-22)

### f☽ constant

Abplattung des Mondes

Aus Messungen berechnet. Die Abplattung des Mondes, die seine leichte Äquatorwulst
widerspiegelt. Berechnet aus `Req☽` und `Rp☽`. Ist sie größer als 0, beschreibt
sie, wie stark ein Himmelskörper von einer perfekten Kugel abweicht und ein
„abgeplattetes Rotationsellipsoid“ bildet. [Reference 22](#reference-22)

### ρv☽ constant

Mittlere Dichte des Mondes

Aus Messungen berechnet. Die mittlere Dichte des Mondes, die seine überwiegend
silikatische Zusammensetzung mit einem kleinen Eisenkern widerspiegelt.
[Reference 4](#reference-4) [Reference 22](#reference-22)

### g☽ constant

Oberflächenschwerebeschleunigung des Mondes

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Mondes, etwa ein
Sechstel derjenigen der Erde. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve☽ constant

Fluchtgeschwindigkeit des Mondes

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Mondes
zu lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot☽ constant

Siderische Rotationsperiode des Mondes

Gemessen. Die siderische Rotationsperiode des Mondes ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt. Der Mond ist gebunden rotierend
gegenüber der Erde, daher ist seine Rotationsperiode gleich seiner Umlaufzeit.
[Reference 22](#reference-22)

### ωrot☽ constant

Rotationswinkelgeschwindigkeit des Mondes

Die siderische Rotationswinkelgeschwindigkeit des Mondes, berechnet als `2π/Prot☽`
aus der siderischen Rotationsperiode. Da der Mond gebunden rotiert, ist sie gleich
seiner mittleren Bahnbewegung. Die Einheit ist Radiant pro Sekunde (`r/s`).
[Reference 22](#reference-22)

### ϵ☽ constant

Achsneigung des Mondes

Gemessen. Die Achsneigung des Mondes ist der Winkel seiner Rotationsachse gegenüber
seiner Bahnebene. [Reference 22](#reference-22)

### a☽ constant

Große Halbachse des Mondes

Gemessen. Die große Halbachse der Mondbahn (mittlere Entfernung Erde–Mond). Sie ist
die halbe Länge des größten Durchmessers der elliptischen Bahn und zugleich der
mittlere Abstand von einem der Brennpunkte zur Bahn. [Reference 25](#reference-25)

### e☽ constant

Bahnexzentrizität des Mondes

Gemessen. Die Bahnexzentrizität des Mondes. Die elliptische Bahn des Mondes bewirkt
eine merkliche Schwankung seiner scheinbaren Größe (Supermond- und
Minimond-Effekt). Ist sie von 0 verschieden, ist sie ein Maß dafür, wie stark die
elliptische Bahn des Mondes von einem perfekten Kreis abweicht.
[Reference 25](#reference-25)

### i☽ constant

Bahnneigung des Mondes

Die Bahnneigung des Mondes ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 25](#reference-25)

### Ω☽ constant

Länge des aufsteigenden Knotens des Mondes

Die Länge des aufsteigenden Knotens des Mondes ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der der Mond
die Bahnebene der Erde nach Norden hin durchquert. [Reference 25](#reference-25)

### ω☽ constant

Argument des Perigäums des Mondes

Gemessen. Das Argument des Perigäums des Mondes. Es ist der jüngste Punkt seiner
Bahn, an dem er der Erde am nächsten war. [Reference 25](#reference-25)

### Porb☽ constant

Umlaufzeit des Mondes

Der anomalistische Monat des Mondes – das mittlere Intervall zwischen
aufeinanderfolgenden Perigäumsdurchgängen (etwa 27,55 Tage). Er unterscheidet sich
von der Rotationsperiode `Prot☽` und vom siderischen Monat. Seine absolute
Unsicherheit (±1,12 Tage) ist die gemessene 1σ-Streuung der realen Intervalle von
Perigäum zu Perigäum über 2000–2050, vergrößert durch die Störung durch die Sonne;
diese Schwankung ist der Grund, warum sich der Mond von den Planeten unterscheidet.
Der Wert ist der von `ⓁPeriSel` verwendete anomalistische Standardmonat.
[Reference 27](#reference-27)

### T₀☽ constant

Zeitpunkt des Perigäumsdurchgangs des Mondes

Berechnet, nicht gespeichert: `T₀☽` wertet `JDN→(ⓁPeriSel(→Num(JDN(DateTime))))`
aus, ruft also die Bibliotheksroutine `ⓁPeriSel` mit dem aktuellen Datum auf, um das
nächstgelegene Mondperigäum zu erhalten, und wandelt dann die Julianische Tageszahl
in ein Datum um. `ⓁPeriSel` implementiert die Perigäumsformel aus Kapitel 50 von
Meeus vollständig – alle 60 periodischen Terme der Tabelle 50.A einschließlich der
zeitabhängigen Koeffizienten – und stimmt über 1950–2100 auf besser als
0,001 Minuten mit der Referenzimplementierung PyMeeus überein. Die Genauigkeit des
Perigäums-*Zeitpunkts* gegenüber dem wahren Minimum der Entfernung Erde–Mond ist
durch die Methode aus Kapitel 50 selbst begrenzt: typisch etwa 5 Minuten (1σ), in
seltenen Fällen bis zu ~30 Minuten; das ist die Grundlage der Unsicherheit von
±5 Minuten (`300_s`). `ⓁPeriSel` akzeptiert als Eingabe entweder ein Datum oder eine
Julianische Tageszahl. Das Perigäum wiederholt sich etwa alle 27,55 Tage (`Porb☽`).
Validiert an beobachteten Perigäen: JDN 2457706.5 → 2457706.974818 (2016-Nov-14,
k=224) und 2464291.5 → 2464292.421948 (2034-Nov-25, k=463). Hinweis: Das
durchgerechnete Beispiel von Meeus auf S. 357 (JDN 2447442.35) ist ein Apogäum,
kein Perigäum, und darf nicht zur Prüfung dieses Werts verwendet werden.
[Reference 27](#reference-27)


## Mars constants

### GM♂ constant

Gravitationsparameter des Mars

Gemessen. Der Gravitationsparameter des Mars-Systems, einschließlich des Beitrags
seiner Monde Phobos und Deimos, gemessen durch Funkverfolgung von Raumsonden.
[Reference 4](#reference-4)

### M♂ constant

Masse des Mars

Die Masse des Mars, abgeleitet aus dem Gravitationsparameter `GM♂` und der
gemessenen Gravitationskonstante `G` als `GM♂/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req♂ constant

Äquatorradius des Mars

Gemessen. Der Äquatorradius des Mars. [Reference 22](#reference-22)

### Rp♂ constant

Polradius des Mars

Gemessen. Der Polradius des Mars. Mars ist infolge seiner Rotation merklich
abgeplattet. [Reference 22](#reference-22)

### f♂ constant

Abplattung des Mars

Aus Messungen berechnet. Ist sie größer als 0, beschreibt sie, wie stark ein
Himmelskörper von einer perfekten Kugel abweicht und ein „abgeplattetes
Rotationsellipsoid“ bildet. [Reference 22](#reference-22)

### ρv♂ constant

Mittlere Dichte des Mars

Aus Messungen berechnet. Die mittlere Dichte des Mars, zwischen gesteinsartiger und
metallischer Zusammensetzung. [Reference 4](#reference-4) [Reference 22](#reference-22)

### g♂ constant

Oberflächenschwerebeschleunigung des Mars

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Mars, etwa 38 %
derjenigen der Erde. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve♂ constant

Fluchtgeschwindigkeit des Mars

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Mars zu
lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot♂ constant

Siderische Rotationsperiode des Mars

Gemessen. Die siderische Rotationsperiode des Mars ist die tatsächliche Zeit, die er
für eine Drehung um 360° um seine Achse benötigt. Ein Marstag (Sol) ist fast so lang
wie ein Erdtag. [Reference 22](#reference-22)

### ωrot♂ constant

Rotationswinkelgeschwindigkeit des Mars

Die siderische Rotationswinkelgeschwindigkeit des Mars, berechnet als `2π/Prot♂`
aus der siderischen Rotationsperiode. Die Einheit ist Radiant pro Sekunde (`r/s`).
[Reference 22](#reference-22)

### ϵ♂ constant

Achsneigung des Mars
Gemessen. Die Achsneigung des Mars, ähnlich der der Erde, beschert dem Mars
vergleichbare jahreszeitliche Schwankungen. Sie ist der Winkel der Rotationsachse
des Planeten gegenüber seiner Bahnebene. [Reference 22](#reference-22)

### a♂ constant

Große Halbachse des Mars

Gemessen. Die große Halbachse der Bahn des Mars ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♂ constant

Bahnexzentrizität des Mars

Gemessen. Die Bahnexzentrizität des Mars, deutlich größer als die der Erde. Ist sie
von 0 verschieden, ist sie ein Maß dafür, wie stark die elliptische Bahn eines
Planeten von einem perfekten Kreis abweicht. [Reference 23](#reference-23)

### i♂ constant

Bahnneigung des Mars

Die Bahnneigung des Mars ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 23](#reference-23)

### Ω♂ constant

Länge des aufsteigenden Knotens des Mars
Die Länge des aufsteigenden Knotens des Mars ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Mars die
Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♂ constant

Argument des Perihels des Mars

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♂ constant

Umlaufzeit des Mars

Die siderische Umlaufzeit des Mars – die Zeit für einen vollständigen Umlauf um die
Sonne. Sie unterscheidet sich von der Rotationsperiode `Prot♂` (der Eigendrehung,
nahe einem Erdtag). Berechnet aus den Bahnelementen in Kapitel 38 von Meeus und mit
JPL Horizons gegengeprüft. Der gespeicherte Wert ist eine mittlere Umlaufzeit, die
als Näherung der anomalistischen Periode dient, welche die Wiederkehr der von
`T₀♂` gelieferten Periheldurchgänge bestimmt. [Reference 27](#reference-27) [Reference 23](#reference-23)

### T₀♂ constant

Zeitpunkt des Periheldurchgangs des Mars

Berechnet, nicht gespeichert: `T₀♂` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♂`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Die Umlaufzeit des Mars beträgt etwa 1,88 Jahre. [Reference 27](#reference-27)


## Jupiter constants

### GM♃ constant

Gravitationsparameter des Jupiter

Exakter Nominalwert (IAU 2015). Der Gravitationsparameter des Jupiter-Systems. Ein
von der IAU (2015) festgelegter exakter Nominalwert.
[Particle Data Group 2023](#particle-data-group-2023)

### M♃ constant

Masse des Jupiter

Die Masse des Jupiter, abgeleitet aus dem Gravitationsparameter `GM♃` und der
gemessenen Gravitationskonstante `G` als `GM♃/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Particle Data Group 2023](#particle-data-group-2023) [Reference 5](#reference-5)

### Req♃ constant

Äquatorradius des Jupiter

Exakter Nominalwert (IAU 2015). Der Äquatorradius des Jupiter. Ein von der IAU
(2015) festgelegter exakter Nominalwert. [Particle Data Group 2023](#particle-data-group-2023)

### Rp♃ constant

Polradius des Jupiter

Exakter Nominalwert (IAU 2015). Der Polradius des Jupiter. Ein von der IAU (2015)
festgelegter exakter Nominalwert. [Particle Data Group 2023](#particle-data-group-2023)

### f♃ constant

Abplattung des Jupiter

Aus Nominalwerten berechnet. Sie ist wegen seiner schnellen Rotation und seiner
gasförmigen Zusammensetzung die größte aller Planeten. Ist sie größer als 0,
beschreibt sie, wie stark ein Himmelskörper von einer perfekten Kugel abweicht und
ein „abgeplattetes Rotationsellipsoid“ bildet. [Particle Data Group 2023](#particle-data-group-2023)

### ρv♃ constant

Mittlere Dichte des Jupiter

Aus Nominalwerten berechnet. Die mittlere Dichte des Jupiter, wegen seiner
gasförmigen Zusammensetzung geringer als die von Wasser.
[Particle Data Group 2023](#particle-data-group-2023)

### g♃ constant

Oberflächenschwerebeschleunigung des Jupiter

Aus Nominalwerten berechnet. Die Oberflächenschwerebeschleunigung des Jupiter auf
der Druckhöhe von 1 bar. [Particle Data Group 2023](#particle-data-group-2023)

### Ve♃ constant

Fluchtgeschwindigkeit des Jupiter

Aus Nominalwerten berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Jupiter
zu lösen und nie zurückzukehren. [Particle Data Group 2023](#particle-data-group-2023)

### Prot♃ constant

Siderische Rotationsperiode des Jupiter

Gemessen. Die siderische Rotationsperiode des Jupiter ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt (System III, auf Grundlage der
Radioemissionen seiner Magnetosphäre). [Reference 22](#reference-22)

### ωrot♃ constant

Rotationswinkelgeschwindigkeit des Jupiter

Die siderische Rotationswinkelgeschwindigkeit des Jupiter, berechnet als
`2π/Prot♃` aus der siderischen Rotationsperiode (System III). Die Einheit ist
Radiant pro Sekunde (`r/s`). [Reference 22](#reference-22)

### ϵ♃ constant

Achsneigung des Jupiter

Gemessen. Die Achsneigung des Jupiter ist der Winkel der Rotationsachse des
Planeten gegenüber seiner Bahnebene. Sie ist im Vergleich zu der der Erde sehr
klein. [Reference 22](#reference-22)

### a♃ constant

Große Halbachse des Jupiter

Gemessen. Die große Halbachse der Bahn des Jupiter ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♃ constant

Bahnexzentrizität des Jupiter

Gemessen. Die Bahnexzentrizität des Jupiter. Ist sie von 0 verschieden, ist sie ein
Maß dafür, wie stark die elliptische Bahn eines Planeten von einem perfekten Kreis
abweicht. [Reference 23](#reference-23)

### i♃ constant

Bahnneigung des Jupiter

Die Bahnneigung des Jupiter ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 23](#reference-23)

### Ω♃ constant

Länge des aufsteigenden Knotens des Jupiter

Die Länge des aufsteigenden Knotens des Jupiter ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Jupiter
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♃ constant

Argument des Perihels des Jupiter

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♃ constant

Umlaufzeit des Jupiter

Die Umlaufzeit des Jupiter – die Zeit für einen vollständigen Umlauf um die Sonne
(etwa 11,86 Jahre). Sie unterscheidet sich von der Rotationsperiode `Prot♃` (der
Eigendrehung von ~10 h). Der Wert ist die anomalistische Periode (von Perihel zu
Perihel), berechnet nach Kapitel 38 von Meeus, welche die Wiederkehr der von `T₀♃`
gelieferten Periheldurchgänge bestimmt. [Reference 27](#reference-27)

### T₀♃ constant

Zeitpunkt des Periheldurchgangs des Jupiter

Berechnet, nicht gespeichert: `T₀♃` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♃`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Die Umlaufzeit des Jupiter beträgt etwa 11,86 Jahre. [Reference 27](#reference-27)


## Saturn constants

### GM♄ constant

Gravitationsparameter des Saturn

Gemessen. Der Gravitationsparameter des Saturn-Systems, gemessen durch
Funkverfolgung der Raumsonde Cassini. [Reference 4](#reference-4)

### M♄ constant

Masse des Saturn

Die Masse des Saturn, abgeleitet aus dem Gravitationsparameter `GM♄` und der
gemessenen Gravitationskonstante `G` als `GM♄/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req♄ constant

Äquatorradius des Saturn

Gemessen. Der Äquatorradius des Saturn auf der Druckhöhe von 1 bar.
[Reference 22](#reference-22)

### Rp♄ constant

Polradius des Saturn

Gemessen. Der Polradius des Saturn auf der Druckhöhe von 1 bar.
[Reference 22](#reference-22)

### f♄ constant

Abplattung des Saturn

Aus Messungen berechnet. Sie ist die zweitgrößte aller Planeten. Ist sie größer als
0, beschreibt sie, wie stark ein Himmelskörper von einer perfekten Kugel abweicht
und ein „abgeplattetes Rotationsellipsoid“ bildet. [Reference 22](#reference-22)

### ρv♄ constant

Mittlere Dichte des Saturn

Aus Messungen berechnet. Die mittlere Dichte des Saturn, die geringste aller
Planeten

und geringer als die von Wasser. [Reference 4](#reference-4) [Reference 22](#reference-22)

### g♄ constant

Oberflächenschwerebeschleunigung des Saturn

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Saturn auf der
Druckhöhe von 1 bar. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve♄ constant

Fluchtgeschwindigkeit des Saturn

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Saturn
zu lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot♄ constant

Siderische Rotationsperiode des Saturn

Gemessen. Die siderische Rotationsperiode des Saturn ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt (System III, auf Grundlage von
Funkmessungen der Sonde Cassini). [Reference 22](#reference-22)

### ωrot♄ constant

Rotationswinkelgeschwindigkeit des Saturn

Die siderische Rotationswinkelgeschwindigkeit des Saturn, berechnet als
`2π/Prot♄` aus der siderischen Rotationsperiode (System III). Die Einheit ist
Radiant pro Sekunde (`r/s`). [Reference 22](#reference-22)

### ϵ♄ constant

Achsneigung des Saturn

Gemessen. Die Achsneigung des Saturn, durch die seine Ringe von der Erde aus unter
wechselnden Winkeln erscheinen. Sie ist der Winkel der Rotationsachse des Planeten
gegenüber seiner Bahnebene. [Reference 22](#reference-22)

### a♄ constant

Große Halbachse des Saturn

Gemessen. Die große Halbachse der Bahn des Saturn ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♄ constant

Bahnexzentrizität des Saturn

Gemessen. Die Bahnexzentrizität des Saturn. Ist sie von 0 verschieden, ist sie ein
Maß dafür, wie stark die elliptische Bahn eines Planeten von einem perfekten Kreis
abweicht. [Reference 23](#reference-23)

### i♄ constant

Bahnneigung des Saturn

Die Bahnneigung des Saturn ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 23](#reference-23)

### Ω♄ constant

Länge des aufsteigenden Knotens des Saturn

Die Länge des aufsteigenden Knotens des Saturn ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Saturn
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♄ constant

Argument des Perihels des Saturn

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♄ constant

Umlaufzeit des Saturn

Die Umlaufzeit des Saturn – die Zeit für einen vollständigen Umlauf um die Sonne
(etwa 29,46 Jahre). Sie unterscheidet sich von der Rotationsperiode `Prot♄` (der
Eigendrehung von ~10,7 h). Der Wert ist die anomalistische Periode (von Perihel zu
Perihel), berechnet nach Kapitel 38 von Meeus, welche die Wiederkehr der von `T₀♄`
gelieferten Periheldurchgänge bestimmt. [Reference 27](#reference-27)

### T₀♄ constant

Zeitpunkt des Periheldurchgangs des Saturn

Berechnet, nicht gespeichert: `T₀♄` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♄`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Die Umlaufzeit des Saturn beträgt etwa 29,46 Jahre. [Reference 27](#reference-27)


## Uranus constants

### GM⛢ constant

Gravitationsparameter des Uranus

Gemessen. Der Gravitationsparameter des Uranus-Systems, gemessen durch
Funkverfolgung von Voyager 2. [Reference 4](#reference-4)

### M⛢ constant

Masse des Uranus

Die Masse des Uranus, abgeleitet aus dem Gravitationsparameter `GM⛢` und der
gemessenen Gravitationskonstante `G` als `GM⛢/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req⛢ constant

Äquatorradius des Uranus

Gemessen. Der Äquatorradius des Uranus, gemessen durch Voyager 2 und
Sternbedeckungen. [Reference 22](#reference-22)

### Rp⛢ constant

Polradius des Uranus

Gemessen. Der Polradius des Uranus. [Reference 22](#reference-22)

### f⛢ constant

Abplattung des Uranus

Aus Messungen berechnet. Ist sie größer als 0, beschreibt sie, wie stark ein
Himmelskörper von einer perfekten Kugel abweicht und ein „abgeplattetes
Rotationsellipsoid“ bildet. [Reference 22](#reference-22)

### ρv⛢ constant

Mittlere Dichte des Uranus

Aus Messungen berechnet. Die mittlere Dichte des Uranus, typisch für einen
Eisriesen. [Reference 4](#reference-4) [Reference 22](#reference-22)

### g⛢ constant

Oberflächenschwerebeschleunigung des Uranus

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Uranus auf der
Druckhöhe von 1 bar. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve⛢ constant

Fluchtgeschwindigkeit des Uranus

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Uranus
zu lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot⛢ constant

Siderische Rotationsperiode des Uranus

Gemessen. Die siderische Rotationsperiode des Uranus ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt. Uranus rotiert rückläufig
gegenüber seiner Bahnbewegung. [Reference 22](#reference-22)

### ωrot⛢ constant

Rotationswinkelgeschwindigkeit des Uranus

Die siderische Rotationswinkelgeschwindigkeit des Uranus, berechnet als `2π/Prot⛢`
aus der siderischen Rotationsperiode. Der Wert ist negativ, weil Uranus gegenüber
seiner Bahnbewegung rückläufig rotiert; die Unsicherheit verwendet den positiven
Betrag. Die Einheit ist Radiant pro Sekunde (`r/s`). [Reference 22](#reference-22)

### ϵ⛢ constant

Achsneigung des Uranus

Gemessen. Die Achsneigung des Uranus ist der Winkel der Rotationsachse des Planeten
gegenüber seiner Bahnebene. Seine extreme Schiefe (≈98°) bedeutet, dass er fast auf
der Seite liegend rotiert. [Reference 22](#reference-22)

### a⛢ constant

Große Halbachse des Uranus

Gemessen. Die große Halbachse der Bahn des Uranus ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e⛢ constant

Bahnexzentrizität des Uranus

Gemessen. Die Bahnexzentrizität des Uranus. Ist sie von 0 verschieden, ist sie ein
Maß dafür, wie stark die elliptische Bahn eines Planeten von einem perfekten Kreis
abweicht. [Reference 23](#reference-23)

### i⛢ constant

Bahnneigung des Uranus

Die Bahnneigung des Uranus ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 23](#reference-23)

### Ω⛢ constant

Länge des aufsteigenden Knotens des Uranus

Die Länge des aufsteigenden Knotens des Uranus ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Uranus
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω⛢ constant

Argument des Perihels des Uranus

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb⛢ constant

Umlaufzeit des Uranus

Die Umlaufzeit des Uranus – die Zeit für einen vollständigen Umlauf um die Sonne
(etwa 84 Jahre). Sie unterscheidet sich von der Rotationsperiode `Prot⛢` (der
Eigendrehung von ~17 h). Der Wert ist die anomalistische Periode (von Perihel zu
Perihel), berechnet nach Kapitel 38 von Meeus, welche die Wiederkehr der von `T₀⛢`
gelieferten Periheldurchgänge bestimmt. [Reference 27](#reference-27)

### T₀⛢ constant

Zeitpunkt des Periheldurchgangs des Uranus

Berechnet, nicht gespeichert: `T₀⛢` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb⛢`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Die Umlaufzeit des Uranus beträgt etwa 84 Jahre; das letzte Perihel war 1966, das
nächste ist um 2050, daher kann der gelieferte Wert Jahrzehnte zurückliegen.
[Reference 27](#reference-27)


## Neptune constants

### GM♆ constant

Gravitationsparameter des Neptun

Gemessen. Der Gravitationsparameter des Neptun-Systems, gemessen durch
Funkverfolgung von Voyager 2 und Astrometrie des Triton mit dem
Hubble-Weltraumteleskop. [Reference 4](#reference-4)

### M♆ constant

Masse des Neptun

Die Masse des Neptun, abgeleitet aus dem Gravitationsparameter `GM♆` und der
gemessenen Gravitationskonstante `G` als `GM♆/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req♆ constant

Äquatorradius des Neptun

Gemessen. Der Äquatorradius des Neptun, gemessen durch Voyager 2 und
Sternbedeckungen. [Reference 22](#reference-22)

### Rp♆ constant

Polradius des Neptun

Gemessen. Der Polradius des Neptun. [Reference 22](#reference-22)

### f♆ constant

Abplattung des Neptun

Aus Messungen berechnet. Ist sie größer als 0, beschreibt sie, wie stark ein
Himmelskörper von einer perfekten Kugel abweicht und ein „abgeplattetes
Rotationsellipsoid“ bildet. [Reference 22](#reference-22)

### ρv♆ constant

Mittlere Dichte des Neptun

Aus Messungen berechnet. Die mittlere Dichte des Neptun, typisch für einen
Eisriesen. [Reference 4](#reference-4) [Reference 22](#reference-22)

### g♆ constant

Oberflächenschwerebeschleunigung des Neptun

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Neptun auf der
Druckhöhe von 1 bar. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Ve♆ constant

Fluchtgeschwindigkeit des Neptun

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Neptun
zu lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 22](#reference-22)

### Prot♆ constant

Siderische Rotationsperiode des Neptun

Gemessen. Die siderische Rotationsperiode des Neptun ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt (System III, aus Funkmessungen
von Voyager 2). [Reference 22](#reference-22)

### ωrot♆ constant

Rotationswinkelgeschwindigkeit des Neptun

Die siderische Rotationswinkelgeschwindigkeit des Neptun, berechnet als
`2π/Prot♆` aus der siderischen Rotationsperiode (System III). Die Einheit ist
Radiant pro Sekunde (`r/s`). [Reference 22](#reference-22)

### ϵ♆ constant

Achsneigung des Neptun

Gemessen. Die Achsneigung des Neptun, vergleichbar mit der der Erde, ist der Winkel
der Rotationsachse des Planeten gegenüber seiner Bahnebene.
[Reference 22](#reference-22)

### a♆ constant

Große Halbachse des Neptun

Gemessen. Die große Halbachse der Bahn des Neptun ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♆ constant

Bahnexzentrizität des Neptun

Gemessen. Die Bahnexzentrizität des Neptun. Ist sie von 0 verschieden, ist sie ein
Maß dafür, wie stark die elliptische Bahn eines Planeten von einem perfekten Kreis
abweicht. [Reference 23](#reference-23)

### i♆ constant

Bahnneigung des Neptun

Die Bahnneigung des Neptun ist ein gemessener Winkel gegenüber der Ekliptikebene.
[Reference 23](#reference-23)

### Ω♆ constant

Länge des aufsteigenden Knotens des Neptun

Die Länge des aufsteigenden Knotens des Neptun ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Neptun
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♆ constant

Argument des Perihels des Neptun

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♆ constant

Umlaufzeit des Neptun

Die siderische Umlaufzeit des Neptun – die Zeit für einen vollständigen Umlauf um
die Sonne (etwa 165 Jahre). Sie unterscheidet sich von der Rotationsperiode `Prot♆`
(der Eigendrehung von ~16 h). Tabellierter siderischer Wert aus dem NASA Planetary
Fact Sheet, als Näherung der anomalistischen Periode verwendet, welche die
Wiederkehr der von `T₀♆` gelieferten Periheldurchgänge bestimmt.
[Reference 28](#reference-28)

### T₀♆ constant

Zeitpunkt des Periheldurchgangs des Neptun

Berechnet, nicht gespeichert: `T₀♆` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♆`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert, berechnet in der
Julianischen Tageszahl und mit `JDN→` in ein Datum umgewandelt. Neptun ist eine
bewusste Ausnahme von der Konvention „jüngstes vergangenes Perihel“: Sein
tatsächliches letztes Perihel (~1876) ist wenig aussagekräftig und schwer zu
belegen, daher ist Tp auf das nächste Perihel (2042-09-04) gesetzt. Da dieses Datum
in der Zukunft liegt, liefert das abrundende IFTE es unverändert und damit das
nützliche bevorstehende Datum. [Reference 4](#reference-4)


## Pluto constants

### GM♇ constant

Gravitationsparameter des Pluto

Gemessen. Der Gravitationsparameter des Pluto-Systems, gemessen durch
Funkverfolgung von New Horizons. [Reference 4](#reference-4)

### M♇ constant

Masse des Pluto

Die Masse des Pluto, abgeleitet aus dem Gravitationsparameter `GM♇` und der
gemessenen Gravitationskonstante `G` als `GM♇/G`. Die relative Unsicherheit wird
als `ⓇG` (der dominierende Term) geführt, sodass sich die Masse selbst korrigiert,
wann immer `G` aktualisiert wird. [Reference 4](#reference-4) [Reference 5](#reference-5)

### Req♇ constant

Äquatorradius des Pluto

Gemessen. Der Äquatorradius des Pluto, gemessen durch Bedeckungsbeobachtungen und
Aufnahmen von New Horizons. [Reference 26](#reference-26)

### Rp♇ constant

Polradius des Pluto

Gemessen. Der Polradius des Pluto. Pluto ist im Wesentlichen kugelförmig.
[Reference 26](#reference-26)

### f♇ constant

Abplattung des Pluto

Aus Messungen berechnet. Da Pluto kugelförmig ist, ist seine Abplattung praktisch
null. [Reference 26](#reference-26)

### ρv♇ constant

Mittlere Dichte des Pluto

Aus Messungen berechnet. Die mittlere Dichte des Pluto, vereinbar mit einer
Mischung aus Gestein und Eis. [Reference 4](#reference-4) [Reference 26](#reference-26)

### g♇ constant

Oberflächenschwerebeschleunigung des Pluto

Aus Messungen berechnet. Die Oberflächenschwerebeschleunigung des Pluto.
[Reference 4](#reference-4) [Reference 26](#reference-26)

### Ve♇ constant

Fluchtgeschwindigkeit des Pluto

Aus Messungen berechnet; sie gilt an der Oberfläche am Äquator. Sie ist die
Mindestgeschwindigkeit, die nötig ist, um sich von der Anziehungskraft des Pluto
zu lösen und nie zurückzukehren. [Reference 4](#reference-4) [Reference 26](#reference-26)

### Prot♇ constant

Siderische Rotationsperiode des Pluto

Gemessen. Die siderische Rotationsperiode des Pluto ist die tatsächliche Zeit, die
er für eine Drehung um 360° um seine Achse benötigt. Pluto rotiert rückläufig und
ist gebunden rotierend gegenüber seinem Mond Charon. [Reference 26](#reference-26)

### ωrot♇ constant

Rotationswinkelgeschwindigkeit des Pluto

Die siderische Rotationswinkelgeschwindigkeit des Pluto, berechnet als `2π/Prot♇`
aus der siderischen Rotationsperiode. Der Wert ist negativ, weil Pluto rückläufig
rotiert; die Unsicherheit verwendet den positiven Betrag. Die Einheit ist Radiant
pro Sekunde (`r/s`). [Reference 26](#reference-26)

### ϵ♇ constant

Achsneigung des Pluto

Gemessen. Die Achsneigung des Pluto ist der Winkel der Rotationsachse des Planeten
gegenüber seiner Bahnebene. [Reference 26](#reference-26)

### a♇ constant

Große Halbachse des Pluto

Gemessen. Die große Halbachse der Bahn des Pluto ist die halbe Länge des größten
Durchmessers der elliptischen Bahn und zugleich der mittlere Abstand von einem der
Brennpunkte zur Bahn. [Reference 23](#reference-23)

### e♇ constant

Bahnexzentrizität des Pluto

Gemessen. Die Bahnexzentrizität des Pluto, groß genug, um ihn nahe dem Perihel
innerhalb der Neptunbahn zu bringen. Ist sie von 0 verschieden, ist sie ein Maß
dafür, wie stark die elliptische Bahn eines Planeten von einem perfekten Kreis
abweicht. [Reference 23](#reference-23)

### i♇ constant

Bahnneigung des Pluto

Die Bahnneigung des Pluto ist ein gemessener Winkel gegenüber der Ekliptikebene;
sie ist die größte aller traditionell aufgeführten Körper des Sonnensystems.
[Reference 23](#reference-23)

### Ω♇ constant

Länge des aufsteigenden Knotens des Pluto

Die Länge des aufsteigenden Knotens des Pluto ist ein gemessener Winkel, der die
waagerechte Ausrichtung der Bahn angibt. Sie bezeichnet die Stelle, an der Pluto
die Bahnebene der Erde nach Norden hin durchquert. [Reference 23](#reference-23)

### ω♇ constant

Argument des Perihels des Pluto

Es ist der gemessene Winkel zwischen dem aufsteigenden Knoten (wo die Bahn die
Bezugsebene nach Norden hin kreuzt) und dem Perihel (dem sonnennächsten Punkt),
gemessen in Bewegungsrichtung. [Reference 23](#reference-23)

### Porb♇ constant

Umlaufzeit des Pluto

Die siderische Umlaufzeit des Pluto – die Zeit für einen vollständigen Umlauf um die
Sonne (etwa 248 Jahre). Sie unterscheidet sich von der Rotationsperiode `Prot♇`
(der Eigendrehung von ~6,4 Tagen). Tabellierter siderischer Wert aus dem NASA
Planetary Fact Sheet, als Näherung der anomalistischen Periode verwendet, welche die
Wiederkehr der von `T₀♇` gelieferten Periheldurchgänge bestimmt.
[Reference 28](#reference-28)

### T₀♇ constant

Zeitpunkt des Periheldurchgangs des Pluto

Berechnet, nicht gespeichert: `T₀♇` wertet einen Ausdruck (IFTE) aus, der von einem
Bezugs-Periheldurchgang (Tp) um ganze Umlaufzeiten (`Porb♇`) vorrückt und den
jüngsten Periheldurchgang am oder vor dem aktuellen Datum liefert. Die Rechnung
erfolgt in der Julianischen Tageszahl und wird mit `JDN→` in ein Datum umgewandelt.
Die Umlaufzeit des Pluto beträgt etwa 248 Jahre; das letzte Perihel war 1989
(5. September), das nächste ist um 2237, daher kann der gelieferte Wert Jahrzehnte
zurückliegen. [Reference 4](#reference-4)

## Sun constants

### M☉ constant

Sonnenmasse

Sie wird aus dem exakten nominellen Gravitationsparameter der Sonne `GM☉` und der
gemessenen Gravitationskonstante `G` abgeleitet. [Particle Data Group 2024](#particle-data-group-2024) [Particle Data Group 2023](#particle-data-group-2023) [Reference 5](#reference-5)

### GM☉ constant

Gravitationsparameter der Sonne

Er ist ein von der Internationalen Astronomischen Union festgelegter exakter
Nominalwert (IAU 2015, Resolution B3). [Particle Data Group 2023](#particle-data-group-2023)

### L☉ constant

Leuchtkraft der Sonne

Sie ist ein von der IAU (2015) festgelegter exakter Nominalwert.
[Particle Data Group 2023](#particle-data-group-2023)

### Req☉ constant

Äquatorradius der Sonne

Er ist ein von der IAU (2015) festgelegter exakter Nominalwert.
[Particle Data Group 2023](#particle-data-group-2023)

### Rp☉ constant

Polradius der Sonne

Er wird durch Helioseismologie und Beobachtungen der Randverdunkelung gemessen.
[Reference 18](#reference-18) [Reference 19](#reference-19)

### f☉ constant

Abplattung der Sonne

Die Abplattung der Sonne wird aus dem nominellen Äquatorradius und dem Messwert des
Polradius als `f☉=1−Rp☉/Req☉` berechnet. Ihre Unsicherheit ist von `♃Rp☉` geerbt.
Ist sie größer als 0, beschreibt sie, wie stark ein Himmelskörper von einer
perfekten Kugel abweicht und ein „abgeplattetes Rotationsellipsoid“ bildet.
[Reference 18](#reference-18) [Reference 19](#reference-19)

### ρv☉ constant

Mittlere Dichte der Sonne

Sie wird aus dem nominellen Gravitationsparameter `GM☉`, der
Gravitationskonstante `G` und dem Messwert der Sonnenradien berechnet.
[Particle Data Group 2023](#particle-data-group-2023)

### g☉ constant

Oberflächenschwerebeschleunigung der Sonne

Die Oberflächenschwerebeschleunigung der Sonne am Äquator wird aus `GM☉` und dem
Messwert des Äquatorradius `Req☉` berechnet. [Particle Data Group 2023](#particle-data-group-2023)

### Ve☉ constant

Fluchtgeschwindigkeit der Sonne

Die Fluchtgeschwindigkeit der Sonne an der Oberfläche am Äquator wird aus `GM☉`
und dem Messwert der Sonnenradien berechnet. Sie ist die Mindestgeschwindigkeit,
die nötig ist, um sich von der Anziehungskraft der Sonne zu lösen und nie
zurückzukehren. [Particle Data Group 2023](#particle-data-group-2023)

### Prot☉ constant

Siderische Rotationsperiode der Sonne

Die siderische Rotationsperiode der Sonne am Äquator (System I) wird durch
Verfolgung von Oberflächenmerkmalen mit Doppler-Techniken gemessen. Sie ist die
tatsächliche Zeit, die sie für eine Drehung um 360° um ihre Achse benötigt.
[Reference 20](#reference-20) [Reference 21](#reference-21)


### ωrot☉ constant

Rotationswinkelgeschwindigkeit der Sonne

Die siderische Rotationswinkelgeschwindigkeit der Sonne am Äquator (System I),
berechnet als `2π/Prot☉` aus der siderischen Rotationsperiode. Die Einheit ist
Radiant pro Sekunde (`r/s`). [Reference 20](#reference-20) [Reference 21](#reference-21)

## Cosmology constants

### Λ constant

Kosmologische Konstante

Sie stellt die gemessene Energiedichte des leeren Raums (Dunkle Energie) in
Einsteins Feldgleichungen dar. Ihr Wert wird aus Beobachtungen der großräumigen
Struktur und der Expansion des Universums abgeleitet. [Planck 2020](#planck-2020) [Particle Data Group 2024](#particle-data-group-2024)

### H₀ constant

Hubble-Konstante

Sie ist die gemessene gegenwärtige Expansionsrate des Universums, ausgedrückt in
`km/(s·Mpc)`. Ihr Wert wird aus Beobachtungen des kosmischen
Mikrowellenhintergrunds und von Supernovae vom Typ Ia gemessen.
[Planck 2020](#planck-2020)

### ωb constant

Dichteparameter der Baryonen

Sie ist die gemessene physikalische Dichte der baryonischen (gewöhnlichen) Materie
im Universum, gemessen aus dem Leistungsspektrum des kosmischen
Mikrowellenhintergrunds. [Planck 2020](#planck-2020)

### ωc constant

Dichteparameter der Dunklen Materie

Sie ist die gemessene physikalische Dichte der kalten Dunklen Materie im Universum,
gemessen aus dem Leistungsspektrum des kosmischen Mikrowellenhintergrunds.
[Planck 2020](#planck-2020)

### 100θ* constant

Akustische Skala des CMB

Die akustische Skala des CMB entspricht dem Hundertfachen der Winkelgröße des
Schallhorizonts bei der Rekombination, gemessen aus der Lage des ersten akustischen
Maximums im Leistungsspektrum des CMB. [Planck 2020](#planck-2020)

### τr constant

Optische Tiefe der Reionisation

Sie ist die gemessene integrierte optische Tiefe für Thomson-Streuung aus der
Epoche der Reionisation, gemessen aus dem Polarisationsspektrum des CMB.
[Planck 2020](#planck-2020)

### ns constant

Skalarer Spektralindex

Er ist die gemessene Neigung des primordialen Leistungsspektrums der
Dichteschwankungen, wobei ns=1 einem skaleninvarianten Harrison-Zeldovich-Spektrum
entspricht. [Planck 2020](#planck-2020)

### (ln(10¹⁰As)) constant

Amplitude des Leistungsspektrums

Gemessene Amplitude des primordialen Leistungsspektrums. Der Logarithmus der
Amplitude des skalaren Leistungsspektrums, normiert auf eine Bezugsskala von
`0.05 Mpc⁻¹`. [Planck 2020](#planck-2020)

### MG constant

Gesamtmasse der Milchstraße

Gemessene Gesamtmasse der Milchstraße, einschließlich der baryonischen und der
Dunkle-Materie-Anteile, geschätzt aus der Sternkinematik und der Dynamik von
Satellitengalaxien. [Reference 8](#reference-8) [Reference 9](#reference-9) [Reference 10](#reference-10)

### fDMG constant

Anteil der Dunklen Materie in der Milchstraße

Gemessener Anteil der Dunklen Materie in der Milchstraße. Geschätzt aus
Rotationskurven, der Dynamik von Satellitengalaxien und dem Gravitationslinseneffekt.
[Reference 9](#reference-9) [Reference 32](#reference-32)

### RG constant

Radius der Scheibe der Milchstraße

Messwert des Äquatorradius der Scheibe der Milchstraße, geschätzt aus
Sternzählungen und kinematischen Modellen. [Reference 8](#reference-8) [Reference 9](#reference-9)

### D●SgrA* constant

Entfernung zu Sgr A*

Gemessene Entfernung von der Sonne zum Schwarzen Loch Sagittarius A* im
galaktischen Zentrum, gemessen durch Beobachtung von Sternbahnen mit dem
Instrument GRAVITY. [Reference 6](#reference-6) [Reference 7](#reference-7)

### R●SgrA* constant

Schwarzschild-Radius von Sgr A*

Gemessener Schwarzschild-Radius des Schwarzen Lochs Sagittarius A*, abgeleitet aus
seiner Massenmessung durch die Kollaboration Event Horizon Telescope.
[Reference 7](#reference-7)

### M●SgrA* constant

Masse des Schwarzen Lochs Sgr A*

Gemessene Masse des supermassereichen Schwarzen Lochs Sagittarius A* im
galaktischen Zentrum, gemessen aus den Bahnen von Sternen in seiner unmittelbaren
Umgebung. [Reference 7](#reference-7)

### MNGC224 constant

Gesamtmasse der Andromedagalaxie

Messwert der Gesamtmasse der Andromedagalaxie (M31, NGC 224), einschließlich der
Dunklen Materie, geschätzt aus der Kinematik von Satellitengalaxien und
gravitativen Zeitargumenten (Timing Argument). [Reference 35](#reference-35) [Reference 36](#reference-36)

### fDMNGC224 constant

Anteil der Dunklen Materie in der Andromedagalaxie

Gemessener Anteil der Dunklen Materie in der Andromedagalaxie (M31), geschätzt aus
der dynamischen Modellierung ihres Halos. [Reference 31](#reference-31) [Reference 35](#reference-35)

### RNGC224 constant

Radius der Scheibe der Andromedagalaxie

Messwert des mittleren Äquatorradius der Andromedagalaxie (M31), geschätzt aus
Durchmusterungen der Sternpopulationen. [Reference 34](#reference-34)

### DNGC224 constant

Entfernung zur Andromedagalaxie

Messwert der mittleren Entfernung von der Milchstraße zur Andromedagalaxie (M31),
gemessen mithilfe von Cepheiden und der Spitze des Roten-Riesen-Asts.
[Reference 29](#reference-29)

### GM★Vega constant

Gravitationsparameter der Wega

Messwert des Gravitationsparameters des Sterns Wega (Masse mal
Gravitationskonstante `G`). Gemessen durch Interferometrie und Spektralanalyse.
[Reference 13](#reference-13) [Reference 14](#reference-14)

### L★Vega constant

Leuchtkraft der Wega

Gemessene Leuchtkraft des Sterns Wega, die in der Stellarastronomie als
photometrischer Referenzstandard dient. [Reference 13](#reference-13) [Reference 14](#reference-14)



## Materials constants

## A. GASE (bei `StdT = 273.15 K = 0°C`, `StdP = 101.325 kPa`)
  Parameter: `ρv`, `n*`, `cp`, `cv`, `γ`, `R`, `ε`, `μ`, `ρ`, `Ed`
   *: wo relevant
  `γ = cp/cv` und `R = cp − cv` gelten nur für Gase.
  `γ` wird für zweiatomige Gase als Rechnung `cp/cv` angegeben.
  `R` wird für alle Gase als Rechnung `cp-cv` angegeben.

## Dry Air constants

Gas

### ρvAir constant

Dichte trockener Luft

Gemessen. Volumetrische Dichte trockener Luft bei Standardtemperatur (0 °C) und
Standarddruck (101,325 kPa).
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### nAir constant

Brechungsindex trockener Luft

Gemessen. Brechungsindex trockener Luft bei 589 nm (Natrium-D-Linie), 0 °C, 1 atm.
Schwankt leicht mit Luftfeuchtigkeit und CO2-Gehalt.
[Materials 2](#materials-2)

### cpAir constant

Spezifische Wärmekapazität cp trockener Luft

Gemessen. Spezifische Wärmekapazität trockener Luft bei konstantem Druck bei 300 K.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### cvAir constant

Spezifische Wärmekapazität cv trockener Luft

Spezifische Wärmekapazität trockener Luft bei konstantem Volumen, berechnet als
`cpAir − RAir`.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### γAir constant

Isentropenexponent trockener Luft

Aus Messungen berechnet. Isentropenexponent (Verhältnis der Wärmekapazitäten)
trockener Luft, `γ=cp/cv`, bei 300 K.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### RAir constant

Spezifische Gaskonstante trockener Luft

Exakte Rechnung: `R/M_Air`. Spezifische Gaskonstante trockener Luft,
`RAir=R/M_Air`, wobei `M_Air=28.9647 g/mol`. [Materials 1](#materials-1)

### εAir constant

Elektrische Permittivität trockener Luft

Gemessen. Elektrische Permittivität trockener Luft bei STP. Die relative
Permittivität `εr≈1.000536` liegt sehr nahe an der elektrischen Feldkonstante `ε0`.
Sie ist ein Maß dafür, wie dicht sich ein elektrisches Feld als Reaktion auf
elektrische Ladungen ausbilden „darf“.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### μAir constant

Magnetische Permeabilität trockener Luft

Gemessen. Magnetische Permeabilität trockener Luft bei STP. Die relative
Permeabilität `μr≈1.0000004` ist im Wesentlichen identisch mit `μ0`. Sie gibt die
Stärke des von einem elektrischen Strom erzeugten Magnetfelds an.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### ρAir constant

Spezifischer Widerstand trockener Luft

Gemessen. Spezifischer elektrischer Widerstand trockener Luft bei STP. Trockene
Luft ist ein hervorragender Isolator; der spezifische Widerstand reicht je nach
Ionisationsgrad von 10¹³ bis 10¹⁶ Ω·m. Er gibt an, wie stark ein Material dem
Fluss elektrischen Stroms entgegenwirkt.
[Materials 1](#materials-1)
[Materials 2](#materials-2)

### EdAir constant

Durchschlagfestigkeit trockener Luft

Gemessen. Elektrische Durchschlagfeldstärke trockener Luft bei STP. Oberhalb dieser
Schwelle kommt es in trockener Luft zur Lawinenionisation (Blitz,
Funkenentladung).
[Materials 1](#materials-1)
[Materials 2](#materials-2)

## N2 constants

Gas

### ρvN2 constant

Dichte von Distickstoff N2

Gemessen. Volumetrische Dichte von Distickstoff (N2) bei `0°C`, `101.325 kPa`.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cpN2 constant

Spezifische Wärmekapazität cp von Distickstoff N2

Gemessen. Spezifische Wärmekapazität von N2 bei konstantem Druck.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cvN2 constant

Spezifische Wärmekapazität cv von Distickstoff N2

Gemessen. Spezifische Wärmekapazität von N2 bei konstantem Volumen.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### γN2 constant

Isentropenexponent von Distickstoff N2

Gemessen. Isentropenexponent von N2, γ=cp/cv.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### RN2 constant

Spezifische Gaskonstante von Distickstoff N2

Exakte Rechnung: `R/M_N2`. Spezifische Gaskonstante von N2, `RN2=R/M_N2`, wobei
`M_N2=28.014 g/mol`. [Materials 2](#materials-2)

### εN2 constant

Elektrische Permittivität von N2

Gemessen. Elektrische Permittivität von N2 bei STP. Relative Permittivität
`εr≈1.000580`; N2 wird häufig als Isoliergas in Hochspannungsanlagen verwendet. Sie
ist ein Maß dafür, wie dicht sich ein elektrisches Feld als Reaktion auf elektrische
Ladungen ausbilden „darf“. [Materials 2](#materials-2)

### μN2 constant

Magnetische Permeabilität von N2

Gemessen. Magnetische Permeabilität von N2 bei STP. Diamagnetisch mit
`μr≈1.0000000`, im Wesentlichen gleich `μ0`. Sie gibt die Stärke des von einem
elektrischen Strom erzeugten Magnetfelds an. [Materials 2](#materials-2)

### ρN2 constant

Spezifischer Widerstand von N2

Gemessen. Spezifischer elektrischer Widerstand von trockenem N2 bei STP.
Hervorragender Isolator, der in gespülten elektrischen Gehäusen verwendet wird. Er
gibt an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 2](#materials-2)

### EdN2 constant

Durchschlagfestigkeit von N2

Gemessen. Elektrische Durchschlagfeldstärke von N2 bei STP. Etwas höher als die
trockener Luft; bevorzugt für die Hochspannungsisolierung. Sie ist die
elektrische Feldstärke, oberhalb derer eine Lawinenionisation auftritt.
[Materials 2](#materials-2)

## O2 constants

Gas

### ρvO2 constant

Dichte von Disauerstoff O2

Gemessen. Volumetrische Dichte von Disauerstoff (O2) bei `0°C`, `101.325 kPa`.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cpO2 constant

Spezifische Wärmekapazität cp von Disauerstoff O2

Gemessen. Spezifische Wärmekapazität von O2 bei konstantem Druck.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cvO2 constant

Spezifische Wärmekapazität cv von Disauerstoff O2

Gemessen. Spezifische Wärmekapazität von O2 bei konstantem Volumen.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### γO2 constant

Isentropenexponent von Disauerstoff O2

Gemessen. Isentropenexponent von O2, `γ=cp/cv`, bei `300 K`.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### RO2 constant

Spezifische Gaskonstante von Disauerstoff O2

Exakte Rechnung: `R/M_O2`. Spezifische Gaskonstante von O2, `RO2=R/M_O2`, wobei
`M_O2=31.999 g/mol`. [Materials 2](#materials-2)

### εO2 constant

Elektrische Permittivität von O2

Gemessen. Elektrische Permittivität von O2 bei STP. Relative Permittivität
`εr≈1.000530`, vergleichbar mit N2. Sie ist ein Maß dafür, wie dicht sich ein
elektrisches Feld als Reaktion auf elektrische Ladungen ausbilden „darf“.
[Materials 2](#materials-2)

### μO2 constant

Magnetische Permeabilität von O2

Gemessen. Magnetische Permeabilität von O2 bei STP. Paramagnetisch mit
`μr≈1.0000019` wegen seiner ungepaarten Elektronen. Sie gibt die Stärke des von
einem elektrischen Strom erzeugten Magnetfelds an. [Materials 2](#materials-2)

### ρO2 constant

Spezifischer Widerstand von O2

Gemessen. Spezifischer elektrischer Widerstand von trockenem O2 bei STP. Unter
Standardbedingungen ein guter Isolator. Er gibt an, wie stark ein Material dem
Fluss elektrischen Stroms entgegenwirkt. [Materials 2](#materials-2)

### EdO2 constant

Durchschlagfestigkeit von O2

Gemessen. Elektrische Durchschlagfeldstärke von O2 bei STP. Etwas geringer als die
von N2. [Materials 2](#materials-2)

## Argon constants

Gas

### ρvAr constant

Dichte von Argon

Gemessen. Volumetrische Dichte von Argon (Ar) bei `0°C`, `101.325 kPa`.
[Materials 2](#materials-2)

### cpAr constant

Spezifische Wärmekapazität cp von Argon

Exakte Rechnung: `(5/2)·R/M_Ar` (einatomiges ideales Gas). Spezifische
Wärmekapazität von Argon bei konstantem Druck. [Materials 2](#materials-2)

### cvAr constant

Spezifische Wärmekapazität cv von Argon

Spezifische Wärmekapazität von Argon bei konstantem Volumen. Für ein einatomiges
ideales Gas exakt `(3/2)·R/M_Ar`. [Materials 2](#materials-2)

### γAr constant

Isentropenexponent von Argon

Isentropenexponent von Argon. Für jedes einatomige ideale Gas exakt `5/3`.
[Materials 2](#materials-2)

### RAr constant

Spezifische Gaskonstante von Argon

Exakte Rechnung. Spezifische Gaskonstante von Argon, `RAr=R/M_Ar`, wobei
`M_Ar=39.948 g/mol`. [Materials 2](#materials-2)

### εAr constant

Elektrische Permittivität von Ar

Gemessen. Elektrische Permittivität von Ar bei STP. Relative Permittivität
`εr≈1.000516`; als inertes dielektrisches Medium verwendet. Sie ist ein Maß dafür,
wie dicht sich ein elektrisches Feld als Reaktion auf elektrische Ladungen ausbilden
„darf“. [Materials 2](#materials-2)

### μAr constant

Magnetische Permeabilität von Ar

Gemessen. Magnetische Permeabilität von Ar bei STP. Diamagnetisch mit
`μr≈1.0000000`, im Wesentlichen gleich `μ0`. Sie gibt die Stärke des von einem
elektrischen Strom erzeugten Magnetfelds an. [Materials 2](#materials-2)

### ρAr constant

Spezifischer Widerstand von Ar

Gemessen. Spezifischer elektrischer Widerstand von Argon bei STP. Hervorragender
Isolator; verwendet in der Plasmaphysik und in dielektrischen Untersuchungen. Er
gibt an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 2](#materials-2)

### EdAr constant

Durchschlagfestigkeit von Ar

Gemessen. Elektrische Durchschlagfeldstärke von Argon bei STP. Geringer als die von
Luft, da polare Moleküle fehlen. [Materials 2](#materials-2)

## CO2 constants

Gas

### ρvCO2 constant

Dichte von Kohlendioxid CO2

Gemessen. Volumetrische Dichte von Kohlendioxid (CO2) bei `0°C`, `101.325 kPa`.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cpCO2 constant

Spezifische Wärmekapazität cp von Kohlendioxid CO2

Gemessen. Spezifische Wärmekapazität von CO2 bei konstantem Druck bei `300 K`.
Stark temperaturabhängig.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### cvCO2 constant

Spezifische Wärmekapazität cv von Kohlendioxid CO2

Gemessen. Spezifische Wärmekapazität von CO2 bei konstantem Volumen bei `300 K`.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### γCO2 constant

Isentropenexponent von Kohlendioxid CO2

Gemessen. Isentropenexponent von CO2 bei `300 K`. Wegen seiner zusätzlichen
Schwingungsfreiheitsgrade geringer als bei zweiatomigen Gasen.
[Materials 2](#materials-2)
[Materials 3](#materials-3)


### RCO2 constant

Spezifische Gaskonstante von Kohlendioxid CO2

Exakte Rechnung. Spezifische Gaskonstante von CO2, `RCO2=R/M_CO2`, wobei
`M_CO2=44.010 g/mol`. [Materials 2](#materials-2)

### εCO2 constant

Elektrische Permittivität von CO2

Gemessen. Elektrische Permittivität von CO2 bei STP. Relative Permittivität
`εr≈1.000921`, wegen des Quadrupolmoments von CO2 etwas höher als bei N2 und Ar.
Sie ist ein Maß dafür, wie dicht sich ein elektrisches Feld als Reaktion auf
elektrische Ladungen ausbilden „darf“.
[Materials 2](#materials-2)
[Materials 3](#materials-3)

### μCO2 constant

Magnetische Permeabilität von CO2

Gemessen. Magnetische Permeabilität von CO2 bei STP. Diamagnetisch mit
`μr≈1.0000000`, im Wesentlichen gleich `μ0`. Sie gibt die Stärke des von einem
elektrischen Strom erzeugten Magnetfelds an. [Materials 2](#materials-2)

### ρCO2 constant

Spezifischer Widerstand von CO2

Gemessen. Spezifischer elektrischer Widerstand von CO2 bei STP. Geringer als bei N2
und Ar; manchmal als Lichtbogenlöschmedium in Leistungsschaltern verwendet. Er gibt
an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 2](#materials-2)

### EdCO2 constant

Durchschlagfestigkeit von CO2

Gemessen. Elektrische Durchschlagfeldstärke von CO2 bei STP. Vergleichbar mit der
trockener Luft. [Materials 2](#materials-2)


## B. FLÜSSIGKEITEN (`T = 293.15 K = 0°C`, `StdP = 101.325 kPa`)
  Parameter: `ρv`, `n`, `cp`, `ρ`
  Für Flüssigkeiten gilt: `cv ≈ `cp (Unterschied < 1 %), `γ ≈ 1`, `R = cp - cv ≈ 0`.
  Diese Parameter werden daher für Flüssigkeiten nicht aufgeführt.

## H2O constants

Flüssigkeit

### ρvH2O constant

Dichte von flüssigem Wasser

Gemessen (IAPWS-IF97). Volumetrische Dichte von flüssigem Wasser bei `20°C`,
`101.325 kPa`. [Materials 4](#materials-4)
[Materials 2](#materials-2)

### nH2O constant

Brechungsindex von flüssigem Wasser

Gemessen. Brechungsindex von flüssigem Wasser bei `589 nm` (Natrium-D-Linie),
`20°C`. [Materials 4](#materials-4)

### cpH2O constant

Spezifische Wärmekapazität cp von flüssigem Wasser

Gemessen (IAPWS-IF97). Spezifische Wärmekapazität von flüssigem Wasser bei
konstantem Druck bei `20°C`. Nahe ihrem Minimalwert im Bereich `0–100°C`.
[Materials 4](#materials-4)
[Materials 2](#materials-2)

### ρH2O constant

Spezifischer Widerstand von flüssigem Wasser

Gemessen. Spezifischer elektrischer Widerstand von Reinstwasser bei `25°C`. Der
Wert `1.8×10⁵ Ω·m (18 MΩ·cm)` ist das theoretische Maximum für reines Wasser. Er
gibt an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 4](#materials-4) [Materials 2](#materials-2)


## C. FESTSTOFFE (`T = 293.15 K = 20°C`, `StdP = 101.325 kPa`)
  Parameter: `ρv`, `n`, `cp`, `ε`, `ρ*`, `Ed*`  * wo relevant

## C1. Werkstoffe für Lichtwellenleiter und Wellenleiter

## Silicon constants

Dielektrikum

### ρvSi constant

Dichte von kristallinem Silizium

Gemessen. Volumetrische Dichte von kristallinem Silizium, der Grundlage der
modernen Mikroelektronik und einem wichtigen Werkstoff der Infrarot-Photonik.
[Materials 10](#materials-10) [Materials 11](#materials-11)

### nSi constant

Brechungsindex von kristallinem Silizium

Gemessen (Silizium ist nur für `λ > 1.1 µm` transparent). Brechungsindex von
kristallinem Silizium bei `1150 nm`, `20°C`. [Materials 11](#materials-11)

### cpSi constant

Spezifische Wärmekapazität von Silizium

Gemessen. Spezifische Wärmekapazität von kristallinem Silizium bei `300 K`.
[Materials 10](#materials-10)

### εsi constant

Dielektrizitätskonstante von Silizium

Exakte Konvention. Dielektrizitätskonstante von Silizium. Die relative Permittivität
misst, wie gut ein angelegtes elektrisches Feld das Material im Vergleich zum
Vakuum durchdringt. Hat konventionsgemäß einen exakten Wert. [HP50g Manual]

### ρSi constant

Spezifischer Widerstand von kristallinem Silizium

Gemessen. Spezifischer elektrischer Widerstand von intrinsischem kristallinem
Silizium bei `300 K`. Halbleiter; der spezifische Widerstand schwankt je nach
Dotierung über viele Größenordnungen. Er gibt an, wie stark ein Material dem Fluss
elektrischen Stroms entgegenwirkt. [Materials 10](#materials-10) [Materials 11](#materials-11)

## SiO2 constants

Dielektrikum

### ρvSiO2 constant

Dichte von Quarzglas

Gemessen. Volumetrische Dichte von amorphem Quarzglas (glasartigem SiO2), dem
Hauptwerkstoff für Standard-Lichtwellenleiter. [Materials 7](#materials-7)

### nSiO2 constant

Brechungsindex von Quarzglas

Gemessen (Sellmeier-Anpassung nach Malitson 1965). Brechungsindex von Quarzglas bei
`589.3 nm` (Natrium-D-Linie), `20°C`. Der mit Sellmeier kalibrierte Wert von
Malitson (1965) ist die Standardreferenz für die Auslegung von Lichtwellenleitern.
[Materials 5](#materials-5)

### cpSiO2 constant

Spezifische Wärmekapazität von Quarzglas

Gemessen. Spezifische Wärmekapazität von Quarzglas bei `20°C`.
[Materials 7](#materials-7)

### εox constant

Dielektrizitätskonstante von SiO2

Exakte Konvention. Dielektrizitätskonstante von SiO2 (Siliziumdioxid). Die relative
Permittivität von thermisch gewachsenem oder abgeschiedenem Siliziumdioxid, verwendet
in der Modellierung von MOS-Bauelementen. Hat konventionsgemäß einen exakten Wert.
Sie misst, wie gut ein angelegtes elektrisches Feld das Material im Vergleich zum
Vakuum durchdringt. [HP50g Manual]

### ρSiO2 constant

Spezifischer Widerstand von Quarzglas

Gemessen. Spezifischer elektrischer Widerstand von Quarzglas bei `20°C`. Einer der
besten festen Isolatoren; verwendet für Hochspannungsisolierung und in MEMS. Er gibt
an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 7](#materials-7)

### EdSiO2 constant

Durchschlagfestigkeit von Quarzglas

Gemessen. Elektrische Durchschlagfeldstärke von Quarzglas. Sehr hoch; SiO2 ist das
Standard-Gate-Dielektrikum der MOSFET-Technik. [Materials 7](#materials-7)

## GeO2 constants

Dielektrikum

### ρvGeO2 constant

Dichte von Germanatglas

Gemessen. Volumetrische Dichte von Germanatglas (GeO2), das als Dotierstoff im Kern
von Standard-Einmoden-Lichtwellenleitern verwendet wird, um den Brechungsindex zu
erhöhen. [Materials 8](#materials-8) [Materials 9](#materials-9)

### nGeO2 constant

Brechungsindex von Germanatglas

Gemessen. Brechungsindex von reinem GeO2-Glas bei `589 nm`, `20°C`. Der
tatsächliche Kernindex eines dotierten Lichtwellenleiters wird zwischen nSiO2 und
nGeO2 interpoliert. [Materials 8](#materials-8)

### cpGeO2 constant

Spezifische Wärmekapazität von Germanatglas

Gemessen. Spezifische Wärmekapazität von Germanatglas. [Materials 9](#materials-9)

### ρGeO2 constant

Spezifischer Widerstand von Germanatglas

Gemessen. Spezifischer elektrischer Widerstand von reinem GeO2-Glas bei `20°C`.
Geringer als bei Quarzglas, aber immer noch ein hervorragender Isolator. Er gibt
an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 9](#materials-9)

### EdGeO2 constant

Durchschlagfestigkeit von Germanatglas

Gemessen. Elektrische Durchschlagfeldstärke von GeO2-Glas. Ähnliche Größenordnung
wie bei SiO2; schwankt mit der Reinheit. [Materials 9](#materials-9)

## Si3N4 constants

Dielektrikum

### ρvSi3N4 constant

Dichte von Siliziumnitrid

Gemessen. Volumetrische Dichte von per LPCVD abgeschiedenem Siliziumnitrid
(Si3N4), der Standardplattform für integrierte photonische Wellenleiter.
[Materials 18](#materials-18) [Materials 19](#materials-19)

### nSi3N4 constant

Brechungsindex von LPCVD-Si3N4

Gemessen; hängt von den Abscheidebedingungen ab. Brechungsindex von LPCVD-Si3N4
bei `633 nm` (He-Ne-Laser), `20°C`. Der Wert hängt von den Abscheidebedingungen
und der Stöchiometrie ab. [Materials 18](#materials-18)

### cpSi3N4 constant

Spezifische Wärmekapazität von Si3N4

Gemessen. Spezifische Wärmekapazität von Siliziumnitrid. [Materials 19](#materials-19)

### ρSi3N4 constant

Spezifischer Widerstand von Si3N4

Gemessen. Spezifischer elektrischer Widerstand von LPCVD-Si3N4 bei `20°C`.
Hervorragender Isolator, verwendet für Passivierungs- und Ätzstoppschichten in
integrierten Schaltungen. Er gibt an, wie stark ein Material dem Fluss elektrischen
Stroms entgegenwirkt. [Materials 19](#materials-19)

### EdSi3N4 constant

Durchschlagfestigkeit von Si3N4

Gemessen. Elektrische Durchschlagfeldstärke dünner Si3N4-Schichten. Höher als bei
SiO2; als Speicherdielektrikum in SONOS-Flash-Speichern verwendet.
[Materials 19](#materials-19)


## C2. Optische Referenzgläser

## BK7 Glass constants

Dielektrikum

### ρvBK7 constant

Dichte von Schott-BK7-Glas

Gemessen. Volumetrische Dichte des Borosilikatglases Schott BK7, des am weitesten
verbreiteten optischen Glases für Optiken im sichtbaren Bereich.
[Materials 15](#materials-15)

### nBK7 constant

Brechungsindex von Schott-BK7-Glas

Gemessen (Nennwert nd laut Schott-Katalog). Brechungsindex von Schott BK7 bei
`589.3 nm` (Natrium-d-Linie), `20°C`. Dies ist der in der optischen Auslegung
verwendete Nennwert nd. [Materials 15](#materials-15)

### cpBK7 constant

Spezifische Wärmekapazität von BK7-Glas

Gemessen. Spezifische Wärmekapazität von BK7-Glas. [Materials 15](#materials-15)

### ρBK7 constant

Spezifischer Widerstand von BK7-Glas

Gemessen. Spezifischer elektrischer Widerstand von BK7-Borosilikatglas bei `20°C`.
Verwendet in optischen Hochspannungsisolatoren. Er gibt an, wie stark ein Material
dem Fluss elektrischen Stroms entgegenwirkt. [Materials 15](#materials-15)

### EdBK7 constant

Durchschlagfestigkeit von BK7-Glas

Gemessen. Elektrische Durchschlagfeldstärke von BK7-Glas. Wegen seiner amorphen
Mikrostruktur geringer als bei kristallinen Dielektrika. [Materials 15](#materials-15)


## C3. Optische Kristalle (UV und IR)

## Al2O3 Sapphire constants

Dielektrikum

### ρvAl2O3 constant

Dichte von Saphir

Gemessen. Volumetrische Dichte von einkristallinem Saphir (Alpha-Al2O3), verwendet
für Fenster vom UV bis zum IR, Substrate und Hochleistungs-Laserstäbe.
[Materials 16](#materials-16)

### nAl2O3 constant

Ordentlicher Brechungsindex von Saphir

Gemessen (ordentliche Achse; doppelbrechender Werkstoff). Ordentlicher
Brechungsindex von Saphir bei `589 nm`, `20°C`. Saphir ist doppelbrechend; der
außerordentliche Index ist etwas höher. [Materials 16](#materials-16)

### cpAl2O3 constant

Spezifische Wärmekapazität von Saphir

Gemessen. Spezifische Wärmekapazität von Saphir bei `300 K`.
[Materials 16](#materials-16) [Materials 2](#materials-2)

### ρAl2O3 constant

Spezifischer Widerstand von Saphir

Gemessen. Spezifischer elektrischer Widerstand von einkristallinem Saphir bei
`20°C`. Eines der besten isolierenden Substrate; verwendet in der Leistungselektronik
und für HF-Substrate. Er gibt an, wie stark ein Material dem Fluss elektrischen
Stroms entgegenwirkt. [Materials 16](#materials-16)

### EdAl2O3 constant

Durchschlagfestigkeit von Saphir

Gemessen. Elektrische Durchschlagfeldstärke von Saphir. Hohe Festigkeit; ermöglicht
den Einsatz in Hochfeldkondensatoren und Mikrowellenbauteilen.
[Materials 16](#materials-16)

## CaF2 constants

Dielektrikum

### ρvCaF2 constant

Dichte von Calciumfluorid

Gemessen. Volumetrische Dichte von Calciumfluorid (CaF2), einem Schlüsselwerkstoff
für Optiken im tiefen Ultraviolett (Excimer-Lithografie bei `193` nm) und für
Infrarotfenster. [Materials 17](#materials-17) [Materials 15](#materials-15)

### nCaF2 constant

Brechungsindex von CaF2

Gemessen. Brechungsindex von CaF2 bei `589 nm`, `20°C`. CaF2 ist von `130 nm` bis
`10 µm` transparent und daher über einen sehr breiten Spektralbereich nützlich.
[Materials 17](#materials-17)

### cpCaF2 constant

Spezifische Wärmekapazität von CaF2

Gemessen. Spezifische Wärmekapazität von Calciumfluorid. [Materials 15](#materials-15)

### ρCaF2 constant

Spezifischer Widerstand von CaF2

Gemessen. Spezifischer elektrischer Widerstand von einkristallinem CaF2 bei `20°C`.
Hervorragender Isolator; die ionische Kristallstruktur sorgt für hohe Reinheit. Er
gibt an, wie stark ein Material dem Fluss elektrischen Stroms entgegenwirkt.
[Materials 17](#materials-17)

### EdCaF2 constant

Durchschlagfestigkeit von CaF2

Gemessen. Elektrische Durchschlagfeldstärke von CaF2-Kristall. Sehr hoch; passend
zum Einsatz in UV-Hochleistungslaseroptiken. [Materials 17](#materials-17)

## C Diamond constants

Dielektrikum

### ρvC constant

Dichte von Diamant

Gemessen. Volumetrische Dichte von kubischem Diamant (Typ IIa). Diamant hat bei
Raumtemperatur die höchste bekannte Wärmeleitfähigkeit aller Werkstoffe.
[Materials 13](#materials-13) [Materials 14](#materials-14)

### nC constant

Brechungsindex von Diamant

Gemessen (Diamant Typ IIa). Brechungsindex von Diamant bei `589 nm`, `20°C`.
[Materials 14](#materials-14)

### cpC constant

Spezifische Wärmekapazität von Diamant

Gemessen. Spezifische Wärmekapazität von Diamant bei `300 K`.
[Materials 13](#materials-13)

### ρC constant

Spezifischer Widerstand von Diamant

Gemessen (natürlicher Diamant Typ IIa). Spezifischer elektrischer Widerstand von
Diamant Typ IIa bei `20°C`. Der spezifische Widerstand hängt stark von der Reinheit
des Kristalls ab. Er gibt an, wie stark ein Material dem Fluss elektrischen Stroms
entgegenwirkt. [Materials 13](#materials-13) [Materials 14](#materials-14)

### EdC constant

Durchschlagfestigkeit von Diamant

Gemessen (Diamant Typ IIa). Elektrische Durchschlagfeldstärke von Diamant. Die
höchste aller bekannten Feststoffe; ermöglicht den Einsatz in der
Hochleistungselektronik der nächsten Generation. [Materials 13](#materials-13) [Materials 14](#materials-14)


## C4. Referenzmetalle (Wärme- und Maschinentechnik)
    Parameter: `ρv`, `cp`
    Für Metalle: `n` nicht aufgeführt (komplexes `n`, stark wellenlängenabhängig).
    `cv ≈ cp` für alle Metalle bei Raumtemperatur (Unterschied < 0,5 %).

## Al Metal constants

Metall

### ρvAl constant

Dichte von Aluminium

Gemessen. Volumetrische Dichte von reinem Aluminium, einem Standard-Referenzwerkstoff
der Maschinen- und Wärmetechnik. [Materials 12](#materials-12) [Materials 2](#materials-2)

### cpAl constant

Spezifische Wärmekapazität von Aluminium

Gemessen. Spezifische Wärmekapazität von reinem Aluminium bei `20°C`.
[Materials 12](#materials-12) [Materials 2](#materials-2)

## Cu Metal constants

Metall

### ρvCu constant

Dichte von Kupfer

Gemessen. Volumetrische Dichte von Kupfer, dem Referenzwerkstoff für Wärme- und
elektrische Leitfähigkeit in der Technik. [Materials 12](#materials-12) [Materials 2](#materials-2)

### cpCu constant

Spezifische Wärmekapazität von Kupfer

Gemessen. Spezifische Wärmekapazität von Kupfer bei `20°C`.
[Materials 12](#materials-12) [Materials 2](#materials-2)

## Fe Metal constants

Metall

### ρvFe constant

Dichte von Eisen (Alpha-Phase)

Gemessen (Alpha-Phase, krz). Volumetrische Dichte von Eisen in seiner Alpha-Phase
(kubisch-raumzentriert), stabil unterhalb von `912°C`.
[Materials 12](#materials-12) [Materials 2](#materials-2)

### cpFe constant

Spezifische Wärmekapazität von Eisen (Alpha-Phase, krz)

Gemessen (Alpha-Phase). Spezifische Wärmekapazität von Eisen (Alpha-Phase) bei
`20°C`. [Materials 12](#materials-12) [Materials 2](#materials-2)


## Dates constants

### America constants

[IndigenousPeoplesDay](#indigenouspeoplesday-constant).

### IndigenousPeoplesDay constant

Der Indigenous Peoples' Day erinnert an die Ankunft von Christoph Kolumbus in Amerika
am 12. Oktober 1492 und ehrt die Völker, die dort lebten.

### Australia constants

[AustraliaDay](#australiaday-constant).

### AustraliaDay constant

Der Australia Day erinnert an die Ankunft der First Fleet in Sydney Cove am
26. Januar 1788.

### France constants

[BastilleDay](#bastilleday-constant).

### USA constants

[IndependenceDay](#independenceday-constant) und
[MartinLutherKingDeath](#martinlutherkingdeath-constant).

### BastilleDay constant

Französischer Nationalfeiertag

### MartinLutherKingDeath constant

Martin Luther King Jr., afroamerikanischer Geistlicher und Anführer der
Bürgerrechtsbewegung, wurde am 4. April 1968 um 18:01 Uhr im Lorraine Motel in
Memphis, Tennessee, tödlich angeschossen.

### IndependenceDay constant

Der Independence Day, umgangssprachlich Fourth of July genannt, ist ein
Bundesfeiertag in den Vereinigten Staaten, der an die Verabschiedung der
Unabhängigkeitserklärung durch den Zweiten Kontinentalkongress am 4. Juli 1776
erinnert, mit der die Vereinigten Staaten von Amerika gegründet wurden.


## Computing constants

### No constant

Der Wert von „No“ ist falsch

### Yes constant

Der Wert von „Yes“ ist wahr

### UnixEpoch constant

Das Datum, ab dem in Unix-Computersystemen alle Daten gezählt werden.

### SinclairZX81RAM constant

Speichermenge im Heimcomputer Sinclair ZX81. Das ist auch die Speichermenge, die
auf modernen Computern im Videospeicher für den Mauszeiger in seiner kleinsten
Größe verwendet wird.

### PageSize constant

Grundlegende Seitengröße im virtuellen Speichersystem der meisten modernen
Computer. Aus Leistungsgründen unterstützen viele moderne Computer inzwischen
mehrere Seitengrößen.

### HelloWorld constant

Eine Konstante, die in Computerprogrammen oft verwendet wird, um Freude, Glück und
das Erscheinen einer neuen Programmiersprache in der Welt auszudrücken.


## Primäre Quellen für physikalische Daten

### CODATA

CODATA 2022: Fundamental Physical Constants. National Institute of Standards and Technology (NIST). [Table](https://physics.nist.gov/cuu/pdf/wall_2022.pdf)

Gilt für alle nicht näher angegebenen Quellen fundamentaler physikalischer Konstanten.

### Planck 2020

Planck Collaboration (2020). "Planck 2018 results. VI. Cosmological parameters". Astronomy & Astrophysics, 641, A6. arXiv:1807.06209 — DOI: 10.1051/0004-6361/201833910

### Particle Data Group 2024

Particle Data Group (2024). "Review of Particle Physics — Astrophysical Constants". Physical Review D, 110, 030001. DOI: 10.1103/PhysRevD.110.030001

### Particle Data Group 2023

Particle Data Group 2023 Prša, A., et al. (2016). "Nominal values for selected solar and planetary quantities: IAU 2015 Resolution B3". The Astronomical Journal, 152(2), 41. arXiv:1605.09788 — DOI: 10.3847/0004-6256/152/2/41

### WGS-84

National Geospatial-Intelligence Agency (2014). Department of Defense World Geodetic System 1984: Its Definition and Relationships with Local Geodetic Systems, NGA.STND.0036_1.0.0_WGS84, 3rd ed. (Definierende Parameter des vom GPS verwendeten Referenzellipsoids WGS-84.)

### Reference 4

Park, R.S., et al. (2021). "The JPL Planetary and Lunar Ephemerides DE440 and DE441". The Astronomical Journal, 161(3), 105. DOI: 10.3847/1538-3881/abd414

### Reference 5

Tiesinga, E., et al. (2021). "CODATA recommended values of the fundamental physical constants: 2018". Reviews of Modern Physics, 93(2), 025010. DOI: 10.1103/RevModPhys.93.025010

## Galaktische und extragalaktische Daten

### Reference 6

GRAVITY Collaboration (2021). "Mass distribution in the Galactic Center based on interferometric astrometry of multiple stellar orbits". Astronomy & Astrophysics, 647, A59. arXiv:2012.02169 — DOI: 10.1051/0004-6361/202040208

### Reference 7

Event Horizon Telescope Collaboration (2022). "First Sagittarius A* Event Horizon Telescope Results. I. The Shadow of the Supermassive Black Hole in the Center of the Milky Way". The Astrophysical Journal Letters, 930(2), L12. arXiv:2311.08680 — DOI: 10.3847/2041-8213/ac6674

### Reference 8

Eilers, A.-C., et al. (2019). "The Circular Velocity Curve of the Milky Way from 5 to 25 kpc". The Astrophysical Journal, 871(1), 120. arXiv:1810.09466 — DOI: 10.3847/1538-4357/aaf648

### Reference 9

Watkins, L.L., et al. (2019). "Evidence for an Intermediate-Mass Milky Way from Gaia DR2 Halo Globular Cluster Motions". The Astrophysical Journal, 873(2), 118. arXiv:1804.11348 — DOI: 10.3847/1538-4357/ab089f

### Reference 10

Posti, L., & Helmi, A. (2019). "Mass and shape of the Milky Way's dark matter halo with globular clusters from Gaia and Hubble". Astronomy & Astrophysics, 621, A56. arXiv:1805.01408 — DOI: 10.1051/0004-6361/201833355

### Reference 13

Yoon, J., et al. (2010). "A New View of Vega's Composition, Mass, and Age". The Astrophysical Journal, 708(1), 71–79. arXiv:0910.3124 — DOI: 10.1088/0004-637X/708/1/71

### Reference 14

Aufdenberg, J.P., et al. (2006). "First Results from the CHARA Array. VII. Long-Baseline Interferometric Measurements of Vega Consistent with a Pole-On, Rapidly Rotating Star". The Astrophysical Journal, 645(1), 664–675. arXiv:astro-ph/0603327 — DOI: 10.1086/504149

### Reference 29

Li, S., Riess, A.G., & Yuan, W. (2021). The Astrophysical Journal, 920, 84. DOI: 10.3847/1538-4357/ac1597 – Cepheiden-Entfernung zu M31 (761 ± 11 kpc), Quelle für die Entfernung zur Andromedagalaxie `DNGC224`.

### Reference 31

Sick, J., Courteau, S., Cuillandre, J.-C., et al. (2015). IAU Symposium 311, 82 (arXiv:1410.0017) – Sternmasse von M31 und Modellierung des Masse-Leuchtkraft-Verhältnisses, Quelle für den Anteil der Dunklen Materie in der Andromedagalaxie `fDMNGC224`.

### Reference 32

Licquia, T.C., & Newman, J.A. (2015). The Astrophysical Journal, 806, 96. DOI: 10.1088/0004-637X/806/1/96 – Sternmasse der Milchstraße, Quelle für den Anteil der Dunklen Materie in der Milchstraße `fDMG`.

### Reference 34

Nieten, C., Neininger, N., Guélin, M., et al. (2006). Astronomy & Astrophysics, 453, 459. DOI: 10.1051/0004-6361:20035672 – Ausdehnung der Scheibe von M31 aus CO- und HI-Durchmusterungen, Quelle für den Scheibenradius der Andromedagalaxie `RNGC224`.

### Reference 35

Watkins, L.L., Evans, N.W., & An, J.H. (2010). Monthly Notices of the Royal Astronomical Society, 406, 264. DOI: 10.1111/j.1365-2966.2010.16708.x – Auf das Satellitensystem der Andromedagalaxie angewandte Tracer-Massenschätzer, Quelle für die Gesamtmasse der Andromedagalaxie `MNGC224` und die dynamische Masse in `fDMNGC224`.

### Reference 36

Zhang, X., Chen, B., Chen, P., Sun, J., & Tian, Z. (2024). Monthly Notices of the Royal Astronomical Society, 528, 2653. DOI: 10.1093/mnras/stae025 – Aktualisierte dynamische Masse der Andromedagalaxie, die `MNGC224` bestätigt.

### Daten der Teilchenphysik

### Reference 15

ATLAS-CONF-2023-037: "ATLAS sets record precision on Higgs boson's mass" (CERN, 21. Juli 2023).

### Reference 16

CMS Collaboration (2026): "High-precision measurement of the W boson mass with the CMS experiment", Nature (online veröffentlicht am 8. April 2026).

### Reference 17

LEP Electroweak Working Group, "A Combination of Preliminary Electroweak Measurements and Constraints on the Standard Model," arXiv:hep-ex/0605011, oft zusammengefasst in Physics Reports 427 (2006) 257–454.
Daten der Sonne

### Reference 18

Haberreiter, M., Schmutz, W., & Kosovichev, A.G. (2008). "Solving the Discrepancy between the Seismic and Photospheric Solar Radius". The Astrophysical Journal Letters, 675(1), L53–L56. DOI: 10.1086/529492

### Reference 19

Mamajek, E.E., et al. (2015). "On the Age and Binarity of Fomalhaut". The Astrophysical Journal, 800(2), L17. arXiv:1412.5018 — DOI: 10.1088/2041-8205/800/2/L17

### Reference 20

Snodgrass, H.B., & Ulrich, R.K. (1990). "Rotation of Doppler features in the solar photosphere". The Astrophysical Journal, 351, 309–316. DOI: 10.1086/168467

### Reference 21

Beck, J.G. (2000). "A comparison of differential rotation measurements". Solar Physics, 191(1), 47–70. DOI: 10.1023/A:1005226402796

## Daten der Planeten und des Mondes

### Reference 22

Archinal, B.A., et al. (2018). "Report of the IAU Working Group on Cartographic Coordinates and Rotational Elements: 2015". Celestial Mechanics and Dynamical Astronomy, 130(3), 22. DOI: 10.1007/s10569-017-9805-5

### Reference 23

NASA JPL Solar System Dynamics — Horizons On-Line Ephemeris System. URL: https://ssd.jpl.nasa.gov/horizons/ Abgerufen: Februar 2026. Epoch: J2000.0 (JD 2451545.0)

### Reference 24

Seidelmann, P.K., & Fukushima, T. (1992). "Why new time scales?" Astronomy & Astrophysics, 265(2), 833–838.

### Reference 25

Williams, J.G., et al. (2014). "Lunar interior properties from the GRAIL mission". Journal of Geophysical Research: Planets, 119(7), 1546–1578. DOI: 10.1002/2013JE004559

### Reference 26


Nimmo, F., et al. (2017). "Mean radius and shape of Pluto and Charon from New Horizons images". Icarus, 287, 12–29. arXiv:1603.00821 — DOI: 10.1016/j.icarus.2016.06.027

### Reference 27

Meeus, J. (1998). Astronomical Algorithms, 2nd ed. Willmann-Bell Inc., Richmond, Virginia. ISBN: 978-0-943396-61-3. Chapter 38: Perihelion and Aphelion of the Planets; Chapter 50: Perigee and Apogee of the Moon, pp. 355–358. (Umlaufzeiten der Planeten aus den Bahnelementen von Kapitel 38 abgeleitet; Formel für das Mondperigäum aus Kapitel 50.)

### Reference 28

Williams, D.R. NASA Planetary Fact Sheet. NASA Space Science Data Coordinated Archive (NSSDCA), Goddard Space Flight Center. [Source](https://nssdc.gsfc.nasa.gov/planetary/factsheet/) Abgerufen: Juni 2026. (Siderische Umlaufzeiten der Riesenplaneten, als Näherung der anomalistischen Periode verwendet.)

## Daten zu Werkstoffen und Fluiden

### Materials 1

Lemmon, E.W., Jacobsen, R.T., Penoncello, S.G., & Friend, D.G. (2000). "Thermodynamic Properties of Air and Mixtures of Nitrogen, Argon, and Oxygen from 60 to 2000 K at Pressures to 2000 MPa". J. Phys. Chem. Ref. Data, 29(3), 331–385. DOI: 10.1063/1.1285884

### Materials 2

NIST WebBook of Chemistry (2024). National Institute of Standards and Technology. [Source](https://webbook.nist.gov/chemistry) — Abgerufen: März 2026

### Materials 3

Chase, M.W. (1998). NIST-JANAF Thermochemical Tables, 4th ed. J. Phys. Chem. Ref. Data, Monograph 9. American Chemical Society / AIP.

### Materials 4

Wagner, W., & Pruss, A. (2002). "The IAPWS Formulation 1995 for the Thermodynamic Properties of Ordinary Water Substance for General and Scientific Use". J. Phys. Chem. Ref. Data, 31(2), 387–535. DOI: 10.1063/1.1461829

### Materials 5

Malitson, I.H. (1965). "Interspecimen Comparison of the Refractive Index of Fused Silica". J. Opt. Soc. Am., 55(10), 1205–1209. DOI: 10.1364/JOSA.55.001205

### Materials 7

Corning Incorporated (2023). Corning HPFS Fused Silica — Standard Grade Optical Properties. Produktdatenblatt. [Source](https://www.corning.com)

### Materials 8

Fleming, J.W. (1984). "Dispersion in GeO2-SiO2 glasses". Applied Optics, 23(24), 4486–4493. DOI: 10.1364/AO.23.004486

### Materials 9

Dianov, E.M., & Guryanov, A.N. (2010). "High-power Raman fiber lasers". Quantum Electronics, 40(7), 579–599. DOI: 10.1070/QE2010v040n07ABEH014211

### Materials 10

Glassbrenner, C.J., & Slack, G.A. (1964). "Thermal Conductivity of Silicon and Germanium from 3°K to the Melting Point". Physical Review, 134(4A), A1058–A1069. DOI: 10.1103/PhysRev.134.A1058

### Materials 11

Hull, R. (Ed.) (1999). Properties of Crystalline Silicon. EMIS Datareviews Series No. 20. IEE, London. ISBN: 0-85296-933-3

### Materials 12

Ho, C.Y., Powell, R.W., & Liley, P.E. (1972). "Thermal Conductivity of the Elements". J. Phys. Chem. Ref. Data, 1(2), 279–421. DOI: 10.1063/1.3253100

### Materials 13

Slack, G.A. (1973). "Nonmetallic crystals with high thermal conductivity". J. Phys. Chem. Solids, 34(2), 321–335. DOI: 10.1016/0022-3697(73)90092-9

### Materials 14

Zaitsev, A.M. (2001). Optical Properties of Diamond: A Data Handbook. Springer, Berlin. ISBN: 3-540-66603-8

### Materials 15

Schott AG (2023). Optical Glass Data Sheets. [Source](https://www.schott.com/en-gb/products/optical-glass) — Abgerufen: März 2026

### Materials 16
 Dobrovinskaya, E.R., Lytvynov, L.A., & Pishchik, V. (2009). Sapphire: Material, Manufacturing, Applications. Springer, Boston. ISBN: 978-0-387-85694-0

### Materials 17

Burnett, J.H., Levine, Z.H., & Shirley, E.L. (2001). "Intrinsic birefringence in calcium fluoride and barium fluoride". Physical Review B, 64(24), 241102. DOI: 10.1103/PhysRevB.64.241102

### Materials 18

Luke, K., Okawachi, Y., Lamont, M.R.E., Gaeta, A.L., & Lipson, M. (2015). "Broadband mid-infrared frequency comb generation in a Si3N4 microresonator". Optics Letters, 40(21), 4823–4826. DOI: 10.1364/OL.40.004823

### Materials 19

NIST Materials Measurement Laboratory (2024). Materials Properties Database. [Source](https://trc.nist.gov) — Abgerufen: März 2026
