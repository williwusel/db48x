# Graphic commands

DB48X bietet eine Reihe von Grafikbefehlen. Während Grafiken angezeigt werden,
werden Stack und Kopfzeile nicht mehr aktualisiert.

## Koordinaten

DB48X kennt die folgenden Koordinatenarten

* *Pixelkoordinaten* werden mit Zahlen mit Basis wie `#0` angegeben und
  entsprechen genau den Pixeln auf dem Bildschirm. Die Pixel werden ab der linken
  oberen Bildschirmecke gezählt, wobei die horizontale Koordinate von `10#0` bis
  `10#399` und die vertikale Koordinate von `10#0` bis `10#239` reicht.

* *Benutzerkoordinaten* werden entsprechend dem Inhalt der reservierten Variablen
  `PPAR` bzw. `PlotParameters` skaliert.

* *Textkoordinaten* beziehen sich auf ein quadratisches Raster, dessen
  Rastergröße der Höhe einer Textzeile in der gewählten Schriftart entspricht.
  Sie können gebrochen sein.

Koordinaten können mit einem der folgenden Objekttypen angegeben werden:

* einer komplexen Zahl, deren Realteil die horizontale und deren Imaginärteil die
  vertikale Koordinate darstellt.

* einer Liste oder einem Vektor mit 2 Elementen, die die horizontale und vertikale
  Koordinate enthalten.

* einer Liste oder einem Vektor mit 1 Element, das eines der obigen enthält.

Bei manchen Operationen kann die Liste bzw. der Vektor über die Koordinaten
hinaus weitere Parameter enthalten. Ob Benutzer- oder Pixelkoordinaten gelten,
wird für jede Koordinate einzeln festgelegt. Zum Beispiel ist `{ 0 0 }` der
Ursprung in Benutzerkoordinaten, also die Bildschirmmitte, wenn keine Variable
`PPAR` oder `PlotParameters` vorhanden ist.

Anders als beim HP48 kann ein komplexer Wert bei DB48X eine Zahl mit Basis
enthalten.


## ClearLCD

Löscht die LCD-Anzeige und sperrt Aktualisierungen der Kopfzeile und des Menübereichs.

## BlankGraphic

Erzeugt ein leeres Grafikobjekt mit den angegebenen Abmessungen.
Die Grafik ist für das Gerät optimiert, auf dem das Programm läuft.
Auf Color-RPL-Geräten wird eine Farb-Pixmap erzeugt.
Auf Schwarzweiß-RPL-Geräten wird eine Farb-Pixmap erzeugt.

Um eine leere Grafik mit 20 Pixeln Breite und 30 Pixeln Höhe zu erzeugen, verwendet man:

```rpl
20 30 BlankGraphic
```


## BlankGROB

Erzeugt ein leeres HP48-kompatibles Grafikobjekt (GROB) mit den angegebenen Abmessungen.

Um ein leeres HP48-kompatibles GROB mit 20 Pixeln Breite und 30 Pixeln Höhe zu erzeugen, verwendet man:

```rpl
20 30 BlankGROB
@ Expecting Graphic 20 x 30
```

## BlankBitmap

Erzeugt ein leeres gepacktes Bitmap-Grafikobjekt mit den angegebenen Abmessungen.
Dieses Objekt ist auch auf Color-RPL-Geräten stets eine Schwarzweiß-Pixmap.

Um eine leere Bitmap mit 20 Pixeln Breite und 30 Pixeln Höhe zu erzeugen, verwendet man:

```rpl
20 30 BlankBitmap
@ Expecting Bitmap 20 x 30
```

## BlankPixmap

Erzeugt ein Farb-Pixmap-Grafikobjekt mit den angegebenen Abmessungen.
Diesen Befehl gibt es nur auf Color-RPL-Geräten.

Um eine Farb-Pixmap mit 20 Pixeln Breite und 30 Pixeln Höhe zu erzeugen, verwendet man:

```rpl
20 30 BlankPixmap
```

## PixTest

Prüft das Pixel an den angegebenen Koordinaten und liefert seine Graustufe.

```rpl
{ 0 0 } PixTest
@ Expecting 1
```

## PixColor

Prüft das Pixel an den angegebenen Koordinaten und liefert seine Farbe als drei
Komponentenwerte für Rot, Grün und Blau, jeweils als Dezimalwert zwischen 0
und 1.

Dieser Befehl funktioniert sowohl in Color RPL als auch in normalem RPL, aber nur
Color RPL kann für Rot, Grün und Blau unterschiedliche Werte liefern.

```rpl
{ 0 0 } PixColor →V3
@ Expecting [ 1 1 1 ]
```

