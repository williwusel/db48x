# Leistungsmessungen

Dieser Abschnitt verfolgt einige Leistungsmessungen über die Versionen hinweg.

<!--- DMNONE --->
## NQueens im Vergleich verschiedener Modelle

Der [NQueens-Benchmark][nqueens] wird häufig zum Vergleich verschiedener Rechner
verwendet. Er wird unten über die Versionen hinweg verfolgt; ausgeführt wird der
Code, der sich [jetzt in der Demo-Bibliothek](../library/NQueens.48s) befindet,
und angegeben ist jeweils die beste von 5 Messungen.

Die Rechner verhalten sich bei Batterie- und USB-Betrieb zudem recht
unterschiedlich:

| Konfiguration | Zeit     | Version |
|---------------|----------|---------|
| DM42 Batterie | 4539 ms  | 0.8.0   |
| DM42 USB      | 1247 ms  | 0.8.0   |
| DM32 Batterie | 1777 ms  | 0.8.0   |
| DM32 USB      |  444 ms  | 0.8.0   |
| iPhone 12     |   50 ms  | 0.8.0   |
| iPad 9. Gen.  |   60 ms  | 0.8.0   |
| Macbook Pro M1|   16 ms  | 0.8.0   |

[nqueens]: https://www.hpmuseum.org/cgi-sys/cgiwrap/hpmuseum/articles.cgi?read=700)

## NQueens (DM42)

Leistungsaufzeichnung verschiedener Versionen auf dem DM42 mit der Option
`small` (der einzigen, bei der alle Versionen passen). Gemessen wird derselbe
`NQueens`-Benchmark, alle Zeiten in Millisekunden, beste von 5 Messungen, bei
USB-Stromversorgung, vermutlich ohne Garbage Collection.


| Version | Zeit    | PGM-Größe | QSPI-Größe| Anmerkung                     |
|---------|---------|-----------|-----------|-------------------------------|
| 0.9.6   | 1280    | 647036    |  281020   | Geringerer Stromverbrauch     |
| 0.8.4   | 1183    | 601396    |  271220   | Aufräumen temporärer Objekte  |
| 0.8.4   | 1183    | 601396    |  271220   | Aufräumen temporärer Objekte  |
| 0.8.0   | 1247    | 574012    |  267284   | Zurück zu -Oz                 |
| 0.7.0   | 1214    | 548204    |  223260   | Läuft mit -O2                 |
| 0.6.0   | 1183    | 409252    |  187516   | Neue tabellenfreie Dezimalzahlen |
| 0.5.2   | 1310    | 711228    | 1548076   |                               |
| 0.5.1   |         |           |           |                               |
| 0.4.10+ | 1205    | 651108    |           | RPL-Stack-Laufschleife        |
| 0.4.10  | 1070    | 650116    |           | Gezielte Optimierungen        |
| 0.4.9+  | 1175    |           |           | Bereichsbasierte Typprüfungen |
| 0.4.9+  | 1215    |           |           | Busy-Animation entfernt       |
| 0.4.9   | 1447    | 646028    | 1531868   | Kein LastArgs in Programmen   |
| 0.4.8   | 1401    | 633932    | 1531868   |                               |
| 0.4.7   | 1397    | 628188    | 1531868   |                               |
| 0.4.6   | 1380    | 629564    | 1531868   |                               |
| 0.4.5   | 1383    | 624572    | 1531868   |                               |
| 0.4.4   | 1377    | 624656    | 1531868   | Undo/LastArg implementiert    |
| 0.4.3S  | 1278    | 617300    | 1523164   | 0.4.3, Build „small“          |
| 0.4.3   | 1049    | 717964    | 1524812   | Wechsel zu -Os                |
| 0.4.2   | 1022    | 708756    | 1524284   |                               |
| 0.4.1   | 1024    | 687444    | 1522788   |                               |
| 0.4     |  998    | 656516    | 1521748   | Funktionstests 7541edf        |
| 0.3.1   |  746    | 618884    | 1517620   | Schnellere Busy-Anzeige 3f3ab4b |
| 0.3     |  640    | 610820    | 1516900   | Busy-Animation 4ab3c97        |
| 0.2.4   |  522    | 597372    | 1514292   |                               |
| 0.2.3   |  526    | 594724    | 1514276   | Wechsel zu -O2                |
| 0.2.2   |  723    | 540292    | 1512980   |                               |


## NQueens (DM32)

