# Einführung in RPL

Die ursprüngliche Programmiersprache RPL (*Reverse Polish Lisp*) wurde von
Hewlett-Packard für seine Taschenrechner entworfen und von Mitte der 1980er-Jahre
bis 2015 (dem Jahr, in dem der HP50g eingestellt wurde) eingesetzt. Sie baut auf
älteren Rechnern auf, die RPN (*Reverse Polish Notation*, umgekehrte polnische
Notation) verwendeten. Während der Stack bei RPN auf 4 Ebenen begrenzt war, ist
der Stack bei RPL nur durch den Speicher begrenzt, und RPL übernimmt zudem
Programmierkonzepte aus den Sprachen Lisp und Forth.

Die erste für den Benutzer zugängliche Implementierung von RPL gab es um 1987 auf
dem HP28C mit einem HP-Saturn-Prozessor. Neuere Implementierungen (z. B. HP49,
HP50g) laufen über eine Saturn-Emulationsschicht auf einem ARM-basierten
Prozessor. Diese ARM-basierten HP-Rechner wären gute Ziele für eine langfristige
Portierung von DB48X.

DB48X ist eine Neuimplementierung von RPL auf ARM, die ursprünglich auf den
Rechner SwissMicros DM42 abzielte.
Das hat [Folgen für das Design](#designüberblick) dieser speziellen
RPL-Implementierung.

## Der RPL-Stack

Der RPL-Stack kann beliebig wachsen.

Gemäß der RPN-Tradition bezeichnet dieses Dokument die ersten vier Ebenen des
Stacks mit `X`, `Y`, `Z` und `T`. Damit werden Operationen auf dem Stack durch
kompakte Stack-Diagramme beschrieben, die den Zustand des Stacks vor und nach der
Operation zeigen.

Zum Beispiel lässt sich die Addition zweier Objekte in den Ebenen 1 und 2, deren
Ergebnis in Stack-Ebene 1 abgelegt wird, mit folgendem Stack-Diagramm kompakt
beschreiben:

`Y` `X` ▶ `Y+X`

Die Duplizieroperation `Duplicate` lässt sich mit folgendem kompaktem
Stack-Diagramm beschreiben:

`X` ▶ `X` `X`


## Algebraischer Modus

Anders als frühere RPN-Rechner von Hewlett-Packard unterstützen die RPL-Rechner
von HP algebraische Objekte vollständig, die nach den üblichen mathematischen
Vorrangregeln geschrieben werden. Damit hat man das Beste aus beiden Welten: die
Tastatureffizienz von RPN, die für eine Operation weniger Tastendrücke erfordert,
und die mathematische Lesbarkeit der algebraischen Schreibweise. Mehr noch: Man
kann einen algebraischen Ausdruck einfach durch RPN-Tastendrücke aufbauen. Diese
Vorzüge gelten auch für DB48X.

In RPL stehen algebraische Ausdrücke zwischen Hochkommas. Zum Beispiel ergibt
`'2+3×5'` den Wert `17`: Die Multiplikation `3×5` mit dem Ergebnis `15` wird vor
der Addition `2+15` ausgeführt, die `17` ergibt. Ein algebraischer Ausdruck kann
auch symbolisch sein und nicht ausgewertete Variablen enthalten. Zum Beispiel ist
`2+x` eine gültige algebraische Operation. Liegt dieser Ausdruck auf dem Stack
und gibt man `3` ein und drückt dann die Taste `×`, erhält man `(2+x)×3` – das
zeigt, wie der algebraische Ausdruck aus RPN-Tastendrücken aufgebaut wurde.

Algebraische Ausdrücke werden nicht automatisch ausgewertet. Die Taste _R/S_ (mit
dem Befehl [Run](#run) belegt) berechnet bei Bedarf ihren Wert. Auf der
Tastaturauflage von DB48X ist diese Taste deshalb auch mit `=` beschriftet. Die
Beschriftung enthält außerdem `Eval` und `Spc`, da diese Taste je nach Kontext
ihre Funktion ändert.

## Reichhaltige Datentypen

Seit Hewlett-Packard 1972 mit dem HP-35 den ersten wissenschaftlichen
Taschenrechner und mit ihm die umgekehrte polnische Notation (RPN) einführte,
perfektionierte das Unternehmen seine Produktpalette über Jahrzehnte. Daraus
entstanden so leistungsstarke Taschencomputer wie die HP-41C-Serie oder winzige
Wunder an Effizienz wie der HP-15C. Viele dieser Rechner, einschließlich der eben
genannten Modelle, beherrschten höhere Mathematik, darunter komplexe Zahlen,
Matrixoperationen, Nullstellensuche oder numerische Integration.

1986 änderte sich dann alles mit dem HP-28C, der eine neue Benutzeroberfläche
namens RPL einführte. Die offensichtlichste Änderung war zwar der unbegrenzte
Stack, was ihn aber sofort leistungsfähiger und einfacher zu bedienen machte als
alle seine RPN-Vorgänger, war die Einführung von [Datentypen](#datentypen). Jeder Wert
auf dem Stack musste keine Zahl mehr sein, sondern konnte ein Text, ein Name oder
eine Gleichung sein. Dadurch wurden Operationen völlig einheitlich, unabhängig von
den verarbeiteten Daten. Dieselbe Operation `+`, die Zahlen addiert, kann auch
komplexe Zahlen, Vektoren und Matrizen addieren oder Texte verketten. In allen
Fällen gilt genau dieselbe Logik. Damit war ein jahrzehntelanges Ringen um die
Erweiterung der Fähigkeiten von Taschenrechnern gelöst.

Der HP-41C bot zwar beispielsweise eine gewisse Textunterstützung mit einem
„Alpha“-Modus und einem Alpha-Register, Textoperationen folgten aber einer eigenen
Logik: `ARCL` und `ASTO` verarbeiteten z. B. höchstens 6 Zeichen auf einmal, weil
sie künstlich in ein Register gezwängt wurden, das für einen Zahlenwert gedacht
war. Der Umgang mit komplexen Zahlen auf dem HP-41C war
[ähnlich umständlich](https://coertvonk.com/sw/hp41/complex-arithmetic-xmem-4426).
Selbst der HP-15C, der komplexe Zahlen eingebaut unterstützte, blieb im
„Komplexmodus“ etwas unhandlich, weil seine Anzeige nur eine Hälfte einer
komplexen Zahl zeigen konnte, also Real- oder Imaginärteil. Ebenso hatten Matrix-
und Statistikoperationen wenig offensichtliche Wechselwirkungen mit nummerierten
Datenregistern.

All das löste RPL, denn nun belegte eine komplexe Zahl, eine Matrix oder ein Text
einen einzigen Eintrag auf dem Stack. Während also die Addition zweier Ganzzahlen
wie bei RPN eine Folge wie _1_ _ENTER_ _2_ _+_ erfordert, addiert eine sehr
ähnliche Folge zwei Texte: `"ABC"` _ENTER_ `"DEF"` _+_, und genau dieselbe Logik
addiert auch zwei Vektoren mit `[1 2 3]` _ENTER_ `[4 5 6]` _+_.

DB48X übernimmt diese äußerst leistungsfähige Idee und legt den Schwerpunkt
darauf, sie sowohl für interaktive Berechnungen als auch für selbst programmierte
Lösungen so effizient wie möglich zu machen.
