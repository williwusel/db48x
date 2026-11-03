# Debugging

DB48X bietet eine Reihe von Funktionen zum Debuggen von RPL-Programmen. Sie sind
über das [DebugMenu](#debugmenu) erreichbar – das Menü, das
[ToolsMenu](#toolsmenu) auswählt, wenn ein Programm auf dem Stack liegt.


## DebugMenu

Das Debug-Menü enthält die zum Debuggen von RPL-Programmen nötigen Operationen:

* [Debug](#debug)
* [Step](#singlestep)
* [Over](#stepover)
* [Steps](#multiplesteps)
* [Continue](#continue)
* [Halt](#halt)
* [Kill](#kill)
* [Step↑](#stepout)


## Debug

Der Befehl `Debug` nimmt ein Programm oder einen Ausdruck als Argument und
startet dessen Ausführung im Debug-Modus. Ist ein Programm zum Debuggen
angehalten, zeigt der Kopfbereich das Symbol _♦_, und die als Nächstes
auszuführende Anweisung wird über dem Stack angezeigt. Im Einzelschrittbetrieb
zeigt der Kopfbereich das Symbol _›_.

Während ein Programm debuggt wird, kann die Befehlszeile normal verwendet und
sogar Programme daraus ausgeführt werden. Es kann jedoch nur eine einzige
Debug-Sitzung geben. Hält das ausgeführte Programm an, z. B. durch den Befehl
`HALT` oder durch Unterbrechung mit der Taste _EXIT_, so gilt dies als Teil
derselben Debug-Sitzung.


## SingleStep

Der Befehl `SingleStep` führt eine einzelne Anweisung des RPL-Programms aus.


## StepOver

Der Befehl `StepOver` überspringt die nächste Anweisung (führt sie als Ganzes
aus). Ist die nächste Anweisung ein Variablenname, der ein Programm enthält, hält
die Ausführung nach dem Abarbeiten dieses Programms an. Ist die angezeigte
nächste Anweisung eine Folge von Anweisungen, etwa der Test oder die
Anweisungsfolge in Tests oder Schleifen, wird die gesamte Folge auf einmal
ausgewertet.

## StepOut

Der Befehl `StepOut` verlässt den aktuellen Codeblock.

## MultipleSteps

Die Anweisung `MultipleSteps` wertet eine beliebige Anzahl von Schritten im
debuggten Programm aus. Die Anzahl der auszuführenden Schritte wird als Argument
in der ersten Stack-Ebene übergeben. Zum Beispiel führt `40 MultipleSteps` die
nächsten 40 RPL-Anweisungen aus.

## Continue

Der Befehl `Continue` setzt die Ausführung des aktuellen RPL-Programms an der
aktuellen Anweisung fort.

## Halt

Die Anweisung `Halt` unterbricht die Ausführung eines Programms. So lassen sich
Haltepunkte (Breakpoints) an bestimmten Stellen eines Programms setzen.

## Kill

Die Anweisung `Kill` beendet die Ausführung des gerade debuggten Programms.


## Run

Der Befehl `Run` dient dazu, Programme zu starten oder ihre Ausführung
fortzusetzen.

* Ist gerade ein Programm angehalten, wird seine Ausführung fortgesetzt.
  Damit lässt sich die Ausführung fortsetzen, wenn ein Programm mit dem Befehl
  `Prompt` auf eine Eingabe wartet.
* Andernfalls wertet `Run` das oberste Stack-Element wie `Evaluate` aus.