Leistungsaufzeichnung verschiedener Versionen auf dem DM32 mit der Build-Option
`fast`. Gemessen wird derselbe `NQueens`-Benchmark, alle Zeiten in
Millisekunden, beste von 5 Messungen. Eine GC-Spalte gibt es nicht, da eine
Garbage Collection angesichts des deutlich größeren Speichers dieses Rechners
schwerer auszulösen ist. Außerdem sind die Werte bei USB- und Batteriebetrieb
experimentell derzeit nahezu identisch. Soweit ich weiß, ist eine
USB-Übertaktung wie beim DM42 geplant, aber derzeit noch nicht vorhanden.


| Version | Zeit    | PGM-Größe | QSPI-Größe| Anmerkung                     |
|---------|---------|-----------|-----------|-------------------------------|
| 0.9.6   |  470    | 911812    |  284988   | Geringerer Stromverbrauch     |
| 0.8.4   |  446    | 853020    |  274964   | Aufräumen temporärer Objekte  |
| 0.8.0   |  444    | 467260    |  187948   |                               |
| 0.7.0   |  449    | 611020    |  223692   | Neues DMCP läuft mit 160 MHz  |
| 0.6.0   | 1751    | 467260    |  187948   | Neue tabellenfreie Dezimalzahlen |
| 0.5.2   | 1752    | 856228    | 1550436   |                               |
| 0.5.1   | 1746    |           |           |                               |
| 0.5.0   | 1723    |           |           |                               |
| 0.4.10+ | 1804    | 761252    |           | RPL-Stack-Laufschleife        |
| 0.4.10  | 1803    | 731052    |           | Gezielte Optimierungen        |
| 0.4.9   | 2156    | 772732    | 1534316   | Kein LastArg in Programmen    |
| 0.4.8   | 2201    | 749892    | 1534316   |                               |
| 0.4.7   | 2209    | 742868    | 1534316   |                               |
| 0.4.6   | 2204    | 743492    | 1534316   |                               |
| 0.4.5   | 2171    | 730092    | 1534316   |                               |
| 0.4.4   | 2170    | 730076    | 1534316   | Undo/LastArg implementiert    |
| 0.4.3   | 2081    | 718020    | 1527092   |                               |
| 0.4.2   | 2242    | 708756    | 1524284   |                               |
| 0.4.1   | 2152    | 687500    | 1522788   |                               |
| 0.4     |         |           |           | Funktionstests 7541edf        |
| 0.3.1   |         |           |           |                               |
| 0.3     |         |           |           |                               |
| 0.2.4   |         |           |           |                               |
| 0.2.3   |         |           |           |                               |


## Prüfung der Collatz-Vermutung

Dieser Test prüft die Optimierung der Endrekursion im RPL-Interpreter.
Der Code befindet sich im Programm `CBench` im Zustand `Demo.48S`.
Der HP48 kann den Benchmark nicht ausführen, da er keine Ganzzahlarithmetik hat.

Die Zeiten mit 0.4.10 sind:

* HP50G: 397,438 s
* DM32: 28,507 s (14-mal schneller)
* DM42: 15,769 s (25-mal schneller)

| Version | DM32 ms | DM42 ms | iPhone 12 | Anmerkungen                     |
|---------|---------|---------|-----------|---------------------------------|
| 0.9.6   | 27470   |  19950  |           | Geringerer Stromverbrauch       |
| 0.8.4   | 25203   |  15616  |           | Aufräumen temporärer Objekte    |
| 0.7.0   | 25983   |  15061  |       287 | DM32 selbst mit 160 MHz langsamer |
| 0.6.0   | 26256   |  15355  |           |                                 |
| 0.5.2   | 26733   |  15695  |           |                                 |
| 0.4.10  | 28507   |  15769  |           |                                 |

In diesem Benchmark zeigt der DM32 etwas mehr Text an als der DM42 (ein Zeichen
mehr), was den recht großen Unterschied aber nicht zu erklären scheint.

Entfernt man unter 0.7.0 alle Textausgaben, läuft der DM32 in 182 ms und der DM42
in 476 ms, was eher den Erwartungen entspricht. Offenbar ist das Zeichnen von
Text auf dem DM32 etwas langsamer – liegt das vielleicht an der Lesegeschwindigkeit
des Flash-Speichers (beim Zeichnen von Zeichen werden viele Daten aus dem Flash
gelesen)?


## SumTest (Leistung bei Dezimalzahlen)

VP = Variable Precision (variable Genauigkeit)
ID = Intel Decimal Library
HW = hardwarebeschleunigt (Typen `float` oder `double`)


