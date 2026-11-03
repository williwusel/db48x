# Bitweise Operationen

Bitweise Operationen sind Bitmanipulationen wie Rotationen und Verschiebungen
(Shifts). Sie arbeiten auf [Zahlen mit Basis](#based-numbers),
[Ganzzahlen](#integers) oder [große Ganzzahlen](#big-integers). Bei Zahlen mit Basis
erfolgt die Operation auf der durch die Einstellung [WordSize](#wordsize)
festgelegten Anzahl von Bits. Bei Ganzzahlen wird die maximale Anzahl von Bits
durch die Einstellung [MaxNumberBits](#maxnumberbits) festgelegt.

## ShiftLeft

Verschiebt den Wert um ein Bit nach links.

`Value` ▶ `Value*2`

## ShiftLeftByte

Verschiebt den Wert um ein Byte (8 Bit) nach links.

`Value` ▶ `Value*256`

## ShiftLeftCount

Verschiebt den Wert um eine gegebene Anzahl von Bits nach links.

`Value` `Shift` ▶ `Value*2^Shift`

## ShiftRight

Verschiebt den Wert um ein Bit nach rechts.

`Value` ▶ `Value/2`

## ShiftRightByte

Verschiebt den Wert um ein Byte (8 Bit) nach rechts.

`Value` ▶ `Value/256`

## ShiftRightCount

Verschiebt den Wert um eine gegebene Anzahl von Bits nach rechts.

`Value` `Shift` ▶ `Value/2^Shift`

## ArithmeticShiftRight

Verschiebt den Wert um ein Bit nach rechts und erhält dabei das Vorzeichenbit.

`Value` ▶ `Signed(Value)/2`

## ArithmeticShiftRightByte

Verschiebt den Wert um ein Byte (8 Bit) nach rechts und erhält dabei das Vorzeichenbit.

`Value` ▶ `Signed(Value)/256`

## ArithmeticShiftRightCount

Verschiebt den Wert um eine gegebene Anzahl von Bits nach rechts und erhält dabei das Vorzeichenbit.

`Value` `Shift` ▶ `Signed(Value)/2^Shift`

## RotateLeft

Rotiert den Wert um ein Bit nach links.

`Value`  ▶ `RLC(Value, 1)`


## RotateLeftByte

Rotiert den Wert um ein Byte (8 Bit) nach links.

`Value`  ▶ `RL(Value, 8)`

## RotateLeftCount

Rotiert den Wert um eine gegebene Anzahl von Bits nach links.

`Value`  `Shift` ▶ `RLC(Value, Shift)`


## RotateRight

Rotiert den Wert um ein Bit nach rechts.

`Value`  ▶ `RRC(Value, 1)`

## RotateRightByte

Rotiert den Wert um ein Byte (8 Bit) nach rechts.

`Value`  ▶ `RRC(Value, 8)`

## RotateRightCount

Rotiert den Wert um eine gegebene Anzahl von Bits nach rechts.

`Value` `Shift` ▶ `RRC(Value, Shift)`

# Logical operations

Logische Operationen arbeiten auf [Wahrheitswerten](#boolesche-werte).
Sie können auf Zahlen arbeiten, wobei ein Wert ungleich null `True` und der
Wert null `False` darstellt. Auf [Zahlen mit Basis](#based-numbers) arbeiten sie
bitweise auf der durch die Einstellung [WordSize](#wordsize) festgelegten Anzahl
von Bits.

## Or

Logisches inklusives „Oder“: Das Ergebnis ist wahr, wenn mindestens eine Eingabe wahr ist.

`Y` `X` ▶ `Y or X`


## And

Logisches „Und“: Das Ergebnis ist wahr, wenn beide Eingaben wahr sind.

`Y` `X` ▶ `Y and X`

## Xor

Logisches exklusives „Oder“: Das Ergebnis ist wahr, wenn genau eine Eingabe
wahr ist.

`Y` `X` ▶ `Y xor X`


## Not

Logisches „Nicht“: Das Ergebnis ist wahr, wenn die Eingabe falsch ist.

`X` ▶ `not X`


## NAnd

Logisches „Nicht-Und“: Das Ergebnis ist wahr, außer wenn beide Eingaben wahr sind.

`Y` `X` ▶ `Y nand X`


## NOr

Logisches „Nicht-Oder“: Das Ergebnis ist wahr, außer wenn mindestens eine Eingabe wahr ist.

`Y` `X` ▶ `Y nor X`

## Implies

Logische Implikation: Das Ergebnis ist wahr, wenn die erste Eingabe falsch oder
die zweite Eingabe wahr ist.

`Y` `X` ▶ `Y implies X`

## Equiv

Logische Äquivalenz: Das Ergebnis ist wahr, wenn beide Eingaben wahr oder
beide Eingaben falsch sind.

`Y` `X` ▶ `Y equiv X`

## Excludes

Logische Exklusion: Das Ergebnis ist wahr, wenn die erste Eingabe wahr oder
die zweite Eingabe falsch ist.

`Y` `X` ▶ `Y excludes X`
