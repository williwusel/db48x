# Vergleiche

Vergleichsoperatoren nehmen zwei Eingaben entgegen und liefern einen
Wahrheitswert, `True` oder `False`.

Bei zusammengesetzten Objekten gilt die lexikographische Ordnung.
Bei Text gilt die Reihenfolge der Unicode-Codepunkte.


## True

Stellt den logischen Wert „wahr“ dar, das Gegenteil von `False`.

## False

Stellt den logischen Wert „falsch“ dar, das Gegenteil von `True`.


## =

Prüft, ob zwei Werte mathematisch gleich sind.
Dabei wird nicht der Typ des Objekts geprüft, sondern sein Wert.
Mit dem Vergleichsoperator `=` lassen sich Gleichungen wie `'X=1'` bilden,
etwa zur Verwendung mit dem numerischen Löser `Root`.

```rpl
@ Expecting True
'1=2.0-1.0' Evaluate
```

In den meisten Fällen ist `=` der beste Ersatz für `==` in Programmen, die für
die HP-Varianten von RPL geschrieben wurden.


## ≠

Prüft, ob zwei Werte mathematisch verschieden sind. Das Gegenteil von `=`.

```rpl
@ Expecting False
'1≠2.0-1.0' Evaluate
```

## ==

Prüft, ob zwei Objekte nach Auswertung der Namen identisch sind
(im Gegensatz zu `same`, das Namen nicht auswertet).

```rpl
A=1
'A==1' Evaluate
@ Expecting True
```

Anders als `=` berücksichtigt `==` den Typ des Objekts, d. h. `'1==1.0'`
ergibt `False`.

```rpl
'1==2.0-1.0' Evaluate
@ Expecting False
```

## Same

Prüft, ob zwei Objekte identisch sind, ohne Namen auszuwerten
(im Gegensatz zu `==`).

```rpl
A=1
'A' 1 SAME
@ Expecting False
```


## <

Prüft, ob der erste Wert kleiner als der zweite ist.

```rpl
{}
1 2 < + 2.3 1.2 < +
"ABC" "DEF" < + "a" "à" < +
{ 1 2 3 } { 1 2 4 } < + { 1 2 3 } { 1 2 3 } < +
@ Expecting { True False True True True False }
```

## ≤

Prüft, ob der erste Wert kleiner als oder gleich dem zweiten ist.

```rpl
{}
1 2 ≤ + 2.3 1.2 ≤ +
"ABC" "DEF" ≤ + "a" "à" ≤ +
{ 1 2 3 } { 1 2 4 } ≤ + { 1 2 3 } { 1 2 3 } ≤ +
@ Expecting { True False True True True True }
```

## >

Prüft, ob der erste Wert größer als der zweite ist.

```rpl
{}
1 2 > + 2.3 1.2 > +
"ABC" "DEF" > + "a" "à" > +
{ 1 2 3 } { 1 2 4 } > + { 1 2 3 } { 1 2 3 } > +
@ Expecting { False True False False False False }
```

## ≥

Prüft, ob der erste Wert größer als oder gleich dem zweiten ist.

```rpl
{}
1 2 ≥ + 2.3 1.2 ≥ +
"ABC" "DEF" ≥ + "a" "à" ≥ +
{ 1 2 3 } { 1 2 4 } ≥ + { 1 2 3 } { 1 2 3 } ≥ +
@ Expecting { False True False False False True }
```
