# Constants

Konstanten werden in der Datei `config/constants.csv` definiert und über das
`ConstantsMenu` oder den Befehl `CONST` abgerufen.

Bibliotheksgleichungen werden in der Datei `config/equations.csv` definiert und
über das `EquationsMenu` oder den Befehl `LibEq` abgerufen.

Bibliothekselemente werden in der Datei `config/library.csv` definiert und über
den Befehl `Library` oder den Befehl `XLib` abgerufen.


## pi

Liefert die Konstante π (etwa 3,14159).

Standardmäßig liefert dieser Befehl eine symbolische Konstante. Den Zahlenwert
erhält man mit `→Num` oder durch Setzen der Flags `NumericalConstants` bzw.
`NumericalResults`.

```rpl
pi →Num
@ Expecting 3.14159 26535 9
```

## EulerianNumber

Liefert den Wert der Eulerschen Zahl (etwa 2,71828)

Standardmäßig liefert dieser Befehl eine symbolische Konstante. Den Zahlenwert
erhält man mit `→Num` oder durch Setzen der Flags `NumericalConstants` bzw.
`NumericalResults`.

```rpl
℮ →Num
@ Expecting 2.71828 18284 6
```

## Infinity

Liefert positiv Unendlich

Standardmäßig liefert dieser Befehl eine symbolische Konstante. Den Zahlenwert
erhält man mit `→Num` oder durch Setzen der Flags `NumericalConstants` bzw.
`NumericalResults`.

```rpl
infinity
@ Expecting ∞
```

## NegativeInfinity

Liefert negativ Unendlich

Standardmäßig liefert dieser Befehl eine symbolische Konstante. Den Zahlenwert
erhält man mit `→Num` oder durch Setzen der Flags `NumericalConstants` bzw.
`NumericalResults`.

```rpl
NegativeInfinity
@ Expecting −∞
```

## Constant

Liefert den Wert einer Konstanten aus der Konstantenbibliothek.
Der Name kann als Symbol oder als Text angegeben werden.

`'c'` ▶ `299792458_m/s`


## StandardUncertainty

Liefert die Standardunsicherheit einer Konstanten aus der Konstantenbibliothek.
Der Name kann als Symbol oder als Text angegeben werden. Das Ergebnis ist die
absolute Unsicherheit (in Ausdrücken als Ⓢ*X* geschrieben) gemäß CODATA.

`'c'` `StandardUncertainty` ▶ `0_m/s`


## RelativeUncertainty

Liefert die relative Unsicherheit einer Konstanten aus der Konstantenbibliothek.
Der Name kann als Symbol oder als Text angegeben werden. Das Ergebnis ist die
relative Unsicherheit (in Ausdrücken als Ⓡ*X* geschrieben) gemäß CODATA.

`'c'` `RelativeUncertainty` ▶ `0`


## LibraryEquation

Liefert den Wert einer Bibliotheksgleichung aus der Gleichungsbibliothek.
Der Name kann als Symbol oder als Text angegeben werden.

`"RelativityMassEnergy"` ▶ `"'E=m*c^2'"`


## LibraryItem

Liefert den Wert eines Bibliothekselements aus der Bibliothek.
Der Name kann als Symbol oder als Text angegeben werden.

`'Dedicace'"` ▶ `"À tous ceux qui se souviennent de Maubert électronique"`


## ConstantName

Liefert den Namen einer gegebenen Konstanten als Text

```rpl
Ⓒπ ConstantName
@ Expecting "π"
```

Das funktioniert auch für Bibliothekselemente, Bibliotheksgleichungen sowie
Standard- und relative Unsicherheiten.


## ConstantValue

Liefert den Wert einer gegebenen Konstanten

```rpl
Ⓒπ ConstantValue
@ Expecting 3.14159 26535 9
```

Das funktioniert auch für Bibliothekselemente, Bibliotheksgleichungen sowie
Standard- und relative Unsicherheiten.

# Steuerung der Genauigkeit

