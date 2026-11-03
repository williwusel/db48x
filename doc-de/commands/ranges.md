# Operationen mit Bereichen

Zu den Operationen mit Bereichen (Ranges) gehören klassische mathematische
Operationen wie `+` oder `sin`, Standard-Objektoperationen wie `Obj→` sowie die
unten aufgeführten speziellen Operationen.

## →Range

Bildet einen Bereich (Intervall der Form `a…b`) aus zwei einzelnen Komponenten
für den unteren und oberen Wert:

```rpl
2 3 →Range
@ Expecting 2…3
```

Die Eingabewerte werden sortiert, sodass der Bereich normalisiert ist:

```rpl
3 2 →Range
@ Expecting 2…3
```

Die Funktion kann auch eine andere Bereichsart in ein Intervall umwandeln:

```rpl
6±4 →Range
@ Expecting 2…10
```

Der Befehl kann in algebraischen Ausdrücken mit einem oder zwei Argumenten verwendet werden:

```rpl
'→Range(2;3)' →Num
@ Expecting 2…3
```

```rpl
'→Range(6±4)' →Num
@ Expecting 2…10
```

## →∆Range

Bildet einen Delta-Bereich (Bereich der Form `a±b`) aus zwei einzelnen
Komponenten für Mittelwert und Abweichung (Delta).

```rpl
4 6 →∆Range
@ Expecting 4±6
```

Negative Werte für das zweite Argument werden in positive umgewandelt:

```rpl
6 -4 →∆Range
@ Expecting 6±4
```

Die Funktion kann auch eine andere Bereichsart in die Delta-Form umwandeln:

```rpl
6±50% →∆Range
@ Expecting 6±3
```

Der Befehl kann in algebraischen Ausdrücken mit einem oder zwei Argumenten verwendet werden:

```rpl
'→∆Range(4;6)' →Num
@ Expecting 4±6
```

```rpl
'→∆Range(6±50%)' →Num
@ Expecting 6±3
```

## →%Range

Bildet einen Prozent-Bereich (Bereich der Form `a±b%`) aus zwei einzelnen
Komponenten für den Mittelwert und die prozentuale Abweichung:

```rpl
10 20 →%Range
@ Expecting 10±20%
```

Die Eingabewerte werden sortiert, sodass der Bereich normalisiert ist.

```rpl
1 -200 →%Range
@ Expecting 1±200%
```

Die Funktion kann auch eine andere Bereichsart in die Prozent-Form umwandeln:

```rpl
0…4 →%Range
@ Expecting 2±100%
```

Der Befehl kann in algebraischen Ausdrücken mit einem oder zwei Argumenten verwendet werden:

```rpl
'→%Range(10;20)' →Num
@ Expecting 10.±20.%
```

```rpl
'→%Range(0…4)' →Num
@ Expecting 2±100%
```

## →σRange

Bildet eine unsichere Zahl (Bereich der Form `a±σb`) aus zwei einzelnen
Komponenten für Mittelwert und Standardabweichung.

```rpl
100 2 →σRange
@ Expecting 100±σ2
```

Die Eingabewerte werden nicht sortiert, da ein großer Mittelwert eine kleinere
Standardabweichung haben kann.

Unsichere Zahlen lassen sich nicht in andere Bereichsarten umwandeln und
umgekehrt.

Der Befehl kann in algebraischen Ausdrücken mit zwei Argumenten verwendet werden:

```rpl
'→σRange(100;2)' →Num
@ Expecting 100±σ2
```


## FromRange

Entnimmt die Komponenten eines Bereichsobjekts: unteren und oberen Wert bei
Intervallen bzw. Mittelwert und Delta bei Delta-/Prozent-Bereichen.

```rpl
2…3 Range→ 2 →List
@ Expecting { 2 3 }
```

```rpl
6±4 Range→ 2 →List
@ Expecting { 6 4 }
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden und liefert dort automatisch eine Liste mit zwei Ergebnissen:

```rpl
'Range→(2…3)' →Num
@ Expecting { 2 3 }
```


## RangeUnion

Bildet die Vereinigung zweier Bereiche

```rpl
1…3 2…6 ∪
@ Expecting 1…6
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'∪(1…3;2…6)' →Num
@ Expecting 1…6
```


## RangeIntersect

Bildet die Schnittmenge zweier Bereiche

```rpl
1…3 2…6 ∩
@ Expecting 2…3
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'∩(1…3;2…6)' →Num
@ Expecting 2…3
```
