# Tagged objects

Objekte mit Tag (Tagged Objects) dienen dazu anzugeben, wofür ein Wert steht:
Ein *Tag* steht zwischen Doppelpunkten vor dem Objekt. So ist `:X:3` eine
Ganzzahl mit Tag, wobei der Tag `X` und das Objekt `3` ist.

Auf dem Stack werden Tags zur besseren Lesbarkeit ohne den führenden
Doppelpunkt angezeigt. Das obige Objekt erscheint auf dem Stack also als `X:3`.

## →Tag

Versieht ein Objekt mit einem Tag. Der Tag steht in Ebene 1 als Text oder Name,
das zu versehende Objekt in Ebene 2. Zum Beispiel ergibt `"Hello" 1 →Tag` das
Objekt `:Hello:1`. Wie bei den HP-Rechnern können Tags verschachtelt werden.

## Tag→

Zerlegt ein Objekt mit Tag in Ebene 1 in Objekt und Tag. Das Objekt steht danach
in Ebene 2, der Tag als Textobjekt in Ebene 1.

Zum Beispiel ergibt `:Hello:1 Tag→` den Text `"Hello"` in Ebene 1 und `1` in Ebene 2.

## DeleteTag

Entfernt den Tag von einem Objekt. Zum Beispiel ergibt `:Hello:1 DeleteTag` den Wert `1`.
Hat das Objekt keinen Tag, wird es unverändert zurückgegeben.
