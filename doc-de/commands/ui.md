# Benutzeroberfläche

## EditorCopy

Kopiert den ausgewählten Text in die Zwischenablage.

## EditorCut

Schneidet die Textauswahl in die Zwischenablage aus.


## EditorPaste

Fügt den Inhalt der Zwischenablage in die Befehlszeile ein.

## EditorSearch

Inkrementelle Suche im Texteditor.


## Wait

Wartet auf einen Tastendruck oder eine Zeitspanne.

Ist das Argument größer als 0, wird das Programm für die angegebene Anzahl von
Sekunden unterbrochen, die auch gebrochen sein kann.

Ist das Argument 0 oder negativ, wird unbegrenzt gewartet, bis eine Taste
gedrückt wird. Der Tastencode der gedrückten Taste wird auf den Stack gelegt.
Ist das Argument negativ, wird während des Wartens das aktuelle Menü auf dem
Bildschirm angezeigt.

Das folgende Programm zählt zum Beispiel etwa 3 Sekunden lang:

```rpl
1 30 for i
   i 1 disp
   0.1 wait
next
```

## Prompt

Zeigt eine Meldung im Kopfbereich an und hält dann das laufende Programm an, um
auf eine Benutzereingabe zu warten. Der Benutzer drückt die Taste `Run`, um die
Ausführung fortzusetzen, nachdem er die verlangten Schritte ausgeführt hat.

Das folgende Programm zeigt z. B. eine Meldung oben am Bildschirm an und wartet
dann darauf, dass der Benutzer eine Zahl auf den Stack legt und die Taste `Run`
drückt. Das Programm legt dann die nächste Zahl auf den Stack.

```rpl
«
	"Enter number then press Run" Prompt
    1 +
    "Next number" →Tag
»
```

Nach dem Start des Programms kann man einen Wert eingeben und dann mit der Taste
`Run` links von `+` die Ausführung fortsetzen:

```rpl
123
```


## Input

Fordert zur Dateneingabe in der Befehlszeile auf und verhindert dabei den
Zugriff des Benutzers auf Stack-Operationen.

Bei der Ausführung von `INPUT` wird der Stack- bzw. Verlaufsbereich ausgeblendet,
und die Programmausführung wird für die Dateneingabe in der Befehlszeile
unterbrochen. Der Inhalt des Aufforderungsarguments wird oben am Bildschirm
angezeigt. Je nach zweitem Argument enthält die Befehlszeile außerdem den Inhalt
eines Strings oder ist leer.

Ein Druck auf _ENTER_ setzt die Programmausführung fort und liefert den Inhalt
der Befehlszeile als String.

Das Befehlszeilenargument kann ein Text sein, der den Anfangsinhalt der
Befehlszeile festlegt, oder eine Liste mit bis zu drei Elementen:

* Das Objekt, das den Anfangsinhalt der Befehlszeile festlegt
* Eine Cursorposition in der Befehlszeile, wobei der Index bei 1 beginnt und 0
  das Ende der Befehlszeile bezeichnet; oder eine Liste bzw. ein Array mit Zeile
  und Spalte, jeweils ab 1, wobei 0 das Zeilenende bzw. die letzte Spalte
  bezeichnet.
* Ein Validierungsobjekt

Das Validierungsobjekt gibt an, wie die Eingabe geprüft wird. Ist es ein Text
oder Symbol, kann es einer der folgenden Werte sein (Groß-/Kleinschreibung wird
nicht beachtet):

* `α`, `alpha` oder `text` wählt den Textmodus und aktiviert den Alpha-Modus.
  Der Wert wird als Text zurückgegeben.
* `alg`, `algebraic` oder `expression` wählt den algebraischen Modus, mit dem
  sich ein Ausdruck eingeben lässt. Der Wert wird bei `alg` als Text
  zurückgegeben (zur Kompatibilität mit HP), bei `algebraic` als algebraischer
  Wert (einschließlich Zahlen) und bei `expression` als Ausdrucksobjekt.
* `value` oder `object` prüft, ob die Befehlszeile ein einzelnes gültiges
  RPL-Programm beschreibt. Dieses Objekt wird auf den Stack gelegt.
* `v`, `values` oder `objects` prüft, ob die Befehlszeile gültige RPL-Syntax
  enthält, die eine beliebige Folge von Objekten sein kann. Das Ergebnis wird als
  Text zurückgegeben, der mit `Obj→` ausgewertet werden kann. Dieser Modus ist
  mit der HP-Verwendung kompatibel.
* `p`, `prog` oder `program` prüft, ob die Befehlszeile eine gültige Folge von
  Befehlen in RPL-Syntax ist, und liefert ein Programmobjekt, als wäre die
  Benutzereingabe von `«»` umschlossen.
* `n` oder `number` prüft, ob die Eingabe ein Zahlenwert ist (Ganzzahlen,
  Dezimalzahlen, Brüche und komplexe Zahlen), und legt die Zahlenwerte auf den
  Stack.
* `r` oder `real` prüft, ob die Eingabe ein reeller Zahlenwert ist.
* `i` oder `integer` prüft, ob die Eingabe eine positive oder negative Ganzzahl
  ist.
* `positive` oder `natural` prüft, ob die Eingabe ein positiver Zahlenwert ist.

