# Flags

Flags sind Wahrheitswerte, die der Benutzer setzen und abfragen kann.
Benutzer-Flags werden durch eine natürliche Zahl bezeichnet. Es gibt `MaxFlags` Benutzer-Flags (Standard: 128).
System-Flags werden durch den Namen einer Einstellung oder eine negative Ganzzahl bezeichnet.


## SETLOCALE
Die Trennzeichen ändern


## SETNFMT
Das Anzeigeformat für Zahlen ändern


## SetFlag

Setzt ein Benutzer- oder System-Flag.

`33 SF` setzt Benutzer-Flag 0.
`'MixedFractions' SetFlag` aktiviert die Einstellung `MixedFractions`.

## ClearFlag

Löscht ein Benutzer- oder System-Flag

## FlipFlag

Invertiert ein Benutzer- oder System-Flag

## TestFlagSet

Prüft, ob ein Flag gesetzt ist

## TestFlagClear

Prüft, ob ein Flag gelöscht ist

## TestFlagClearThenClear

Prüft, ob ein Flag gelöscht ist, und löscht es anschließend

## TestFlagSetThenClear

Prüft, ob ein Flag gesetzt ist, und löscht es anschließend

## TestFlagClearThenSet

Prüft, ob ein Flag gelöscht ist, und setzt es anschließend

## TestFlagSetThenSet

Prüft, ob ein Flag gesetzt ist, und setzt es anschließend

## FlagsToBinary

Ruft alle System-Flags als Binärzahl ab.


## BinaryToFlags

Speichert und ersetzt alle System-Flags aus einer Binärzahl
