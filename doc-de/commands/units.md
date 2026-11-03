# Operationen mit Einheiten

## UnitValue

Liefert den Zahlenteil eines Objekts mit Einheit.

`3_km`  ▶ `3`

## BaseUnits

Rechnet alle Einheitenfaktoren in ihre Basiseinheiten um.

`3_km`  ▶ `3000_m`


## Convert

Rechnet einen Wert von einer Einheit in eine andere um. Der Wert in der zweiten Stack-Ebene wird in die Einheit des Objekts in der ersten Stack-Ebene umgerechnet. Berücksichtigt wird nur die Einheit in der ersten Ebene, deren Zahlenwert wird ignoriert. Zum Beispiel:

`3_km` `2_m` ▶ `3000_m`



## FactorUnit

Klammert die Einheit aus Ebene 1 aus dem Einheitenausdruck des Einheitenobjekts in Ebene 2 aus.

`1_W` `1_N` ▶ `1_N*m/s`


## →Unit

Erzeugt ein Einheitenobjekt aus einer reellen Zahl und dem Einheitenteil eines Einheitenobjekts.
`→Unit` versieht eine Zahl mit einer Einheit, indem es die Zahl mit dem
Einheitenteil eines Einheitenobjekts kombiniert. Der Zahlenteil des
Einheitenobjekts wird ignoriert.

`→Unit` ist die Umkehrung von `Unit→` bzw. von `Obj→`, angewendet auf ein Einheitenobjekt.

```rpl
@ Will be 3000_km
3000 2_km →Unit
```

## UnitsSIPrefixCycle

Legt einen Präfix-Zyklus für SI-Einheiten fest, der mit der Taste `Cycle`
(_EEX_ bzw. _×10ⁿ_, neben _O_) in der Befehlszeile durchlaufen wird. Der Zyklus
wird als Textstring angegeben, der alle gewünschten Präfixe in der Reihenfolge
enthält, in der sie erscheinen sollen. Diese Einstellung wird in der Variablen
`UnitsSIPrefixCycle` im aktuellen Verzeichnis gespeichert.

Beispiel: Nach `"cmkμ" UnitsSIPrefixCycle` zeigt die Eingabe _1_ ___ _m_ __
_×10ⁿ_ den Wert `1_cm` in der Befehlszeile. Ein weiterer Druck auf _×10ⁿ_ ändert
die Befehlszeile in `1_mm`, ein weiterer in `1_km`.