## Gray

Erzeugt ein Graumuster für Grafikoperationen. Das entstehende Muster kann an
Befehle wie `Foreground` oder `Background` übergeben werden.

Diese Operation erzeugt auf Schwarzweiß-Geräten ein Bitmap-Muster und auf
Farbgeräten eine Pixmap mit der jeweiligen Graustufe.

```rpl
0 LINEWIDTH
0 1 FOR G
	G GRAY FOREGROUND 0 0 R→C 5 1 G - * CIRCLE
0.1 STEP
{ Foreground LineWidth } PURGE
@ Image gray-circles
```

## RGB

Erzeugt ein RGB-Farbmuster (Rot-Grün-Blau) für Grafikoperationen. Das entstehende
Muster kann an Befehle wie `Foreground` oder `Background` übergeben werden.

Diese Operation erzeugt auf Schwarzweiß-Geräten ein Bitmap-Muster und auf
Farbgeräten eine Pixmap mit der angegebenen Farbe.

```rpl
0 LINEWIDTH
0 1 FOR R
	0 1 FOR G
		0 1 FOR B
			R G B RGB FOREGROUND R 14 * 7 - G 10 * 5 - R→C 1 B - 0.5 * CIRCLE
		0.1 STEP
   0.1 STEP
0.1 STEP
{ Foreground LineWidth } PURGE
@ Image color-circles
```


## HSV

Erzeugt ein HSV-Farbmuster (Farbton-Sättigung-Hellwert) für Grafikoperationen.
Das entstehende Muster kann an Befehle wie `Foreground` oder `Background`
übergeben werden.

Diese Operation erzeugt auf Schwarzweiß-Geräten ein Bitmap-Muster und auf
Farbgeräten eine Pixmap mit der angegebenen Farbe.

```rpl
0 LINEWIDTH
0 1 FOR H
	0 1 FOR S
		0 1 FOR V
			H S V HSV FOREGROUND H 14 * 7 - S 10 * 5 - R→C 1 V - 0.5 * CIRCLE
		0.1 STEP
   0.1 STEP
0.1 STEP
{ Foreground LineWidth } PURGE
@ Image hsv-circles
```

## Color

Erzeugt ein Farbmuster für Grafikoperationen. Das entstehende Muster kann an
Befehle wie `Foreground` oder `Background` übergeben werden.

Die Operation nimmt ein Objekt entgegen und erzeugt ein Farbmuster, das vom Typ der Eingabe abhängt; es gilt dieselbe Konvention wie bei `TruthPlot`:

* Wahrheitswert `True` oder `False` für Vorder- bzw. Hintergrundfarbe
* reelle Werte zwischen `0.0` und `1.0` für Graustufen
* komplexe Werte, die gesättigte HSV-Farben (Farbkreis) darstellen
* Vektoren mit 3 Elementen, die HSV-Farben (Farbkreis) darstellen
* Listen mit 3 Elementen, die RGB-Farben darstellen
* Namen oder Symbole, die gängige Farbnamen darstellen

Diese Operation erzeugt auf Schwarzweiß-Geräten ein Bitmap-Muster und auf
Farbgeräten eine Pixmap mit der angegebenen Farbe.

```rpl
0 LINEWIDTH
"NavyBlue" Color Foreground 0+0ⅈ 3 Circle
{ 1 1 1 } Color Foreground 0+0ⅈ 2 Circle
[ 0 1 1 ] Color Foreground 0+0ⅈ 1 Circle
{ Foreground LineWidth } PURGE
@ Image named-circles
```


## FromLCD

Liefert den Bildschirminhalt als Grafikobjekt auf dem Stack.

Um zum Beispiel den Bildschirmbereich mit Batterieanzeige und Spannung
herauszulösen, verwendet man folgenden Code:

```rpl
LCD→ { #315₁₀ #0₁₀ } { #400₁₀ #22₁₀ } Extract
@ Image extracted-battery
```

## ToLCD

Zeigt ein Grafikobjekt auf dem Bildschirm an. Ist das Grafikobjekt kleiner als
der Bildschirm, wird es zentriert und grau umrandet angezeigt. Das unterscheidet sich von HP-Rechnern, die es links oben anzeigen.

Um zum Beispiel einen Ausdruck in der Bildschirmmitte darzustellen, verwendet man:

```rpl
'X+(1/sqrt(X-1))' 3 →GROB →LCD
@ Image small-equation
```


## DrawText

Zeichnet den Text bzw. das Objekt aus Ebene 2 an der in Ebene 1 angegebenen
Position. Text wird ohne umgebende Anführungszeichen gezeichnet.

