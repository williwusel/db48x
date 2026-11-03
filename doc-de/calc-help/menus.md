# Menüs

Menüs werden am unteren Bildschirmrand angezeigt und lassen sich mit den Tasten
der obersten Tastenreihe des Rechners aktivieren. Menüs können auf andere Menüs
verweisen. Der Rechner führt einen Verlauf der zuvor besuchten Menüs, und mit der
Funktion `BackMenu` kehrt man zu einem früheren Menü zurück.


Hier sind die wichtigsten Menüs von DB48X in alphabetischer Reihenfolge.

## MainMenu

Das *Hauptmenü* bietet Zugriff auf _alle_ Funktionen des Rechners, nach
Kategorien sortiert. Es enthält folgende Untermenüs:

* [Math](#MathMenu): Mathematische Operationen
* [Symb](#SymbolicMenu): Symbolische Operationen
* [Units](#UnitsMenu): Einheitenumrechnungen
* [System](#SystemMenu): Systemkonfiguration
* [Prog](#ProggramMenu): Programmierung
* [Vars](#VariablesMenu): Benutzervariablen


## MathMenu

Das *Mathematikmenü* bietet Zugriff auf mathematische Funktionen des Rechners wie
[SIN](#sin). Es enthält folgende Untermenüs:

* [Arith](#ArithmeticMenu): Arithmetische Funktionen
* [Base](#BaseMenu): Zahlen mit Basis
* [Trans](#TranscendentalMenu): Transzendente Funktionen
* [Stats](#StatisticsMenu): Statistik
* [Lists](#ListsMenu): Listenoperationen
* [Matrix](#MatrixMenu): Matrizen und Vektoren
* [Solve](#SolverMenu): Numerischer Löser


## VariablesMenu

Das Variablenmenü, erreichbar über die Taste _VAR_, zeigt die Variablen im
aktuellen Verzeichnis an. Für jede Variable gibt es drei Zeilen:

* Die primäre Funktion [wertet die Variable aus](#VariablesMenuExecute)
* Die erste Shift-Funktion [ruft die Variable ab](#VariablesMenuRecall)
* Die zweite Shift-Funktion [speichert in die Variable](#VariablesMenuStore)

## VariablesMenuExecute

Ein Druck auf die primäre Funktion im [Vars-Menü](#VariablesMenu) wertet die
entsprechende Variable aus.

## VariablesMenuRecall

Ein Druck auf die erste Shift-Funktion im [Vars-Menü](#VariablesMenu)
[ruft](#Recall) die entsprechende Variable auf den Stack ab.

## VariablesMenuStore

Ein Druck auf die zweite Shift-Funktion im [Vars-Menü](#VariablesMenu)
[speichert](#Store) das oberste Stack-Element in der entsprechenden Variablen.


## ToolsMenu

Das `ToolsMenu` ruft ein kontextabhängiges Menü auf, das auf das oberste
Stack-Element zugeschnitten ist.


## LastMenu

Die Funktion `LastMenu` (🟨 _A_) geht im Verlauf der zuvor besuchten Menüs zurück. Der Verlauf umfasst bis zu 8 Einträge.
