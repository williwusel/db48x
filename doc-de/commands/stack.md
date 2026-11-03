# Stack-Manipulation

## ClearStack

Entfernt alle Objekte vom Stack


## Depth
Liefert die aktuelle Stack-Tiefe


## Drop
Entfernt ein Objekt vom Stack

`X` ▶


## Drop2
Entfernt zwei Objekte vom Stack


## DropN
Entfernt N Objekte vom Stack; N steht in Ebene 1.


## Duplicate
Dupliziert ein Objekt auf dem Stack


## Duplicate2
Dupliziert zwei Objekte auf dem Stack


## DuplicateTwice
Dupliziert dasselbe Objekt zweimal auf dem Stack

## DuplicateN
Dupliziert eine Gruppe von N Objekten; N steht in Stack-Ebene 1

## LastArguments
Legt die letzten Argumente wieder auf den Stack.
Befehlsargumente werden abhängig von den Einstellungen `SaveLastArguments` und
`ProgramLastArguments` gespeichert.

## LastX
Legt das letzte erste Argument auf den Stack.

Diesen Befehl gibt es auf den HP-RPL-Rechnern nicht. Er erleichtert die
Anpassung von RPN-Programmen, die LastX häufiger verwenden.

## Undo
Stellt den Stack so wieder her, wie er vor der Ausführung des letzten
interaktiven Befehls war. Der Befehl kann auch in einem Programm verwendet
werden, stellt dann aber den Zustand vor der Programmausführung wieder her.

## NDUPN
Ein Objekt N-mal vervielfältigen und N zurückgeben


## Nip
Entfernt das Objekt in Ebene 2 des Stacks


## Over
Dupliziert das Objekt in Ebene 2 des Stacks


## Pick
Dupliziert das Objekt an Position N des Stacks


## Pick3
Dupliziert das Objekt in Ebene 3 des Stacks


## Roll
Verschiebt das Objekt aus Ebene N nach Ebene 1


## RollD
Verschiebt das Objekt aus Ebene 1 nach Ebene N


## Rot
Verschiebt das Objekt aus Ebene 3 nach Ebene 1


## Swap
Vertauscht die Objekte in Ebene 1 und 2

Belegt auf der Taste _X⇆Y_

`Y` `X` ▶ `X` `Y`


## Unpick
Verschiebt das Objekt aus Ebene 1 nach Ebene N.


## UnRot
Verschiebt das Objekt aus Ebene 1 nach Ebene 3


## IFT
Objekte auf dem Stack bedingt auswerten


## IFTE
Objekte auf dem Stack bedingt auswerten


## STKPUSH
Einen Schnappschuss des aktuellen Stacks auf den Undo-Stack legen


## STKPOP
Einen Stack-Schnappschuss vom Undo-Stack holen


## STKDROP
Einen Schnappschuss vom Undo-Stack verwerfen


## STKPICK
Den Schnappschuss aus Ebene N in den aktuellen Stack kopieren


## STKDEPTH
Tiefe des Undo-Stacks abfragen


## STKNEW
Einen Schnappschuss des aktuellen Stacks auf den Undo-Stack legen und den aktuellen Stack leeren