Ist die Position in Ebene 1 eine Ganzzahl, ein Bruch oder eine reelle Zahl, wird
sie als Zeilennummer interpretiert, beginnend mit 1 am oberen Bildschirmrand. Zum
Beispiel zeichnet `"Hello" 1 disp` den Text `Hello` am oberen Bildschirmrand.
Ist die Position eine Zahl mit Basis, gibt sie eine Pixelzeile an. Zum Beispiel
zeigt `"Hello" #120d disp` den Text in der Bildschirmmitte an.

Ist die Position in Ebene 1 eine komplexe Zahl oder eine Liste, wird sie als
Angabe der horizontalen und vertikalen Koordinate interpretiert, entweder in
Pixel- oder in Benutzerkoordinaten. Zum Beispiel zeichnet `"Hello" { 0 0 } disp`
den Text `Hello` beginnend in der Bildschirmmitte.

Text wird standardmäßig in der Stack-Schriftart mit den Mustern für
[Vordergrund](#foreground) und [Hintergrund](#background) gezeichnet.

Enthält Ebene 1 eine Liste mit mehr als 2 Elementen, geben die zusätzlichen
Elemente an:

* eine *Schriftnummer* für den Text

* ein *Lösch*-Flag (Standard: wahr), das angibt, ob der Hintergrund des Textes
  gezeichnet wird.

* ein *Invertier*-Flag (Standard: falsch), das bei gesetztem Wert Vorder- und
  Hintergrundmuster vertauscht.

* einen Wert für die *horizontale Ausrichtung*: -1 bedeutet linksbündig, 1
  rechtsbündig und 0 zentriert. Für Spezialeffekte sind auch gebrochene Werte
  sowie Werte unter -1 oder über 1 zulässig.

* einen Wert für die *vertikale Ausrichtung*: -1 bedeutet oben, 1 unten und 0
  vertikal zentriert. Für Spezialeffekte sind auch gebrochene Werte sowie Werte
  unter -1 oder über 1 zulässig.

Der folgende Code zeichnet z. B. `Hello` in der linken oberen Ecke (`#0 #0`) in
der größten Schriftart (Editor-Schrift, Schriftkennung `3`), löscht den
Hintergrund (das erste `true`), in invertierten Farben (das zweite `true`) und
zeichnet dann `World` in die rechte untere Ecke.

```rpl
"Hello" { #0 #0 3 true true } DrawText
"World" { 10#400 10#240 3 true true -1 -1 } DrawText
@ Image hello-world
```

## DrawStyledText

Zeichnet den Text bzw. das Objekt aus Ebene 3 an der in Ebene 2 angegebenen
Position in der in Ebene 1 angegebenen Schriftart. Verhält sich wie
[DrawText](#drawtext), abgesehen vom zusätzlichen Parameter für die Schriftgröße.

Der Befehl ist mit der HP50G-Verwendung kompatibel, bei der die Position durch
eine Liste mit zwei dezimalen Ganzzahlen angegeben wird. Schriftgröße 1 zeigt in
kleiner Schrift an, Schriftgröße 2 in normaler Schrift.

Zusätzlich zu dieser HP50G-kompatiblen Verwendung akzeptiert `DispXY` auch:

* eine kleinere Schriftgröße 0 für die Hilfe-Schrift und weitere Schriftgrößen
  über 2, die mit den Werten für [StackFont](#stackfont) kompatibel sind.

* für die Position dieselben Werte wie bei [DrawText](#drawtext), einschließlich
  einer einzelnen Ganzzahl als Zeilennummer, einer gebrochenen Zeilenposition
  oder von Koordinaten, die gemäß [PlotParameters](#plotparameters) skaliert
  sind.


## Show

Zeigt die erste Stack-Ebene bildschirmfüllend an, wobei sich das Objekt mit den
Tasten 4, 8, 6 und 2 verschieben (scrollen) lässt, wenn es größer als der
Bildschirm ist. So lassen sich sehr große Objekte wie `300!`, ein großes Programm
oder eine komplizierte Gleichung bequem betrachten. Auch die Pfeiltasten können
zum horizontalen oder vertikalen Scrollen verwendet werden.

Die maximale Größe des Grafikobjekts wird durch die Einstellungen
[MaximumShowWidth](#maximumshowwidth) und
[MaximumShowHeight](#maximumshowheight) festgelegt.

```rpl
1.0 3 / Show
@ Image many-decimals
```

## DrawLine

Zeichnet eine Linie zwischen zwei Punkten, die in Ebene 1 und Ebene 2 des Stacks
angegeben sind.

Die Linienstärke wird durch [LineWidth](#linewidth) festgelegt. Die Linie wird mit
dem [Vordergrund](#foreground)-Muster gezeichnet.


## Pict

`Pict` ist der Name der auf dem Bildschirm des Rechners angezeigten Grafik.
Er kann nur als Argument für `Store`, `Recall` und Grafikoperationen wie `GAnd`
verwendet werden.

[Noch nicht vollständig implementiert: `Store` und `Recall` funktionieren nicht]


# Bitmap-Operationen

## ToGrob

Erzeugt ein Grafikobjekt aus einem angegebenen Objekt auf dem Stack.

Die erste Stack-Ebene gibt die Zeichengröße beim Darstellen des Objekts an, wobei
der Wert `0` für den Wert von `StackFont` steht.

Ist die zweite Stack-Ebene ein Text, werden die Anführungszeichen, mit denen der
Text auf dem Stack angezeigt wird, nicht in das erzeugte Grafikobjekt
übernommen. Das ähnelt dem Verhalten von `Disp`. Die Darstellung der Objekte
berücksichtigt die Einstellungen für die Darstellung auf dem Stack, z. B. den
Modus `FIX` oder `VerticalVectors`.

Das zu zeichnende Objekt muss in eine Bitmap von höchstens `MaxW` Pixeln Breite
und `MaxH` Pixeln Höhe passen.


```rpl
@ Show font sizes
0 7 for fontID
  "Font " fontID + fontID →Grob
next
@ Image fontsizes
```

## ToHPGrob

Wandelt ein Objekt in ein Grafikobjekt im HP-kompatiblen Format (GROB) um.
Ist die Eingabe ein Grafikobjekt, wird sein Grafikformat angepasst.
Ist die Eingabe eine Farbgrafik, wird sie per Dithering in Schwarzweiß umgewandelt.

Andernfalls wird das Objekt in ein Grafikobjekt umgewandelt, wobei Schriftgröße
und Farben aus den Einstellungen `ResultFont`, `Foreground` und `Background`
übernommen werden. Ist das Objekt ein Text, werden die Anführungszeichen im
entstehenden Grafikobjekt nicht angezeigt.

```rpl
"Hello" →HPGrob
```

## ToBitmap

Wandelt ein Objekt in ein Grafikobjekt im DB48x-Format `PackedBitmaps` um.
Ist die Eingabe ein Grafikobjekt, wird sein Grafikformat angepasst.
Ist die Eingabe eine Farbgrafik, wird sie per Dithering in Schwarzweiß umgewandelt.

Andernfalls wird das Objekt in ein Grafikobjekt umgewandelt, wobei Schriftgröße
und Farben aus den Einstellungen `ResultFont`, `Foreground` und `Background`
übernommen werden. Ist das Objekt ein Text, werden die Anführungszeichen im
entstehenden Grafikobjekt nicht angezeigt.

```rpl
'sqrt(2*x)/y' →Bitmap
@ Image sqrt
```

## ToPixmap

(Dieser Befehl ist nur in Color RPL verfügbar)

Wandelt ein Objekt in ein farbiges Grafikobjekt im DB50x-Format um.
Ist die Eingabe ein Grafikobjekt, wird sein Grafikformat angepasst.

Andernfalls wird das Objekt in ein Grafikobjekt umgewandelt, wobei Schriftgröße
und Farben aus den Einstellungen `ResultFont`, `Foreground` und `Background`
übernommen werden. Ist das Objekt ein Text, werden die Anführungszeichen im
entstehenden Grafikobjekt nicht angezeigt.

```rpl
'sqrt(2*x)/y' →Pixmap
@ Image sqrt
```


## GXor

Überlagert ein Quell-Grafikobjekt auf ein Ziel-Grafikobjekt; das Ziel kann `Pict`
sein und steht dann für den aktuellen Bildschirminhalt. Das linke obere Pixel der
Quelle wird an der angegebenen Koordinate im Ziel positioniert.

`GXor` dient z. B. zum Erzeugen von Cursorn, damit das Cursorbild auf hellem
Hintergrund dunkel und auf dunklem Hintergrund hell erscheint. Erneutes Ausführen
von `Gxor` mit demselben Bild stellt das ursprüngliche Bild wieder her.

`GXOR` bestimmt den Zustand der Pixel (an oder aus) im überlappenden Bereich der
Grafikobjekte mit einem logischen exklusiven ODER.

Ist das Ziel nicht `Pict`, wird das entstehende Grafikobjekt auf den Stack gelegt.
Ist das Ziel `Pict`, wird der Bildschirm aktualisiert und kein Ergebnis auf den
Stack gelegt.

```rpl
@ Blinking cursor
"Hello" 1 DISP
1 20 start
  Pict { #0 #0 } "█" 3 →Grob GXor 0.5 Wait
next
```


## GOr

Überlagert ein Quell-Grafikobjekt auf ein Ziel-Grafikobjekt; das Ziel kann `Pict`
sein und steht dann für den aktuellen Bildschirminhalt. Das linke obere Pixel der
Quelle wird an der angegebenen Koordinate im Ziel positioniert.

`GOr` bestimmt den Zustand der Pixel (an oder aus) im überlappenden Bereich der
Grafikobjekte mit einem logischen ODER.
Bei DB48X erscheinen gesetzte Pixel weiß.

Ist das Ziel nicht `Pict`, wird das entstehende Grafikobjekt auf den Stack gelegt.
Ist das Ziel `Pict`, wird der Bildschirm aktualisiert und kein Ergebnis auf den
Stack gelegt.

```rpl
@ Erasing cursor
"Hello World" 1 DISP
1 50 for i
  Pict i R→B { #0 } + "▶" 3 →Grob GOr 0.05 Wait
next
```

## GAnd

Überlagert ein Quell-Grafikobjekt auf ein Ziel-Grafikobjekt; das Ziel kann `Pict`
sein und steht dann für den aktuellen Bildschirminhalt. Das linke obere Pixel der
Quelle wird an der angegebenen Koordinate im Ziel positioniert.

`GAnd` bestimmt den Zustand der Pixel (an oder aus) im überlappenden Bereich der
Grafikobjekte mit einem logischen UND.
Bei DB48X erscheinen gesetzte Pixel weiß.

Ist das Ziel nicht `Pict`, wird das entstehende Grafikobjekt auf den Stack gelegt.
Ist das Ziel `Pict`, wird der Bildschirm aktualisiert und kein Ergebnis auf den
Stack gelegt.

```rpl
@ Darkening cursor
"Hello World" 1 DISP
1 250 for i
  Pict i R→B { #0 } + "▓" 3 →Grob GAnd 0.05 Wait
12 step
```


## GraphicAppend

Fügt zwei Grafikobjekte nebeneinander zusammen.
Die beiden Grafikobjekte werden zueinander vertikal zentriert.

```rpl
@ Juxtapose two font sizes
"ABC" 4 →Grob
"DEF" 2 →Grob
GraphicAppend
@ Image check
```


## GraphicStack

Stapelt zwei Grafikobjekte übereinander.
Die beiden Grafikobjekte werden zueinander horizontal zentriert.

```rpl
@ Stack two font sizes
"ABC" 4 →Grob
"DEF" 2 →Grob
GraphicStack
@ Image check
```

## GraphicSubscript

Kombiniert zwei Grafikobjekte, wobei das zweite tiefgestellt wird

```rpl
@ Subscript with two font sizes
"ABC" 4 →Grob
"DEF" 2 →Grob
GraphicSubscript
@ Image check
```

## GraphicExponent

Kombiniert zwei Grafikobjekte, wobei das zweite als Exponent hochgestellt wird

```rpl
@ Exponent with two font sizes
"ABC" 4 →Grob
"DEF" 2 →Grob
GraphicExponent
@ Image check
```

## GraphicRatio

Kombiniert zwei Grafikobjekte wie in einem Bruch

```rpl
@ Ratio with two font sizes
"ABC" 4 →Grob
"DEF" 2 →Grob
GraphicRatio
@ Image check
```

## GraphicRoot

Erzeugt ein Wurzelzeichen um ein Grafikobjekt

```rpl
@ Square root sign
"ABC" 4 →Grob
GraphicRoot
@ Image check
```

## GraphicParentheses

Erzeugt Klammern um ein Grafikobjekt

```rpl
@ Parentheses around graphic
"ABC" 4 →Grob
GraphicParentheses
@ Image check
```

## GraphicNorm

Erzeugt Normstriche (senkrechte Striche) um ein Grafikobjekt

```rpl
@ Norm around graphic
"ABC" 4 →Grob
GraphicNorm
@ Image check
```


## GraphicSum

Erzeugt ein Summenzeichen (großes Sigma) der angegebenen Größe

```rpl
@ 128-pixel Sigma sign
128 GraphicSum
@ Image check
```

## GraphicProduct

Erzeugt ein Produktzeichen (großes Pi) der angegebenen Größe

```rpl
@ 96-pixel Sigma sign
96 GraphicProduct
@ Image check
```

## GraphicIntegral

Erzeugt ein Integralzeichen der angegebenen Größe

```rpl
@ 45-pixel Sigma sign
45 GraphicIntegral
@ Image check
```
