# Schnelleinstieg

Dieser Schnelleinstieg gibt einen raschen Überblick über die Fähigkeiten von
DB48X und zeigt, wie man es effizient nutzt. Zuerst sicherstellen, dass
[die neueste Version installiert](#installation) ist.

Die Taste _ON_ / _EXIT_ befindet sich unten links am Rechner. Mit ihr schaltet man
den Rechner ein, sie dient aber auch zum Verlassen von Vorgängen, z. B. zum
Abbrechen einer Dateneingabe.

DB48X ist ein RPL-Rechner, das heißt:

* Er übernimmt den stackbasierten Ansatz der „umgekehrten polnischen Notation“,
  der seit dem HP-35 ein zentrales Merkmal praktisch aller wissenschaftlichen
  Rechner von Hewlett-Packard ist. Die Argumente einer Funktion legt man auf den
  Stack, und die Operation entfernt ihre Argumente vom Stack, bevor sie ihr
  Ergebnis bzw. ihre Ergebnisse ablegt. Anders als bei früheren HP-Rechnern ist
  der RPL-Stack praktisch unbegrenzt.

![Stack and menus](img/stack-and-menus.bmp)

* Anders als einfachere frühere Rechner verwendet DB48x für die Dateneingabe eine
  _Befehlszeile_ mit fortgeschrittenen Textbearbeitungsfunktionen und einer
  reichhaltigen textbasierten Befehlssprache. Eine Möglichkeit, die Hunderte
  verfügbarer Befehle aufzurufen, ist, einfach ihren Namen einzutippen.

![Command-line and catalog](img/command-line-and-catalog.bmp)


[![Long demo of 0.7.0](http://img.youtube.com/vi/kzkjE8BZW10/0.jpg)](https://www.youtube.com/watch?v=kzkjE8BZW10&list=PLz1qkflzABy-Cs1R07zGB8A9K5Yjolmlf "Long demo of v0.7.0")


## Arithmetic operations

Berechnen wir die Fläche eines Raums, der aus einem Hauptteil von 6 mal 8,3 Metern
und einem zusätzlichen kleineren Teil von 3,5 mal 2,8 Metern besteht.

Eine erste Möglichkeit ist der stackbasierte Ansatz der umgekehrten polnischen
Notation mit folgender Tastenfolge: _6_, _ENTER_, _8_, _._, _3_, _×_, _3_,
_._, _5_, _ENTER_, _2_, _._, _8_, _×_, _+_. Das Ergebnis `59.6` erscheint auf dem
Stack. Vor dem Drücken der Taste _+_ waren die Zwischenergebnisse der beiden
Multiplikationen, `49.8` und `9.8`, auf dem Stack zu sehen.

<video src="https://github.com/c3d/db48x/assets/1695924/e185f3e8-dd36-4beb-a6c5-03bf489d91a7"></video>

RPL unterstützt auch die übliche algebraische Schreibweise. Die Berechnung beginnt
man mit der Taste _'()_. Der Editor enthält dann Hochkommas `''` mit dem Cursor
dazwischen. Der Cursor zeigt den Buchstaben `A` für algebraische Eingabe. Nun
_6_, _×_, _8_, _._, _3_, _+_, _3_, _._, _5_, _×_, _2_, _._, _8_ eingeben. Jetzt
sollte der Texteditor den ganzen Ausdruck zeigen, `'6·8.3+3.5·2.8'` oder
`'6×8.3+3.5×2.8'`. Nach `ENTER` erscheint der Ausdruck auf dem Stack. Die Taste
_=_ / _EVAL_ / _SPC_ (zwischen den Tasten _._ und _+_) wertet den Ausdruck aus
und liefert das Ergebnis `59.6`.

<video src="https://github.com/c3d/db48x/assets/1695924/ba81f9f0-ec4d-4619-bf95-c56c14210fc3"></video>

Algebraische und RPN-Berechnungen sind gleichwertig und lassen sich während einer
Berechnung beliebig mischen. Welche man verwendet, ist reine Geschmackssache. Die
algebraische Eingabe erleichtert es, den gesamten Ausdruck zu sehen, die RPN die
Sicht auf Zwischenergebnisse.


## Rechnen mit Brüchen

Berechnen wir nun, wie viele Kuchen wir für 22 Kinder brauchen, wenn jeder Kuchen
in 8 Stücke geteilt wird. Mit dem RPL-Ansatz tippen wir _2_, _2_, _ENTER_, _8_,
_÷_. In algebraischer Schreibweise tippen wir _'()_, _2_, _2_, _÷_, _8_, _ENTER_
und führen die Berechnung dann mit _=_ aus.

<video src="https://github.com/c3d/db48x/assets/1695924/89ebbf7a-f331-4729-a1b9-1527287daa3e"></video>

Mit den Standardeinstellungen sollte ein gemischter Bruch erscheinen, `2 ³/₄`.
Anders als viele Rechner rechnet DB48X standardmäßig exakt mit Brüchen, statt
genäherte Dezimalzahlen zu verwenden.

Mit dem Befehl `Cycle` auf der Taste _×10ⁿ_ lässt sich dieser Bruch in einen
Dezimalwert und zurück umwandeln. Der erste Druck zeigt `2.75`, der zweite zeigt
den Wert wieder als Bruch `2 ³/₄`.


## Mathematische Funktionen

DB48X bietet eine Reihe mathematischer Funktionen. Einige davon sind direkt auf
der Tastatur verfügbar.

Mit dem Satz des Pythagoras können wir die Länge der Diagonale eines Rechtecks mit
den Seiten 2 m und 3 m berechnen und in Millimetern anzeigen.

<video src="https://github.com/c3d/db48x/assets/1695924/899ad5f3-fd0b-4695-86bb-0b682a191422"></video>

In RPL tippen wir folgende Folge: _2_, _x²_ (🟨 _C_), _3_, _x²_, _+_, _√x_ (_C_),
_1_, _0_, _0_, _0_, _×_. Das dezimale Ergebnis `3 605.55127 546` erscheint auf dem
Stack. Die Ziffern des ganzzahligen Teils sind in Dreiergruppen, die Ziffern des
Nachkommateils in Fünfergruppen gegliedert.

Im algebraischen Modus tippen wir folgende Folge:
_'()_, _1_, _0_, _0_, _0_, _×_, _√x_,
_2_, _x²_ (🟨 _C_), _+_, _3_, _x²_, _ENTER_. Der mathematische Ausdruck erscheint
grafisch auf dem Stack. Er kann dann mit der Taste _=_ ausgewertet werden und
liefert dasselbe Ergebnis wie im RPL-Modus.


## Algebraische und RPN-Operationen mischen

Im algebraischen Ausdruck haben wir zuerst mit 1000 multipliziert, im RPL-Fall
zuletzt. Auch im algebraischen Modus können wir zuletzt mit 1000 multiplizieren.
Dafür gibt es mindestens zwei Wege.

<video src="https://github.com/c3d/db48x/assets/1695924/88cb7865-87cb-427e-b18b-33086bcbabd5"></video>

Der erste Weg ist, mit der Pfeiltaste die Klammern um das Argument der
Quadratwurzel zu verlassen: _'()_, _√x_, _2_, _x²_, _+_, _3_, _x²_, _▶︎_, _×_,
_1_, _0_, _0_, _0_, _ENTER_. Der Ausdruck mit der Multiplikation erscheint dann
auf dem Stack und kann mit der Taste _=_ ausgewertet werden.

Der zweite Weg ist, algebraische Eingabe und RPL zu mischen, mit folgender
Tastenfolge: _'()_, _√x_, _2_, _x²_, _+_, _3_, _x²_, _ENTER_. Jetzt liegt der
Ausdruck ohne die Multiplikation auf dem Stack. Mit _1_, _0_, _0_, _0_, _×_
multiplizieren wir ihn mit 1000. Der Ausdruck mit der Multiplikation erscheint
dann auf dem Stack und kann mit der Taste _=_ ausgewertet werden.


## Trigonometrische Funktionen

Angenommen, wir wollen eine Rampe aus einer Planke bauen. Dabei stellen sich
Fragen wie:

* Wenn die Planke 5 Meter lang ist und die Steigung 10 Grad beträgt, wie hoch
  reicht sie?

* Wenn wir 60 cm über dem Boden erreichen müssen, welche Steigung ist nötig?

<video src="https://github.com/c3d/db48x/assets/1695924/a90b32c4-a903-4421-a768-c6b6b2afddec"></video>

In RPL beantworten wir die erste Frage mit _1_, _0_, _SIN_, _5_, _×_. Das
Ergebnis erscheint in wissenschaftlicher Schreibweise als
`8.68240 88833 5×₁₀⁻¹`. Im algebraischen Modus tippen wir _'()_, _5_, _×_,
_SIN_, _1_, _0_, _ENTER_ und werten den Ausdruck dann mit _=_ aus. Das ergibt
dasselbe Ergebnis.

Die zweite Frage beantworten wir in RPL mit _6_, _0_, _ENTER_, _5_, _ENTER_,
_1_, _0_, _0_, _×_, _÷_, _sin⁻¹_ (🟨 _J_). Das Ergebnis erscheint als
`6.89210 25793 5 °`. Das ist ein Beispiel für ein *Einheitenobjekt*: Der Wert ist
mit einer Einheit verknüpft, hier dem Symbol `°`, das angibt, dass wir Grad
verwenden. DB48X unterstützt drei weitere Winkelmodi: Radiant, Gon und Vielfache
von π (Pi-Radiant).

Dieselbe Frage im algebraischen Modus zu beantworten, führt einen neuen kleinen
Tastaturtrick ein. Man tippt _'()_, _sin⁻¹_, _6_, _0_, _÷_, _'()_,
 _5_, _×_, _1_, _0_, _0_, _ENTER_ und wertet den Ausdruck dann mit der Taste
 _=_ aus. Beachtenswert ist der zweite Einsatz der Taste _'()_, die innerhalb
 eines Ausdrucks Klammern einfügt.


## Anzeigemodi auswählen

Die wissenschaftliche Schreibweise ist in diesem Fall vielleicht nicht die
lesbarste. Wie zeigen wir das Ergebnis mit drei Stellen an? Dafür verwenden wir
ein *Menü*. Menüs sind ein wesentlicher Bestandteil der Benutzeroberfläche von
DB48X.

<video src="https://github.com/c3d/db48x/assets/1695924/be997041-74f9-489b-9583-b94036b9dc33"></video>

Tippen wir 🟨 _O_ (_Disp_). Das zeigt das `DisplayModesMenu`. Das Menü belegt drei
Zeilen am unteren Bildschirmrand mit je sechs Spalten. Menüs bieten so schnellen
Zugriff auf 18 Funktionen: sechs direkt, sechs weitere mit einfachem Shift 🟨 und
nochmals sechs mit dem zweiten Shift 🟦. Durch wiederholtes Drücken der
Shift-Taste 🟨 werden die verschiedenen Menüzeilen hervorgehoben.

In der unteren Menüzeile ist der zweite Eintrag von links mit `Fix` beschriftet.
Der Anzeigemodus `Fix` zeigt eine feste Anzahl von Stellen nach dem
Dezimaltrennzeichen. Weitere Modi sind `Sci` für die wissenschaftliche
Schreibweise, `Eng` für die technische Schreibweise (der Exponent ist ein
Vielfaches von drei) und `Sig` für die Anzeige von höchstens einer gegebenen
Anzahl von Stellen.

Wir tippen _3_, _F2_, wobei _F2_ die zweite Taste von links in der obersten
Tastenreihe ist. Das aktiviert den Modus `Fix 3`, der drei Stellen nach dem
Dezimaltrennzeichen anzeigt. Die Anzeige ändert sich zu `0.868` für die Antwort
auf die erste Frage und `6.892 °` für die Antwort auf die zweite.


## Online-Hilfe zu einer Funktion anzeigen

Da DB48X sehr viele Befehle bietet, ist es nützlich, die eingebaute Hilfe zu Rate
ziehen zu können. Um Hilfe zu einem Befehl zu erhalten, hält man einfach die
entsprechende Taste gedrückt, bis die Hilfe erscheint. Um z. B.
[Hilfe zum Befehl](#std) unter der Beschriftung `Std` zu erhalten, hält man
einfach die Taste _F1_ gedrückt.

Das funktioniert auch bei normalen Tastaturoperationen. Hält man z. B. die Taste
_SIN_ gedrückt, erhält man die [Hilfe zum Sinusbefehl](#sin).

<video src="https://github.com/c3d/db48x/assets/1695924/55d312a4-3977-421e-9cdf-65d8b5ff5036"></video>

Bei Fragen zu einem bestimmten Befehl sollte man stets die Online-Hilfe zu Rate
ziehen.


## Operationen mit Winkeln

Der zuvor verwendete Befehl _sin⁻¹_ liefert einen *Winkel*, der in Grad angezeigt
wurde, dem Standard-Winkelmodus von DB48X. Auf Winkel angewendet, wechselt der
Befehl `Cycle` auf der Taste _×10ⁿ_ zwischen verschiedenen Winkeleinheiten: Grad,
Radiant, Gon und Pi-Radiant, d. h. eine Anzahl von Radiant, die als Vielfaches
von π angezeigt wird.

<video src="https://github.com/c3d/db48x/assets/1695924/5d23f388-b034-45cd-9d4d-7685b7f211f0"></video>

Die Funktion wechselt außerdem zwischen dezimaler und Bruchdarstellung von
Winkeln.

Für winkelbezogene Funktionen verwenden wir die Werkzeugtaste _⚙️_, die den Befehl
`ToolsMenu` aufruft. Dieser Befehl wählt ein Menü, das zum Wert auf dem Stack
passt. Bei Winkeln zeigt er das `AnglesMenu`, mit dem sich Winkel direkt
umrechnen lassen.

Mit der Taste 🟨 _F1_ wählen wir bei aktivem `AnglesMenu` den Befehl `→Deg`, um
einen Winkel in Grad umzurechnen, ebenso `→Rad` mit 🟨 _F2_ usw. Um den Winkel in
die Darstellung Grad/Minuten/Sekunden (DMS) umzurechnen, wählen wir `→DMS` mit
der Taste 🟦 _F1_, da diese Funktion auf der zweiten Ebene des Menüs liegt.

Winkel lassen sich schnell im DMS-Format eingeben, indem man bei der Eingabe
mehrmals _._ verwendet. Um z. B. 10°20′30″ einzugeben, tippt man einfach _1_, _0_,
_._, _2_, _0_, _._, _3_, _0_, _ENTER_.

In der Befehlszeile erscheint das als `10°20′30_dms`. Nach Drücken von _ENTER_
erscheint es auf dem Stack als `10°20′30″`.

Mit weiteren _._ in der Befehlszeile kann man Sekundenbruchteile hinzufügen, z. B.
_1_, _0_, _._, _2_, _0_, _._, _3_, _0_, _._, _4_, _0_, _._, _5_, _0_, _ENTER_,
was auf dem Stack als `10°20′30″4/5` erscheint.

Winkel lassen sich direkt mit den normalen Rechenfunktionen addieren oder
subtrahieren. Zum Beispiel addiert die Taste _+_ Winkel und passt dabei die
Winkeleinheiten bei Bedarf korrekt an.


## Operationen mit komplexen Zahlen

DB48X unterstützt komplexe Zahlen sowohl in kartesischer als auch in Polarform
(Zeigerform). Bei unserem Rampenprojekt brauchen wir z. B. vielleicht mehr als
eine Planke. Wie weit und wie hoch kommt man mit einer 5 Meter langen Planke mit
10 Grad Steigung, gefolgt von einer 3 Meter langen Planke mit 30 Grad Steigung?

<video src="https://github.com/c3d/db48x/assets/1695924/a17d5404-ad05-4a4d-8c62-069f327b3428"></video>

Um diese Frage zu beantworten, addieren wir zwei komplexe Zahlen in Polarform.
Zur Eingabe der komplexen Zahl für die erste Planke brauchen wir das
`ComplexMenu`, das mit der Taste _CPLX_ (🟨 _G_) aktiviert wird. Mit der Taste
_F1_ gibt man komplexe Zahlen in kartesischer Form ein, mit der Taste _F2_ in
Polarform.

Für unser Problem tippen wir einfach _CMPLX_ (🟨 _G_), dann _5_, _F2_, _1_, _0_,
_ENTER_, um die erste komplexe Zahl einzugeben. Der Stack zeigt den komplexen
Wert als `5∡10°`. Die zweite komplexe Zahl geben wir mit _3_, _F2_, _3_, _0_ ein
und addieren die beiden Werte mit der Taste _+_. Das Ergebnis erscheint als
`7.522+2.368ⅈ`, d. h. wir kommen etwa 7,5 Meter weit und 2,3 Meter über den
Boden.


## Einheitenumrechnung

Wer in den Vereinigten Staaten lebt, findet Ergebnisse in Metern vielleicht
unpraktisch. Mit den eingebauten Einheiten von DB48X lässt sich das obige Ergebnis
in Fuß, Yard oder Zoll umrechnen.

<video src="https://github.com/c3d/db48x/assets/1695924/1fd54b22-5d1e-42bc-ac3a-2be5770422cf"></video>

Mit 🟨 _5_ wählen wir das `UnitMenu`. Es zeigt einen Katalog von
Einheitenkategorien. Mit der Taste _F4_ wählen wir die Kategorie `Length`. Um
anzugeben, dass unser Ergebnis in Metern ist, wählen wir mit _F1_ die Einheit `m`.
Das Ergebnis erscheint nun als `7.522+2.368ⅈ m`. Dann rechnen wir es mit dem
Befehl `→yd` auf der Taste 🟨 _F2_ in Yard um.

Auf dieselbe Weise lässt sich in andere Einheiten des Menüs `Length` umrechnen.
Dieses Menü ist zu groß für den Bildschirm, daher wählt man mit der Taste _F6_
die nächste Menüseite mit weiteren Einheiten wie `in` oder `mm`. Anders als
HP-Rechner hat DB48X keine Taste `NXT`. Stattdessen erscheinen die Funktionen
`NXT` und `PREV` bei Bedarf im Menü selbst als _F6_ und 🟨 _F6_.


## Operationen mit ganzen Zahlen

[![Demo of v0.4.8](https://img.youtube.com/vi/tT5az2CIcnk/maxresdefault.jpg)](https://www.youtube.com/watch?v=tT5az2CIcnk&list=PLz1qkflzABy-Cs1R07zGB8A9K5Yjolmlf)

DB48X unterstützt exakte Arithmetik mit ganzen Zahlen und erlaubt so Berechnungen mit beliebiger Genauigkeit ohne Rundungsfehler.

### Ganze Zahlen eingeben

Ganze Zahlen gibt man direkt mit den Zifferntasten ein. Zum Beispiel tippt man _1_, _2_, _3_, _ENTER_, um die Zahl 123 einzugeben. Große Zahlen lassen sich ohne besondere Schreibweise eingeben – DB48X behandelt sie automatisch.

### Rechnen mit Ganzzahlen

Die Grundrechenarten funktionieren genau wie erwartet. Mit _1_, _2_, _3_, _ENTER_, _4_, _5_, _6_, _+_ addiert man 123 und 456 und erhält 579. Bei Ganzzahlen ist das Ergebnis immer exakt.

### Vorzeichen einer Zahl mit +/- ändern

Mit der Taste _+/-_ ändert man das Vorzeichen einer Zahl. Mit _1_, _2_, _3_, _ENTER_ und dann _+/-_ erhält man -123. Das funktioniert mit jedem Zahlentyp, einschließlich Ganzzahlen, Brüchen und Dezimalzahlen.

### Exakte Division

Dividiert man zwei Ganzzahlen, erzeugt DB48X standardmäßig einen Bruch. Mit _1_, _0_, _ENTER_, _3_, _÷_ erhält man `3¹/₃` (3 und 1/3). So bleibt die Rechnung exakt, ohne Rundungsfehler.

### Rechnen mit großen Zahlen: 2^40, 25!

DB48X kann mit sehr großen Zahlen umgehen. Mit _2_, _ENTER_, _4_, _0_, _↑_ berechnet man 2^40 und erhält 1.099.511.627.776. Für Fakultäten tippt man _2_, _5_, _ENTER_ und verwendet dann die Fakultätsfunktion (🟨 _F3_ im Menü Math), um 25! zu berechnen, was etwa 1,551121×10^25 ergibt.

### Trennzeichen für bessere Lesbarkeit großer Zahlen

Große Zahlen werden zur besseren Lesbarkeit automatisch mit Trennzeichen formatiert. Die Zahl 1.099.511.627.776 wird mit Kommas oder Leerzeichen zwischen den Zifferngruppen angezeigt, was das Lesen erleichtert.

### Eingebaute Funktionen: Beispiel 1/x

Viele mathematische Funktionen arbeiten mit Ganzzahlen. Mit _2_, _ENTER_ und dann _1/x_ (🟨 _F1_) erhält man `¹/₂` (1/2). Die Rechnung bleibt exakt, da Brüche statt dezimaler Näherungen erzeugt werden.


## Verwendung der Shift-Taste

Die Shift-Taste von DB48X erschließt auf jeder Taste mehrere Funktionen. Zu verstehen, wie die Shift-Taste funktioniert, ist für eine effiziente Bedienung des Rechners unerlässlich.

### Primäre Funktion: 1/x

Die primäre Funktion erreicht man ohne Drücken der Shift-Taste. Zum Beispiel führt die Taste _1/x_ direkt die Kehrwertbildung aus. Mit _2_, _ENTER_ und dann _1/x_ erhält man `¹/₂`.

### Erste Shift-Funktion: y^x und Quadrat

Einmaliges Drücken der Shift-Taste (🟨) erschließt die erste Shift-Funktion. Bei der Taste _1/x_ ergibt 🟨 _1/x_ z. B. die Potenzfunktion (y^x). Mit _2_, _ENTER_, _3_ und dann 🟨 _1/x_ berechnet man 2^3 = 8.

### Zweite Shift-Funktion: Hilfe

Zweimaliges Drücken der Shift-Taste (🟦) erschließt die zweite Shift-Funktion. Bei der Taste _1/x_ liefert 🟦 _1/x_ die Hilfe zur Kehrwertfunktion. So erhält man schnell kontextabhängige Hilfe zu jeder Funktion.

### Die Shift-Anzeige

Der aktuelle Shift-Zustand wird im Bereich der Statusanzeigen oben auf dem Bildschirm angezeigt. Es gibt folgende Anzeigen:
 * Kein Shift: normaler Betrieb
 * 🟨: erster Shift (gelbe Funktionen)
 * 🟦: zweiter Shift (blaue Funktionen)

So behält man den Überblick, welche Shift-Ebene aktiv ist und welche Funktionen verfügbar sind.


## Die Online-Hilfe aufrufen

DB48X bietet eine umfassende eingebaute Hilfe, die sich auf mehrere Arten aufrufen lässt. Das Hilfesystem ist kontextabhängig und liefert ausführliche Informationen zu Funktionen, Befehlen und Merkmalen.

### Langer Druck auf eine Funktionstaste

Am einfachsten erhält man Hilfe durch langes Drücken einer Funktionstaste. Hält man eine Taste etwa eine halbe Sekunde gedrückt, erscheint die Hilfe zu dieser Funktion. Ein langer Druck auf die Taste _SIN_ zeigt z. B. die Hilfe zur Sinusfunktion.

### Nach oben und unten bewegen

Im Hilfesystem navigiert man mit den Pfeiltasten _◀︎_ und _▶︎_ durch den Hilfetext. Diese Tasten bewegen den Cursor im Hilfeinhalt nach oben und unten, sodass man auch längere Hilfeeinträge durchlesen kann.

### Links folgen

Hilfeeinträge enthalten oft Links zu verwandten Themen. Mit der Taste _ENTER_ folgt man einem Link und gelangt zur Hilfe der betreffenden Funktion oder des betreffenden Konzepts. So entsteht innerhalb des Hilfesystems eine Navigation wie im Web.

### Zu einem vorherigen Thema zurückkehren

Mit der Taste _EXIT_ kehrt man zum zuvor angezeigten Hilfethema zurück. So lassen sich die eigenen Schritte im Hilfesystem zurückverfolgen und frühere Themen wieder aufrufen.

### Die Online-Hilfe verlassen

Nach dem Lesen der Hilfe drückt man _EXIT_, um zum normalen Betrieb des Rechners zurückzukehren. Das Hilfesystem bewahrt den aktuellen Stack-Zustand, sodass man die Berechnungen genau dort fortsetzen kann, wo man aufgehört hat.

### Kontextabhängige Hilfe

Das Hilfesystem ist kontextabhängig, d. h. es liefert passende Informationen zu dem, was man gerade tut. Arbeitet man z. B. mit komplexen Zahlen, enthält die Hilfe Informationen zu Operationen mit komplexen Zahlen.


## Der Bereich der Statusanzeigen

Der Bereich der Statusanzeigen oben auf dem Bildschirm liefert wichtige Statusinformationen über den aktuellen Zustand und Betrieb des Rechners.

### Batteriestand

Der Batteriestand wird im Bereich der Statusanzeigen als Batteriesymbol angezeigt. Das Symbol zeigt den aktuellen Ladezustand und weist auf eine schwache Batterie hin. Ist die Batterie kritisch schwach, erscheint eine Warnung.

### USB- oder Batteriebetrieb

Ist der Rechner an die USB-Stromversorgung angeschlossen, erscheint im Bereich der Statusanzeigen ein USB-Symbol. Es zeigt an, dass der Rechner über USB statt über die interne Batterie versorgt wird, was Leistung und Energieverwaltung beeinflussen kann.

### Datum und Uhrzeit ein- oder ausblenden

Das aktuelle Datum und die Uhrzeit werden standardmäßig im Bereich der Statusanzeigen angezeigt. Wer eine aufgeräumtere Anzeige bevorzugt, kann diese Informationen über das Einstellungsmenü ausblenden. Auch das Zeitformat lässt sich anpassen.

### Name der aktuellen Zustandsdatei

Ist eine Zustandsdatei geladen, erscheint ihr Name im Bereich der Statusanzeigen. So behält man den Überblick, welche Zustandsdatei gerade aktiv ist, insbesondere wenn man mit mehreren gespeicherten Zuständen arbeitet.

### Künftige Entwicklung

Der Bereich der Statusanzeigen ist erweiterbar ausgelegt; geplant sind zusätzliche Statusanzeigen wie:
 * aktueller Winkelmodus (Grad, Radiant, Gon)
 * aktive Flags und Einstellungen
 * Anzeigen zur Speichernutzung
 * Status der Netzwerkverbindung (falls zutreffend)


## Dezimalwerte

DB48X unterstützt dezimale Arithmetik mit hoher Genauigkeit und erlaubt so effizientes und zugleich genaues Arbeiten mit reellen Zahlen.

### Eine Dezimalzahl eingeben

Um eine Dezimalzahl einzugeben, tippt man die Ziffern, drückt die Dezimalpunkttaste _._ und fährt mit den Nachkommastellen fort. Zum Beispiel gibt man mit _3_, _._, _1_, _4_, _1_, _5_, _9_, _ENTER_ eine dezimale Näherung von π ein.

### Zahl in Exponentialschreibweise mit _×10ⁿ_ eingeben

Für sehr große oder sehr kleine Zahlen verwendet man die wissenschaftliche Schreibweise. Man tippt die Mantisse, drückt _×10ⁿ_ (🟨 _F4_) und gibt dann den Exponenten ein. Zum Beispiel gibt man mit _1_, _._, _5_, _×10ⁿ_, _2_, _3_, _ENTER_ den Wert 1,5×10^23 ein.

### Rechnen mit Dezimalwerten

Dezimale Arithmetik funktioniert genau wie Ganzzahlarithmetik. Mit _3_, _._, _1_, _4_, _ENTER_, _2_, _._, _7_, _1_, _+_ addiert man 3,14 und 2,71 und erhält 5,85. Alle Grundrechenarten werden unterstützt.

### Rechnen mit Brüchen

Brüche werden automatisch behandelt. Mit _1_, _ENTER_, _3_, _÷_ erhält man `¹/₃`, mit _2_, _×_ multipliziert man mit 2 und erhält `²/₃`. DB48X rechnet mit Brüchen exakt.

### Mit _×10ⁿ_ zwischen Dezimalzahl und Bruch wechseln

Mit der Taste _×10ⁿ_ wechselt man zwischen verschiedenen Darstellungen derselben Zahl. Liegt z. B. `²/₃` auf dem Stack, wandelt ein Druck auf _×10ⁿ_ in eine Dezimalzahl um (0.666666666667), ein weiterer Druck kehrt zur Bruchform zurück.

### Trennzeichen im Nachkommateil

Große Dezimalzahlen werden zur besseren Lesbarkeit automatisch mit Trennzeichen formatiert. Zum Beispiel wird 1234567.890123 als 1,234,567.890123 angezeigt, was das Lesen erleichtert.

### Trennzeichen live bei der Zahleneingabe

Bei der Eingabe von Zahlen erscheinen die Trennzeichen in Echtzeit während des Tippens und helfen so, die Größenordnung der Zahl im Blick zu behalten. Das ist besonders bei der Eingabe sehr großer oder sehr kleiner Zahlen nützlich.


## Softkeys und Menüs

DB48X verwendet ein Menüsystem mit Softkeys, die schnellen Zugriff auf Funktionen und Befehle bieten. Für eine effektive Bedienung des Rechners ist es entscheidend zu wissen, wie man effizient durch die Menüs navigiert.

### Softkeys

Die sechs Funktionstasten (_F1_ bis _F6_) oben auf der Tastatur sind Softkeys, deren Funktion sich mit dem aktuellen Menü ändert. Ihre Beschriftungen erscheinen auf dem Bildschirm über der jeweiligen Taste und zeigen, welche Funktion die Taste ausführt.

### Das Menü DISP

Mit 🟨 _O_ ruft man das Anzeigemenü (DISP) auf. Dieses Menü bietet schnellen Zugriff auf Anzeigemodi wie FIX, SCI, ENG und SIG. Jeder Softkey entspricht einem anderen Anzeigemodus, sodass man leicht zwischen ihnen wechseln kann.

### Wirkung des Shift-Zustands auf das Menü

Der Shift-Zustand bestimmt, welches Menü angezeigt wird. Drücken von 🟨 schaltet durch verschiedene Menüebenen, jede mit anderen Funktionen auf den Softkeys. Das vervielfacht die Anzahl der über das Menüsystem erreichbaren Funktionen.

### Untermenüs

Viele Menüs haben Untermenüs mit zusätzlichen Funktionen. Das Menü DISP könnte z. B. Untermenüs für verschiedene Kategorien von Anzeigeeinstellungen haben. Mit den Pfeiltasten oder Softkeys navigiert man zwischen den Untermenüs.

### Menüverlauf (Last Menu)

DB48X merkt sich das zuletzt verwendete Menü. Mit der Taste _EXIT_ oder durch erneutes Drücken der entsprechenden Menütaste kehrt man schnell zum vorherigen Menü zurück. So lässt sich leicht zwischen verwandten Funktionen wechseln.


## Anzeige von Dezimalwerten

DB48X bietet mehrere Anzeigemodi für unterschiedliche Arten von Berechnungen und Benutzervorlieben. Jeder Modus hat für bestimmte Situationen eigene Vorteile.

### Standard-Anzeigemodus

Der Standardmodus (STD) zeigt Zahlen mit voller Genauigkeit an. Alle signifikanten Stellen werden angezeigt, bis zur maximalen Genauigkeit des Rechners. Das ist der Standardmodus und für die meisten Berechnungen ideal.

### Anzeigemodus FIX

Der Festkommamodus (FIX) zeigt eine festgelegte Anzahl von Nachkommastellen an. Mit _3_, _FIX_ werden 3 Nachkommastellen angezeigt. So wird π z. B. als 3.142 angezeigt. Dieser Modus ist nützlich, wenn man eine einheitliche Anzahl von Nachkommastellen benötigt.

### Wechsel in den wissenschaftlichen Modus

Der wissenschaftliche Modus (SCI) zeigt Zahlen in wissenschaftlicher Schreibweise mit einer festgelegten Anzahl von Nachkommastellen an. Mit _3_, _SCI_ werden 3 Nachkommastellen in wissenschaftlicher Schreibweise angezeigt. So wird 1234.567 z. B. als 1.235×10^3 angezeigt.

### Anzahl der angezeigten Stellen bei kleinen Werten

Die Einstellung für die minimale Anzahl signifikanter Stellen bestimmt, wann bei kleinen Werten in die wissenschaftliche Schreibweise gewechselt wird. Bei mindestens 3 Stellen wird 0.00123 als 1.23×10^-3 statt als 0.001 angezeigt.

### Anzeigemodus SCI

Der wissenschaftliche Modus eignet sich ideal für sehr große oder sehr kleine Zahlen. Er passt den Exponenten automatisch so an, dass die Mantisse zwischen 1 und 10 liegt, was den Vergleich von Größenordnungen erleichtert.

### Anzeigemodus ENG

Der technische Modus (ENG) ähnelt dem wissenschaftlichen Modus, verwendet aber Exponenten, die Vielfache von 3 sind. Das erleichtert die Arbeit mit technischen Präfixen wie Kilo, Mega, Milli usw.

### Anzeigemodus SIG

Der Modus „signifikante Stellen“ (SIG) zeigt eine festgelegte Anzahl signifikanter Stellen an. Mit _4_, _SIG_ werden 4 signifikante Stellen angezeigt. So wird 123.456 z. B. als 123.5 angezeigt.

### Nachbilden der Standardanzeige des HP48

DB48X kann den Standard-Anzeigemodus des HP48 nachbilden, indem man die signifikanten Stellen auf 12 setzt. Das sorgt für Kompatibilität mit HP48-Programmen und den Erwartungen der Benutzer.


## Wissenschaftliche Funktionen

DB48X bietet einen umfassenden Satz wissenschaftlicher Funktionen für mathematische Berechnungen. Diese Funktionen sind sowohl direkt über die Tastatur als auch über Menüs erreichbar.

### Quadrat und Potenz

Mit _x²_ (🟨 _C_) quadriert man eine Zahl. Mit _5_, _ENTER_ und dann _x²_ erhält man 25. Für andere Potenzen verwendet man _↑_ (🟨 _1/x_). Mit _2_, _ENTER_, _3_, _↑_ berechnet man 2^3 = 8.

### Quadratwurzel und xroot

Mit _√x_ (_C_) berechnet man die Quadratwurzel. Mit _1_, _6_, _ENTER_ und dann _√x_ erhält man 4. Für andere Wurzeln verwendet man _xroot_. Mit _8_, _ENTER_, _3_, _xroot_ berechnet man die Kubikwurzel von 8 = 2.

### Exponentialfunktion und Logarithmus

Mit _EXP_ (_E_) berechnet man e^x. Mit _1_, _ENTER_ und dann _EXP_ erhält man e ≈ 2,718. Mit _LN_ (_L_) berechnet man den natürlichen Logarithmus. Mit _2_, _ENTER_ und dann _LN_ erhält man ln(2) ≈ 0,693.

### Exponentialfunktion und Logarithmus zur Basis 10

Mit _EXP10_ (🟨 _E_) berechnet man 10^x. Mit _2_, _ENTER_ und dann _EXP10_ erhält man 100. Mit _LOG10_ (🟨 _L_) berechnet man den Zehnerlogarithmus. Mit _1_, _0_, _0_, _ENTER_ und dann _LOG10_ erhält man 2.

### Unterschied zum DM42-Layout: EXP LN statt LOG LN

Das DB48X-Layout verwendet die Tasten EXP und LN statt der traditionellen Anordnung LOG und LN. Das bietet direkteren Zugriff auf die am häufigsten verwendeten Exponential- und Logarithmusfunktionen.

### Trigonometrische Funktionen und ihre Umkehrfunktionen

Für trigonometrische Funktionen verwendet man _SIN_, _COS_ und _TAN_. Mit _3_, _0_, _ENTER_ und dann _SIN_ erhält man sin(30°) = 0,5. Für die Umkehrfunktionen verwendet man _sin⁻¹_ (🟨 _J_), _cos⁻¹_ (🟨 _K_) und _tan⁻¹_ (🟨 _L_).

### Funktionen in Menüs: Beispiel Hyperbelfunktionen

Hyperbelfunktionen sind über Menüs erreichbar. Mit _MATH_ (🟨 _F3_) ruft man das Menü Math auf und gelangt dann über die Softkeys zu Hyperbelfunktionen wie sinh, cosh und tanh.


## Einen unbegrenzten Stack verwenden

Anders als herkömmliche Rechner mit begrenzter Stack-Tiefe bietet DB48X einen unbegrenzten Stack, der so viele Werte aufnehmen kann, wie der Speicher erlaubt. Das ermöglicht komplexe Berechnungen und die Ausführung von Programmen.

### Mehrere Stack-Ebenen anzeigen

Die Stack-Anzeige zeigt mehrere Ebenen gleichzeitig. Die obersten Ebenen des Stacks sind jederzeit sichtbar, sodass man seine Berechnungen leicht verfolgen kann. Bei Bedarf scrollt man mit den Pfeiltasten durch weitere Stack-Ebenen.

### Ergebnis und übrige Ebenen

Das Ergebnis einer Berechnung erscheint in Ebene 1 (oben auf dem Stack), während die vorherigen Werte nach unten geschoben werden. So sieht man sowohl das Ergebnis als auch die Werte, die dazu geführt haben, was die Kontrolle der eigenen Arbeit erleichtert.

### Wenn ein Ergebnis zu groß ist

Ist ein Ergebnis zu groß, um vollständig angezeigt zu werden, zeigt DB48X eine gekürzte Fassung mit einem Hinweis an. Mit dem Befehl _Show_ kann man das vollständige Ergebnis bildschirmfüllend betrachten.

### Komplizierte Berechnung: der Mach-Zahl-Benchmark

Die Berechnung der Mach-Zahl zeigt die Stärke des unbegrenzten Stacks. Diese komplexe Berechnung umfasst mehrere Zwischenergebnisse, die alle gleichzeitig auf dem Stack gehalten werden können.

### Vorgehen bei dieser Berechnung

Bei komplexen Berechnungen arbeitet man Schritt für Schritt und hält Zwischenergebnisse auf dem Stack. Mit _Duplicate_ kopiert man Werte, die man später noch braucht, und mit _Drop_ entfernt man nicht mehr benötigte Werte.

### Einen Fehler mitten in der Rechnung korrigieren

Unterläuft einem mitten in einer Berechnung ein Fehler, kann man mit _Undo_ den vorherigen Stack-Zustand wiederherstellen. Das ist viel bequemer, als von vorn zu beginnen.

### Ergebnisse mit Duplicate für später aufbewahren

Mit _Duplicate_ (🟨 _ENTER_) kopiert man den obersten Wert des Stacks. Das ist nützlich, wenn man einen Wert für mehrere Berechnungen braucht oder für später aufbewahren möchte.

### Ergebnisse mit Drop verwerfen und aufräumen

Mit _Drop_ (_EXIT_) entfernt man den obersten Wert vom Stack. So bleibt der Stack übersichtlich und füllt sich nicht mit Zwischenergebnissen.

### LastArg zum Zurückholen der letzten Argumente

Mit _LastArg_ (🟦 _ENTER_) holt man die Argumente der letzten Operation zurück. Das ist nützlich, wenn man eine Berechnung mit anderen Parametern wiederholen möchte.

### Undo zum Wiederherstellen des vorherigen Stack-Zustands

Mit _Undo_ (🟦 _EXIT_) stellt man den vorherigen Zustand des Stacks wieder her. Das ist von unschätzbarem Wert, um Fehler zu beheben oder verschiedene Rechenwege auszuprobieren.


## Die Befehlszeile

Die Befehlszeile von DB48X bietet leistungsfähige Textbearbeitungsfunktionen für die Eingabe von Ausdrücken, Befehlen und Daten. Wer sie effektiv nutzt, arbeitet deutlich produktiver.

### Stack-Objekt mit der Rechtspfeiltaste bearbeiten

Mit der Pfeiltaste _Rechts_ bearbeitet man das oberste Objekt des Stacks. Dadurch öffnet sich die Befehlszeile mit der Textdarstellung des Objekts, die man vor der erneuten Eingabe ändern kann.

### In der Befehlszeile nach links und rechts bewegen

Mit den Pfeiltasten _Links_ und _Rechts_ bewegt man den Cursor in der Befehlszeile. So lässt sich der Cursor zum Bearbeiten oder Einfügen an jede Stelle des Textes setzen.

### Tasten mit Wiederholung: Einfügen, links, rechts, löschen

Hält man Tasten wie _Einfügen_, _Links_, _Rechts_ oder _Löschen_ gedrückt, wird ihre Aktion wiederholt. Das ist nützlich, um sich schnell durch Text zu bewegen oder mehrere Zeichen auf einmal zu löschen.

### Zeichen in der Mitte einfügen

Man setzt den Cursor an die Stelle, an der Text eingefügt werden soll, und tippt die neuen Zeichen. Sie werden an der Cursorposition eingefügt und schieben den vorhandenen Text nach rechts.

### Zeichen links und rechts löschen

Mit _Löschen_ entfernt man das Zeichen rechts vom Cursor, mit der _Rücktaste_ das Zeichen links davon. So lässt sich Text präzise bearbeiten.

### Leertaste auf R/S

Mit der _Leertaste_ (R/S) fügt man Leerzeichen in die Befehlszeile ein. Das ist nützlich bei der Eingabe von Ausdrücken oder Befehlen, die Leerzeichen erfordern.

### Befehlszeile: drei Zahlen auf einmal eingeben

In einer Befehlszeile lassen sich mehrere Zahlen durch Leerzeichen getrennt eingeben. Tippt man z. B. „1 2 3“ und drückt _ENTER_, werden drei Zahlen auf einmal eingegeben.


## Das Editormenü

Das Editormenü bietet fortgeschrittene Textbearbeitungsfunktionen, die über die einfache Bearbeitung in der Befehlszeile hinausgehen. Diese Funktionen sind für die Arbeit mit komplexen Ausdrücken und Programmen unerlässlich.

### Das Editormenü auswählen

Mit _EDIT_ (🟨 _F6_) ruft man das Editormenü auf. Es bietet Zugriff auf fortgeschrittene Bearbeitungsfunktionen wie Textauswahl, Ausschneiden/Kopieren/Einfügen und Suchen.

### Wortweise bewegen

Mit _Wort links_ und _Wort rechts_ bewegt man den Cursor wortweise statt zeichenweise. Das beschleunigt die Navigation beim Bearbeiten langer Ausdrücke oder Texte erheblich.

### Zum Anfang und Ende springen

Mit den Tasten _Pos1_ und _Ende_ springt man an den Anfang bzw. das Ende der aktuellen Zeile. So setzt man den Cursor schnell an den Anfang oder das Ende des Textes.

### Text auswählen

Hält man _Shift_ gedrückt und verwendet die Pfeiltasten, wird Text ausgewählt. Der ausgewählte Text wird hervorgehoben, sodass man Operationen auf die gesamte Auswahl anwenden kann.

### Ausschneiden, Kopieren und Einfügen

Mit _Ausschneiden_ entfernt man ausgewählten Text und legt ihn in der Zwischenablage ab, mit _Kopieren_ kopiert man ihn, und mit _Einfügen_ fügt man den Inhalt der Zwischenablage an der Cursorposition ein.

### Inkrementelle Suche

Mit _Suchen_ sucht man Text in der aktuellen Zeile. Die Suche ist inkrementell, d. h. sie findet Treffer bereits während des Tippens, sodass sich bestimmter Text schnell auffinden lässt.

### Suchen und Ersetzen

Mit _Ersetzen_ sucht und ersetzt man Text. Man kann einzelne oder alle Vorkommen auf einmal ersetzen, was umfangreiche Bearbeitungen effizient macht.


## Verlauf der Befehlszeile

DB48X führt einen Verlauf der Eingaben in der Befehlszeile, sodass sich frühere Befehle oder Ausdrücke leicht zurückholen und wiederverwenden lassen.

### Eine frühere Befehlszeile zurückholen

Mit der Pfeiltaste _Hoch_ holt man frühere Eingaben der Befehlszeile zurück. Jeder Druck auf _Hoch_ geht weiter im Verlauf zurück. Mit _Runter_ bewegt man sich im Verlauf wieder vorwärts.

### Optimierung des Platzes für die Befehlszeile

Der Verlauf der Befehlszeile ist auf eine effiziente Speichernutzung optimiert. Ältere Einträge können automatisch entfernt werden, um Speicher für aktuelle Berechnungen und Programme freizuhalten.

### Die Befehlszeile verlassen

Mit _EXIT_ bricht man die aktuelle Eingabe in der Befehlszeile ab und kehrt zum normalen Betrieb des Rechners zurück. Die aktuelle Eingabe wird verworfen und nicht in den Verlauf übernommen.

## Buchstaben und Symbole eingeben

DB48X bietet mehrere Möglichkeiten zur Eingabe von Buchstaben und Symbolen und erleichtert so die Arbeit mit Text, Variablennamen und symbolischen Ausdrücken.

### Alpha-Modus mit Shift Enter

Mit _Shift_ + _ENTER_ wechselt man in den Alpha-Modus. In diesem Modus erzeugen die Zifferntasten Buchstaben statt Ziffern. Zum Beispiel erzeugt _2_ ein „A“, _3_ ein „D“ usw.

### Alpha-Modus mit langem Shift

Hält man _Shift_ länger gedrückt, gelangt man in einen vorübergehenden Alpha-Modus. So kann man einige Buchstaben eingeben, ohne dauerhaft in den Alpha-Modus zu wechseln.

### Vorübergehender Alpha-Modus, Groß- und Kleinbuchstaben

Mit _Shift_ + _Alpha_ wechselt man zwischen Groß- und Kleinbuchstaben. Das ist nützlich bei der Eingabe von Variablennamen, die unterschiedlichen Namenskonventionen folgen.

### Shift auf Ziffern und Operationen im Alpha-Modus

Auch im Alpha-Modus erreicht man über die Shift-Taste weiterhin Ziffern und Operationen. So lassen sich Buchstaben und Ziffern in der Eingabe mischen.

### Zeichen mit Shift

Viele Tasten bieten Zeichen mit Shift. Zum Beispiel könnte _Shift_ + _1_ ein „!“ und _Shift_ + _2_ ein „@“ erzeugen usw.

### Zeichen mit zweitem Shift

Manche Tasten bieten Zeichen auf der zweiten Shift-Ebene, die man mit dem zweiten Shift erreicht. Sie stellen zusätzliche Symbole und Sonderzeichen bereit.

### Weißer Cursor im Alpha-Modus

Im Alpha-Modus wird der Cursor weiß, um anzuzeigen, dass man Text und keine Zahlen eingibt. Diese optische Rückmeldung zeigt den aktuellen Eingabemodus an.

### Cursoranzeigen C und L in Text

Bei der Bearbeitung von Text zeigt der Cursor verschiedene Anzeigen:
 * „C“ steht für den Befehlsmodus
 * „L“ steht für den Zeilenbearbeitungsmodus

Diese Anzeigen helfen, den aktuellen Bearbeitungskontext und die verfügbaren Operationen zu erkennen.


## Namen eingeben

Bei DB48X kann man Befehle ausführen, indem man ihren Namen direkt eintippt. So erreicht man Hunderte von Funktionen schnell, ohne sich Tastenkombinationen merken zu müssen.

### Einen Befehl durch Eintippen seines Namens ausführen

Man tippt einfach den Namen eines Befehls und drückt _ENTER_, um ihn auszuführen. Tippt man z. B. „SIN“ und drückt _ENTER_, wird die Sinusfunktion auf den obersten Wert des Stacks angewendet.

### Katalog mit der Taste +

Mit _+_ ruft man den Katalog aller verfügbaren Befehle auf. Er zeigt eine durchsuchbare Liste von Befehlen, sodass man auch Funktionen, an die man sich nicht erinnert, leicht finden und ausführen kann.

### Automatische Vervollständigung

Beim Tippen von Befehlsnamen schlägt DB48X Vervollständigungen vor. Das hilft, schnell den richtigen Befehl zu finden, und verringert Tippfehler.

### Beispiel: VERSION

Tippt man „VERSION“ und drückt _ENTER_, wird die aktuelle Version von DB48X angezeigt. Das ist ein einfaches Beispiel dafür, wie Befehlsnamen funktionieren.

### Was passiert, wenn der Name kein Befehl ist

Tippt man einen Namen, der keinem Befehl entspricht, erzeugt DB48X eine Variable dieses Namens und speichert den aktuellen Stack-Wert darin. Das ist nützlich, um eigene Variablen anzulegen.


## Mehrzeiliger Texteditor

DB48X enthält einen leistungsfähigen mehrzeiligen Texteditor für die Arbeit mit längeren Texten, Programmen und komplexen Ausdrücken.

### Mehrzeiliger Texteditor

Mit _EDIT_ (🟨 _F6_) ruft man den mehrzeiligen Editor auf. Er bietet eine bildschirmfüllende Bearbeitungsumgebung für Text, der sich über mehrere Zeilen erstreckt.

### Mit Shift nach oben und unten

Mit den Pfeiltasten _Hoch_ und _Runter_ bewegt man sich im mehrzeiligen Editor zwischen den Zeilen. So navigiert man effizient durch längere Dokumente.

### Nach oben und unten mit gehaltener Taste wiederholen

Hält man die Pfeiltasten _Hoch_ oder _Runter_ gedrückt, scrollt man schnell durch mehrere Zeilen. Das ist nützlich für die Navigation in langen Programmen oder Textdokumenten.


## Text eingeben

DB48X bietet umfassende Funktionen zur Textverarbeitung und erlaubt die Arbeit mit Strings, Beschriftungen und textbasierten Daten.

### Text mit zweitem Shift ENTER eingeben

Mit 🟦 _ENTER_ wechselt man in den Textmodus. So kann man Text eingeben, der als String-Objekt und nicht als Befehl oder Ausdruck behandelt wird.

### Die Cursor C und L

Bei der Bearbeitung von Text zeigt der Cursor verschiedene Anzeigen:
 * „C“ bedeutet, dass man sich im Befehlsmodus befindet
 * „L“ bedeutet, dass man sich im Zeilenbearbeitungsmodus befindet

Sie helfen, den aktuellen Bearbeitungskontext zu erkennen.

### Gemischte Operationen, z. B. Text addieren

Auf Textobjekte lassen sich Operationen anwenden. Zum Beispiel kann man Strings durch Addieren verketten oder mit verschiedenen Textfunktionen Teilstrings herauslösen.

### Text mit einer Zahl multiplizieren

Man kann Text wiederholen, indem man ihn mit einer Zahl multipliziert. Multipliziert man z. B. den Text "Hello" mit 3, erhält man "HelloHelloHello".


## Einen algebraischen Ausdruck eingeben

DB48X unterstützt die algebraische Schreibweise, sodass man mathematische Ausdrücke in einer natürlichen, gut lesbaren Form ähnlich der herkömmlichen mathematischen Notation eingeben kann.

### Die Taste `' ()`

Mit der Taste _'()_ beginnt man die Eingabe eines algebraischen Ausdrucks. Dadurch öffnet sich der algebraische Editor mit Hochkommas und Klammern, bereit zur Eingabe des Ausdrucks.

### Einen Ausdruck eingeben

Man tippt den mathematischen Ausdruck in üblicher Schreibweise. Mit _2_, _×_, _3_, _+_, _4_ erzeugt man z. B. den Ausdruck `'2×3+4'`. Der Ausdruck erscheint zwischen Hochkommas, um anzuzeigen, dass er algebraisch ist.

### Einen Ausdruck mit `=` auswerten

Mit der Taste _=_ (bzw. _SPC_ oder _EVAL_) wertet man den algebraischen Ausdruck aus. Das Ergebnis erscheint auf dem Stack, und der Ausdruck wird durch seinen berechneten Wert ersetzt.

### Cursor im algebraischen Modus

Im algebraischen Modus zeigt der Cursor ein „A“ an, um anzuzeigen, dass man einen algebraischen Ausdruck und keine RPN-Operationen eingibt.

### Die Taste `sin` im direkten und im algebraischen Modus

Im direkten Modus berechnet ein Druck auf _SIN_ sofort den Sinus des obersten Stack-Werts. Im algebraischen Modus fügt _SIN_ die Sinusfunktion in den Ausdruck ein, der später beim Drücken von _=_ ausgewertet wird.

### Klammern eingeben

Mit der Taste _'()_ fügt man innerhalb eines algebraischen Ausdrucks Klammern ein. So lässt sich die Reihenfolge der Operationen steuern und komplexe verschachtelte Ausdrücke bilden.

### Automatisches Entfernen von Klammern

DB48X vereinfacht Ausdrücke automatisch, indem überflüssige Klammern entfernt werden. Zum Beispiel wird `'((2+3))'` beim Drücken von _ENTER_ zu `'(2+3)'`.

### Symbolische algebraische Ausdrücke

Algebraische Ausdrücke können Variablen und symbolische Elemente enthalten. Zum Beispiel kann man `'x^2 + 2*x + 1'` als symbolischen Ausdruck eingeben, der umgeformt oder für bestimmte Werte von x ausgewertet werden kann.

### RPN-Operationen auf algebraische Ausdrücke anwenden

Auf algebraische Ausdrücke lassen sich RPN-Operationen anwenden. Zum Beispiel kann man zwei Ausdrücke addieren oder Funktionen auf Ausdrücke anwenden, bevor man sie auswertet.

### Automatische Vereinfachung von `0+x`, `1*x` usw.

DB48X vereinfacht Ausdrücke automatisch, indem triviale Operationen entfernt werden. Zum Beispiel wird `'0+x'` zu `'x'` und `'1*x'` zu `'x'`. Das macht Ausdrücke übersichtlicher und lesbarer.


## Das Menü Tools

Das Menü Tools (⚙️) bietet kontextabhängigen Zugriff auf Funktionen und Operationen, die zum aktuellen Datentyp auf dem Stack passen.

### Menü Tools bei leerem Stack

Ist der Stack leer, zeigt das Menü Tools allgemeine Systemfunktionen wie Einstellungen, Hilfe und Systeminformationen. Es bietet so Zugang zu rechnerweiten Funktionen.

### Menü Tools bei einem Dezimalwert

Liegt eine Dezimalzahl auf dem Stack, zeigt das Menü Tools mathematische Funktionen wie Runden, Absolutbetrag, Vorzeichen und Optionen zur Zahlenformatierung.

### Menü Tools bei einer Ganzzahl

Bei Ganzzahlen bietet das Menü Tools Funktionen wie Faktorisierung, Primzahltest und Basisumwandlung.

### Menü Tools bei einem Text

Liegt ein Text auf dem Stack, bietet das Menü Tools Funktionen zur Stringbearbeitung wie Umwandlung der Groß-/Kleinschreibung, Längenberechnung und Optionen zur Textformatierung.

### Menü Tools bei einem Ausdruck

Bei algebraischen Ausdrücken bietet das Menü Tools Funktionen zur symbolischen Umformung wie Ausmultiplizieren, Faktorisieren und Vereinfachen.


## Rechnen mit komplexen Zahlen

DB48X bietet umfassende Unterstützung für die Arithmetik und Funktionen komplexer Zahlen, sowohl in kartesischer als auch in Polarform.

### Das Menü für komplexe Zahlen

Mit _CPLX_ (🟨 _G_) ruft man das Menü für komplexe Zahlen auf. Es bietet schnellen Zugriff auf Operationen und Umwandlungen komplexer Zahlen.

### Zahlen in kartesischer Form eingeben

Mit _F1_ im Menü für komplexe Zahlen gibt man Zahlen in kartesischer Form (a + bi) ein. Man tippt den Realteil, drückt _F1_ und tippt dann den Imaginärteil.

### Zahlen in Polarform eingeben

Mit _F2_ im Menü für komplexe Zahlen gibt man Zahlen in Polarform (r∠θ) ein. Man tippt den Betrag, drückt _F2_ und tippt dann den Winkel im aktuellen Winkelmodus.

### Mit Cycle zwischen Polar- und kartesischer Form wechseln

Mit der Taste _×10ⁿ_ wechselt man zwischen Polar- und kartesischer Darstellung komplexer Zahlen. So lässt sich dieselbe komplexe Zahl in verschiedenen Formen betrachten.

### Rechnen mit komplexen Zahlen

Alle Grundrechenarten funktionieren mit komplexen Zahlen. Addition, Subtraktion, Multiplikation und Division erfolgen nach den Rechenregeln für komplexe Zahlen.

### Exakte Winkel und exakte Berechnungen: 2<45 * 3<90 ^ 8

DB48X kann mit komplexen Zahlen exakt rechnen. Zum Beispiel liefert `2∠45° × 3∠90°` ein exaktes Ergebnis, und man kann komplexe Zahlen potenzieren, ohne die Exaktheit zu verlieren.

### Funktionen komplexer Zahlen, z. B. `sin` und `log`

Die meisten mathematischen Funktionen arbeiten mit komplexen Zahlen. Trigonometrische Funktionen, Logarithmen, Exponentialfunktionen und weitere sind auf den komplexen Zahlenbereich erweitert.

### Wirkung des Winkelmodus auf die Anzeige in Polarform

Der aktuelle Winkelmodus (Grad, Radiant, Gon) bestimmt, wie Winkel in Polarform angezeigt werden. Der Winkel wird der Einheitlichkeit halber immer im aktuellen Modus angezeigt.


## Rechnen mit Vektoren

DB48X unterstützt Vektoroperationen, sodass man mit mathematischen Vektoren für Anwendungen in Physik, Technik und Mathematik arbeiten kann.

### Einen Vektor eingeben

Vektoren gibt man über die Taste bzw. das Menü _VECTOR_ ein. Man kann Vektoren als Listen von Komponenten eingeben oder mit vektorspezifischen Funktionen erzeugen.

### Der Cursor M

Bei der Arbeit mit Vektoren zeigt der Cursor ein „M“ an, um anzuzeigen, dass man sich im Matrix-/Vektormodus befindet. Das hilft, den aktuellen Datentypkontext zu erkennen.

### Vektoren addieren und subtrahieren

Vektoren lassen sich komponentenweise addieren und subtrahieren. Dafür müssen die Vektoren dieselben Dimensionen haben.

### Komponentenweise Multiplikation und Division

Mit komponentenweisen Operationen multipliziert oder dividiert man einander entsprechende Elemente von Vektoren. Das ist nützlich zum Skalieren von Vektoren oder für Transformationen.

### Operationen zwischen einem Vektor und einer Konstanten

Operationen zwischen einem Vektor und einer skalaren Konstanten sind möglich. Multipliziert man z. B. einen Vektor mit einem Skalar, werden alle Komponenten skaliert.

### Komponentenweise Funktionen: 1/x

Viele Funktionen lassen sich komponentenweise auf Vektoren anwenden. Bildet man z. B. den Kehrwert eines Vektors, wird 1/x auf jede Komponente angewendet.

### Das Menü Tools bei Vektoren

Liegt ein Vektor auf dem Stack, bietet das Menü Tools vektorspezifische Funktionen wie Normberechnung, Skalarprodukt, Kreuzprodukt und Werkzeuge zur Vektorbearbeitung.

### Die Norm eines Vektors berechnen

Mit der Funktion _NORM_ berechnet man den Betrag (die Länge) eines Vektors. Das ist die Quadratwurzel der Summe der Quadrate der Komponenten.

### Das Menü Matrix

Mit _MATRIX_ ruft man das Matrixmenü auf, das Funktionen für Matrix- und Vektoroperationen sowie Berechnungen der linearen Algebra bietet.


## Rechnen mit Matrizen

DB48X bietet umfassende Matrixoperationen für lineare Algebra, technische Berechnungen und mathematische Modellierung.

### Eine Matrix eingeben

Matrizen gibt man über das Menü _MATRIX_ ein. Man kann die Dimensionen angeben und dann die Elemente zeilenweise eingeben oder Matrizen mit Funktionen zum Erzeugen von Matrizen anlegen.

### Matrizen addieren und subtrahieren

Matrizen lassen sich elementweise addieren und subtrahieren, sofern sie dieselben Dimensionen haben. Das Ergebnis ist eine Matrix mit denselben Dimensionen.

### Multiplikation und Division mit einer Konstanten

Man kann eine Matrix mit einer skalaren Konstanten multiplizieren oder durch sie dividieren. Dabei werden alle Elemente der Matrix mit demselben Faktor skaliert.

### Quadratische Matrizen multiplizieren

Die Matrizenmultiplikation erfolgt nach den üblichen mathematischen Regeln. Bei quadratischen Matrizen werden dabei Skalarprodukte von Zeilen und Spalten berechnet.

### Eine Matrix mit einem Vektor multiplizieren

Man kann eine Matrix mit einem Vektor multiplizieren (oder umgekehrt), um lineare Transformationen durchzuführen. Dafür müssen die Dimensionen zueinander passen.

### Eine Determinante berechnen

Mit der Funktion _DET_ berechnet man die Determinante einer quadratischen Matrix. Das ist nützlich, um festzustellen, ob eine Matrix invertierbar ist, und zum Lösen von Gleichungssystemen.

### Eine Inverse mit 1/x berechnen

Mit der Funktion _1/x_ auf eine quadratische Matrix berechnet man ihre Inverse. Das entspricht der Matrixdivision und ist nützlich zum Lösen von Matrixgleichungen.


## Fortgeschrittene Matrixoperationen

DB48X unterstützt fortgeschrittene Matrixoperationen, die über die Grundrechenarten hinausgehen, einschließlich komplexer Matrizen und symbolischer Umformung.

### Matrix aus komplexen Zahlen

Matrizen können komplexe Zahlen als Elemente enthalten. Das ist nützlich für Elektrotechnik, Quantenmechanik und andere Anwendungen, bei denen komplexwertige Matrizen benötigt werden.

### Symbolic matrix

Man kann Matrizen mit symbolischen Elementen (Variablen) statt Zahlenwerten anlegen. Das ermöglicht symbolische Matrixalgebra und die Umformung von Matrixausdrücken.

### Inverse und Determinante einer symbolischen 2x2-Matrix

Bei symbolischen Matrizen kann DB48X exakte symbolische Ausdrücke für Determinanten und Inverse berechnen. Bei einer symbolischen 2×2-Matrix werden z. B. Determinante und Inverse durch die symbolischen Elemente ausgedrückt.


## Daten in Listen eingeben

DB48X unterstützt Listenoperationen, sodass man effizient mit Datensammlungen für statistische Auswertungen, Datenverarbeitung und Programmierung arbeiten kann.

### Eine Liste eingeben

Listen legt man über die Taste bzw. das Menü _LIST_ an. Man kann Listen durch Angabe der Elemente eingeben oder mit Funktionen zum Erzeugen von Listen anlegen.

### Elemente zu einer Liste hinzufügen

Mit Funktionen zur Listenbearbeitung lassen sich Elemente zu vorhandenen Listen hinzufügen. So kann man Listen beim Sammeln von Daten dynamisch aufbauen.

### Eine Funktion auf eine Liste anwenden

Viele Funktionen lassen sich auf Listen anwenden und wirken dann auf jedes Element. Wendet man z. B. eine mathematische Funktion auf eine Liste an, wird sie auf jedes Element einzeln angewendet.

### Eine Liste wiederholen (multiplizieren)

Man kann eine Liste wiederholen, indem man sie mit einer Zahl multipliziert. Das erzeugt eine neue Liste, in der die ursprünglichen Elemente entsprechend oft wiederholt werden.

### Listen, die Listen enthalten

Listen können andere Listen als Elemente enthalten und so verschachtelte Datenstrukturen bilden. Das ist nützlich zur Darstellung komplexer Datenbeziehungen und hierarchischer Informationen.


## Rechnen mit Zahlen mit Basis

DB48X unterstützt Zahlensysteme mit verschiedenen Basen und ist damit nützlich für Informatik, Digitalelektronik und Programmierung.

### Zahlen mit Basis eingeben

Über das Menü _BASE_ gibt man Zahlen in verschiedenen Basen ein. Man gibt die Basis an und tippt dann die Ziffern in dieser Basis.

### Hexadezimalzahlen direkt mit A–F eingeben

Hexadezimalzahlen lassen sich direkt mit den Tasten A–F eingeben. Im Hexadezimalmodus erkennt der Rechner diese automatisch als Hexadezimalziffern.

### Logical operations

Zahlen mit Basis unterstützen logische Operationen wie AND, OR, XOR und NOT. Diese Operationen erfolgen bitweise auf der binären Darstellung der Zahlen.

### Die Wortgröße festlegen

Man kann die Wortgröße für Operationen mit Zahlen mit Basis festlegen. Sie bestimmt, wie viele Bits zur Darstellung von Zahlen verwendet werden, und beeinflusst den Wertebereich.

### Wechsel zu gängigen Basen (2, 8, 10, 16)

Für die gängigen Basen gibt es einen Schnellzugriff: binär (2), oktal (8), dezimal (10) und hexadezimal (16). Das sind die in der Informatik am häufigsten verwendeten Basen.

### Wechsel zu einer beliebigen Basis

Man kann mit Zahlen in jeder Basis von 2 bis 36 arbeiten. Das ermöglicht spezielle Anwendungen und Lehrzwecke.

### Zahlen in einer beliebigen Basis eingeben

In einem bestimmten Basismodus kann man Zahlen direkt in dieser Basis eingeben. Der Rechner interpretiert die Ziffern automatisch gemäß der aktuellen Basis.

### Das Menü Tools bei Zahlen mit Basis

Liegt eine Zahl mit Basis auf dem Stack, bietet das Menü Tools basisspezifische Funktionen wie Basisumwandlung, Bitmanipulation und logische Operationen.

### Binäre Operationen

Binärzahlen unterstützen spezielle Operationen wie Bitverschiebung, Rotation und Bitzählung. Diese sind für hardwarenahe Programmierung und Digitaltechnik unerlässlich.

### Eine 16-Bit- oder 256-Bit-CPU nachbilden

Man kann die Wortgröße so einstellen, dass verschiedene CPU-Architekturen nachgebildet werden. Das hilft zu verstehen, wie verschiedene Prozessoren mit Zahlen umgehen.

### Die Taste Cycle bei Zahlen mit Basis

Mit der Taste _×10ⁿ_ wechselt man zwischen verschiedenen Darstellungen derselben Zahl in verschiedenen Basen. So lässt sich schnell zwischen Zahlensystemen umrechnen.

### Suffix zum Erzwingen einer Basis anhängen (nur DM32)

Auf dem DM32 kann man Zahlen ein Suffix anhängen, um unabhängig von der aktuellen Basiseinstellung die Interpretation in einer bestimmten Basis zu erzwingen.


## Unit objects

DB48X unterstützt physikalische Einheiten und ist damit ideal für technische, physikalische und wissenschaftliche Berechnungen, bei denen die Dimensionsanalyse wichtig ist.

### Einen Wert mit Einheit eingeben

Werte mit Einheiten gibt man über das Menü _UNIT_ ein. Man tippt den Zahlenwert und wählt dann die passende Einheit aus dem Menü, um sie dem Wert zuzuordnen.

### Die Einheitenmenüs

Das Einheitensystem ist in Kategorien wie Länge, Masse, Zeit usw. gegliedert. Jede Kategorie enthält die passenden Einheiten, sodass man die benötigte Einheit leicht findet.

### Eine Einheit anwenden

Mit den Funktionen zur Einheitenumrechnung lassen sich Einheiten auf vorhandene Werte anwenden. So kann man dimensionslosen Zahlen Einheiten hinzufügen oder Einheiten ändern.

### In eine Einheit umrechnen

Mit den Umrechnungsfunktionen wechselt man innerhalb derselben Kategorie von einer Einheit in eine andere, z. B. von Metern in Fuß oder von Kilogramm in Pfund.

### Durch eine Einheit dividieren

Dividiert man durch eine Einheit, wird sie vom Wert entfernt, und es bleibt nur der Zahlenteil. Das ist nützlich, um den Betrag aus einem Einheitenobjekt zu gewinnen.



## Ein Programm eingeben

DB48X unterstützt die RPL-Programmierung, sodass man eigene Funktionen erstellen und komplexe Berechnungen automatisieren kann.

### Mehrwertsteuer berechnen

Als Beispiel erstellen wir ein Programm zur Berechnung der Mehrwertsteuer (MwSt.). Man öffnet den Programmeditor und tippt die Folge von Operationen, die zur Berechnung der Mehrwertsteuer auf einen Betrag nötig ist.

### Ein Programm mit `Evaluate` auswerten

Mit der Funktion _Evaluate_ führt man ein Programm aus. Das Programm wird mit dem aktuellen Stack-Inhalt als Eingabe ausgeführt und legt das Ergebnis auf den Stack.

### Ein Programm mit LastArg ändern

Mit _LastArg_ holt man die Argumente der letzten Operation zurück, was beim Debuggen oder Anpassen von Programmen an andere Eingaben nützlich ist.

### Ein Programm mit Undo ändern

Mit _Undo_ stellt man beim Testen von Programmänderungen den vorherigen Zustand wieder her. So kann man mit Änderungen experimentieren, ohne seine Arbeit zu verlieren.

### Ein Programm mit dem Verlauf der Befehlszeile ändern

Mit dem Verlauf der Befehlszeile lassen sich frühere Programmeingaben zurückholen und ändern, was die schrittweise Programmentwicklung erleichtert.

### Die drei Rollen der Taste R/S: Leerzeichen, =, EVAL

Die Taste R/S erfüllt mehrere Funktionen:
 * als Leerzeichen bei der Texteingabe
 * als Gleichheitszeichen (=) in algebraischen Ausdrücken
 * als Funktion Evaluate für Programme und Ausdrücke


## Werte in globalen Variablen speichern

Bei DB48X kann man Werte zur späteren Verwendung in Variablen speichern, was komplexe Berechnungen überschaubarer und Programme lesbarer macht.

### Einen Wert in einer neuen Variablen 'VATRate' speichern

Um einen Wert in einer Variablen zu speichern, legt man den Wert zuerst auf den Stack und verwendet dann den Befehl _STO_ mit dem Variablennamen. Zum Beispiel speichert man 0.20 in einer Variablen namens 'VATRate'.

### Eine Variable auswerten

Um den Wert einer Variablen abzurufen, verwendet man den Befehl _RCL_ mit dem Variablennamen. Damit wird der Wert der Variablen auf den Stack gelegt.

### Keine Unterscheidung von Groß-/Kleinschreibung

Bei Variablennamen wird nicht zwischen Groß- und Kleinschreibung unterschieden, daher bezeichnen 'VATRate', 'vatrate' und 'VatRate' dieselbe Variable.

### Eine Variable in der Befehlszeile benennen

Variablennamen lassen sich direkt in die Befehlszeile tippen. Entspricht der Name keinem Befehl, erzeugt DB48X eine Variable dieses Namens.

### Hochkommas verwenden, um die Auswertung zu verhindern

Setzt man Variablennamen in Hochkommas, wird die sofortige Auswertung verhindert. Das ist nützlich, wenn man mit dem Variablennamen als Text statt mit seinem Wert arbeiten möchte.

### Den Wert einer Variablen überschreiben

Man kann den Wert einer vorhandenen Variablen überschreiben, indem man einen neuen Wert unter demselben Namen speichert. Der alte Wert wird durch den neuen ersetzt.

### Ausdrücke mit Variablen

Algebraische Ausdrücke können Variablen enthalten. Bei der Auswertung werden die Variablen durch ihre aktuellen Werte ersetzt, was dynamische Berechnungen ermöglicht.


## Programme speichern und ändern

Bei DB48X kann man Programme als benannte Funktionen speichern, sodass sie leicht erreichbar und wiederverwendbar sind.

### Einen neuen Befehl `VAT` anlegen

Man erstellt ein Programm zur Berechnung der Mehrwertsteuer und speichert es unter dem Namen 'VAT'. Damit entsteht ein eigener Befehl, den man wie eingebaute Funktionen über seinen Namen aufrufen kann.

### Ein Programm über seinen Namen auswerten

Einmal gespeichert, führt man ein Programm aus, indem man seinen Namen tippt und _ENTER_ drückt – genauso, wie man eingebaute Befehle ausführt.

### Ein Programm aus dem Variablenmenü auswerten

Programme lassen sich auch aus dem Variablenmenü ausführen, das alle gespeicherten Variablen und Programme übersichtlich auflistet.

### Eingaben übernehmen und Ausgaben berechnen

Programme können Eingaben vom Stack übernehmen und Ausgaben auf den Stack legen. Dadurch fügen sie sich nahtlos in das RPL-Paradigma und das Zusammenspiel mit anderen Funktionen ein.


## Das Variablenmenü

Das Variablenmenü bietet schnellen Zugriff auf alle gespeicherten Variablen und Programme und erleichtert so die Verwaltung und Nutzung eigener Funktionen.

### Das Variablenmenü anzeigen

Mit _VARS_ (🟨 _F5_) zeigt man das Variablenmenü an. Es listet alle gespeicherten Variablen und Programme übersichtlich auf.

### Eine Variable mit F1 auswerten

Mit _F1_ wertet man die ausgewählte Variable bzw. das ausgewählte Programm aus (führt es aus). Das Ergebnis wird auf den Stack gelegt bzw. das Programm ausgeführt.

### Eine Variable mit Shift F1 abrufen

Mit 🟨 _F1_ ruft man den Wert der ausgewählten Variablen ab, ohne ihn auszuwerten. Das ist nützlich, wenn man den Inhalt der Variablen sehen möchte.

### In vorhandener Variable mit zweitem Shift F1 speichern

Mit 🟦 _F1_ speichert man den aktuellen Stack-Wert in der ausgewählten Variablen. Dabei wird der bisherige Wert der Variablen überschrieben.

### Begründung für den Unterschied zum HP48

Das Variablenmenü von DB48X unterscheidet sich vom HP48, um einen intuitiveren Zugriff auf Variablen und eine bessere Integration in die moderne Oberfläche zu bieten.

### Variablenmenü beim Bearbeiten eines Programms

Auch beim Bearbeiten eines Programms kann man das Variablenmenü aufrufen, um Verweise auf Variablen oder Programmaufrufe in den Code einzufügen.


## Menüs mit zu vielen Einträgen

Haben Menüs mehr Einträge, als auf den Bildschirm passen, bietet DB48X Navigationselemente, um alle verfügbaren Optionen zu erreichen.

### Weitere Variablen lassen das Menü überlaufen

Fügt man weitere Variablen und Programme hinzu, reicht der Platz auf einer einzelnen Menüseite möglicherweise nicht mehr aus. Dann erscheinen Navigationselemente.

### Von 6 auf 7 Einträge

Hat ein Menü mehr als 6 Einträge, zeigt die Anzeige automatisch Navigationsoptionen für die weiteren Einträge an.

### Keine Taste NEXT: F6/Shift F6 für nächste/vorige Seite

Statt einer eigenen Taste NEXT verwendet DB48X _F6_ für die nächste und 🟨 _F6_ für die vorherige Seite. So bleibt die Oberfläche einheitlich und effizient.


## Den Zustand auf der Festplatte speichern

Bei DB48X kann man den aktuellen Zustand (Variablen, Programme, Einstellungen) auf der Festplatte speichern, um ihn später wiederherzustellen oder als Sicherung aufzubewahren.

### Das Systemmenü

Über die Setup-Optionen gelangt man in das Systemmenü, um Zustandsdateien und Systemvorgänge zu verwalten.

### Den Zustand des Rechners speichern

Mit der Funktion zum Speichern des Zustands legt man den aktuellen Zustand des Rechners einschließlich aller Variablen, Programme und Einstellungen in einer Datei im Speicher des Rechners ab.

### Einen anderen Zustand wiederherstellen

Man kann eine zuvor gespeicherte Zustandsdatei laden, um den Rechner auf eine frühere Konfiguration zurückzusetzen, einschließlich aller gespeicherten Variablen und Programme.

### Zustände zusammenführen

Die Funktion zum Zusammenführen von Zuständen kombiniert den Inhalt einer gespeicherten Zustandsdatei mit dem aktuellen Zustand und fügt neue Variablen und Programme hinzu, ohne vorhandene zu überschreiben.

### Zurück zum Rechner

Nach den Zustandsoperationen kehrt man zum normalen Betrieb des Rechners zurück, um mit dem wiederhergestellten oder zusammengeführten Zustand weiterzuarbeiten.

### Den Zustand schnell mit zweitem Shift EXIT speichern

Mit 🟦 _EXIT_ speichert man den aktuellen Zustand schnell, ohne das gesamte Menüsystem durchlaufen zu müssen.


## Eine Funktion zeichnen

DB48X bietet leistungsfähige Grafikfunktionen zur Visualisierung mathematischer Funktionen und Daten.

### Eine Wellenfunktion sin(x * a) * cos(x * b) zeichnen

Man kann komplexe Funktionen wie Wellenkombinationen zeichnen. Dazu gibt man die Funktion in algebraischer Form ein und zeigt sie mit den Plot-Funktionen auf dem Bildschirm des Rechners an.

### Eine Polarfunktion zeichnen

Polarfunktionen lassen sich zeichnen, um Zusammenhänge in Polarkoordinaten darzustellen. Das ist nützlich für kreis- und spiralförmige Muster.

### Eine Parameterfunktion zeichnen

Mit Parameterfunktionen zeichnet man Kurven, bei denen x und y Funktionen eines Parameters t sind. So lassen sich komplexe Kurven und Formen darstellen.

### Zwei Funktionen auf demselben Bildschirm zeichnen

Man kann mehrere Funktionen gleichzeitig im selben Diagramm zeichnen, um verschiedene Funktionen zu vergleichen oder ihre Zusammenhänge zu erkennen.

### Die Linienstärke ändern

Die Linienstärke lässt sich anpassen, um Plots besser sichtbar zu machen oder verschiedene Funktionen im selben Diagramm zu unterscheiden.

### Das Linienmuster ändern

Mit verschiedenen Linienmustern (durchgezogen, gestrichelt, gepunktet) lassen sich mehrere auf demselben Bildschirm gezeichnete Funktionen unterscheiden.

## Daten zeichnen

Neben Funktionen kann DB48x auch Daten zeichnen:
* `ScatterPlot` zeichnet Punkte aus einem Array von x- und y-Koordinaten
* `BarPlot` stellt einen Vektor von Werten als Folge von Balken dar
* `HistogramPlot` zeigt die Verteilung der Werte entlang der x-Achse.


## Der numerische Löser

DB48X enthält einen leistungsfähigen numerischen Löser, der Lösungen von Gleichungen und Gleichungssystemen finden kann.

### Eine Gleichung lösen

Mit dem Löser findet man numerische Lösungen von Gleichungen. Man gibt die Gleichung in algebraischer Form ein und legt fest, nach welcher Variablen aufgelöst werden soll.

### Ausdrücke, die null sein müssen

Der Löser sucht Werte, bei denen ein Ausdruck gleich null wird. Man kann einen beliebigen Ausdruck eingeben, und der Löser findet, wo er null wird.

### Gleichungen A=B

Gleichungen der Form A=B lassen sich als A-B=0 umschreiben; der Löser findet dann, wo dieser Ausdruck null wird.

### Nach verschiedenen Variablen auflösen

Man kann eine Gleichung nach jeder Variablen auflösen. Der Löser findet Werte der angegebenen Variablen, die die Gleichung erfüllen.


## Numerical integration

DB48X bietet numerische Integration zur Berechnung bestimmter Integrale von Funktionen.

### x^2 von 0 bis 1 integrieren (exakte Ergebnisse)

Bei einfachen Funktionen wie x² kann DB48X exakte Ergebnisse berechnen. Das Integral von x² von 0 bis 1 ergibt das exakte Ergebnis 1/3.

### Was bei 0.0 bis 1.0 passiert

Verwendet man dezimale Grenzen (0.0 bis 1.0 statt 0 bis 1), verwendet die Integration numerische Verfahren und liefert möglicherweise Näherungsergebnisse.

### Integration von 1/x von 2 bis 22

Bei Funktionen wie 1/x liefert die numerische Integration Näherungsergebnisse. Das Integral von 2 bis 22 ergibt ln(22) - ln(2) ≈ 2,3979.

### Vergleich mit LN(2) - LN(2)

Integrationsergebnisse lassen sich durch Vergleich mit bekannten analytischen Lösungen überprüfen. Zum Beispiel ist das Integral von 1/x von a bis b gleich ln(b) - ln(a).


## Symbolische Umformung von Ausdrücken

DB48X bietet Funktionen der symbolischen Algebra, um mathematische Ausdrücke umzuformen, ohne sie numerisch auszuwerten.

### Terme zusammenfassen

Mit der Funktion zum Zusammenfassen fasst man gleichartige Terme eines Ausdrucks zusammen. Zum Beispiel wird x + 2x + 3x zu 6x.

### Terme ausmultiplizieren

Mit der Funktion zum Ausmultiplizieren werden Ausdrücke ausmultipliziert. Zum Beispiel wird (x + 2)(x + 3) zu x² + 5x + 6.

### Allgemeine Funktion zum Umschreiben von Ausdrücken

DB48X bietet ein allgemeines System zum Umschreiben von Ausdrücken, das mathematische Ausdrücke mithilfe algebraischer Regeln vereinfachen, faktorisieren und umformen kann.


## Lokale Variablen hinzufügen

Lokale Variablen bieten eine Möglichkeit, temporäre Werte in Programmen und Ausdrücken zu speichern, ohne globale Variablen zu beeinflussen.

### Warum lokale Variablen verwenden

Lokale Variablen eignen sich, um Zwischenergebnisse in Programmen zu speichern, ohne den Raum der globalen Variablen zu überfrachten. Sie werden nach Programmende automatisch aufgeräumt.

### Lokale Variablen in ein Programm einfügen

Mit der Syntax für lokale Variablen legt man in Programmen Variablen an, die nur während der Programmausführung existieren. So bleiben Programme in sich geschlossen, und Namenskonflikte werden vermieden.

### Lokale Variablen in Gleichungen einfügen

Lokale Variablen lassen sich auch in algebraischen Ausdrücken verwenden, um bei komplexen Berechnungen Zwischenwerte zu speichern.


## Regionale Einstellungen für die Zahlenanzeige

Bei DB48X lässt sich die Zahlenanzeige an regionale Vorlieben und Konventionen anpassen.

### Das Dezimaltrennzeichen ändern

Man kann das Dezimaltrennzeichen vom Punkt (.) auf das Komma (,) umstellen, um den europäischen Konventionen für die Zahlenformatierung zu entsprechen.

### Die Gruppierung von Zahlen ändern

Die Gruppierung der Ziffern großer Zahlen lässt sich anpassen. Man kann zwischen verschiedenen Gruppierungsmustern wählen oder die Gruppierung ganz abschalten.

### Das Zeichen für die Gruppierung ändern

Je nach regionaler Vorliebe kann man wählen, welches Zeichen zur Zifferngruppierung verwendet wird, etwa Leerzeichen, Kommas oder Punkte.


## Einstellungen der Benutzeroberfläche

DB48X bietet umfangreiche Anpassungsmöglichkeiten der Benutzeroberfläche für unterschiedliche Vorlieben und Nutzungsgewohnheiten.

### Eckige und abgerundete Menüstile

Man kann zwischen eckigen und abgerundeten Menüstilen wählen. Das beeinflusst das Aussehen der Menürahmen und Schaltflächen.

### Dreizeilige, einzeilige und flache Menüstile

Die Gliederung der Menüs lässt sich mit unterschiedlichen Hierarchieebenen anpassen. Man kann zwischen dreizeiligen Menüs (mit mehreren Shift-Zuständen), einzeiligen Menüs oder flachen Menüs für eine einfachere Navigation wählen.

### Schriftgröße des Ergebnisses ändern

Die Schriftgröße für die Anzeige von Rechenergebnissen lässt sich anpassen, um die Lesbarkeit zu verbessern oder mehr Informationen auf dem Bildschirm unterzubringen.

### Schriftgröße des Stacks ändern

Die Schriftgröße der Stack-Anzeige lässt sich unabhängig von der Ergebnisanzeige anpassen, sodass man das Layout an die eigenen Bedürfnisse anpassen kann.

### Schriftgröße des Editors ändern

Die Schriftgröße im Befehlszeileneditor lässt sich anpassen, um die Texteingabe angenehmer zu machen oder längere Ausdrücke unterzubringen.

### Schriftgröße des mehrzeiligen Editors ändern

Die Schriftgröße des mehrzeiligen Editors lässt sich unabhängig einstellen, um die Anzeige längerer Texte und Programme zu optimieren.



## Vergleiche und Tests

DB48X bietet umfassende Vergleichs- und logische Operationen für die Programmierung und bedingte Berechnungen.

### Wahrheitswerte: True, False, 0, 1

DB48X verwendet 1 für wahr und 0 für falsch. Diese Werte lassen sich in logischen Operationen und bedingten Anweisungen verwenden.

### Gleichheitstests

Mit Gleichheitsoperatoren vergleicht man Werte. Das Ergebnis ist 1 (wahr), wenn die Werte gleich sind, sonst 0 (falsch).

### Unterschiede zwischen = und ==

Der Operator = dient der Zuweisung und der algebraischen Gleichheit, == dagegen dem Vergleichstest. Diese Unterscheidung zu verstehen, ist für die Programmierung wichtig.

### Vergleichsoperatoren

Mit Vergleichsoperatoren wie <, >, ≤, ≥ vergleicht man Werte. Sie liefern 1 für wahr und 0 für falsch und eignen sich daher für bedingte Ausdrücke.

### Logische Operationen (AND, OR, NOT)

Logische Operationen verknüpfen boolesche Werte. AND liefert nur dann 1, wenn beide Operanden 1 sind, OR liefert 1, wenn mindestens ein Operand 1 ist, und NOT kehrt den Wahrheitswert um.


## Fortgeschrittenere Programmierung

DB48X bietet fortgeschrittene Programmierkonstrukte zur Erstellung komplexer Algorithmen und automatisierter Berechnungen.

### Tests mit IF THEN ELSE END

Mit IF-THEN-ELSE-END-Strukturen erfolgt eine bedingte Ausführung. So können Programme anhand von Testbedingungen Entscheidungen treffen.

### Bedingter Ausdruck mit IFTE

IFTE (If-Then-Else) ist ein kompakter bedingter Ausdruck, der bei erfüllter Bedingung einen Wert, andernfalls einen anderen liefert.

### Zählschleife mit START NEXT

Für gezählte Wiederholungen verwendet man START-NEXT-Schleifen. Sie führen einen Codeblock eine festgelegte Anzahl von Malen aus.

### Schleife mit Schrittweite: START STEP

Mit START-STEP-Schleifen kann man eine Schrittweite für die Wiederholungen angeben, was nützlich ist, um Folgen mit anderen Schrittweiten als 1 zu erzeugen.

### Benannte Schleife mit FOR NEXT

FOR-NEXT-Schleifen bieten benannte Schleifenvariablen, die im Schleifenrumpf verwendet werden können, was das Verfolgen des Fortschritts erleichtert.

### Benannte Schleife mit FOR STEP

FOR-STEP-Schleifen verbinden benannte Variablen mit eigener Schrittweite und bieten so größtmögliche Flexibilität bei der Schleifensteuerung.

### Bedingte Schleife WHILE

WHILE-Schleifen laufen, solange eine Bedingung wahr bleibt; sie eignen sich für Schleifen, bei denen die Anzahl der Durchläufe vorab nicht bekannt ist.

### Bedingte Schleife UNTIL

UNTIL-Schleifen laufen, bis eine Bedingung wahr wird, und bieten so eine alternative Formulierung bedingter Schleifen.


## Viel Freude mit dem Rechner!

Herzlichen Glückwunsch! Damit kennt man nun die Grundlagen der Bedienung von DB48X. Dieser leistungsfähige Rechner verbindet die besten Eigenschaften klassischer RPL-Rechner mit modernen Erweiterungen und bietet:

 * **Exakte Arithmetik** mit Brüchen und symbolischer Berechnung
 * **Mehrere Eingabemodi**, darunter RPN und algebraische Schreibweise
 * **Umfassende wissenschaftliche Funktionen** für Mathematik, Physik und Technik
 * **Fortgeschrittene Programmiermöglichkeiten** mit RPL
 * **Flexible Anzeigeoptionen** und anpassbare Benutzeroberfläche
 * **Leistungsfähige Werkzeuge** zum Zeichnen und Visualisieren
 * **Umfangreiche Einheitenunterstützung** für die Dimensionsanalyse

Je mehr man DB48X verwendet, desto mehr Fähigkeiten entdeckt man. Man sollte nicht zögern, das eingebaute Hilfesystem zu erkunden, mit verschiedenen Funktionen zu experimentieren und eigene Programme zur Automatisierung wiederkehrender Berechnungen zu schreiben.

Viel Spaß beim Rechnen!



<!-- ====================================================================== -->
<!--                                                                        -->
<!--   Installation guide                                                   -->
<!--                                                                        -->
<!-- ====================================================================== -->

## Installation

[![Installation process](https://img.youtube.com/vi/rVWy4N0lBOI/maxresdefault.jpg)](https://www.youtube.com/watch?v=rVWy4N0lBOI&list=PLz1qkflzABy-Cs1R07zGB8A9K5Yjolmlf)


### Herunterladen der Software

Vorkompilierte Versionen der Firmware lassen sich von der Release-Seite des
Projekts (https://github.com/c3d/db48x/releases) herunterladen; alternativ kann
man den Quellcode herunterladen und selbst kompilieren.

<!--- DM42 --->
Die vorkompilierte Firmware für den DM-42 besteht aus zwei Komponenten,
`db48x.pgm` und `db48x_qspi.bin`. Die eingebaute Hilfe ist in einer Datei namens
`db48x.md` gespeichert.
<!--- !DM42 --->

<!--- DM32 --->
Die vorkompilierte Firmware für den DM-32 besteht aus zwei Komponenten,
`db50x.pg5` und `db50x_qspi.bin`. Die eingebaute Hilfe ist in einer Datei namens
`db50x.md` gespeichert.
<!--- !DM32 --->

Außerdem gibt es eine Datei namens `Demo.48s` mit einigen RPL-Beispielprogrammen,
die die Fähigkeiten dieser neuen Firmware veranschaulichen, sowie zwei CSV-Dateien
(kommagetrennte Werte), `units.csv` und `constants.csv`, die die Einheiten bzw.
Konstanten definieren.

### Den Rechner mit einem Computer verbinden

<!--- DM42 --->
Der Rechner DM-42 wird mit einem handelsüblichen Micro-USB-Kabel mit dem Computer
verbunden.
<!--- !DM42 --->

<!--- DM32 --->
Der Rechner DM-32 wird mit einem handelsüblichen USB-C-Kabel mit dem Computer
verbunden.
<!--- !DM32 --->


### Systemmenü

Das Menü `Setup` wird mit 🟨 _0_ angezeigt. Diese Tastenkombination ist bei der
Original-Firmware des DM42 und bei der neuen DB48X-Firmware dieselbe, und das
Menü enthält ähnliche Einträge. Die Einträge des Setup-Menüs stehen jedoch nicht
unbedingt in derselben Reihenfolge.

Bei der Original-Firmware muss man nacheinander auswählen:

* `System`

* `Enter System Menu`

* `Reset to DMCP menu`

Bei der DB48X-Firmware sind die benötigten Optionen beide direkt im Menü `Setup`
verfügbar.


### Den internen Speicher als USB-Laufwerk freigeben

Die Option `Activate USB Disk` aktiviert den USB-Laufwerksmodus des Rechners und
stellt 6 MB seines internen Speichers als normales Flash-Laufwerk bereit, auf das
man vom Computer aus wie auf ein externes Laufwerk zugreifen kann.


### Die Installationsdateien von DB48X kopieren

Die Dateien sind wie folgt zu kopieren:

<!--- DM42 --->
* `db48x.pgm` und `db48x_qspi.bin` in das Stammverzeichnis des USB-Laufwerks des
  Rechners.

* `db48x.md` gehört in ein Verzeichnis namens `help`.
<!--- !DM42 --->

<!--- DM32 --->
* `db50x.pg5` und `db50x_qspi.bin` in das Stammverzeichnis des USB-Laufwerks des
  Rechners.

* `db50x.md` gehört in ein Verzeichnis namens `help`.
<!--- !DM32 --->

* `units.csv` und `constants.csv` gehören in ein Verzeichnis namens `config`.
  Diese Dateien kann man anpassen, um eigene [Einheiten](#units) und
  [Konstanten](#constants) hinzuzufügen.


### Die Installationsdateien des DM42 kopieren

Zur Installation oder Neuinstallation der ursprünglichen Firmware des Rechners
siehe die Installationsanleitung von SwissMicros.


### Die QSPI-Datei von DB48X installieren

Um die QSPI-Datei zu installieren, [wählt man das Systemmenü](#systemmenü) und
dann den Menüeintrag `Load QSPI from FAT`.

`QSPI` in der Menübeschriftung bezieht sich auf die Datei mit der Endung
`_qspi.bin`. Bei einem Upgrade sollte man zuerst die neue QSPI-Datei laden und
erst danach die Programmdatei.


### Die Programmdatei von DB48X installieren

Um die Programmdatei zu installieren, [wählt man das Systemmenü](#systemmenü)
und dann den Menüeintrag `Load program`.

Nach dem Laden des DB48X-Programms fordert die geladene Firmware zu einem
Tastendruck auf, und die neue Firmware startet automatisch.


## Wechsel zwischen DM42 und DB48X

Frühe Versionen der DB48X-Firmware erzeugten ein QSPI-Image, mit dem auch die
Programmdatei der Original-Firmware des DM42 lauffähig war. Aus Platzgründen ist
das leider nicht mehr der Fall.

Leider löscht der Installationsvorgang der QSPI-Datei diese aus dem
Flash-Speicher. Das macht den Wechsel zwischen DB48X und der Original-Firmware
relativ umständlich, da man die Datei `_qspi.bin` jedes Mal vom Computer kopieren
muss.


### Den Zustand von DB48X speichern und wiederherstellen

Das Menü `Setup` von DB48X wird mit 🟨 _0_ angezeigt. Es enthält einen Menüeintrag
`State` zur Verwaltung des DB48X-Zustands, zu dem Variablen, Programme und
Einstellungen gehören.

Das Untermenü `State` enthält folgende Optionen:

* `Load state`
* `Save state`
* `Clear state`
* `Merge state`
* `Activate USB Disk`
* `Show Disk Info`
