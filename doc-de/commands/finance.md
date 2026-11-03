# Finance

DB48x enthält einen Finanzlöser für grundlegende Zinseszinsberechnungen
und Tilgungspläne.


## FinanceSolverMenu

Zeigt das Menü des TVM-Lösers (Time Value of Money, Zeitwert des Geldes).

Mit diesem Menü lassen sich Zahlungs- und Zinsprobleme direkt lösen.
Es funktioniert wie das `SolvingMenu`, bietet jedoch keinen Zugriff auf
gleichungsbezogene Funktionen wie `NxEq` oder `EvalEq`.

```rpl
TVM
```

## FinanceRounding

Diese Einstellung legt die Anzahl der Stellen fest, auf die von Finanzfunktionen gelieferte Werte gerundet werden. Der Standardwert ist `2`.

```rpl
@ Set finance rounding to 10 digits
10 FinanceRounding

@ Reset finance rounding to default
'FinanceRounding' Purge

@ Check current value for finance rounding
'FinanceRounding' RCL
@ Expecting 2
```

## TVMRoot

Löst nach der angegebenen TVM-Variablen auf und verwendet dabei die Werte der
übrigen TVM-Variablen.

Um zum Beispiel den Zinssatz für einen Kredit über 40000 € mit 3 Jahren Laufzeit
und monatlichen Raten von 1200 $ am Periodenende zu berechnen, verwendet man
folgenden Code:

```rpl
@ Set loan conditions
PV=40000 Pmt=-1200 n=36 FV=0 Pyr=12 TVMEnd

@ Solve for interest rate
'I%Yr' TVMRoot

@ Expecting
```


## Amort

Tilgungsberechnung für einen Kredit oder eine Geldanlage auf Basis der aktuellen
Tilgungseinstellungen. Die Werte müssen in den TVM-Variablen (`I%Yr`, `PV`,
`Pmt` und `PYr`) gespeichert sein. Die Anzahl der Zahlungen `n` wird zusammen
mit Flag –14 (`TVMPayAtBeginningOfPeriod` / `TVMPayAtEndOfPeriod`) aus der
Eingabe übernommen.

Für die gegebene Anzahl von Zahlungen `n` legt der Befehl Tilgungsanteil,
Zinsanteil und Restschuld in den Stack-Ebenen 1, 2 und 3 ab.

Um zum Beispiel Tilgung, Zinsen und Restschuld nach 6 Monaten eines Kredits über
15000 $ mit 10 Jahren Laufzeit, 10 % Jahreszins und monatlichen Raten jeweils am
Monatsende zu berechnen, kann man folgenden Code verwenden:

```rpl
@ Set loan conditions
I%Yr=10 PV=15000 PYr=12 FV=0 n=120 TVMEnd

@ First solve to get the payment value
'Pmt' TVMRoot

@ Compute amortization data after 6 months and put it in a vector
6 Amort →V3

@ Expecting [ -448.61 -740.74 14 551.39 ]
```


## AmortTable

Erstellt einen Tilgungsplan auf Basis der aktuellen Tilgungseinstellungen.
Die Werte müssen in den TVM-Variablen (`I%Yr`, `PV`, `Pmt` und `PYr`)
gespeichert sein. Die Anzahl der Zahlungen `n` wird zusammen mit Flag –14
(`TVMPayAtBeginningOfPeriod` / `TVMPayAtEndOfPeriod`) aus der Eingabe übernommen.

Für die gegebene Anzahl von Zahlungen `n` legt der Befehl den Tilgungsplan für
die ersten `n` Perioden auf den Stack. Ist `n` negativ, wird der Wert aus der
Variablen `n` gelesen.

Ist die erste Stack-Ebene eine Liste, kann sie bis zu drei Werte enthalten:

* Die erste Periode, für die die Tilgung berechnet wird
* Die Anzahl der Tilgungsperioden
* Die Schrittweite zwischen den Tilgungsperioden

Alle drei Werte haben den Standardwert 1.

Um zum Beispiel den Tilgungsplan eines Immobilienkredits über 250.000 $ mit
einer Anzahlung von 62.500 $, einem Zinssatz von 5,25 % und 30 Jahren Laufzeit
zu berechnen, verwendet man folgenden Code:

```rpl
@ Set loan initial conditions
I%Yr=5.25 n='30*12' PYr=12 FV=0 PV='250000-62500'

@ Compute payment
'Pmt' TVMRoot

@ Compute amortization table
25 AmortTable
```


## TVMPayAtBeginningOfPeriod

Dieses Flag gibt an, dass Zahlungen am Anfang einer Zahlungsperiode erfolgen
(vorschüssig). Zur Kompatibilität mit HP-Rechnern kann auch Flag `-14` gesetzt
werden.

Um zum Beispiel Tilgung, Zinsen und Restschuld am Ende eines Kredits mit 2 Jahren
Laufzeit, 1,5 % Jahreszins und monatlichen Raten von 200 $ jeweils am
Monatsanfang zu berechnen, kann man folgenden Code verwenden:

```rpl
@ Set loan conditions
I%Yr=1.5 Pmt=-200 PYr=12 FV=0 n=24 TVMBeg

@ First solve to get the payment value
'PV' TVMRoot

@ Compute amortization data after 24 months and put it in a vector
n Amort →V3

@ Expecting [ -4 731.71 -68.29 0. ]
```




## TVMPayAtEndOfPeriod

Dieses Flag gibt an, dass Zahlungen am Ende einer Zahlungsperiode erfolgen
(nachschüssig). Zur Kompatibilität mit HP-Rechnern kann auch Flag `-14`
gelöscht werden.

Um zum Beispiel Tilgung, Zinsen und Restschuld am Ende eines Kredits mit 5 Jahren
Laufzeit, 2,5 % Jahreszins und monatlichen Raten von 500 $ jeweils am
Monatsanfang zu berechnen, kann man folgenden Code verwenden:

```rpl
@ Set loan conditions
I%Yr=1.5 Pmt=-200 PYr=12 FV=0 n=60 TVMEnd

@ First solve to get the payment value
'PV' TVMRoot

@ Compute amortization data after 60 months and put it in a vector
n Amort →V3

@ Expecting [ -11 554.09 -445.91 0. ]
```
