# Operationen mit Text


## TOUTF
Einen UTF-8-String aus einer Liste von Codepunkten erzeugen


## FROMUTF
Alle Codepunkte eines UTF-8-Strings auflisten


## ToText

Wandelt ein Objekt in seine Textdarstellung um.

## Compile

Kompiliert den Text und wertet ihn aus, als wäre er in der Befehlszeile eingegeben worden.

```rpl
" 1 2 + 4 * " TEXT→
@ Expecting 12
```

## CompileToNumber

Kompiliert ein Textargument und wertet es aus, um eine Zahl zu erhalten.
Ist das Argument keine Zahl, wird der Fehler `Invalid input` ausgelöst.

```rpl
"25.5" Text→Number
@ Expecting 25.5
```

## CompileToAlgebraic

Kompiliert ein Textargument und wertet es aus, um einen algebraischen Wert zu
erhalten. Ist das Argument kein algebraischer Wert, wird der Fehler
`Invalid input` ausgelöst.

```rpl
"[ 25.5 2 ]" Text→Algebraic
@ Expecting [ 25.5 2 ]
```

## CompileToInteger

Kompiliert ein Textargument und wertet es aus, um eine Ganzzahl zu erhalten.
Ist das Argument keine Ganzzahl, wird der Fehler `Invalid input` ausgelöst.

```rpl
"25" Text→Integer
@ Expecting 25
```

Der Befehl wird typischerweise im Validierungscode für den Befehl `Input`
verwendet. Der folgende Code akzeptiert zum Beispiel nur Ganzzahlen, die ein
Vielfaches von 3 sind.

```rpl
«
	"Enter a multiple of 3"
    { 42 0 « Text→Integer → x « if x 3 mod 0 = then x end » » }
    INPUT
»
```

## CompileToPositive

Kompiliert ein Textargument und wertet es aus, um eine positive Ganzzahl zu
erhalten. Ist das Argument keine positive Ganzzahl, wird der Fehler
`Invalid input` ausgelöst.

```rpl
"25" Text→Positive
@ Expecting 25
```

## CompileToReal

Kompiliert ein Textargument und wertet es aus, um eine reelle Zahl zu erhalten;
dazu zählen Ganzzahlen, Brüche und Dezimalzahlen.
Ist das Argument keine reelle Zahl, wird der Fehler `Invalid input` ausgelöst.

```rpl
"25/3" Text→Real
@ Expecting 8 ¹/₃
```

## CompileToObject

Kompiliert ein Textargument und wertet es aus, um ein einzelnes Objekt zu
erhalten. Ist das Argument kein einzelnes Objekt, wird der Fehler
`Invalid input` ausgelöst.

```rpl
"{ 1 2 3 }" Text→Object
@ Expecting { 1 2 3 }
```

Der Befehl wird typischerweise zur Validierung bei `Input` verwendet. Der
HP48-kompatible Ansatz sah dafür `Compile` vor, womit sich kaum verhindern ließ,
dass Benutzer Werte mit unerwünschten Nebenwirkungen eingeben, etwa zusätzliche
Werte auf den Stack legen oder globale Variablen ändern.

## CompileToExpression

Kompiliert ein Textargument und wertet es aus, um einen Ausdruck zu erhalten.
Ist das Argument kein Ausdruck, wird der Fehler `Invalid input` ausgelöst.

```rpl
"2+3*ABC" Text→Expression
@ Expecting '2+3·ABC'
```

Der Befehl wird typischerweise zur Validierung bei `Input` verwendet.

## Char→Code

Liefert den Unicode-Codepunkt des ersten Zeichens im Text bzw. `-1`, wenn der
Text leer ist. `"Hello" NUM` liefert `72`.

## Text→Code

Liefert eine Liste der Unicode-Codepunkte aller Zeichen im gegebenen Text.
`"Hello" Text→Code` liefert `{ 72 101 108 108 111 }`.


## Code→Text

Bildet einen Text aus Unicode-Codepunkten. Das Argument kann ein einzelner
Zahlenwert oder eine Liste von Zahlenwerten sein. Ein negativer Zahlenwert
erzeugt einen leeren Text. `{ 87 111 114 -22 108 100 }` liefert `"World"`, wobei
der Wert `-22` kein Zeichen erzeugt. `42 CHR` liefert `"*"`, und `34 CHR` liefert
`""""`, also einen Text aus einem Zeichen, nämlich einem ASCII-Anführungszeichen `"`.

## SREV
Die Reihenfolge der Zeichen in einem String umkehren


## NTOKENS
Anzahl der Tokens in einem String


## NTHTOKEN
Token an Position N in einem String


## NTHTOKENPOS
Position von Token N in einem String


## TRIM
Zeichen am Ende eines Strings entfernen


## RTRIM
Zeichen am Anfang eines Strings entfernen


## SSTRLEN
Länge eines Strings in Zeichen


## STRLENCP
Länge eines Strings in Unicode-Codepunkten


## TONFC
Einen String in die Unicode-Normalform NFC bringen


## SREPL
Text in einem String suchen und ersetzen


## TODISPSTR
Für die Anzeige formatiert dekompilieren


## TOEDITSTR
Für die Bearbeitung formatiert dekompilieren
