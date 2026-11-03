# Befehle für Uhrzeit und Datum

## DateMenu

Zeigt ein Softmenü mit Datumsbefehlen, darunter:

* `Date`
* `DateTime`
* `DateAdd`
* `DateSub`
* `SetDate`
* `JulianDayNumber`
* `DateFromJulianDayNumber`

## TimeMenu

Zeigt ein Softmenü mit Zeitbefehlen:

* `Time`
* `ToHMS`
* `FromHMS`
* `HMSAdd`
* `HMSSub`
* `ChronoTime`
* `Ticks`
* `DateTime`
* `Wait`
* `TimedEval`
* `SetTime`


## Datumsformat

Das Datumsformat ist `YYYYMMDD` (JJJJMMTT), optional mit einem Nachkommaanteil
für die Uhrzeit, also `YYYYMMDD.HHMMSS`.

Hinweis: Das Datumsformat unterscheidet sich absichtlich vom Format des HP-48.

## Zeitformat

Das Zeitformat ist `HH.MMSS`, optional mit Hundertstelsekunden, also `HH.MMSSCC`.


## SetDate

Setzt das aktuelle Systemdatum.

Das Datumsformat ist `YYYYMMDD`, optional mit einem Nachkommaanteil für die
Uhrzeit, also `YYYYMMDD.HHMMSS`. Ist der Nachkommaanteil null, wird die Uhrzeit
nicht geändert.

Hinweis: Das Datumsformat unterscheidet sich absichtlich vom Format des HP-48.


## Date+

