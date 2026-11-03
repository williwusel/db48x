## Catalog

Der Befehl `Catalog` wird im _Alpha_-Modus durch den Befehl `+` ausgelöst, sonst
über 🟨 _+_ (_CAT_). Er ist ein Katalog mit automatischer Vervollständigung
aller verfügbaren Befehle bzw. Zeichen.

Bei der Eingabe eines Programms werden alle Befehle angezeigt, die zum bisher
eingegebenen Text passen. Hat man z. B. `A` eingegeben, werden alle Befehle, die
ein `A` enthalten, in alphabetischer Reihenfolge angezeigt. Gibt man ` ACO ` ein,
werden ` ACOS `, ` ACOSH ` und ` DataColumn ` (eine mögliche Schreibweise von
` ColΣ `) angezeigt.

Innerhalb von Text werden alle Zeichen angezeigt, die mit dem zuletzt
eingegebenen Zeichen verwandt sind. Hat man z. B. `A` eingegeben, werden
Möglichkeiten angeboten, `A` mit Akzenten zu versehen oder das griechische `α`
bzw. das verwandte Zeichen `ª` auszuwählen. Wird kein passendes Zeichen
gefunden, erscheint das `CharactersMenu`, in dem man bestimmte Zeichen aus
vordefinierten Kategorien auswählen kann.


## CharactersMenu

Das `CharactersMenu`, erreichbar über 🟦 _2_ (_CHAR_), bietet eine bequeme
Möglichkeit, Zeichen einzufügen.

Bei der Texteingabe zeigt auch der [Catalog](#Catalog) passende Zeichen an bzw.
das Zeichenmenü, wenn keines gefunden wird.

Die Zeichenmenüs und das Verhalten des Katalogs lassen sich über die Datei
`config/characters.csv` anpassen. Jede Zeile dieser Datei enthält zwei Texte:

* Der erste ist der Name des Menüs. Ist der Name leer, wird das Menü nicht
  angezeigt, sondern dient dazu, zu einem gegebenen Zeichen verwandte Zeichen zu
  finden.

* Der zweite ist die Liste der anzuzeigenden Zeichen.

Einige sprachspezifische Untermenüs des Zeichenmenüs ermöglichen eine
*Transliteration*, bei der die Buchstaben der jeweiligen Sprache ausgewählt
werden. Verwendet man z. B. das Zeichenmenü für Griechisch in Kleinbuchstaben,
fügt die Eingabe von `A` das Zeichen `α` (griechisches kleines Alpha) ein.
Wiederholtes Drücken derselben Taste durchläuft die Möglichkeiten, hier `ά` und
`ª`, bevor wieder `α` erscheint.


## ConstantsMenu

Das `ConstantsMenu` bietet Zugriff auf zahlreiche, nach Kategorien geordnete
[Konstanten](#constants). Dazu gehören grundlegende mathematische Konstanten wie
`π` oder `e` sowie Konstanten aus Chemie, Physik, Informatik oder Geschichte.

Das Konstantenmenü wird durch die Datei `config/constants.csv` definiert. Es
lohnt sich, diese Datei an die eigenen Bedürfnisse anzupassen.


## ToggleCustomMenu

Der Befehl `ToggleCustomMenu` schaltet zwischen dem `VariablesMenu` und dem
`CustomMenu` um. Er liegt normalerweise auf der Taste _VAR_: Der erste Druck
zeigt die Variablen im aktuellen Verzeichnis, der zweite ein benutzerdefiniertes
Menü, sofern vorhanden.


## CustomMenu

Der Befehl `CustomMenu` aktiviert ein Menü, das durch die gleichnamige Variable
definiert ist. Der Inhalt der Variablen sollte zu einem Array oder einer Liste
ausgewertet werden, deren Elemente entweder Arrays bzw. Listen der Form
`{ Name Wert }` sind oder Objekte, die direkt im Menü zugänglich gemacht werden.
Eine Beschreibung des Formats von Menübeschreibungen findet sich unten bei `Menu`.

Der Befehl `Menu` definiert die Variable `CustomMenu` und zeigt das
entsprechende benutzerdefinierte Menü an.


## Menu

Dieser Befehl zeigt ein Systemmenü an oder definiert ein benutzerdefiniertes Menü.

Ist das Objekt auf dem Stack ein Menüname, wie ihn typischerweise `RecallMenu`
liefert, aktiviert `Menu` dieses Menü.

Ist das Objekt auf dem Stack `0`, wirkt `Menu` wie `LastMenu` und zeigt das
zuletzt gewählte Menü. Andere Zahlenwerte, die in der HP-Implementierung
eingebaute Menüs auswählen, führen zum Fehler `Unimplemented`.

Ist das Objekt auf dem Stack ein Array oder eine Liste, setzt `Menu` damit den
Wert der Variablen `CutomMenu` und verhält sich dann wie der Befehl
`CustomMenu`, zeigt also das durch die Liste definierte Menü an.

Folgendes definiert ein `CustomMenu`, das Zehnerpotenzen addiert oder subtrahiert

```rpl
{ { "1+"   «   1 + » } { "1-"   «   1 - » }
  { "10+"  «  10 + » } { "10-"  «  10 - » }
  { "100+" « 100 + » } { "100-" « 100 - » } }
MENU
```

Mit einer Matrix lässt sich ein Menü mit vertikal gestapelten Menüeinträgen
definieren. So kann man z. B. ein Menü definieren, mit dem sich die Variablen
`X` und `Y` speichern, auswerten oder löschen lassen:

```rpl
[ [ X                      Y                      ]
  [ { ">X" « 'X' Store » } { ">Y" « 'Y' Store » } ]
  [ { "-X" « 'X' Purge » } { "-Y" « 'Y' Purge » } ] ]
MENU
```

## TMenu

Der Befehl `TMenu` funktioniert wie [Menu](#menu), definiert aber nicht die
Variable `CustomMenu`. Das entstehende Menü ist temporär und wird weder von
`RecallMenu` noch vom Menüverlauf in `LastMenu` gefunden.

Folgendes definiert zum Beispiel ein temporäres Menü mit einigen Primzahlen

```rpl
{ 2 3 5 7 11 13 97 197 397 797 997 1097 1297 1597 1697 1997 2297 2797 }
TMENU
```


## RecallMenu

Liefert den letzten Menüeintrag bzw. `0`, wenn kein Menü aktiv ist. Der
zurückgegebene Wert kann als Argument für `Menu` oder `TMenu` verwendet werden.
