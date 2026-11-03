# Overview

## DB48X auf dem DM42

Das Projekt DB48X will das Benutzererlebnis der legendären HP48-Rechnerfamilie
neu aufbauen und verbessern, insbesondere ihre Sprache *„Reverse Polish Lisp“*
 [(RPL)](#einführung-in-rpl)
mit ihrer reichen Auswahl an Datentypen und eingebauten Funktionen.

Dieses Projekt zielt derzeit auf den **Rechner SwissMicros DM42** und nutzt
dessen eingebaute Softwareplattform **DMCP**. Vermutlich ist das der Rechner, auf
dem diese Software gerade läuft.
Man kann sie auch [im Browser ausprobieren](http://48calc.org).

## Inhaltsverzeichnis

* [Verwendung der Online-Hilfe](#help)
* [Schnelleinstieg](#schnelleinstieg)
* [Programmierbeispiele](#rpl-programming-examples)
* [Stand des Projekts](#stand-des-projekts)
* [Designüberblick](#designüberblick)
* [Bedienung über die Tastatur](#bedienung-über-die-tastatur)
* [Softmenüs](#softmenüs)
* [Unterschiede zu anderen RPLs](#unterschiede-zu-anderen-rpls)
* [Eingebaute Hilfe](#help)
* [Danksagungen und Mitwirkende](#danksagungen-und-mitwirkende)
* [Versionshinweise](#versionshinweise)
* [Leistung](#leistungsmessungen)
* [Tastaturauflagen](https://www.hpmuseum.org/forum/thread-20113.html)


## Stand des Projekts

Diese Software ist derzeit **HALBSTABIL**, d. h. die implementierten Funktionen
scheinen einigermaßen zuverlässig zu funktionieren, mit jeder neuen Version
kommen aber noch Funktionen hinzu. Sie ist **NICHT PRODUKTIONSREIF** und sollte
nicht für geschäftskritische Berechnungen verwendet werden.

Derzeit sollte man sie nur installieren, wenn man zum Projekt beitragen möchte,
sei es durch Code, Rückmeldungen oder Änderungen an der Dokumentation. Details
und Neuigkeiten finden sich auf der Website des Projekts auf GitHub oder GitLab.
Am besten [meldet man einen Fehler](https://github.com/c3d/db48x/issues),
[schlägt eine Verbesserung vor](https://github.com/c3d/db48x/issues/new)
oder [reicht eine Änderung ein](https://github.com/c3d/db48x/pulls) über die
[GitHub-Seite](https://github.com/c3d/db48x) des Projekts.

Der Abschnitt [Implementierungsstand](#implementierungsstand) ordnet alle
RPL-Befehle des HP50G und von DB48X in die Listen
[implementiert](#implementierte-befehle),
[noch nicht implementiert](#nicht-implementierte-befehle),
[nicht anwendbar](#nicht-anwendbare-befehle) und
[nur in DB48X](#additional-commands) ein.

## Designüberblick

Ziel ist es, ein RPL-ähnliches Erlebnis nachzubilden, es aber für die vorhandene
DM42-Hardware zu optimieren.
<!--- DM42 --->
Idealerweise sollte DB48X auch ohne Tastaturauflage vollständig nutzbar sein,
auch wenn [an einer gearbeitet wird](https://github.com/c3d/db48x/blob/stable/Keyboard-Layout.png).

Verglichen mit dem ursprünglichen HP48 hat der DM42 einen deutlich größeren
Bildschirm, aber keine Statusanzeigen (Annunciators; es ist ein reiner
Bitmap-Bildschirm). Er hat eine Tastatur mit eigenen Softmenü-(Funktions-)Tasten,
aber nur eine Shift-Taste (der HP48 hat zwei), keine eigene Alpha-Taste, keine
Pfeiltasten nach links oder rechts (nur nach oben und unten) und keine
Leertaste (_SPC_ beim HP48).
<!--- !DM42 --->
<!--- DM32 --->
Das Tastaturlayout des DM32 unterscheidet sich stark von dem Layout, das DB48X
erwartet. Zum Beispiel hat der DM32 keine Pfeiltasten ohne Shift und dafür zwei
Shift-Tasten. Daher wird beim Betrieb von DB48X auf einem DM32 dringend eine
[Tastaturauflage](https://github.com/c3d/db48x/blob/stable/Keyboard-Layout.png)
empfohlen.

Verglichen mit dem ursprünglichen HP48 hat der DM32 einen deutlich größeren
Bildschirm, aber keine Statusanzeigen (Annunciators; es ist ein reiner
Bitmap-Bildschirm). Er hat eine Tastatur mit eigenen Softmenü-(Funktions-)Tasten,
aber keine Pfeiltasten (der HP48 hat vier), keine eigene Alpha-Taste und keine
Leertaste (_SPC_ beim HP48).
<!--- !DM32 --->



## Bedienung über die Tastatur

Die Unterschiede bei der Tastatur zwingen dazu, die Bedienung des Rechners
gegenüber dem HP48 zu überdenken:

<!--- DM42 --->
* Beim Betrieb von DB48X auf dem DM42 wechselt die einzige gelbe Shift-Taste
  zwischen drei Zuständen: *Shift* (in der Dokumentation als 🟨 dargestellt),
  *Rechts-Shift* (in der Dokumentation als 🟦 dargestellt) und ohne Shift. Diese
  Doppel-Shift-Abkürzung scheint nötig, da RPL-Rechner wie der HP48 selbst mit
  zwei Shift-Tasten eine recht volle Tastatur haben.
<!--- !DM42 --->

<!--- DM32 --->
* Beim Betrieb von DB50X auf dem DM32 wechselt die blaue Shift-Taste zwischen
  drei Zuständen: *Shift* (in der Dokumentation als 🟨 dargestellt),
  *Rechts-Shift* (in der Dokumentation als 🟦 dargestellt) und ohne Shift. Die
  physische gelbe Shift-Taste dient als Cursortaste nach unten/rechts und wird im
  Rest dieses Dokuments als _▶︎_ dargestellt. Ebenso dient die Taste _XEQ_ als
  Cursortaste nach oben/links und wird im Rest dieses Dokuments als _◀︎_
  dargestellt. Diese Neubelegung scheint nötig, da RPL-Rechner wie der HP48
  befehlszeilenorientiert sind und unbedingt mindestens zwei Cursortasten ohne
  Shift benötigen. Eine physische Shift-Taste zu opfern und dabei zwei
  Shift-Funktionen zu erhalten, scheint der beste Kompromiss zu sein.
<!--- !DM32 --->

* Ein erster Druck auf die Shift-Taste wird in der Dokumentation als 🟨
  dargestellt und aktiviert die auf der Tastaturauflage gelb dargestellten
  Funktionen. Ein zweiter Druck wird in der Dokumentation als 🟦 dargestellt und
  aktiviert die auf der Tastaturauflage blau dargestellten Funktionen. Auf dem
  Bildschirm wird der Shift-Zustand in der Kopfzeile angezeigt. Ist ein
  [Softmenü](#softmenüs) auf dem Bildschirm sichtbar, wird die ausgewählte
Funktionszeile hervorgehoben.

Im Rest dieses Dokuments wird die Shift-Taste als 🟨 und ihr zweimaliges Drücken
als 🟦 bezeichnet, unabhängig vom Aussehen der physischen Shift-Taste auf der
jeweiligen Hardware. Während die Firmware läuft, erscheint dies im Bereich der Statusanzeigen wie folgt:

![Shifts](shifts.bmp)

Weitere Aspekte der Tastaturbedienung sind für die Verwendung mit RPL
feinabgestimmt:

* Da RPL die alphabetische Eingabe (auch *Alpha*-Modus genannt) viel häufiger
  verwendet als RPN-Modelle wie der HP41 oder HP42, scheint ein schneller Zugriff
  darauf wichtig; daher gibt es
  [drei verschiedene Wege, ihn zu aktivieren](#alpha-modus).

<!--- DM42 --->
* Die Tasten _▲_ und _▼_ bewegen den Cursor bei der Bearbeitung nach *links* und
  *rechts* statt nach *oben* und *unten*. Diese Cursorbewegungen sind für die
  textbasierte Programmbearbeitung, wie sie in RPL üblich ist, viel nützlicher.
  Im Rest dieses Dokuments werden sie als _◀︎_ bzw. _▶︎_ bezeichnet.
<!--- !DM42 --->

* Mit 🟨 _◀︎_ und 🟨 _▶︎_ bewegt sich der Cursor nach oben und unten. Außerhalb
  der Bearbeitung verhalten sich _◀︎_ und _▶︎_ wie _▲_ und _▼_ beim HP48, d. h.
  _◀︎_ ruft den *interaktiven Stack* auf, und _▶︎_ bearbeitet das Objekt in der
  ersten Stack-Ebene.

* Langes Drücken der Pfeiltasten, der Taste _←_ (auch *Rücktaste* genannt) oder
  der Texteingabetasten im Alpha-Modus aktiviert die automatische Wiederholung.

* Langes Drücken von Tasten, die direkt eine Funktion auslösen würden (z. B.
  _SIN_), einschließlich der Funktionstasten eines Softmenüs, zeigt die
  [eingebaute Hilfe](#help) zur jeweiligen Funktion an.


### Alpha-Modus

Alphabetische Zeichen werden im *Alpha*-Modus eingegeben. Diese Zeichen sind auf
der Tastatur des DM42 jeweils rechts neben den Tasten beschriftet.

Ist der *Alpha*-Modus aktiv, erscheint oben auf dem Bildschirm im Bereich der
Statusanzeigen die Anzeige _ABC_. Bei Eingabe von Kleinbuchstaben ändert sich die
Anzeige in _abc_.

Es gibt drei Wege, in den *Alpha*-Modus zu gelangen:

* Der erste Weg ist 🟨 _ENTER_, wie die gelbe Beschriftung _ALPHA_ auf der
  ENTER-Taste des DM42 anzeigt. Damit wechselt man zwischen den Eingabemodi
  *Alpha* _ABC_, *Kleinbuchstaben* _abc_ und *Normal*.

* Der zweite Weg ist, 🟨 länger als eine halbe Sekunde zu halten. Damit wechselt
  man zwischen den Eingabemodi *Alpha* _ABC_ und *Normal*; Kleinbuchstaben lassen
  sich so nicht eingeben.

* Der dritte Weg ist, eine der Pfeiltasten _◀︎_ oder _▶︎_ zu halten, *während* man
  auf der Tastatur tippt. Das nennt man *vorübergehenden Alpha-Modus*, weil der
  *Alpha*-Modus endet, sobald die Pfeiltaste losgelassen wird. Mit _◀︎_ gibt man
  Großbuchstaben ein, mit _▶︎_ Kleinbuchstaben.

Eine Entsprechung zum „Einzel-Alpha“-Modus des HP48 gibt es nicht. Der
Alpha-Modus ist entweder _vorübergehend_ (solange man eine der Pfeiltasten hält)
oder _dauerhaft_ (mit 🟨 _ENTER_ oder durch Halten von 🟨).

Der Alpha-Modus wird durch Drücken von _ENTER_ oder _EXIT_ beendet.

Da sich die Buchstabentasten des DM42 (anders als beim HP48) mit den Zifferntasten
sowie mit Operationen wie _×_ und _÷_ überschneiden, liefert 🟨 im Alpha-Modus
wieder Ziffern. Daher kann 🟨 nicht für Kleinbuchstaben verwendet werden; wie
oben beschrieben gibt es aber zwei andere Wege zur Eingabe von Kleinbuchstaben.

🟨 oder 🟦 in Kombination mit anderen Tasten als dem Ziffernblock liefert eine
Vielzahl von Sonderzeichen. Mit dem `CharactersMenu` und dem `Catalog` lassen
sich Sonderzeichen bequemer eingeben.


### Tastenbelegung

Die Anordnung der Tasten bei DB48X wurde sorgfältig gewählt, um einen guten
Kompromiss zwischen unmittelbarer Nutzbarkeit für Berechnungen und dem Zugang zu
zahlreichen fortgeschrittenen Funktionen über Menüs zu bieten.

DB48X-Tastaturauflagen für die SwissMicros-Rechner DM-42 und DM-32 sind
[bereits erhältlich](https://www.hpmuseum.org/forum/thread-20113.html).

![DB48X keyboard layout](keyboard.png)

Im Rest dieses Dokuments werden Tastenbelegungen in der Regel über die
Buchstabentaste beschrieben, damit sie sich auf der Tastatur leichter finden
lassen, gefolgt von der Standardbeschriftung im DB48X-Layout. Zum Beispiel wird
die Belegung der Funktion `sin` als _J_ (_SIN_) beschrieben. Die Shift-Funktionen
derselben Taste werden als 🟨 _J_ (_SIN⁻¹_) bzw. 🟦 _J_ (_HYP_) beschrieben.

In manchen Fällen kann sich die Beschriftung in Klammern auf ein anderes
Rechnermodell beziehen, was dann wie folgt angegeben wird. So kann die Taste _A_
als _A_ (_⚙️_, DM-42 _Σ+_, DM-32 _√x_) beschrieben werden.

<!--- DM42 --->
Verwendet man DB48X auf einem DM42, geht es aber auch ohne Tastaturauflage, denn
es wurde sehr darauf geachtet, dass das DB48X-Tastaturlayout dem des DM42 nahe
bleibt, um das Muskelgedächtnis zu erhalten. Neue Funktionen wurden auf der
Tastatur an Positionen gelegt, die denen der ursprünglichen DM42-Firmware nahe
kommen.

Einige Tasten, die in RPL wenig Nutzen haben, sind mit Funktionen belegt, die man
sich schnell merken können sollte. Zum Beispiel dient die DM-42-Taste _RCL_ als
DB48X-Taste _VAR_, die das [VariablesMenu](#VariablesMenu) aufruft.

Die Tasten _LOG_ und _e^x_ sind gegenüber dem DM-42 vertauscht. Der HP42 hat
_LOG_ und _LN_ mit _10^x_ und _e^x_ auf Shift. DB48X hat _e^x_ und _LN_ mit
_10^X_ und _LOG_ auf Shift, damit die häufiger verwendeten mathematischen
Funktionen ohne Shift erreichbar sind. In Zukunft wird eine vollständige
Neubelegung der Tastatur wie beim HP41 oder HP48 es erlauben, dies nach Wunsch zu
ändern.
<!--- !DM42 --->

<!--- DM32 --->
DB50X auf dem DM32 ohne Tastaturauflage zu verwenden, ist recht schwierig.

Insbesondere unterscheidet sich der DM32 ungünstigerweise vom DB50X-Layout darin,
dass alle Buchstaben nach `M` um eine Position auf der Tastatur verschoben sind
und die erste Reihe wissenschaftlicher Funktionen (beginnend mit der
Quadratwurzel und endend mit _Σ+_) nicht übereinstimmt. Der Grund ist, dass das
Layout von DB50X stark auf dem Modell DM-42 basiert.

Außerdem hat der DM32 zwar zwei Shift-Tasten, eine blaue und eine gelbe, aber
keine eigenen Pfeiltasten zur Cursorbewegung – eine Einschränkung, die auch in
den Firmware-Menüs des Rechners sichtbar ist. Zwei Shift-Tasten wären zwar
willkommen, auf Pfeiltasten zur Cursorbewegung zu verzichten ist aber keine
Option. Daher wird nur die blaue Shift-Taste als Shift-Taste beibehalten, und die
gelbe Shift-Taste wird zusammen mit der DM32-Taste _XEQ_ zu einer Pfeiltaste.
<!--- !DM32 --->

Hier einige interessante RPL-spezifische Tastenbelegungen:

* _A_ (_⚙️_, DM-42 _Σ+_, DM-32 _√x_) ruft ein kontextabhängiges
  [ToolsMenu](#ToolsMenu) auf, das je nach Stack-Inhalt und sonstigem Kontext ein
  Softmenü auswählt.

* 🟨 _A_ (_←MENU_, DM-42 _Σ-_, DM-32 _x²_) wählt den Befehl
  [LastMenu](#LastMenu), der das zuvor gewählte Menü anzeigt.

* 🟦 _A_ (_MAIN_, DM-32 _PARTS_) wählt das [MainMenu](#MainMenu), ein Menü der
  obersten Ebene, das indirekten Zugang zu allen anderen Menüs und Funktionen von
  DB48X bietet (siehe auch die Funktion [Catalog](#Catalog)).

* _F_ (_' ()_, DM-42 _XEQ_, DM-32 _Σ+_) öffnet einen algebraischen Ausdruck, d. h.
  es zeigt `''` in der Befehlszeile an und wechselt in die Gleichungseingabe.
  Befindet man sich bereits in einer Gleichung, fügt es ein Klammerpaar ein. So
  lassen sich Ausdrücke im [algebraischen Modus](#algebraischer-modus) statt in RPN
  auswerten.

* 🟨 _G_ (_CPLX_, DM-42 _COMPLEX_, DM-32 _CMPLX_) dient zum Arbeiten mit
  komplexen Zahlen. Es öffnet das [ComplexMenu](#ComplexMenu), mit dem sich
  komplexe Zahlen in kartesischer oder Polarform eingeben und gängige Operationen
  mit ihnen ausführen lassen. Dasselbe Menü erreicht man ohne Shift mit _A_
  (_⚙️_), wenn eine komplexe Zahl auf dem Stack liegt.

* _H_ (_VAR_, DM-42 und DM-32 _RCL_) öffnet das [VariablesMenu](#VariablesMenu)
  mit den Benutzervariablen des aktuellen Verzeichnisses.

* _I_ (_STK_, DM-42 und DM-32 _R↓_) öffnet das [StackMenu](#StackMenu) mit den
  Stack-Operationen.

* 🟨 _I_ (_CONST_, DM-42 _π_, DM-32 _HYP_) zeigt ein
  [ConstantsMenu](#ConstantsMenu) mit verschiedenen Konstanten. Eigene Konstanten
  lassen sich in einer Datei `config/constants.csv` auf der Festplatte
  bereitstellen.

* _M_ (_X⇆Y_) führt die RPL-Funktion [Swap](#swap) aus

* 🟨 _M_ (_LAST_, DM-42 _LAST x_, DM-32 _MEM_) ist [LastArg](#LastArguments),
  das die Argumente des letzten Befehls zurückholt.

* 🟦 _M_ (_Undo_, DM-32 _X⇆_) stellt den vorherigen Zustand des Stacks wieder
  her. Das entspricht `Last Stack` beim HP48, ist bei DB48X aber ein echter
  Befehl, der in Programmen verwendet werden kann.

* _N_ (_+/-_) führt die entsprechende RPL-Funktion `Negate` aus. Bei der
  Bearbeitung ändert es das Vorzeichen der aktuellen Zahl in der Befehlszeile.

* _O_ (_×10ⁿ_, je nach Tastaturbeschriftung _EEX_ oder _E_, im Rest dieses
  Dokuments als _×10ⁿ_ bezeichnet) dient zur Eingabe des Exponenten einer Zahl in
  wissenschaftlicher Schreibweise. Außerhalb der Eingabe oder Bearbeitung von
  Werten ruft es jedoch den Befehl [Cycle](#Cycle) auf, der zwischen
  verschiedenen Darstellungen einer Zahl wechselt, z. B. zwischen Polar- und
  kartesischer Form bei einer komplexen Zahl oder zwischen Bruch und Dezimalzahl
  bei einer Dezimalzahl.

* _EXIT_ (DM-32 _ON_) entspricht dem, was das HP48-Handbuch _Attn_ nennt, und
  bricht in der Regel die aktuelle Tätigkeit ab. Damit lässt sich auch ein
  laufendes Programm unterbrechen.

* 🟨 _EXIT_ (_OFF_) schaltet den Rechner aus. Der Zustand des Rechners bleibt
  erhalten.

* 🟦 _EXIT_ (_SAVE_) speichert den aktuellen Zustand des Rechners auf der
  Festplatte. Dieser Zustand kann auf ein anderes Gerät übertragen werden und
  übersteht System-Resets und Firmware-Updates.

* 🟨 _0_ (_SETUP_) zeigt das [SystemMenu](#SystemMenu) der Firmware, z. B. um das
  ursprüngliche DM-42- oder DM-32-Programm zu laden, das USB-Laufwerk zu
  aktivieren oder auf einige Einstellungen des Rechners zuzugreifen.

* Die Taste _R/S_ fügt im Editor ein Leerzeichen ein, in Gleichungen ein
 Zeichen `=`, und ist ansonsten mit [Evaluate](#evaluate) belegt.

* 🟨 _R/S_ (_«PROG»_, DM-42 und DM-32 _PRGM_) fügt die Begrenzer eines
  RPL-Programms ein, `«` und `»`, während 🟦 _R/S_ (_{LIST}_) die
  Listenbegrenzer `{` und `}` einfügt.

* 🟨 _+_ (_CAT_, DM-42 _CATALOG_, DM-32 _LBL_) zeigt einen vollständigen,
  kontextabhängigen [Katalog](#Catalog) aller verfügbaren Funktionen und
  ermöglicht die automatische Vervollständigung über die Softmenü-Tasten. Im
  *Alpha*-Modus aktiviert die Taste `+` allein (ohne Shift) den Katalog.
  Innerhalb von Text bietet der Katalog Alternativen für das Zeichen links vom
  Cursor und damit eine bequeme Möglichkeit, diakritische Zeichen und Akzente
  auszuwählen.

* 🟦 _+_ (_HELP_, DM-32 _RTN_) aktiviert das kontextabhängige Hilfesystem.


## Softmenüs

Der DM42 hat oben auf der Tastatur 6 eigene Softmenü-Tasten. Die meisten
fortgeschrittenen Funktionen von DB48X sind über diese Softmenüs erreichbar. Die
Softmenü-Tasten sind auf dem Rechner nicht beschriftet, in dieser Dokumentation
werden sie aber gelegentlich als _F1_ bis _F6_ bezeichnet.

Alle eingebauten Softmenüs haben Namen, die auf [Menu](#Menu) enden. Zum Beispiel
ist das [VariablesMenu](#VariablesMenu) das Menü, das die globalen Variablen im
aktuellen Verzeichnis auflistet. Anders als bei HP-RPL-Rechnern lassen sich Menüs
nicht über eine Nummer aufrufen, wohl aber über ihren Namen. In einer künftigen
Firmware-Version wird eine spezielle Variable [Menu](#Menu) den Namen des
aktuellen Menüs liefern. Der Befehl [LastMenu](#LastMenu) wählt das vorherige
Menü.

Intern sind die Menüs hierarchisch organisiert, wobei Menüs auf andere Menüs
verweisen können. Ein besonderes Menü, das [MainMenu](#MainMenu), erreichbar über
🟦 _A_, enthält alle anderen Menüs.

Menüs können bis zu 18 Einträge gleichzeitig enthalten: 6 direkt erreichbare,
6 weitere mit der Taste 🟨 und noch einmal 6 mit 🟦. Auf dem Bildschirm werden
drei Funktionszeilen angezeigt, die aktive Zeile ist hervorgehoben.

Ein langer Druck auf eine Funktionstaste ruft die Online-Hilfe zur zugehörigen
Funktion auf.

Enthält ein Menü mehr als 18 Einträge, wird die Funktionstaste _F6_ zu `▶︎` und
🟨 _F6_ zu `◀`︎. Mit diesen Tasten blättert man durch die verfügbaren
Menüeinträge. Sie ersetzen die Tasten _NXT_ und _PREV_ der HP-Rechner.

Über das [VariablesMenu](#VariablesMenu) erreicht man die globalen Variablen. Es
wird mit der Taste _H_ aufgerufen, die auf der SwissMicros-Hardware mit _RCL_
beschriftet ist. Dieses Menü ist insofern besonders, als:

* die Auswahl eines Eintrags diesen *auswertet*, z. B. um ein Programm auszuführen

* die 🟨-Funktion seinen Namen *abruft*, ohne ihn auszuwerten.

* die 🟦-Funktion in die Variable *speichert*.

### Menübaum

Die vollständige Hierarchie aller eingebauten Menüs ist im
[Menübaum](#baum-der-softmenüs) dokumentiert.


## Unterschiede zu anderen RPLs

Es gibt mehrere RPL-Implementierungen, die meisten von Hewlett-Packard.
Eine gute Referenz zum Verständnis der Unterschiede zwischen den verschiedenen
HP-Implementierungen ist das
[HP50G Advanced User's Reference Manual](https://www.hpcalc.org/details/7141).

Zwischen DB48X und den RPL-Implementierungen von HP48, HP49 oder HP50G gibt es eine
Reihe beabsichtigter Designunterschiede. Da die Implementierung völlig neu ist,
gibt es auch eine Reihe unbeabsichtigter Unterschiede.

### Benutzeroberfläche

* DB48X bietet ein umfangreiches eingebautes Hilfesystem, das gerade verwendet
  wird. Die Informationen für dieses Hilfesystem sind in einer normalen
  *Markdown*-Datei namens `/help/db48x.md` im Flash-Speicher des Rechners
  gespeichert.

* DB48X bietet bei der Eingabe eine automatische Vervollständigung von Befehlen
  über die Taste _CAT_ (ein [Katalog](#catalog) aller Befehle).

* Viele RPL-Wörter gibt es in einer kurzen und einer langen Form, und eine
  Benutzereinstellung bestimmt, wie ein Programm angezeigt wird. Zum Beispiel kann
  der Befehl `Negate`, den der HP48 ` NEG ` nennt, je nach
  [Benutzereinstellung](#befehlsanzeige) als ` NEG `, ` neg `, ` Neg ` oder
  `Negate` angezeigt werden. In der Hilfe werden Befehle in der aktuell
  eingestellten Schreibweise angezeigt, und alle möglichen Aliasnamen erscheinen
  rechts neben der Standardschreibweise.

* Der DB48X-Dialekt von RPL unterscheidet nicht zwischen Groß- und
  Kleinschreibung, bewahrt sie aber. Zieht man es z. B. vor, eingebaute
  Funktionen in Langform anzuzeigen, erscheint die Eingabe ` inv ` oder ` INV `
  im entstehenden Programm als `Invert`. Das bedeutet, dass der Raum der
  „reservierten Wörter“ in DB48X größer ist als in anderen RPL-Implementierungen.
  Insbesondere ist in den HP-Implementierungen ` DUP ` ein Schlüsselwort, ` DuP `
  aber ein gültiger Variablenname. In DB48X ist das nicht möglich.

* Das Speichern der Stack-Argumente für den Befehl `LastArg` wird unabhängig
  durch zwei getrennte Einstellungen gesteuert, `SaveLastArguments` und
  `ProgramLastArguments`. Die erste steuert, ob `LastArg` bei interaktiven
  Operationen gespeichert wird, und ist standardmäßig aktiviert. Die zweite
  steuert, ob `LastArg` vor der Ausführung von Befehlen während eines Programms
  oder der Auswertung eines Ausdrucks gespeichert wird, und ist standardmäßig
  deaktiviert. Das betrifft Befehle, die Programme auswerten, etwa `ROOT`. Beim
  HP48 liefert `LastArg` nach interaktiver Ausführung von `ROOT` die Argumente
  einer Operation innerhalb von `ROOT`, während es bei DB48X mit den
  Standardeinstellungen die Argumente von `ROOT` liefert.

* Beim Parsen der Funktionen `Σ` oder `∏` (HP-Rechner haben nur `Σ`) werden alle
  Argumente wie bei allen anderen Funktionen durch Semikolons getrennt.
  HP-Rechner haben dafür eine besondere Syntax, bei der ein `=` den Index und
  seinen Anfangswert trennt. Wo ein HP-Rechner also `Σ(i=1;10;i^2)` anzeigen
  würde, was der Folge mit 4 Argumenten `i 1 10
  'i^2' Σ` entspricht, zeigt und verlangt die DB48X-Implementierung die Syntax
  `Σ(i;1;10;i^2)`. Ein `=` kann zwar innerhalb eines Ausdrucks vorkommen, steht
  aber immer für Gleichheit.


### Auswertung

* Lokale Namen werden in DB48X ausgewertet, anders als in den HP-Versionen von
  RPL. Das erleichtert es, lokale Unterprogramme in größeren Programmen wie
  normale Operationen zu verwenden. Im selteneren Fall, dass man keine Auswertung
  wünscht, muss man den Namen in Anführungszeichen setzen und wie bei globalen
  Variablen `RCL` verwenden. Im algebraischen Modus werden Ausdrücke der
  Bequemlichkeit halber jedoch nicht ausgewertet. Details siehe beim Befehl
  `Quote`.

* Listen werden standardmäßig nicht als Programme ausgewertet, wie beim HP28,
  aber anders als beim HP48 und späteren HP-Modellen. Das lässt sich mit der
  Einstellung `ListEvaluation` steuern. Mit dem Befehl `→Program` lässt sich eine
  Liste in ein Programm umwandeln, was das Erstellen von Programmen aus Listen
  erleichtert. Siehe auch die Unterschiede bei Namen in Anführungszeichen unter
  [Darstellung von Objekten](#darstellung-von-objekten)

* Die Anweisung `case` kann `when`-Klauseln enthalten, als Abkürzung für die
  häufige Kombination aus Duplizieren des Werts und Vergleich mit einem
  Referenzwert. Zum Beispiel lässt sich `case dup "A" = then "Alpha" end` durch
  `case "A" when "Alpha" end` ersetzen.

* Es gibt keine _kompilierten lokalen Variablen_. Ein Programm wie
  `→ ←x « Prog »` funktioniert möglicherweise nicht richtig, wenn `Prog` auf `←x`
  zuzugreifen versucht. Kompilierte lokale Variablen sind eine recht obskure
  Funktion mit sehr begrenztem Nutzen und könnten bei ausreichender Nachfrage
  durch echte Closures (mit klar definierter Bedeutung) ersetzt werden.

* Logische Operationen wie `AND` oder `NOT` arbeiten bei ganzzahligen Argumenten
  bitweise. Zum Beispiel liefert `42 4 AND` bei DB48x `0`, bei HP-Rechnern aber
  `1.` (logisch wahr). Sowohl DB48x als auch HP-Rechner arbeiten bei Zahlen mit
  Basis bitweise, z. B. liefert `#42d #4d AND` in beiden Implementierungen `#0`.
  Mit `TruthLogicForIntegers` lässt sich das HP-ähnliche Verhalten
  wiederherstellen.


### Zahlen

* DB48X hat mehrere getrennte Darstellungen für Zahlen:
  [Ganzzahlen](#integers), [Brüche](#fractions),
  [Dezimalzahlen](#decimal-numbers) und [komplexe Zahlen](#complex-numbers) in
  Polar- oder kartesischer Form. Insbesondere hält diese RPL-Implementierung
  ganzzahlige Werte und Brüche so lange wie möglich in exakter Form, um sowohl
  Leistung als auch Speicherbedarf zu optimieren. Das entspricht eher dem HP50G
  im exakten Modus als dem HP48. Wie der HP50G unterscheidet DB48X zwischen `1`
  (einer Ganzzahl) und `1.` (einem Dezimalwert), und die Befehle `TYPE` bzw.
  `TypeName` liefern unterschiedliche Werte.

* Ganzzahl- und Bruchrechnung kann wie beim HP50G mit beliebiger Genauigkeit
  erfolgen. Die Einstellung `MaxNumberBits` legt fest, wie viel Speicher für
  Ganzzahlarithmetik verwendet werden darf.

* DB48X hat echte Brüche. Aus Benutzersicht ähnelt das in gewisser Weise den
  Brüchen beim HP50G, nur dass Brüche hier vollwertige Zahlen sind, während der
  HP50G sie wie Ausdrücke behandelt. Beim HP50G liefert `1 3 / TYPE` den Wert
  `9.`, wie bei `'A + B'`. Bei DB48X unterscheidet sich der `TYPE` von Brüchen von
  dem von Ausdrücken. Brüche können entweder als `MixedFractions` oder als
  `ImproperFractions` angezeigt werden.

* Beim HP50G sind Dezimalzahlen oft schneller als Ganzzahlen oder Brüche, weshalb
  Benchmark-Code `1.` statt `1` enthält. Bei DB48X ist das Rechnen mit Ganzzahlen
  und Brüchen in der Regel schneller.

* Wie der HP Prime zeigt DB48X bei Dezimalwerten standardmäßig eine führende Null
  an, HP-RPL-Rechner dagegen nicht. Zum Beispiel zeigt DB48x mit den
  Standardeinstellungen `0.5` und nicht `.5` an. Gesteuert wird das durch das Flag
  `LeadingZero`.

* DB48X hat zwei getrennte Darstellungen für komplexe Zahlen, Polar- und
  kartesische Form, und wandelt bei Bedarf transparent zwischen beiden Formaten
  um. Die Polardarstellung verwendet für den Winkel intern Bruchteile von π, was
  exakte Berechnungen ermöglicht. HP-RPL-Implementierungen stellen komplexe Zahlen
  dagegen intern immer in kartesischer Form dar und wandeln sie ggf. erst bei der
  Anzeige in Polarform um.

* DB48X bietet dezimale Gleitkommazahlen mit beliebiger Genauigkeit. Mit dem
  Befehl `Precision` (im `DisplayModesMenu`) lässt sich die Genauigkeit
  numerischer Operationen wählen. Zusätzlich werden hardwarebeschleunigte binäre
  32- und 64-Bit-Gleitkommazahlen unterstützt.

<!--- DM32 --->
* Zahlen mit expliziter Basis wie `#123h` behalten ihre Basis, sodass sich Binär-
  und Dezimalzahlen nebeneinander auf dem Stack anzeigen lassen. Gemischte
  Operationen wandeln in die Basis der Stack-Ebene X um, sodass `#10d #A0h +`
  den Wert `#AAh` ergibt. Zahlen mit Basis ohne explizite Basis ändern ihre Basis
  je nach Einstellung [Base](#base), ähnlich wie beim HP48, jedoch mit der
  Möglichkeit, jede Basis zwischen 2 und 36 zu verwenden. Zusätzlich zur
  HP-kompatiblen Syntax mit nachgestelltem Buchstaben (z. B. `#1Ah`) kann die
  Basis auch vor der Zahl angegeben werden (z. B. `16#1A`), was für alle
  unterstützten Basen funktioniert.
<!--- !DM32 --->

### Darstellung von Objekten

* Daten werden im Speicher in einem dichteren Format abgelegt als beim HP48.
  Daher belegen Objekte in DB48X fast immer weniger Platz. Insbesondere belegen
  die am häufigsten verwendeten Funktionen und Datentypen in DB48X nur ein Byte,
  gegenüber 5 Nibbles (2,5 Byte) beim HP48. Eine Zahl wie `123` belegt in DB48X
  2 Byte, beim HP50 dagegen 7 und beim HP48 10,5.

* Numerische Gleichheit wird mit `=` geprüft, Objektgleichheit mit `==`. Zum
  Beispiel ist `0=0.0` wahr, `0==0.0` aber falsch, weil `0` eine Ganzzahl und
  `0.0` eine Gleitkommazahl ist.

* Wegen Unterschieden in der internen Darstellung, die aufwändige Berechnungen
  erfordern würden, um das Verhalten des HP50G bei geringem Nutzen nachzuahmen,
  liefert `Size` für Ganzzahlen, algebraische Ausdrücke und Einheitenobjekte den
  Wert 1.

* Der Befehl `Type` kann HP-kompatible Werte liefern, die manchmal ungenau sind
  (z. B. kann er nicht zwischen komplexen Werten in Polar- und kartesischer Form
  unterscheiden), oder Zahlenwerte, die alle Typen von DB48X unterscheiden.
  Gesteuert wird das durch die Einstellung `CompatibleTypes`. Der Befehl
  `TypeName` ist eine reine DB48X-Erweiterung, die genauere Textinformationen
  liefert und sowohl wegen der Lesbarkeit als auch wegen künftiger Kompatibilität
  bevorzugt werden sollte.

* Ausdrücke zwischen Hochkommas sind immer algebraische Ausdrücke, anders als bei
  HP-Rechnern, wo eine Zahl oder ein Name in Hochkommas als Zahl bzw. Name
  geparst wird. Der `Type` von `'N'` ist bei DB48x `9`, bei HP-Rechnern `6`. Das
  Parsen von Namen verhält sich immer wie in Programmen und ist auch bei Arrays und
  Listen konsistent. Bei HP-Rechnern erhält man dagegen nach Eingabe und
  Bearbeitung von `« 'N' N »` einen Namen in Hochkommas gefolgt von einem Namen
  ohne, gibt man aber `{ 'N' N }` ein, erhält man als Objekt `{ N N }` – das ist
  wenig konsistent und erschwert es, Programme programmgesteuert aus Listen zu
  erzeugen (z. B. mit `→Program`).

* DB48X hat zusätzlich zu den klassischen RPL-basierten algebraischen Ausdrücken
  einen eigenen Datentyp für Polynome in mehreren Variablen.


### Angleichung an die SwissMicros-Rechner

* DB48X übernimmt vom DM-42 die Idee _spezieller Variablen_ für Einstellungen,
  also Variablen mit besonderer Bedeutung. Zum Beispiel ist die spezielle Variable
  `Precision` die aktuelle Rechengenauigkeit für Gleitkommazahlen in Stellen. Es
  gibt zwar einen Befehl `Precision`, der den Wert setzt, man kann ihn aber auch
  mit `'Precision' STO` setzen und mit `'Precision' RCL` den aktuellen Wert
  abfragen. Das bedeutet nicht, dass es irgendwo eine interne Variable
  `Precision` gibt. Das gilt für alle Einstellungen und Flags. Zusätzlich lassen
  sich binäre Einstellungen mit `SF` und `CF` setzen und mit `SF?` und `CF?`
  abfragen. Zum Beispiel löscht `'HideDate' CF` das Flag `HideDate`, sodass das
  Datum in der Kopfzeile angezeigt wird.

* DB48X bietet außerdem bildschirmfüllende Setup-Menüs und nutzt dafür die
  vorhandenen Systemmenüs des DM42. Voraussichtlich werden dieselben
  Menüobjekte, die für Softmenüs verwendet werden, auch Systemmenüs steuern
  können, mit einer anderen Funktion zum Starten der Interaktion.

* Der gesamte Mechanismus des HP48 für Speicherbänke und Flash-Zugriff wird durch
  ein System ersetzt, das gut mit FAT-USB-Speicher zusammenarbeitet. Ein Teil des
  Flash-Speichers kann direkt zum Speichern von RPL-Programmen oder Daten
  verwendet werden, entweder als Quelltext oder in kompilierter Form. Mit einem
  Textargument greifen `STO` und `RCL` auf Dateien des USB-Laufwerks zu, z. B.
  speichert `1 "FOO.TXT" STO` die Textdarstellung von `1` in einer Datei namens
  `DATA/FOO.TXT` im USB-Flash-Speicher.

### Unterschiede bei Listenoperationen

Die Anwendung derselben Operation auf Arrays oder Matrizen war über die
RPL-Modelle von HP hinweg nie besonders konsistent oder logisch.

* Bei HP48 und HP50 ergibt `{1 2 3} 4 +` die Liste `{1 2 3 4}`. `{1 2 3} 4 *`
  liefert beim HP48 jedoch einen Typfehler, während es beim HP50 die Operation auf
  die Listenelemente anwendet und `{4 8 12}` ergibt. Schließlich liefert
  `{1 2 3} 4 add` beim HP50 `{5 6 7}`, diesen Befehl gibt es beim HP48 aber nicht.

* Bei Arrays schlägt `[ 1 2 3 ] 4 +` sowohl beim HP48 als auch beim HP50 fehl,
  `[ 1 2 3 ] 4 *` funktioniert jedoch.

* Der HP50 hat eine Funktion `MAP`, die sowohl für Listen als auch für Matrizen
  funktioniert. `[ 1 2 3 ] « 3 + »` liefert `[ 4 5 6 ]`, und `{ 1 2 3 } « 3 * »`
  liefert `{ 3 6 9 }`. Diese Funktion hat beim HP48 keine direkte Entsprechung.

DB48X betrachtet Listen als Sammlungen von Elementen und behandelt sie als Ganzes,
wo das sinnvoll ist, während Arrays stärker auf die enthaltenen Werte ausgerichtet
sind und, wo sinnvoll, auf diesen Elementen operieren. Daher gilt:

* `{ 1 2 3 } 4 +` ergibt `{ 1 2 3 4 }`, `{ 1 2 3 } 2 -` ergibt `{ 1 3 }` (noch
  nicht implementiert), und `{ 1 2 3 } 3 ×` ergibt `{ 1 2 3 1 2 3 1 2 3 }`. Der
  Operator `÷` entspricht der Funktion `ListDivide`: Er teilt eine Liste in Stücke
  der angegebenen Größe auf und liefert die Anzahl der so entstandenen Teile (der
  letzte Teil kann kürzer sein), d. h. `{ 1 2 3 4 5 } 2 ÷` erzeugt
  `{1 2} {3 4} {5} 3` auf dem Stack (noch nicht implementiert).

* `[ 1 2 3 ] 4 +` ergibt `[ 5 6 7 ]`, `[ 1 2 3 ] 2 -` ergibt `[ -1 0 1 ]`,
  `[ 1 2 3 ] 3 ×` ergibt `[ 3 6 9 ]`, und `[ 1 2 3 ] 5 ÷` ergibt
  `[ 1/5 2/5 3/5 ]`.

* Zwei Listen lassen sich lexikographisch vergleichen. Das gilt auch für die
  Funktionen `Min` und `Max`, die die gesamten Listen vergleichen, während der
  HP50G Element für Element vergleicht (der elementweise Vergleich gilt für
  Arrays).

* Der Operator `|` zum Einsetzen von Variablen in einen Ausdruck kann ohne
  Klammern verwendet und verkettet werden. Zum Beispiel ergibt
  `'A+B|A=X|B=Y+Z|Z=42'` den Ausdruck `'X+Y+42'`. Das unterscheidet sich von der
  Auswertung beim HP50G, wo die letzte Ersetzung `Z=42` nicht angewendet würde,
  da `Z` im ursprünglichen Ausdruck nicht vorkam. Anders gesagt: Beim HP50G ergibt
  `'A+B|(A=X;B=Y+Z;Z=42)'` den Ausdruck `'X+Y+Z'` und nicht `'X+Y+42'`. Die
  geklammerte Schreibweise im HP-Stil wird akzeptiert, beim Parsen aber in die
  DB48X-Form mit einer Folge von `|` umgewandelt.

* Bei HP-Rechnern ist das Verhalten bei Listen mit Tag nicht sehr konsistent.
  Zum Beispiel ergibt `{ 1 2 } :A:{ 3 4 } +` die Liste `{ 1 2 :A:{ 3 4 } }`,
  `:A:{ 1 2 } :B:{ 3 4 } +` aber `{ 1 2 3 4 }`, ebenso wie
  `:A:{ 1 2 } { 3 4 } +`. DB48x entfernt die Tags in allen Fällen, d. h. der
  erste Fall ergibt dasselbe `{ 1 2 3 4 }` wie die beiden anderen.

* Wie [oben](#darstellung-von-objekten) erwähnt, bleiben Namen in Hochkommas in
  Listen in Hochkommas, während HP-Rechner die Hochkommas entfernen.

* Die Operation `MAP` arbeitet beim HP50G rekursiv auf inneren Listen. Bei DB48x
  geschieht das standardmäßig nicht. Gesteuert wird das durch die Einstellung
  `ListDepthIteration`. Der Wert `0` stellt die unbegrenzte Rekursion im Stil des
  HP50G wieder her.

### Unterschiede bei Vektoren und Matrizen

* In DB48X sind Vektoren wie `[ 1 2 3 ]` Listen sehr ähnlich. Der wesentliche
  Unterschied liegt im Verhalten bei arithmetischen Operatoren. Bei Listen ist die
  Addition eine Verkettung, z. B. ist `{ 1 2 3} { 4 5 6} +` gleich
  `{ 1 2 3 4 5 6 }`, während sie bei Vektoren die Vektoraddition darstellt, z. B.
  ist `[1 2 3] [4 5 6] +` gleich `[5 7 9]`. Anders als in der ursprünglichen
  HP-Implementierung kann ein Vektor jedoch jeden Objekttyp enthalten, sodass man
  `[ "ABC" "DEF" ] [ "GHI" "JKL" ] +` ausführen und `[ "ABCGHI" "DEFJKL" ]`
  erhalten kann.

* Die Größe von Vektoren wird nur _bei diesen Operationen_ geprüft, nicht bei der
  Eingabe von Vektoren in der Befehlszeile. In DB48X ist ein nicht rechteckiges
  Array wie `[[1 2 3] [4 5]]` zulässig, ebenso ein Array mit gemischten Objekten
  wie `[ "ABC" 3 ]`. Größen- oder Typfehler können bei solchen Objekten
  gegebenenfalls auftreten, wenn arithmetische Operationen ausgeführt werden.

* Insbesondere ist eine Matrix nichts anderes als ein Vektor von Vektoren. DB48X
  unterstützt auch Arrays mit mehr als 2 Dimensionen, etwa `[[[1 2 3]]]`.

* Infolgedessen arbeiten die Funktionen `GET` und `GETI` bei Matrizen anders. Man
  betrachte eine Matrix wie `[[ 7 8 9 ][ 4 5 6 ][ 1 2 3 ]]`. Beim HP48 liefert
  `1 GET` auf dieses Objekt den Wert `7`, und der gültige Indexbereich reicht von
  1 bis 9. Bei DB48X wird dieses Objekt als Array von Vektoren betrachtet, daher
  liefert `1 GET` den Vektor `[7 8 9]`. Das ist beabsichtigt. Das Verhalten von
  `{ 1 1 } GET` ist auf beiden Plattformen gleich und wird auf mehrdimensionale
  Arrays erweitert, sodass `[[[4 5 6]]] { 1 1 2 } GET` den Wert `5` liefert.

* Matrizen und Vektoren können ganzzahlige Werte oder Brüche enthalten. Das
  entspricht eher der Implementierung des HP50G als der des HP48. In manchen
  Fällen führt das zu unterschiedlichen Ergebnissen. Berechnet man auf dem HP48 die
  Inverse von `[[1 2 3][4 5 6][7 8 9]`, erhält man eine Matrix mit großen Werten,
  und der HP48 findet für diese Matrix eine kleine, aber von null verschiedene
  Determinante. Der HP50G erzeugt eine Matrix mit Unendlichkeiten. DB48X meldet
  standardmäßig den Fehler `Divide by
  zero`.

* DB48X akzeptiert Matrizen und Vektoren als Eingabe für algebraische Funktionen
  und liefert eine Matrix bzw. einen Vektor, bei dem die Funktion auf alle
  Elemente angewendet wurde. Zum Beispiel liefert `[a b c] sin ` den Vektor
  `[ 'sin a' 'sin b' 'sin c' ]`.

* Ebenso akzeptiert DB48X Operationen zwischen einer Konstanten und einem Vektor
  oder einer Matrix. Dabei wird dieselbe zweistellige Operation auf alle
  Komponenten des Vektors bzw. der Matrix angewendet. `[ a b c ] x +` liefert
  `[ 'a+x' 'b+x' 'c+x' ]`. Folgerichtig funktioniert ` inv ` auf Vektoren und
  invertiert jede Komponente, sodass `[1 2 3] inv` den Vektor `[1/1 1/2 1/3]`
  ergibt.

* Die Operationen `Min` und `Max` werden auf Arrays elementweise angewendet,
  ähnlich wie diese Operationen beim HP50G auf Listen wirken (was offenbar nicht
  dokumentiert ist).

* Die Operation `^` führt Matrixoperationen aus, wenn das rechte Argument eine
  Ganzzahl ist, sonst wirkt sie elementweise. Zum Beispiel entspricht
  `[[a b][c d] 2 ^` der Multiplikation des Arrays mit sich selbst, liefert also
  `[[ 'a²+b·c' 'a·b+b·d' ] [ 'c·a+d·c' 'c·b+d²' ]]`. `[[a b][c d] 2. ^` arbeitet
  dagegen elementweise und liefert
  `[[ 'a↑2.' 'b↑2.' ] [ 'c↑2.' 'd↑2.' ]]`.

* Auf eine Matrix oder einen Vektor angewendet, liefert `abs` eine Matrix bzw.
  einen Vektor mit den Beträgen der Elemente, während HP-Rechner die euklidische
  Norm berechnen. Der Befehl `norm` verhält sich wie `abs` bei HP-Rechnern und
  berechnet den Absolutbetrag reeller Zahlen, den Betrag komplexer Zahlen und die
  euklidische Norm von Arrays und Vektoren

### Mathematics

* Die Operation `Σ` verhält sich bei HP48 und HP50 unterschiedlich. Beim HP48
  liefert `I A B 'I^3' Σ` einen Ausdruck, `Σ(I=A;B;I^3)`, und ein leerer Bereich
  wie `I 10 1 'I^3' Σ` liefert den Wert `0`. Beim HP50 wird diese Summe zu einem
  Polynomausdruck vereinfacht, sodass man bei `A>B` einen negativen Wert erhält.
  Das Verhalten des HP50G scheint überraschend und unerwünscht. DB48X folgt dem
  Ansatz des HP48.

* Die Operationen `↑Match` und `↓Match` liefern die Anzahl der vorgenommenen
  Ersetzungen, nicht nur einen binären Wert `0` oder `1`. Außerdem können die
  Muster anhand des Anfangsbuchstabens des Namens der Mustervariablen bestimmte
  Arten von Werten erkennen, z. B. `i` oder `j` für positive Ganzzahlen oder `u`
  und `v` für eindeutige Terme, also Terme, die im Ausdruck nur einmal passen.

* Beim Ableiten einer benutzerdefinierten Funktion ersetzten HP-Rechner `F` durch
  `d1F`. Das HP50G Advanced Reference Manual legt `derF` nahe. Dank
  Unicode-Unterstützung verwendet DB48X stattdessen `F′` als Namen der
  Ableitungsfunktion, was der üblichen mathematischen Schreibweise näher kommt.
  Hat `F` mehrere Parameter, wird die partielle Ableitung nach dem ersten
  Argument als `F′₁` bezeichnet, die partielle Ableitung nach dem zweiten Argument
  als `F′₂` usw.

* Bei eingebauten Funktionen ohne bekannte Ableitung, etwa `GAMMA`, würde der
  HP50G `d1GAMMA` erzeugen, während DB48X den Fehler `Unknown derivative` meldet.

* HP-Rechner akzeptierten `d1` auch für Standardfunktionen; das ist nur der Name
  der Ableitung nach dem ersten Argument, berechnet aber nicht wirklich eine
  partielle Ableitung. Zum Beispiel ergibt `d1SIN(2*X)` den Ausdruck `COS(2*X)`,
  während `∂X(SIN(2*X))` zu `2*COS(2*X)` ausgewertet wird. DB48X erkennt diese
  `dn`-Schreibweise nicht.

* Das Verhalten der HP-Ableitungsfunktion `∂` hängt davon ab, ob sie in einem
  algebraischen Objekt steht (schrittweises Ableiten) oder in Stack-Syntax
  verwendet wird (vollständiges Ableiten). Die DB48X-Variante leitet unabhängig von
  der verwendeten Syntax immer vollständig ab.

* Laut _HP50G Advanced Reference Manual_ setzt `∂` die Werte globaler Variablen
  ein. Enthält `Y` z. B. `X+3*X^2`, sollte `'Y' 'X' ∂` den Ausdruck `1+6*X`
  liefern. Tatsächlich liefert es `0`, sofern man `Y` nicht zuvor auswertet. DB48X
  entspricht dem tatsächlichen Verhalten des HP50G und nicht dem dokumentierten.


### Unicode-Unterstützung

DB48X unterstützt Unicode nahezu vollständig und speichert Text intern in der
UTF-8-Kodierung. Die eingebaute Schriftart weicht bei einigen RPL-spezifischen
Glyphen geringfügig im Aussehen ab.

Insgesamt sollte eine von DB48X erzeugte Textdatei in jedem bevorzugten Texteditor
zuverlässig angezeigt werden – normalerweise natürlich GNU Emacs. Das gilt
insbesondere für Zustandsdateien mit der Endung `.48S`, die sich im Verzeichnis
`STATE` auf dem Rechner befinden.

Die Operation `Size` zählt bei Text die Anzahl der Unicode-Zeichen, nicht die
Anzahl der Bytes. Die Anzahl der Bytes lässt sich mit dem Befehl `Bytes`
ermitteln.

Die Befehle `Num` und `Chr` arbeiten mit Unicode-Codepunkten und verwenden nicht
die speziellen HP-Zeichencodes. Außerdem liefert `Num` für einen leeren String
`-1`, nicht `0`. `0` wird nur für einen String geliefert, der mit dem Codepunkt
` NUL ` beginnt.

Der Befehl `Code→Char` kann auch `Code→Text` geschrieben werden und akzeptiert
eine Liste von Unicode-Codepunkten als Eingabe. Umgekehrt erzeugt `Text→Code` eine
Liste aller Codepunkte eines Textes.

## Help

Das Projekt DB48X enthält eine umfangreiche eingebaute Hilfe, die man gerade
liest. Diese Hilfe ist auf dem Rechner als Datei `help/db48x.md` gespeichert. Man
kann sie auch direkt auf der GitHub-Seite des Projekts im Webbrowser lesen.

Mit dem Befehl `Help` lässt sich die eingebaute Hilfe kontextabhängig aufrufen.
Er liegt auf 🟦 _+_. Enthält die erste Stack-Ebene einen Text, der einem gültigen
Hilfethema entspricht, wird dieses Thema im Hilfebetrachter angezeigt.
Andernfalls wird ein Hilfethema passend zum Datentyp auf dem Stack gewählt.

Der Hilfebetrachter von DB48X funktioniert ähnlich wie der des DM42, jedoch mit
Verlauf und der Möglichkeit, die Hilfe zu einer Funktion direkt aufzurufen, indem
man eine Taste länger als eine halbe Sekunde hält.

Zur Navigation in der Hilfe auf dem Rechner dienen folgende Tasten:

* Die Softmenü-Tasten oben auf der Tastatur, als _F1_ bis _F6_ bezeichnet,
  entsprechen den Funktionen in den sechs Beschriftungen am unteren
  Bildschirmrand.

* Während die Hilfe angezeigt wird, scrollen die Tasten _◀︎_ und _▶︎_ durch den
  Text.

* Die Taste _F1_ kehrt zur [Startseite](#overview) der Hilfedatei zurück, die
  einen Überblick über das Projekt und Navigationslinks von oben nach unten
  bietet.

* Die Tasten _F2_ und _F3_ (Beschriftungen `Page▲` und `Page▼`) scrollen den Text
  jeweils um eine ganze Seite.

* Die Tasten _F4_ und _F5_ (Beschriftungen `Link▲` und `Link▼`) wählen den
  vorherigen bzw. nächsten Link. Auch die Tasten _÷_ und _9_ wählen den vorherigen
  Link, während die Tasten _×_ und _3_ ebenfalls den nächsten Link wählen.

* Die Taste _F6_ entspricht der Beschriftung `←Menu` und geht im Hilfeverlauf
  einen Schritt zurück. Die Taste _←_ bewirkt dasselbe.

* Um einem hervorgehobenen Link zu folgen, die Taste _ENTER_ drücken.



## Danksagungen und Mitwirkende

DB48X ist Freie Software, Details siehe Datei LICENSE.
Den Quellcode dieser Software erhält man unter folgender URL:
https://github.com/c3d/db48x.


### Autoren

Diese Software ist (C) 2022-2025 Christophe de Dinechin und das DB48X-Team.

Weitere Mitwirkende am Projekt sind (in der Reihenfolge ihres Auftretens):

* Jeff, alias spiff72 (Tastaturauflage)
* Camille Wormser (Korrekturen bei komplexen Zahlen)
* Conrado Seibel (Korrektur der Hilfedatei)
* Kjell Christenson (Korrektur am Simulator)
* Václav Kadlčík (Korrektur der Dokumentation)
* Franco Trimboli (WASM-Portierung)
* Jean Wilson (Gleichungsbibliothek und zugehörige Dokumentation)
* GitHub-Benutzer mipa83 (Windows-Dokumentation)
* Philippe Martens (be.philippe@icloud.com)
* LdBeth (andpuke@foxmail.com) (Fehlerbehebungen)
* Thomas Eberhardt (sneakywumpus@gmail.com) (Fehlerbehebungen)
* Ed van Gasteren (Ed@vanGasteren.net) (Fehlerbehebungen)
* Jerome Ibanes (jibanes@gmail.com) (Dockerfile)
* Jesus Cano (jcanovel@gmail.com) (Fehlerbehebungen)
* Riccardo Lucatuorto (gnuduncan@gmail.com)
* Ralf Ahlbrink (raprism@users.noreply.github.com)
* Mikael Djurfeldt (mikael@djurfeldt.com)
* Pasquale Pigazzini (pasquale.pigazzini@gmail.com)
* Wolf (wolfwings@wolfwings.us)
- Alex Sergeev (alexander.sergeev@live.com)
- George Campbell (geocolumbus@gmail.com)

Die Autoren danken

* [Hewlett und Packard](#hewlett-und-packard)
* [dem Maubert-Team](#das-maubert-team)
* [dem Museum of HP calculators](#hp-museum)
* [HPCalc](#hpcalc)
* [dem Projekt newRPL](#projekt-newrpl)
* [den Projekten WP43 und C47](#projekte-wp43-und-c47)
* [dem DMCP von SwissMicros](#swissmicros-dmcp)

Christophe de Dinechin hat diese Arbeit unter das Patronat des
[heiligen Carlo Acutis](http://www.miracolieucaristici.org/en/Liste/list.html)
gestellt.


### Hewlett und Packard

Wissenschaftliche Taschenrechner veränderten sich für immer, als Bill Hewlett und
Dave Packard ihre Ingenieure baten, den HP35 zu entwerfen und zu bauen, dann
erneut, als ihr Unternehmen mit dem HP65 den ersten programmierbaren
Taschenrechner einführte, und schließlich, als sie mit dem HP28 die
Programmiersprache RPL einführten.

Christophe de Dinechin, der Hauptautor von DB48X, hatte das Glück, Bill Hewlett und
Dave Packard persönlich kennenzulernen, und das war eine wahrhaft inspirierende
Erfahrung. Das Silicon Valley ins Leben zu rufen, ist gewiss keine kleine Leistung,
verblasst aber im Vergleich dazu, RPN und RPL in die Welt gebracht zu haben.


### Das Maubert-Team

Ende der 1980er- und Anfang der 1990er-Jahre begann sich eine Gruppe junger
Studenten mit einer Leidenschaft für HP-Rechner regelmäßig in oder bei einem
bestimmten Elektronikgeschäft in Paris namens „Maubert Electronique“ zu treffen.
Sie tauschten Tipps aus, wie man den HP28 oder HP48 in Assembler programmiert
oder wo man an wertvolle technische Dokumentation kommt.

Es begann mit Paul Courbis, der
[das Innenleben der RPL-Rechner](https://literature.hpcalc.org/items/1584)
sorgfältig per Reverse Engineering erforschte und dokumentierte und seine Leser
ermutigte, diese wunderbaren kleinen Maschinen beherzt aufzuschneiden, um
IR-Empfänger als behelfsmäßige PC-Verbindung einzulöten, oder unzählige Stunden
mit dem Debuggen von [Videospielen](https://www.hpcalc.org/hp48/games) zu
verbringen.

Es gab auch ernsthaftere Vorhaben, insbesondere den
[HP48 Metakernel](https://www.hpcalc.org/hp48/apps/mk/), der die
Benutzeroberfläche des HP48 völlig neu erfand und sie sowohl deutlich schneller
als auch besser machte. DB48X kann man durchaus als entfernten Nachfahren solcher
Bemühungen betrachten. Der Metakernel war das Werk vieler heute in der
HP-Gemeinschaft bekannter Namen wie Cyrille de Brébisson, Jean-Yves Avenard,
Gerald Squelart und Étienne de Foras. Viele dieser frühen Helden sollten später
die [Geschichte der Rechner von Hewlett-Packard](https://www.hpcalc.org/goodbyeaco.php)
tatsächlich zum Besseren verändern.

Der ursprüngliche Autor von DB48X, Christophe de Dinechin, gehörte zu dieser losen
Gruppe und konzentrierte sich auf
[Cross-Entwicklungswerkzeuge](https://github.com/c3d/HPDS), mit denen er damals
mehrere Spiele für den HP48 schrieb, insbesondere Klone von
[PacMan](https://www.hpcalc.org/details/553) oder
[Lemmings](https://www.hpcalc.org/details/530). Dass es DB48X gibt, ist zum
großen Teil dieser Gemeinschaft zu verdanken.


### HP Museum

Das [HP Museum](https://www.hpmuseum.org) dokumentiert nicht nur ausführlich die
Geschichte der RPN- und RPL-Rechner, sondern bietet auch ein
[sehr aktives Forum](https://www.hpmuseum.org/forum/) für Rechner-Enthusiasten
aus aller Welt.


### HPCalc

Ein Großteil der Arbeiten der [frühen Enthusiasten](#das-maubert-team) ist bis
heute auf [hpcalc.org](https://www.hpcalc.org) zu finden.

In den 1990er-Jahren, lange bevor das Internet weit verbreitet war, wurden
HP48-Programme eifrig auf Disketten getauscht oder über die eingebauten
Infrarotschnittstellen von Gerät zu Gerät weitergegeben. Das war vielleicht der
erste Fall einer großflächigen viralen Verbreitung von Software. Vermutlich ist
das der Grund, warum all diese Software aus aller Welt noch heute
heruntergeladen und verwendet werden kann.


### Projekt newRPL

[newRPL](https://newrpl.wiki.hpgcc3.org/doku.php) ist ein von Claudio Lapilli
begonnenes Projekt zur Implementierung einer nativen Version von RPL, das
ursprünglich auf ARM-basierte HP-Rechner wie den HP50G abzielte.

DB48X übernimmt viele Ideen von newRPL, unter anderem:

* Die native Implementierung von RPL für ARM-CPUs
* Anzeigen im Cursor, die den aktuellen Status angeben
* Die Integration eines [Katalogs](#catalog) von Funktionen in die Befehlszeile

Eine erste Iteration von DB48X begann als
[Zweig von newRPL](https://github.com/c3d/db48x/), die aktuelle Implementierung
musste wegen der starken Platzbeschränkungen des DM42 jedoch von Grund auf neu
beginnen.


### Projekte WP43 und C47

DB48X hat mehrere Ideen und einige Inspiration von den Projekten
[WP43](https://gitlab.com/rpncalculators/wp43) und
[C47](https://47calc.com) übernommen.

Walter Bonin begann die WP43-Firmware für den DM42 als „Obermenge des legendären
HP42S RPN Scientific“.

C47 (ursprünglich C43 genannt) ist eine von Jaco Mostert begonnene Variante dieser
Firmware, die sich auf die Kompatibilität mit dem vorhandenen DM42 konzentriert,
insbesondere beim Tastaturlayout.

DB48X hat von diesen Projekten mindestens Folgendes übernommen:

* Überhaupt die Idee, eine neue Firmware für den DM42 zu schreiben
* Die Idee, Unicode-TrueType-Standardschriften in Bitmaps umzuwandeln
  (mit einigen zusätzlichen Beiträgen von newRPL)
* Wie man die CRC für QSPI-Images neu berechnet, damit der DM42 sie lädt –
  dank Ben Titmus
* Zumindest einige Aspekte der Doppel-Shift-Logik und der dreizeiligen Menüs
* Die ursprüngliche Vorlage und Gestaltung des Tastaturlayouts, mit besonderem
  Dank an DA MacDonald.


### SwissMicros DMCP

[SwissMicros](https://www.swissmicros.com/products) bietet eine Reihe von
RPN-Rechnern an, die bekannte Modelle von Hewlett-Packard emulieren.
Dazu gehört der [DM42](https://www.swissmicros.com/product/dm42), der derzeit das
Hauptziel der DB48X-Firmware ist.

Besonderer Dank und Anerkennung gilt Michael Steinmann und seinem Team dafür, dass
sie den strahlenden Geist der HP-RPN-Rechner am Leben erhalten.

Die DM42-Version der DB48X-Software basiert auf dem
[DMCP-SDK von SwissMicros](https://github.com/swissmicros/SDKdemo), das unter der
folgenden BSD-3-Klausel-Lizenz veröffentlicht ist (rechtsverbindlicher
Originaltext auf Englisch):

Copyright (c) 2015-2022, SwissMicros
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

* Redistributions of source code must retain the above copyright notice, this
  list of conditions and the following disclaimer.

* Redistributions in binary form must reproduce the above copyright notice,
  this list of conditions and the following disclaimer in the documentation
  and/or other materials provided with the distribution.

* Neither the name of the copyright holder nor the names of its
  contributors may be used to endorse or promote products derived from
  this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