Addiert Tage zu einem [Datum](#date). Das Datumsformat ist `YYYYMMDD`, optional
mit einem Nachkommaanteil für die Uhrzeit, also `YYYYMMDD.HHMMSS`, und optional
mit einer Einheit, also `YYYMMDD_date`. Die Einheit bewirkt die Darstellung als
Datum.

Um zum Beispiel das Datum zu berechnen, das 22222 Tagen im Leben eines gewissen
anonymen Programmierers entspricht, verwendet man folgenden Code:

```rpl
19681205 22222 DATE+
@ Expecting Mon 8/Oct/2029
```

Der Gegenbefehl zur Berechnung der Differenz zwischen zwei Daten ist `DDays`.

Der Befehl akzeptiert die Eingaben in beliebiger Reihenfolge. Lassen sich jedoch
beide Eingaben als Datum interpretieren, gilt die erste als Datum und die zweite
als Anzahl von Tagen.

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'DATEADD(19681205;22222)'
@ Expecting Mon 8/Oct/2029
```


## SetTime

Setzt die aktuelle Uhrzeit aus einem Stack-Wert `HH.MMSSCC`.

Es kann auch ein HMS-Wert angegeben werden, wie ihn der Befehl `Time` liefert.


## →HMS

Wandelt eine dezimale Zeitangabe in das Format `HH.MMSS` (Stunden, Minuten,
Sekunden) um.

So werden z. B. zwölfeinhalb Stunden in zwölf Stunden und dreißig Minuten
umgewandelt:

```rpl
12.5 →HMS
@ Expecting 12:30:00
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→HMS(12.5)'
@ Expecting 12:30:00
```


## HMS→

Wandelt eine Zeitangabe im Format `HH.MMSS` (Stunden, Minuten, Sekunden) in
einen Zahlenwert um.

DB48x wandelt die Zeit in einen Bruch um, damit das Ergebnis exakt bleibt:

```rpl
12.30 HMS→
@ Expecting 12 ¹/₂
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'HMS→(12.30)'
@ Expecting 12 ¹/₂
```


## HMS+

Addiert Zeitangaben im Format `HH.MMSS`.

```rpl
10.30 2.40 HMS+
@ Expecting 13:10:00
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'HMS+(10.30;2.40)'
@ Expecting 13:10:00
```


## HMS-

Subtrahiert Zeitangaben im Format `HH.MMSS`

```rpl
10.30 2.40 HMS-
@ Expecting 7:50:00
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'HMS-(10.30;2.40)'
@ Expecting 7:50:00
```

## →DMS

Wandelt einen Wert in das DMS-Format um.

Der Befehl `→DMS` wandelt einen Dezimalwert in das DMS-Format (Grad, Minuten,
Sekunden) um. Die Eingabe wird als Dezimalgrad interpretiert und in das
DMS-Format umgewandelt. Das Ergebnis ist ein Einheitenobjekt mit der Einheit
`_dms`.

```rpl
12.5 →DMS
@ Expecting 12°30′00″
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→DMS(12.5)'
@ Expecting 12°30′00″
```

## DMS→

Wandelt einen Wert aus dem DMS-Format um.

Der Befehl `DMS→` wandelt einen DMS-Wert (Grad, Minuten, Sekunden) in
Dezimalform um. Die Eingabe kann ein Einheitenobjekt mit der Einheit `_dms`
sein. Das Ergebnis ist ein Dezimalwert in Grad.

```rpl
12.30 DMS→
@ Expecting 12 ¹/₂
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'DMS→(12.30)'
@ Expecting 12 ¹/₂
```

## DMS+

Addiert Werte im DMS-Format.

```rpl
12.30 10.40 DMS+
@ Expecting 23°10′00″
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'DMS+(12.30;10.40)'
@ Expecting 23°10′00″
```

## DMS-

Subtrahiert Werte im DMS-Format.

```rpl
12.30 10.40 DMS-
@ Expecting 1°50′00″
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'DMS-(12.30;10.40)'
@ Expecting 1°50′00″
```

## Ticks

Liefert die Systemuhr in Millisekunden


## TEVAL
EVAL ausführen und die verstrichene Zeit messen


## Date

Liefert das aktuelle Systemdatum als Einheitenobjekt der Form `YYYYMMDD_date`.
Es wird auf dem Stack entsprechend den Datumsformat-Einstellungen angezeigt,
ähnlich wie in der Kopfzeile, z. B. `23/Feb/2024` oder `2024-02-23`.


## DateTime

Liefert das aktuelle Systemdatum als Einheitenobjekt der Form `YYYYMMDD_date`.
Es wird auf dem Stack entsprechend den Datumsformat-Einstellungen angezeigt,
ähnlich wie in der Kopfzeile, z. B. `23/Feb/2024` oder `2024-02-23`.

## DDays

Anzahl der Tage zwischen zwei Daten.

Um die Anzahl der Tage im Jahr 2024 zu berechnen, verwendet man:
```rpl
20250101 20240101 DDAYS
@ Expecting 366 d
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'DDAYS(20250101;20240101)'
@ Expecting 366 d
```

## Time

Liefert die aktuelle Systemzeit als Einheitenobjekt der Form `HH.MMSS_hms`.
Sie wird auf dem Stack als `HH:MM:SS` angezeigt.


## JulianDayNumber

Liefert die Julianische Tageszahl für das angegebene Datum und die Uhrzeit.

Für Daten wird der gregorianische Kalender angenommen.
Der gregorianische Kalender springt vom 04.10.1582 auf den 15.10.1582.
Dieser Befehl ignoriert diese Lücke, daher kann die von ihm gelieferte
Julianische Tageszahl für Daten bis einschließlich 14.10.1582 von anderen
Umrechnern abweichen, etwa dem
[The NASA Julian Date/Time Converter](https://ssd.jpl.nasa.gov/tools/jdc).

Ein Julianisches Datum beginnt um **12 Uhr mittags** Weltzeit (UT): Die ganze
Tageszahl gehört zu 12 Uhr, Mitternacht liegt einen halben Tag früher. Erster Tag
des Jahrtausends, 12 Uhr:
```rpl
20000101.120000 JDN
@ Expecting 2 451 545
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'JDN(20000101.120000)'
@ Expecting 2 451 545
```

## Datefromjuliandaynumber

Liefert das Datum zu einer gegebenen Julianischen Tageszahl.

Der Befehl wandelt eine Julianische Tageszahl in ein Datum im gregorianischen
Kalender um. Er ist die Umkehrung des Befehls `JDN`.

```rpl
2451545 JDN→
@ Expecting Sat 1/Jan/2000, 12:00:00
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'JDN→(2451545)'
@ Expecting Sat 1/Jan/2000, 12:00:00
```
