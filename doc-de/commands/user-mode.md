# UserModeMenu

Wie die meisten HP-Rechner bietet DB48X einen „Benutzermodus“ (User Mode), in
dem die Tastatur ganz oder teilweise neu belegt werden kann. So lässt sich die
Tastatur an bestimmte Aufgaben anpassen, etwa wenn die Standardbelegung für eine
bestimmte Situation nicht optimal ist.

Der Benutzermodus wird mit 🟨 _2_ (`ToggleUserMode`) aktiviert.
Ist `UserModeOnce` gewählt, aktiviert der erste Druck den Benutzermodus nur für
eine Taste, ein zweiter Druck rastet den Benutzermodus ein.
Ist `UserModeLock` gewählt, schaltet jede Betätigung den Benutzermodus ein bzw. aus.

## KeyMap

Tastenbelegungen sind bei DB48x nicht global, anders als bei `ASN` auf
HP-Rechnern. Stattdessen werden sie in einer speziellen Variablen namens `KeyMap`
gespeichert (eigentlich ein Verzeichnis mit nummerierten Variablen). Dadurch sind
verzeichnisbezogene Tastenbelegungen möglich, und Tastenbelegungen lassen sich
mit normalen Werkzeugen wie `Store` und `Recall` bearbeiten.

Ist im aktuellen Verzeichnis eine `KeyMap` vorhanden, hat sie Vorrang, solange
man sich in diesem Verzeichnis befindet. Tastenbelegungen aus den übergeordneten
Verzeichnissen werden aber weiterhin berücksichtigt, sofern sie nicht
überschrieben werden. Tastenbelegungen bilden also eine Hierarchie. Wird in keiner
`KeyMap`-Variablen der übergeordneten Verzeichnisse eine Belegung gefunden, gilt
die Standardbelegung der Taste.

## Tastenpositionen

Wie bei HP-Rechnern werden Tastenbelegungen über eine Tastenposition angegeben.
Die Tastenposition hat die Form `rc.ph`, wobei `r` die Zeilennummer, `c` die
Spaltennummer, `p` die Shift-Ebene ist und `h` angibt, ob die Taste gehalten
wurde. Die Shift-Ebene hat folgende Werte, wobei `7`, `8` und `9`
DB48X-Erweiterungen sind.

* `0`: Ohne Shift (nur bei der Eingabe; zurückgegebene Werte verwenden `1`)
* `1`: Ohne Shift
* `2`: Linke Shift-Taste
* `3`: Rechte Shift-Taste
* `4`: Alpha, Großbuchstaben
* `5`: Alpha, Großbuchstaben, linke Shift-Taste
* `6`: Alpha, Großbuchstaben, rechte Shift-Taste
* `7`: Alpha, Kleinbuchstaben
* `8`: Alpha, Kleinbuchstaben, linke Shift-Taste
* `9`: Alpha, Kleinbuchstaben, rechte Shift-Taste

Zum Beispiel hat die Taste für `SIN` die Position `34.1`, die Taste für das mit
rechtem Shift erreichbare `MAT`-Menü über der Taste `9` die Position `54.3` und
die Taste für `Z` im Alpha-Modus die Position `74.4`.


## Verhalten des zugeordneten Objekts

Wird die Taste im Benutzermodus verwendet, wird das zugeordnete Objekt
ausgewertet. Während der Bearbeitung wird das zugeordnete Objekt dagegen in die
Befehlszeile eingefügt. Das unterscheidet sich von HP-Rechnern, die in diesem
Fall nichts tun.

Ist das zugeordnete Objekt ein Text, wird er stets unverändert in den
Texteditor eingefügt. Enthält der Text ein TAB-Zeichen (`9 CHR`), wird der
Cursor automatisch an diese Stelle gesetzt.

## AssignKey