### Variable Genauigkeit vs. Intel Decimal

Bei 100000 Schleifendurchläufen ist die Implementierung mit variabler
Genauigkeit bei 24 Stellen etwa 10-mal langsamer als die Implementierung mit
fester Genauigkeit bei 34 Stellen (128 Bit).

| Version      | DM32 ms | DM42 ms | Anmerkungen                                  |
|--------------|---------|---------|----------------------------------------------|
| 0.8.4 (VP24) |  496304 | 1427379 | Mit Aufräumen temporärer Objekte, DM32 @ 160 MHz |
| 0.6.0 (VP24) | 2377390 | 1768510 |                                              |
| 0.5.2 (ID)   |  215421 |  143412 |                                              |


Bei 1000 Schleifendurchläufen, Vergleich der Dezimalzahlen mit variabler
Genauigkeit mit der früheren Intel-Dezimalbibliothek

| Version      | DM32 ms | DM42 ms |
|--------------|---------|---------|
| 0.8.4 (VP24) |   32346 |   23011 |
| 0.8.4 (VP12) |   13720 |   10548 |
| 0.6.4 (VP24) |   32346 |   23011 |
| 0.6.4 (VP12) |   13720 |   10548 |
| 0.6.4 (VP6)  |    6905 |    5623 |
| 0.5.2 (ID)   |    2154 |    1434 |


### 1000 Schleifendurchläufe in verschiedenen Varianten

Zeit in Millisekunden für 1000 Schleifendurchläufe:

| DM32-Version | HW7  | HW16 |  VP6 | VP12  | VP24  | VP36  |
|--------------|------|------|------|-------|-------|-------|
| 0.8.7 @160MHz|  335 |  435 | 1610 |  2665 |  5703 | 10362 |
| 0.8.4 @160MHz|  401 |  482 | 1339 |  2299 |  5226 |  9655 |
| 0.6.4        | 1414 | 1719 | 6905 | 13720 | 32346 | 60259 |
| 0.6.2        |      |      | 7436 | 16017 | 34898 | 62012 |
| 0.6.0 (Hinweis) |   |      |      |       | 23773 |       |
| 0.5.2 (ID)   | 2154 |      |      |       |       |       |

| DM42-Version |  HW7 | HW16 | VP6  | VP12  | VP24  |  VP36 |
|--------------|------|------|------|-------|-------|-------|
| 0.8.4        |  388 |  879 | 3762 |  6800 | 15164 | 27641 |
| 0.6.4        |  422 |  705 | 5623 | 10548 | 23811 | 42363 |
| 0.6.2        |      |      | 5842 | 10782 | 23714 | 42269 |
| 0.6.0 (Hinweis) |   |      |      |       | 17685 |       |
| 0.5.2 (ID)   | 1434 |      |      |       |       |       |

Hinweis: Die Ergebnisse für 0.6.0 mit variabler Genauigkeit sind künstlich gut,
weil Zwischenrechnungen nicht mit erhöhter Genauigkeit durchgeführt wurden.


### 1 Mio. Schleifendurchläufe und Ergebnisse auf dem iPhone

1 Million Schleifendurchläufe (Tests mit 0.7.1 im Batteriebetrieb):

| Version        | Zeit (ms) | Ergebnis                                    |
|----------------|-----------|---------------------------------------------|
| DM32 HW7       | 1748791   | 1'384'348.25                                |
| DM32 HW16      | 2188113   | 1'395'612.15872'53834'6                     |
| DM42 HW7       |  605102   | 1'384'348.25                                |
| DM42 HW16      |  806730   | 1'395'612.15872'53834'6                     |

1 Million Schleifendurchläufe, Test mit 0.9.10 unter iOS 18.5

| Version        | Zeit (ms) | Ergebnis                                    |
|----------------|-----------|---------------------------------------------|
| iPhone 16 VP36 |  378500   | 1'395'612.15871'64937'20245'87199'88346'3251|
| iPhone 16 VP24 |  215040   | 1'395'612.15872'64937'18502'81              |
| iPhone 16 VP12 |  113400   | 1'395'611.19553                             |
| iPhone 16 HW16 |    5940   | 1'395'612.15873D                            |
| iPhone 16 HW7  |    5780   | 1'387'348.25F                               |


## Zeichnen von `sin X` mit `FunctionPlot`