Im allgemeinen Fall ist das Validierungsobjekt ein Programm, das bei Erfolg
einen Wert auf dem Stack ablegt. Die Eingabe wird erst akzeptiert, wenn das
Programm genau einen Wert auf den Stack gelegt hat.

Das folgende Programm lässt den Benutzer z. B. eine Zahl mit dem Vorgabewert
`42` eingeben und addiert dann eins dazu:

```rpl
«
	"Enter number" { 42 0 number } INPUT
    1 +
    "Next number" →Tag
»
```

Das obige Programm weist Eingaben ab, die keine Zahlen sind.

Das folgende Programm zeigt eine eigene Validierung. Es akzeptiert nur
Eingabewerte, die ein Vielfaches von 42 sind.

```rpl
«
	"Enter multiple of 42"
    { 42 0 « Text→Integer → x « if x 42 mod 0 = then x end » » }
    INPUT
    1 +
    "Next number" →Tag
»
```

## KeyEval

Simuliert einen Tastendruck aus einem Programm heraus.

`KeyEval` nimmt eine [Tastenposition](#tastenpositionen) vom Stack und verarbeitet
diese Taste genau so, als wäre sie auf der Tastatur gedrückt worden,
einschließlich der in der Tastenposition kodierten Shift-, Alpha- und
Kleinbuchstaben-Modifikatoren. Die Tastenposition wird vom Stack entfernt.

Mit `KeyEval` lassen sich in Programmen Tastaturaktionen programmgesteuert
auslösen, z. B. um einen auf einer Taste liegenden Befehl aufzurufen, Text aus
einer Benutzer-Tastenbelegung einzufügen oder ein Menü zu öffnen.

Ist `UserMode` aktiv, werden die in `KeyMap` gespeicherten
Benutzer-Tastenbelegungen berücksichtigt, andernfalls gilt die
Standardbelegung der Tastatur.

Die Tastenposition hat dasselbe Format `rc.ph`, das für `AssignKey` und
`RecallKeys` im Abschnitt [User Mode](#UserModeMenu) beschrieben ist. Für eine
Taste ohne Shift genügt ein ganzzahliger Zeilen-/Spaltenwert wie `34`. Tasten mit
Shift oder Alpha verwenden ein Dezimalsuffix; so ist `45.2` die mit linkem Shift
betätigte Rücktaste.

Das folgende Programm legt z. B. `1` auf den Stack und simuliert dann den Druck
auf die Taste, die `SIN` auswertet:

```rpl
« 1 34 KeyEval »
```

Siehe auch `Wait`, das auf einen echten Tastendruck wartet und dessen
Tastenposition liefert, sowie `KeyCode`, das das einer Taste zugeordnete Objekt
liefert, ohne es auszuführen.


## KeyCode

Liefert das einer Taste zugeordnete Objekt, ohne es auszuführen.

`KeyCode` nimmt eine [Tastenposition](#tastenpositionen) aus der obersten
Stack-Ebene und ersetzt sie durch das Objekt, das dieser Taste gerade zugeordnet
ist: einen Befehl, ein Programm, einen Text oder ein Menüobjekt. Das Objekt wird
nicht ausgewertet.

Die Suche berücksichtigt das aktuelle Softmenü, ein mit der Simulator-Option
`-k` geladenes Tastaturlayout und die Standardbelegung der Tastatur.
Benutzer-Tastenbelegungen aus dem Verzeichnis `KeyMap` werden nicht gelesen; zu
deren Untersuchung dient `RecallKeys`.

Das Format der Tastenposition ist dasselbe wie bei `AssignKey`, `KeyEval` und
`Wait`. Siehe [Key positions](#tastenpositionen) im Abschnitt zum Benutzermodus.

Das folgende Beispiel liefert den Befehl, der auf der `SIN`-Taste ohne Shift
liegt (Zeile 3, Spalte 4):

```rpl
34 KeyCode
@ Expecting sin
```

Die Rücktaste mit linkem Shift liegt auf Position `45.2`:

```rpl
45.2 KeyCode
@ Expecting ClearThingsMenu
```


## Key

Momentanen Zustand der Tastatur abfragen


## DOFORM
Einen Variablenbezeichner mit einer Formularliste übernehmen


## EDINSERT
Gegebenen Text in den Editor einfügen


## EDREMOVE
Zeichen im Editor an der Cursorposition entfernen


## EDLEFT
Cursor im Editor nach links bewegen


## EDRIGHT
Cursor im Editor nach rechts bewegen


## EDUP
Cursor im Editor nach oben bewegen


## EDDOWN
Cursor im Editor nach unten bewegen


## EDSTART
Cursor im Editor an den Textanfang bewegen


## EDEND
Cursor im Editor an das Textende bewegen


## EDLSTART
Cursor im Editor an den Anfang der aktuellen Zeile bewegen


## EDLEND
Cursor im Editor an das Ende der aktuellen Zeile bewegen


## EDTOKEN
Ein vollständiges Wort an der Cursorposition im Editor entnehmen


## EDACTOKEN
Ein Wort links von der Cursorposition entnehmen (geeignet für Autovervollständigung)


## EDMODE
Cursormodus im Editor ändern


## SETTHEME
Systemfarbschema festlegen


## GETTHEME