Der Befehl `ASN` legt das Verhalten einer bestimmten Taste im Benutzermodus fest.
Er nimmt zwei Argumente entgegen: ein Objekt und eine
[Tastenposition](#key-position). Die Belegung wird in der Variablen `KeyMap` des
aktuellen Verzeichnisses abgelegt.

Um eine Belegung zu löschen, ordnet man der Taste `StandardKey` zu.

Um zum Beispiel den Befehl `asn` der Taste in der dritten Zeile und vierten Spalte (standardmäßig _sin_) zuzuordnen, verwendet man:
```rpl
'ASN' 34 ASN
```

Um die Standardbelegung dieser Taste wiederherzustellen, verwendet man:
```rpl
'StandardKey' 34 ASN
```

## StoreKeys

Belegt mehrere Tasten der Benutzertastatur, indem bestimmten Tasten Objekte
zugeordnet werden. Das Argument ist eine Liste, in der auf das zuzuordnende
Objekt jeweils die Position folgt, im selben Format wie bei `ASN`.

Um zum Beispiel im Alpha-Modus den geshifteten Tasten `A` bis `F` griechische
Buchstaben zuzuordnen, verwendet man folgenden Code:
```rpl
{ "α" 21.5 "β" 22.5 "γ" 23.5 "δ" 24.5 "ε" 25.5 "φ" 26.5 }
STOKEYS
@ Save for RecallKeys below
```

## RecallKeys

Ruft die aktuelle Benutzer-Tastenbelegung des aktuellen Verzeichnisses ab.

Mit den Tastenbelegungen aus dem Beispiel zu `StoreKeys` entspricht die Ausgabe
der dort übergebenen Liste.

```rpl
RCLKEYS
@ Expecting { "α" 21.5 "β" 22.5 "γ" 23.5 "δ" 24.5 "ε" 25.5 "φ" 26.5 }
```

Dabei werden die Tastenbelegungen des aktuellen Verzeichnisses und aller
übergeordneten Verzeichnisse zusammengeführt; letztere erscheinen am Ende der
Liste, jeweils nach einer Folge wie `1` `UpDir`, `2` `UpDir` usw.
Tastendefinitionen nach einer solchen Folge werden von `StoreKeys` ignoriert, da
es nur die Tastenbelegung des aktuellen Verzeichnisses ändert.

## DeleteKeys

Löscht Tastenbelegungen.

Ist das Argument eine bestimmte Tastenposition, wird die Belegung dieser
Position entfernt. Der folgende Code entfernt z. B. die zuvor festgelegte
Belegung der Taste `E`:

```rpl
25.5 DELKEYS
```

Ist das Argument eine Liste, werden alle darin angegebenen Positionen gelöscht.
Um z. B. die im obigen Beispiel festgelegten Belegungen der Tasten `A`, `B` und
`F` zu entfernen, verwendet man:

```rpl
{ 21.5 22.5 26.5 } DELKEYS
```

Ist das Argument `0`, werden alle Belegungen im aktuellen Verzeichnis entfernt.
Um z. B. die oben festgelegten Belegungen zu entfernen, verwendet man:

```rpl
0 DELKEYS
```


## StandardKey

`StandardKey` wird als Argument an `AssignKey` oder `StoreKeys` übergeben, um
eine bestimmte Tastenbelegung zu löschen.


## UserMode

Aktiviert den Benutzermodus. Die gegenteilige Einstellung ist `UserModeOff`.

## UserModeOff

Deaktiviert den Benutzermodus. Die gegenteilige Einstellung ist `UserMode`.

## ToggleUserMode

Schaltet `UserMode` ein bzw. aus. Ist `UserModeLock` nicht gesetzt, aktiviert
der erste Aufruf von `ToggleUserMode` den Benutzermodus für eine einzelne
Operation, der zweite Aufruf aktiviert ihn dauerhaft, bis er abgeschaltet wird.

`ToggleUserMode` liegt standardmäßig auf 🟨 _2_.

## UserModeLock

Rastet den Benutzermodus bei Verwendung von `ToggleUserMode` ein, d. h. der
Benutzermodus wird nach der ersten Operation nicht automatisch abgeschaltet. Die
gegenteilige Einstellung ist `UserModeOnce`.

## UserModeOnce

Aktiviert den temporären Benutzermodus, bei dem die erste Betätigung von
`ToggleUserMode` den Benutzermodus nur für eine einzelne Operation aktiviert. Die
gegenteilige Einstellung ist `UserModeLock`.