| Konfiguration   | DM32 ms    | DM42 ms    |
|-----------------|------------|------------|
| HW7             |  1869-2000 | 1681-1744  |
| HW16            |  1928-2067 | 1679-2060  |
| ID              |  2332-5140 |            |
| VP24            |  3683-6005 | 3377-3511  |
| VP36            | 6567-10186 | 4434-4709  |
| VP48            | 8377-10259 | 5964-6123  |

Absturz bei Genauigkeit 3


## Benchmark für Einheitenumrechnung

Einheiten erfordern das Lesen einer externen Datei, daher ist dies etwas langsam

```
«
  «
    0 25 for i
      i 1_m/s * 1_km/yr convert drop
    next
  »
  TEVAL
»
```

Für 5 Durchläufe bei USB-Stromversorgung:

| Konfiguration          | DM32 ms    | DM42 ms    |   HP48S   |   HP50G   |
|------------------------|------------|------------|-----------|-----------|
| Einheiten in Datei     |  1539-1616 | 9069-9238  |           |           |
| Einheiten im Speicher  |   999-1047 | 3325-3503  | 6988-7816 | 2009-2012 |
| Ohne Autosimplify      |   688-723  | 2383-2585  |           |           |
| Commit ohne Autosimplify |  691-722 | 2362-2568  |           |           |


## Leistung der Speicherbereinigung (Garbage Collector)

Hiermit sollen die Ergebnisse vor und nach der Einführung der Klasse `cleaner`
verglichen werden.

* IS: Initial State (Ausgangszustand), nur Laden der Datei `Demos` und Anzeige des Anfangstexts
* L: SumTest mit Schleife
* S: SumTest mit der „Sigma“-Funktion
* N: NQueens-Benchmark
* K: Kinetische Energie
* C: Collatz-Benchmark
* R: Romberg-Plot
* T: Beispiel zum Zeichnen von Text

#### DM42 (USB)

Vor `cleaner`:

| GC-Kennzahl   |DM42 I|DM42 L |DM42 F |DM42 N|DM42 K|DM42 C |DM42 R |DM42 T |
|---------------|------|-------|-------|------|------|-------|-------|-------|
| Zyklen        |     2|     44|     43|     1|     3|   1349|    119|     30|
| Bereinigt     | 40621|2599816|2553096| 57541|172967| 241872|6874889|1774830|
| Dauer         |    33|   3345|   3236|    48|   350|    659|  13579|   5086|
| Zuletzt bereinigt | 19192| 59224| 59521| 57541| 57753|  101|  57741|  59238|
| Letzte Dauer  |     7|     81|     64|    48|   137|      0|    114|     99|
| Testdauer     |      |  18834|  18394|  1316|      |  15618|       |  96894|

Nach `cleaner`:

| GC-Kennzahl   |DM42 I|DM42 L |DM42 F |DM42 N|DM42 K|DM42 C |DM42 R |DM42 T |
|---------------|------|-------|-------|------|------|-------|-------|-------|
| Zyklen        |     2|      2|      3|     1|     2|   1350|     34|     11|
| Bereinigt     | 40621| 115942| 174079| 59553|117515| 246941|1962231| 637293|
| Dauer         |    33|     59|    148|   158|   247|    760|   5536|   2185|
| Zuletzt bereinigt | 19192| 59396| 58265| 59553| 59355|   98|  57686|  59167|
| Letzte Dauer  |     7|     53|     78|   158|   148|      0|    168|    157|
| Freigegeben   |     7|2382261|2381143|     0|   140|  30261|4488382|1140338|
| Testdauer     |      |  15098|  15319|  1320|  2935|  15616|       |  93948|

Nach Hinzufügen von `BusyIndicatorRefresh`:

| `BusyIndicatorRefresh` |  L  |  F  |  N  |
|------------------------|-----|-----|-----|
|                   50ms |15720|15753| 1239|
|                  100ms |15435|15550| 1211|
|                  500ms |15220|15397| 1188|
|                 2500ms |15170|15162| 1183|


#### DM32 (USB)

Vor `cleaner`:

| GC-Kennzahl   |DM32 I|DM32 L |DM32 F |DM32 N|DM32 K|DM32 C |DM32 R |DM32 T|
|---------------|------|-------|-------|------|------|-------|-------|------|
| Zyklen        |     0|      6|      6|     0|     0|   1349|     15|     1|
| Bereinigt     |     0|2530293|2618873|     0|     0| 483501|6571504| 57541|
| Dauer         |     0|   1462|   1378|     0|     0|    600|   6455|    48|
| Zuletzt bereinigt |  0| 421768| 439698|     0|     0|    102| 438050| 57541|
| Letzte Dauer  |     0|    248|    295|     0|     0|      0|    428|    48|
| Testdauer     |     0|   6716|   6660|     0|      |  25391|       |  1316|

