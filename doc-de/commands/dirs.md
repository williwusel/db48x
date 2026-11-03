# Variables

Variablen sind benannte Speicherplätze für RPL-Werte.

## Store

Speichert ein Objekt an einem angegebenen Ort. Zum Beispiel speichert `2 'ABC' STO` den Wert `2` in einer globalen Variablen namens `ABC`.

`Value` `Name` ▶

Der Wert `Value` wird an einen durch `Name` bezeichneten Speicherort kopiert. Der Speicherort hängt vom Typ von `Name` ab, der in einem Ausdruck in Anführungszeichen stehen kann:

* Symbol oder Ganzzahl: Der Wert wird in einer globalen Variablen dieses Namens im aktuellen Verzeichnis gespeichert, die bei Bedarf angelegt wird. Ob Ganzzahlen als Variablennamen verwendet werden können, hängt von der Einstellung `NumberedVariables` ab.

* Liste oder Array: Der Name ist ein Pfad durch verschachtelte Verzeichnisse. Jedes Element außer dem letzten muss ein vorhandenes Verzeichnis bezeichnen; das letzte Element ist der Variablenname in diesem Verzeichnis. Zum Beispiel speichert `42 { SubDirTest FortyTwo } STO` den Wert `42` in der Variablen `FortyTwo` im Verzeichnis `SubDirTest`. Ein Pfad kann mit [HomeDirectory](#HomeDirectory) beginnen, um auf das Home-Verzeichnis zu verweisen.

* Verzeichnisvariable: Enthält der Zielname bereits ein Verzeichnis, muss auch der neue Wert ein Verzeichnis sein (der den alten Baum ersetzt). Wird ein Wert, der kein Verzeichnis ist, über einen Verzeichnisnamen gespeichert, wird `No directory` gemeldet.

* Lokaler Name: Der Wert wird in der entsprechenden lokalen Variablen gespeichert.

* Name einer Einstellung: Der Wert wird für die entsprechende Einstellung verwendet, als wäre der Einstellungsbefehl ausgeführt worden. Zum Beispiel hat `16 'Base' STO` dieselbe Wirkung wie `16 Base`.

* Text: `Value` wird in einer Datei dieses Namens im [Flash-Speicher](#flash-speicher) gespeichert.


## Recall
Ruft ein Objekt von einem angegebenen Ort ab. Zum Beispiel ruft `'ABC' RCL` den Wert einer globalen Variablen namens `ABC` ab.

`Name` ▶ `Value`

Der Wert `Value` wird von einem durch `Name` bezeichneten Speicherort geholt. Der Speicherort hängt vom Typ von `Name` ab, der in einem Ausdruck in Anführungszeichen stehen kann:

* Symbol oder Ganzzahl: Der Wert wird aus einer globalen Variablen dieses Namens im aktuellen oder einem übergeordneten Verzeichnis geholt. Ob Ganzzahlen als Variablennamen verwendet werden können, hängt von der Einstellung `NumberedVariables` ab.

* Liste oder Array: Der Name ist ein Pfad durch verschachtelte Verzeichnisse, wie bei [Store](#Store). Jedes Element außer dem letzten muss ein vorhandenes Verzeichnis bezeichnen; das letzte Element ist die abzurufende Variable. Fehlt ein Pfadbestandteil, schlägt das Abrufen mit `Undefined name` fehl.

* Lokaler Name: Der Wert wird aus der entsprechenden lokalen Variablen geholt.

* Name einer Einstellung: Der Wert wird aus der entsprechenden Einstellung geholt. Zum Beispiel liefert `'Base' RCL` den aktuellen, mit `Base` gesetzten Wert.

* Text: `Value` wird aus einer Datei dieses Namens im [Flash-Speicher](#flash-speicher) geholt


## Flash-Speicher

Die Rechner von SwissMicros haben einen eingebauten Flash-Speicher, der als USB-Laufwerk dient, wenn der Rechner an einen Computer angeschlossen ist. DB48X kann mit den normalen Befehlen `STO` und `RCL` in diesen Flash-Speicher schreiben und daraus lesen, indem man einfach einen Text mit dem Dateinamen als Argument `Name` dieser Befehle angibt.

Das Dateiformat hängt von der Endung des Namens ab:

* `.txt`: Der Wert wird als Text gespeichert.

* `.48s`: Der Wert wird als Quellcode im Textformat gespeichert. Der Unterschied zu `.txt`-Dateien besteht darin, dass Textobjekte in Anführungszeichen gesetzt werden.

* `.48b`: Der Wert wird in einem versionsspezifischen Binärformat gespeichert. Dieses Format ist garantiert nur von derselben Firmware-Version lesbar, die es geschrieben hat, ist aber kompakter, schneller und energiesparender als das Quellformat.

* `.csv`: Der Wert wird im CSV-Format (kommagetrennte Werte) gespeichert. Das ist vor allem für Arrays und Listen interessant, die so mit Tabellenkalkulationen und anderen PC-Anwendungen ausgetauscht werden können, die CSV-Dateien lesen oder schreiben.


## STO+
Einen Wert zum Inhalt einer Variablen addieren

Der Variablenname kann in Ebene 1 oder Ebene 2 stehen. Die Operation erfolgt in
Stack-Reihenfolge, wobei der Name durch den Inhalt der Variablen ersetzt wird:
`'L' "x" STO+` hängt `"x"` an die Liste in `L` an, während `"x" 'L' STO+` es
voranstellt.


## STO-
Einen Wert vom Inhalt einer Variablen subtrahieren

Der Variablenname kann in Ebene 1 oder Ebene 2 stehen. Die Operation erfolgt in
Stack-Reihenfolge: Enthält `A` den Wert `5`, speichert `'A' 2 STO-` den Wert `3`
in `A`, während `2 'A' STO-` den Wert `-3` speichert.


## STO×
Den Inhalt einer Variablen mit einem Wert multiplizieren

Der Variablenname kann in Ebene 1 oder Ebene 2 stehen. Die Operation erfolgt in
Stack-Reihenfolge, was bei nicht kommutativen Multiplikationen wie der
Matrizenmultiplikation eine Rolle spielt.


## STO÷
Den Inhalt einer Variablen durch einen Wert dividieren

Der Variablenname kann in Ebene 1 oder Ebene 2 stehen. Die Operation erfolgt in
Stack-Reihenfolge: Enthält `A` den Wert `5`, speichert `'A' 2 STO÷` den Wert
`5/2` in `A`, während `2 'A' STO÷` den Wert `2/5` speichert.


## RCL+
Den Inhalt einer Variablen zu einem Wert auf dem Stack addieren


## RCL-
Den Inhalt einer Variablen von einem Wert auf dem Stack subtrahieren


## RCL×
Einen Wert auf dem Stack mit dem Inhalt einer Variablen multiplizieren
Der Wert der Variablen wird von rechts multipliziert, falls die Multiplikation
nicht kommutativ ist (z. B. Matrizenmultiplikation).


## RCL÷
Einen Wert auf dem Stack durch den Inhalt einer Variablen dividieren


## Increment
Eins zum Inhalt einer Variablen addieren


## Decrement
Eins vom Inhalt einer Variablen subtrahieren


## Purge

Löscht eine globale Variable aus dem aktuellen Verzeichnis

`Name` kann ein Symbol, ein Name in Anführungszeichen oder eine Liste (bzw. ein
Array) von Namen sein, um mehrere Variablen mit einem Befehl zu löschen.

Verweist `Name` auf eine Verzeichnisvariable, gelingt `Purge` nur, wenn dieses
Verzeichnis leer ist (keine Variablen enthält). Beim Löschen eines nicht leeren
Verzeichnisses wird `Non-empty directory` gemeldet. Mit
[PurgeDirectory](#PurgeDirectory) lässt sich ein Verzeichnis samt Inhalt
entfernen.

*Hinweis*: `Purge` entfernt eine Variable nur aus dem aktuellen Verzeichnis,
nicht aus übergeordneten Verzeichnissen. Da [Recall](#Recall) Variablenwerte auch
aus übergeordneten Verzeichnissen holt, kann `'X' Purge 'X' Recall` einen Wert
für `X` aus einem übergeordneten Verzeichnis liefern. Mit [PurgeAll](#PurgeAll)
lässt sich eine Variable auch in übergeordneten Verzeichnissen löschen. Für
`PurgeAll` gilt dieselbe Einschränkung für nicht leere Verzeichnisse.

## PurgeAll

Löscht eine globale Variable aus dem aktuellen und den übergeordneten
Verzeichnissen.

*Hinweis*: Existiert eine Variable gleichen Namens in mehreren übergeordneten
Verzeichnissen, kann `PurgeAll` mehrere Variablen löschen. Mit [Purge](#Purge)
löscht man eine Variable nur im aktuellen Verzeichnis.


## CreateDirectory

Legt ein oder mehrere leere Verzeichnisse im aktuellen Verzeichnis an.

`Name` kann ein einzelner Verzeichnisname oder eine Liste (bzw. ein Array) von
Namen sein. Zum Beispiel legt `{ Tools Examples } CreateDirectory` sowohl
`Tools` als auch `Examples` an. Existiert einer der Namen bereits, wird ein
Fehler gemeldet.


## PurgeDirectory

Löscht eine globale Variable aus dem aktuellen Verzeichnis, einschließlich des Verzeichnisinhalts.

`PurgeDirectory` verhält sich bei gewöhnlichen Variablen wie [Purge](#Purge). Bei
einer Verzeichnisvariablen entfernt es das Verzeichnis und alles darin, auch
wenn das Verzeichnis nicht leer ist. `Name` kann wie bei `Purge` eine Liste
(bzw. ein Array) von Namen sein.


## UpDirectory
In das übergeordnete Verzeichnis wechseln


## HomeDirectory
In das Verzeichnis HOME wechseln


## DirectoryPath
Pfad des aktuellen Verzeichnisses abfragen


## Variables

Listet alle sichtbaren Variablen eines Verzeichnisses auf

▶ `{ Variables... }`


## TypedVariables

Listet Variablen eines bestimmten Typs auf

`type` ▶ `{ Variables... }`
`{ types... }` ▶ `{ Variables... }`

Eine Liste der Typen findet sich beim Befehl `Type`.

## Copy

Kopiert einen Wert in eine globale Variable. Gedacht ist dies vor allem für die
algebraische Schreibweise, es funktioniert aber auch in RPL. Das HP50G Advanced
Reference Manual bezeichnet diesen Befehl als _▶ (Store)_.

```rpl
'(2+5)▶X' EVAL
42 'A' ▶ 1 +
{} X + A + +
@ Expecting { 43 7 42 }
```

Der Befehl legt das gespeicherte Objekt auf den Stack. Die zurückgegebene Kopie
ist ein direkter Verweis auf das gespeicherte globale Objekt und belegt keinen
zusätzlichen Speicher.

## Assignment

Eine Zuweisung ist ein RPL-Objekt der Form `Name=Value`, das eine globale
Variable auf einen bestimmten Wert setzt. Sie soll vor allem die interaktive
Verwendung von Bibliotheksgleichungen erleichtern.

Eine Zuweisung wertet `Value` aus, speichert das Ergebnis in `Name` und legt das
ursprüngliche Zuweisungsobjekt auf den Stack. Ist die Einstellung
`PushEvaluatedAssignment` aktiv, enthält das auf den Stack gelegte
Zuweisungsobjekt den ausgewerteten Wert, andernfalls (Standard) den nicht
ausgewerteten Wert.

Die Syntax `Name=Value` wird nur außerhalb von Ausdrücken akzeptiert. In
Ausdrücken steht `Name=Value` für den Operator `=` angewendet auf `Name` und
`Value` und dient unter anderem zum Definieren von Gleichungen für den Löser.
Erscheint ein Zuweisungsobjekt in einem Ausdruck, wird es als `Value▶Name`
dargestellt, sodass es beim erneuten Parsen zu einer `Copy`-Operation wird.


### Zuweisungen mit dem Löser

Zuweisungen sind im Zusammenspiel mit dem Löser nützlich. Das folgende Beispiel
löst eine einfache Dreiecksgleichung für bestimmte Werte von `α` und `β`.

Dieses Beispiel erfordert `ExplicitConstants`, da sowohl `α` als auch `γ` Namen
eingebauter Konstanten sind.

```rpl
ExplicitConstants
```

Nach dieser Einstellung kann man `α`, `β` und `γ` verwenden, ohne einen Konflikt
mit Konstantennamen zu riskieren:

```rpl
α=20 β=30
'ROOT(α+β+γ=180;γ;0)' EVAL
@Expecting γ=130.
```

```rpl
β=30 γ=60
'ROOT(α+β+γ=180;α;0)' EVAL
@Expecting α=90.
```

Der interaktive Stack ermöglicht in Verbindung mit den Schaltflächen `Eval` oder
`Edit` die Rückkehr zu früheren Werten. Das lässt sich auch mit dem interaktiven
`SolvingMenu` ausprobieren:

```rpl
'α+β+γ=180' STEQ RCEQ
SolvingMenu
```

Anschließend kann man `AutomaticConstants` wiederherstellen.

```rpl
AutomaticConstants
```


### PushEvaluatedAssignment

Beim Auswerten von `A='2+3*5'` wird `A=17` auf den Stack gelegt.

### PushOriginalAssignment

Beim Auswerten von `A='2+3*5'` wird `A='2+3*5'` auf den Stack gelegt.


## ORDER

Ordnet die Variablen im aktuellen Verzeichnis neu.

`{ Names... }` ▶

`Names` ist eine Liste (bzw. ein Array) von Variablennamen in der gewünschten
Reihenfolge. Jeder Name muss im aktuellen Verzeichnis existieren. Namen dürfen
in Anführungszeichen stehen. Zuerst aufgeführte Variablen erscheinen zuerst in
der Anzeige von [Variables](#Variables) und im Variablenmenü; nicht in der Liste
genannte Variablen des Verzeichnisses behalten ihre relative Reihenfolge und
werden nach den aufgeführten eingeordnet.

Enthält das Verzeichnis z. B. `C`, `B` und `A` (in dieser Reihenfolge), ordnet
`{ 'A' 'B' 'C' } ORDER` sie zu `A`, `B`, `C` um.


## QUOTEID
Einfache Anführungszeichen um einen Variablennamen setzen


## UNQUOTEID
Einfache Anführungszeichen von einem Variablennamen entfernen


## HIDEVAR
Eine Variable verbergen (unsichtbar machen)


## UNHIDEVAR
Eine verborgene Variable sichtbar machen


## CLVAR
Alle Variablen und leeren Unterverzeichnisse im aktuellen Verzeichnis löschen


## LOCKVAR
Variable schreibschützen


## UNLOCKVAR
Variable wieder les- und schreibbar machen


## RENAME
Den Namen einer Variablen ändern



## SPROP
Eine Eigenschaft in einer Variablen speichern


## RPROP
Eine Eigenschaft einer Variablen abrufen


## PACKDIR
Ein Verzeichnis in ein bearbeitbares Objekt packen