Wissenschaftliche Berechnungen führen zur numerischen Auswertung von Ausdrücken,
deren Ergebnis als [Dezimalzahl](#Decimal-number) vorliegt, für die häufig die
[wissenschaftliche Schreibweise](#zahl-in-exponentialschreibweise-mit-_×10ⁿ_-eingeben)
verwendet wird.

Berechnungen müssen mit ausreichender [Genauigkeit](#Precision) erfolgen, damit
Rundungsfehler die Gültigkeit der gesuchten Ergebnisse nicht beeinträchtigen. Da
DB48x Gleitkommazahlen mit variabler Genauigkeit verwendet, reicht die
Standardeinstellung von 24 Stellen für die meisten wissenschaftlichen
Anwendungen mehr als aus.

Ein Zahlenwert `X` – ob Messergebnis oder Konstante – ist jedoch meist nur mit
begrenzter Genauigkeit bekannt. Er ist daher entweder mit einer absoluten
Unsicherheit `ΔX` behaftet, die hier als Standardunsicherheit bezeichnet und
durch `UsX` dargestellt wird, oder gleichwertig mit einer relativen Unsicherheit
`UrX=UsX/|X|`. Damit lässt sich ein Intervall für die Werte von `Xval` angeben
(entweder statistischer Natur für eine gegebene Wahrscheinlichkeitsverteilung
oder als Extremgrenzen oder andere Abschätzungen): `Xval = X ± ΔX = X ± UsX`,
auch geschrieben als `Xval = X @ (UrX*100)%`.

Eine Konstante wie `G` erscheint bei der Bearbeitung als `ⒸG`.
Ihre relative Unsicherheit `UrG` wird bei DB48x als `ⓇG` angezeigt, sowohl auf
dem Stack als auch bei der Bearbeitung. Ihre Standardunsicherheit `UsG` wird als
`ⓈG` angezeigt.

## Berechnung der Unsicherheit

Die Berechnung von Unsicherheiten in den Naturwissenschaften (Metrologie) folgt einigen einfachen Regeln zu den signifikanten Stellen (SD, Significant Digits):

### Regel 1

`UsX` und `UrX` müssen auf höchstens 2 signifikante Stellen gerundet werden.

### Regel 2

`UsX` und `UrX` sind gleichwertig und lassen sich bei bekanntem Mittelwert `X`
gegenseitig bestimmen.

### Regel 3

Ein Mittelwert `X` muss so gerundet werden, dass seine letzte Dezimalstelle der
letzten Dezimalstelle von `UsX` entspricht.

### Regel 4

Das Endergebnis einer Berechnung (multiplikativ, funktional usw.) mit mehreren
unsicheren Werten kann nicht genauer sein als der ungenaueste der unsicheren
Eingangswerte. Vor dem Runden des Endergebnisses können die Zwischenrechnungen
mit maximaler Genauigkeit erfolgen, um eine Anhäufung von Rundungsfehlern zu
vermeiden.

### Regel 5

Bei einer Summe (oder Differenz) zweier unsicherer Werte wird auf die am
weitesten links liegende Dezimalposition der letzten signifikanten Stelle unter
den Eingangswerten der Endberechnung gerundet.

### Befehle zur Unsicherheit

DB48x bietet mehrere Funktionen, die Unsicherheitsberechnungen, die Anzeige
signifikanter Stellen und deren Bearbeitung unterstützen:

* `SignificantDisplay` ist ein Modus, in dem Werte unabhängig von der
  Rechengenauigkeit mit einer gegebenen Anzahl signifikanter Stellen angezeigt
  werden können.

* `SigDig` ist ein Befehl (DB48x-Erweiterung), der die Anzahl der signifikanten
  Stellen seiner Eingabe liefert.

* `Trunc` ist ein Befehl, der seine Eingabe bei negativer Genauigkeitsangabe auf
  eine gegebene Anzahl signifikanter Stellen abschneidet (bei positiver
  Genauigkeitsangabe auf eine gegebene Anzahl von Nachkommastellen).

* `Round` ist ein Befehl (vom HP50g), der seine Eingabe auf dieselbe Weise rundet,
  wie `Trunc` sie abschneidet.

Ergeben sich die Unsicherheiten `UsX` und `UrX` aus einer Berechnung, lässt sich
[Regel 1](#regel-1) einfach durch `UsX=ROUND(UsX,-2)` und `UrX=ROUND(UrX,-2)`
umsetzen.

Zur Unterstützung der übrigen 4 Regeln gibt es als DB48x-Erweiterungen die
folgenden fünf Befehle: `→Us`, `→Ur`, `StandardRound`, `RelativeRound` und
`PrecisionRound`.


## →Us

Standardunsicherheit berechnen.

Dieser Befehl berechnet eine Standardunsicherheit `UsX` aus der relativen
Unsicherheit `UrX` und dem Mittelwert `X`. Damit wird [Regel 2](#regel-2) für
`UsX` umgesetzt.

```rpl
-3.141592654_m  0.000012  →Us
@ Expecting 0.00003 8 m
```

## →Ur

Relative Unsicherheit berechnen.

Dieser Befehl berechnet eine relative Unsicherheit `UrX` aus der
Standardunsicherheit `UsX` und dem Mittelwert `X`. Damit wird [Regel 2](#regel-2)
für `UrX` umgesetzt.


```rpl
-3.141592654_m  0.000097_m  →Ur
@ Expecting 0.00003 1
```

## StandardRound

Rundet einen Wert anhand einer Standardunsicherheit und setzt damit
[Regel 3](#regel-3) um.

```rpl
-3.141592654_m  0.000045_m  StdRnd
@ Expecting -3.14159 3 m
```

```rpl
-3.141592654_m  0.000045  StdRnd
@ Expecting -3.14159 3 m
```

Zur korrekten Rundung von `Mu='ⒸNA*Ⓒu'`:
```rpl
'ⒸNA*Ⓒu'  Duplicate  ⓇMu  →Us  StdRnd →Num
@ Expecting 1.00000 00010 5⁳⁻³ kg/mol
@ which is the correctly rounded value of ⒸMu
```


## RelativeRound

Rundet einen Wert anhand einer relativen Unsicherheit und setzt damit
[Regel 2](#regel-2) und [Regel 3](#regel-3) um.

```rpl
-3.141592654_m  0.000012  RelRnd
@ Expecting -3.14159 3 m
```

Um `UrMu=ⓇMu` und anschließend die korrekte Rundung von `Mu='ⒸNA*Ⓒu'` zu
berechnen, kann man folgenden Code verwenden:
```rpl
'ⒸNA*Ⓒu'  Duplicate  ⓈMu →Ur RelRnd  →Num
@ Expecting 1.00000 00010 5⁳⁻³ kg/mol
@ which is the correctly rounded value of ⒸMu
```

Um `Urε₀=Ⓡε₀` und anschließend die korrekte Rundung von
`ε₀='CONVERT(1/(Ⓒc^2·Ⓒμ₀);1_F/m)'` zu berechnen:

```rpl
'CONVERT(1/(Ⓒc^2·Ⓒμ₀);1_F/m)'  Duplicate  Ⓢε₀  →Ur RelRnd  →Num
@ Expecting 8.85418 78188⁳⁻¹² F/m
@ which is the correctly rounded value of Ⓒε₀
```


## PrecisionRound

Rundet einen Wert auf die Genauigkeit eines anderen.

Damit werden [Regel 4](#regel-4) und [Regel 5](#regel-5) umgesetzt. Der Benutzer
muss sorgfältig abwägen, welche Rolle `X` und `Y` jeweils spielen. Eine
automatische Anwendung gibt es hier nicht, da sie von der genauen Art der
Berechnung abhängt.


```rpl
-3.141592654_m 0.000045_m  PrcRnd
@ Expecting -3.14159 3 m
```

```rpl
-3.141592654_m 0.00045  PrcRnd
@ Expecting -3.14159 m
```