Nach `cleaner`:

| GC-Kennzahl   |DM32 I|DM32 L |DM32 F |DM32 N|DM32 K|DM32 C |DM32 R |DM32 T |
|---------------|------|-------|-------|------|------|-------|-------|-------|
| Zyklen        |     0|      0|      0|     0|     0|   1350|      4|      1|
| Bereinigt     |     0|      0|      0|     0|     0| 382759|1748084| 438443|
| Dauer         |     0|      0|      0|     0|     0|    461|   2400|    644|
| Zuletzt bereinigt |  0|      0|      0|     0|     0|     99| 438997| 438443|
| Letzte Dauer  |     0|      0|      0|     0|     0|      0|    606|    644|
| Freigegeben   |     0|2383434|2383489|     0|  5145|  30261|4522881|1147855|
| Testdauer     |     0|   5293|   5401|   465|  2433|  25203|       | 141828|

| `BusyIndicatorRefresh` |  L  |  F  |  N  |
|------------------------|-----|-----|-----|
|                   50ms | 5687| 5697|  495|
|                  100ms | 5464| 5544|  466|
|                  500ms | 5259| 5357|  447|
|                 2500ms | 5218| 5318|  446|


## Matrizenmultiplikation: Vergleich über Modelle und Versionen
Laufzeiten der Matrizenmultiplikation auf verschiedenen Rechnermodellen.
MatC = MatA * MatB.
MatA und MatB sind mittelgroße Matrizen der Dimension [25x25].
Beide Matrizen werden vorab mit einem Zufallsgenerator erzeugt, wobei jedes Element durch das Äquivalent von (-->Num(Ran#))/(-->Num(Ran#)) als Gleitkommazahl erzwungen wird. Für HP48GX und HP50g werden zudem numerische Arrays verwendet.
Vor jedem Testfall wird eine Speicherbereinigung durchgeführt (LastX vor dem Start gelöscht/minimiert), und das Ergebnis wird verworfen, damit keine Zeit für seine Anzeige anfällt.

Alle Zeiten in Sekunden. Typischerweise kürzeste Laufzeit aus 3 Durchläufen.

| Konfiguration | Zeit    | Version        | Kommentar                     |
|---------------|---------|----------------|-------------------------------|
| 48GX          | 27.34   | Hp48-R 1993    |  12 (15 intern) Stellen       |
| HP50g         | 14.06   | Rev.#2.15 2009 |  12 (15 intern) Stellen       |
| HP50g         |  0.15   | HPGCC3 2009    | a)  15-16 Stellen             |
| DM42 Batterie |  1.82   | DM42 3.23      |   Free42 3.1.8,  34 Stellen   |
| DM42 USB      |  0.80   | DM42 3.23      |   Free42 3.1.8   34 Stellen   |
| DM42n Batterie|  29.    | DB50X 0.8.5    | b) HwFP 15 Stellen            |
| DM42n USB     |  7.45   | DB50X 0.8.5    | b) HwFP 15 Stellen            |
| DM42n USB     |  0.55   | DB50X 0.8.6-10 |  HwFP  5 Stellen              |
| DM42n Batterie|  1.87   | DB50X 0.8.6-10 |  HwFP  5 Stellen              |
| DM42n USB     |  0.67   | DB50X 0.8.6-10 |  HwFP 15 Stellen              |
| DM42n Batterie|  2.33   | DB50X 0.8.6-10 |  HwFP 15 Stellen              |
| DM42n USB     |  1.15   | DB50X 0.8.6-10 |  24 Stellen                   |
| DM42n Batterie|  4.16   | DB50X 0.8.6-10 |  24 Stellen                   |
| DM42n USB     |  1.57   | DB50X 0.8.6-10 |  34 Stellen                   |
| DM42n Batterie|  5.48   | DB50X 0.8.6-10 |  34 Stellen                   |
| DM42n USB     |  5.61   | DB50X 0.8.6-10 | c) 100 Stellen                |

a) rein numerische Matrixbibliothek in HPGCC3 mit binären Double-Werten, entspricht
   15–16 Dezimalstellen, Rechner auf 120 MHz übertaktet.
b) fast die gesamte Zeit entfällt auf Speicheroperationen und Speicherbereinigung.
c) 400 Zufallsbits für die Funktion ran#.

<!--- !DMNONE --->
