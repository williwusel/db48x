# Ablaufsteuerung

## If

Die `if`-Anweisung stellt bedingte Strukturen bereit, mit denen ein Programm
Entscheidungen treffen kann. Es gibt sie in zwei Formen:

* `if` *Bedingung* `then` *Wahr-Zweig* `end`: Wertet *Bedingung* aus und
  wertet, falls sie wahr ist, *Wahr-Zweig* aus.

* `if` *Bedingung* `then` *Wahr-Zweig* `else` *Falsch-Zweig* `end`: Wertet
  *Bedingung* aus und wertet, falls sie wahr ist, *Wahr-Zweig* aus, andernfalls
  *Falsch-Zweig*.

Eine Bedingung ist wahr, wenn:
* sie eine Zahl mit einem Wert ungleich null ist
* sie das Wort `True` ist

Eine Bedingung ist falsch, wenn:
* sie eine Zahl mit dem Wert null ist
* sie das Wort `False` ist


## Case

Mit der `case`-Anweisung lässt sich ein Fall unter vielen auswählen.
Innerhalb eines `case` steht eine Liste von Bedingungen, jeweils gefolgt von
`then` oder `when`. Der Code nach `then` bzw. `when` wird ausgeführt, wenn die
Bedingung erfüllt ist.

* Eine Bedingung vor `then` ist eine boolesche Bedingung, ähnlich der Bedingung
  in einer `if`-Anweisung.

* Eine Bedingung vor `when` ist ein Wert, der exakt mit dem aktuellen Wert auf
  dem Stack übereinstimmen muss.

Zum Beispiel liefert `X case dup 0 < then "N" end dup 0 > then "P" end "Z" end`
den Wert `"N"`, `"P"` oder `"Z"`, je nachdem ob `X` negativ, positiv oder null
ist.

Die `when`-Syntax eignet sich zum Prüfen exakter Werte. So berechnet
`X case 0 when "zero" end 1 when "one" end 2 when "two" end end` die englische
Schreibweise der Werte `0`, `1` und `2`.


## THENCASE
Bedingte Anweisung CASE ... THEN ... END THEN ... END END


## ENDTHEN
Bedingte Anweisung CASE ... THEN ... END THEN ... END END


## ENDCASE
Bedingte Anweisung CASE ... THEN ... END THEN ... END END


## FOR
Schleife FOR ... NEXT/STEP


## START
Schleife START ... NEXT/STEP


## NEXT
Schleife FOR/START ... NEXT


## STEP
Schleife FOR/START ... STEP


## DO
Schleife DO ... UNTIL ... END


## UNTIL
Schleife DO ... UNTIL ... END


## ENDDO
Schleife DO ... UNTIL ... END


## WHILE
Schleife WHILE ... REPEAT ... END


## REPEAT
Schleife WHILE ... REPEAT ... END


## ENDWHILE
Schleife WHILE ... REPEAT ... END


## IFERR
Bedingte Anweisung IFERR ... THEN ... ELSE ... END


## THENERR
Bedingte Anweisung IFERR ... THEN ... ELSE ... END


## ELSEERR
Bedingte Anweisung IFERR ... THEN ... ELSE ... END


## ENDERR
Bedingte Anweisung IFERR ... THEN ... ELSE ... END


## FORUP
Schleife FORUP ... NEXT/STEP


## FORDN
Schleife FORUP ... NEXT/STEP
