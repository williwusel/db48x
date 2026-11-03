# Versionshinweise

## Version 0.10.0 "Cosmic Labs" - Gleichungen, Unsicherheit, Korrekturen

Dies ist die umfangreichste Version seit Beginn des Projekts.
Sie bringt große Gleichungs- und Funktionsbibliotheken für Wahrscheinlichkeit,
Unsicherheit, Luftfahrt, Raumfahrt, Raketentechnik und Navigation sowie Dutzende
Fehlerbehebungen im gesamten Rechenkern.

Diese Version markiert einen deutlichen Wandel hin zu einem von der Gemeinschaft
getragenen Projekt:
* Jean Wilson hat sich mit vielen neuen Ergänzungen der Bibliothek selbst übertroffen
* Dadurch ist dies die erste Version, in der mehr Funktionen als für den Benutzer
  sichtbarer RPL-Code ausgeliefert werden als in C++
* Außerdem begrüßen wir einen neuen, sehr produktiven Mitwirkenden, George
  Campbell, der viele Fehler behoben hat – von Abstürzen bis zur verbesserten
  Kompatibilität mit HP-Rechnern
* Auch Ed van Gasteren hat einiges beigetragen.

Darüber hinaus waren mehrere Personen am Testen unter Android beteiligt.

### Neue Gleichungs- und Funktionsbibliotheken

* Bereich Wahrscheinlichkeit mit dreißig Verteilungen als Gleichungen und Funktionen
* Elf statistische Tests auf Basis der Student-, Chi-Quadrat- und Fisher-Verteilung
* Funktionen `UTPC`, `UTPF`, `UTPN`, `UTPT` für obere Verteilungsränder (HP50G-kompatibel)
* `GammaP` und `BetaI`, regularisierte unvollständige Gamma- und Betafunktion
* Bereich Unsicherheit mit Monte-Carlo-Fortpflanzung (`MCPropagate`)
* Fortpflanzung der Unsicherheit ohne Listen (`σRf`, `σRFxjxi`)
* Intervallarithmetik für Funktionen mehrerer Variablen (`ΔRf`, `ΔRFxjxi`)
* Untersuchung von Funktionsextrema (`Exmnf`, `ExmnFxjxi`, `ExmnF2D` mit Höhenlinien)
* `σROOT` und `ΔROOT`, Unsicherheit/Bereich der von `ROOT` gefundenen Unbekannten
* `Cycling` zwischen gleichwertigen Darstellungen der Unsicherheit
* `Compare`, Übereinstimmung zweier Messungen
* `StudentRand` nach der Polarmethode von Bailey
* Ausgearbeitete Beispiele: Wurfexperiment, Kalorimetrie, Elastizitätsmodul eines
  Balkens, pH-Wert einer schwachen Säure, GUM Supplement 1
* Demonstrationen: Histogramme, Irrfahrten, Markow-Ketten, Pendel
* Bereich Aeronautics/Navigation mit Geodäsie auf dem WGS-84-Ellipsoid
* Routenplanung mit Wegpunkten, ETA und Flugplan unter Berücksichtigung des Windes
* `TAS3GS`, wahre Fluggeschwindigkeit aus drei GPS-Grundgeschwindigkeiten
* Aeronautics/Performance mit `PolarFit`, `ClimbVxVy` und `TORoll`
* Bereich Flight Management: Gewicht und Schwerpunkt, Fluggeschwindigkeiten,
  Steig-/Sinkflug, Entscheidungspunkte, Wind, Zeit und Kraftstoff
* Unterbereich Rocketry mit 33 Simulationen einschließlich des Barrowman-Verfahrens
* Bereich Astronautics mit 57 RPL-Funktionen
* Missions-Suite: Erde–Mars und zurück, mit Beispielen zur Lichtlaufzeit
* Funktion `PeriSel` für das Mondperigäum (Meeus Kap. 50)
* Bereich Navigation mit Großkreisrouten auf einer Kugel

### Neue Konstanten

* Erdreferenzwerte nach WGS-84/GPS und Kalenderjahre
* Umlaufzeiten (`Porb`) der neun Planeten
* Perihel-/Perigäumsdurchgangszeiten (`T₀`) von Planeten und Mond, live berechnet
* Planeten- und Mondmassen `M = GM/G`
* Winkelgeschwindigkeit der Rotation `wrot = 2π/Prot`
* Anomalistischer Monat `Porb☽` über `PeriSel`
* Korrektur der Werte und Quellen für die Andromeda- und Milchstraßen-Galaxie (#1707)
* Neuordnung der astronomischen Quellen in nummerierte Referenzen (#1706)

### Neue Befehle und Funktionen

* Befehl `PartFrac` für die Partialbruchzerlegung (#1806)
* Befehle `SelfTest` / `SelfTests`, um Testsuiten aus RPL heraus auszuführen
* Befehle `KEYEVAL` und `KEYCODE`
* Befehle `RecorderTrace` und `RecorderDump` zur Steuerung des Recorders
* Einheiten Wattstunde und Kilowattstunde (#1769)
* Parsen von Datums-, Komplex- und Bereichsfunktionen in algebraischen Ausdrücken
* `COLLECT` und `EXPAND` fassen gleichartige Terme mithilfe von Polynomen zusammen (#1806)
* `,` in Aufrufen eingebauter Funktionen akzeptiert, z. B. `Σ(I=1,10,I)` (#1811)
* Argumentreihenfolge mit Name zuerst in `STO+`, `STO-`, `STO×`, `STO÷` akzeptiert
* Simulator-Option `-Z` für einen Neustart von null (leerer Anfangszustand)
* Hilfethemen für alle Menütasten, die bisher keine hatten (#1768)
* `ShowAmbiguousNames` hebt Namen hervor, die mit Bibliothekseinträgen/Befehlen kollidieren
* Optimierte Auswertung von Namensketten, mit Grenze `MaxChainNameLength`
* Erkennung unbegrenzter rekursiver Aufrufe mit Grenze `MaxCallRecursion`
* Begrenzung der Stack-Tiefe bei rekursiven Aufrufen mit Grenze `MaxStackDepth`

### Fehlerbehebungen

#### Abstürze und Speicherbeschädigung

* Speicherzugriffsfehler (Segfault) in `PCoef` bei ungültiger Eingabe (#1790)
* Absturz bei verschachteltem `PUT` in ein Element, das keine Liste ist (#1808)
* `→LIST` und rekursive Aufrufe erzeugten fehlerhafte Listen (#1808)
* Zirkuläre Namensverweise verursachten Endlosschleifen (#1808)
* Abstürze bei komplexen Zahlen an Polstellen, bei negativen Potenzen und Winkeleinheiten (#1810)
* Speichern eines Verzeichnisses in sich selbst beschädigte den Speicher (#1807)
* Absturz bei `atan(-ⅈ)`
* Löschen einer Liste konnte das Verzeichnis beschädigt hinterlassen
* Absturz, wenn Indizes eines verschachtelten `PUT` nicht in 32 Bit passen
* Verkettung von Text/Listen war bei Speicherbereinigung unsicher (#1779)
* Mehrere nicht GC-sichere Zeiger in Datum/Uhrzeit, Konstanten, Grobs und `object::at`
* Speichermangel bei der Allokation eines Schleifenrumpfs liefert jetzt einen Parse-Fehler statt eines Absturzes
* Bibliotheken werden bei Speichermangel sauber entladen
* Überarbeitung von `scribble`, um Datenmüll in erzeugten Objekten zu verhindern
* Schutz vor veralteten Zeigern bei der Konstantensuche und beim Durchsuchen von Menüs
* Invalidierung des Stack-Caches nach dem Aufräumen zur Laufzeit
* Korrektur beim Einfügen von Polynomvariablen beim Zusammenführen von Polynomen
* units: Prüfung auf fehlgeschlagene Scratchpad-Allokation in unit_file
* list: Vergleich mit veralteten Zeigern nach der Auswertung vermieden
* unique: Vergleich mit einem veralteten Objekt in der Liste vermieden
* error: Absturz bei Speichermangel während der Anzeige eines Fehlers vermieden
* partfrac: Wachstum prüfen, GC-sicheren Zeiger verwenden, Redundanz vermeiden

#### Falsche Ergebnisse

* Negative Null wird nie mehr erzeugt oder verglichen (#1812)
* Zeilenvertauschung beim Pivotisieren in `REF`/`RREF`/`RREFP` defekt (#1793)
* `PRoot` scheiterte bei irrationalen, komplexen und mehrfachen Nullstellen (#1801)
* Typprüfung in `DFC`, symbolische Umhüllung bei `XROOT`, Genauigkeit der Hyperbelfunktionen (#1802)
* Gleichheit komplexer Zahlen, Parsen von `-ⅈ`, Fehlerbehandlung bei Vergleichen (#1802)
* `DET` von 1×1- und symbolischen Matrizen, Einheitsmatrix bei `M^0`, komplexe `NORM` (#1813)
* Normalisierung von Brüchen: Nenner 1 → Ganzzahl (#1813)
* Ganzzahlige Potenzen von Bereichen/unsicheren Zahlen, `abs` und Selbstauslöschung (#1804)
* Löser: Lösungen prüfen und Startwert zur Auswahl der Nullstelle verwenden (#1803)
* Zusammenfassen gleichartiger Terme in `COLLECT`/`EXPAND` (#1806)
* Winkelmodus bei symbolischer Ableitung und Stammfunktion (#1805)
* `Zeros`: allgemeine Lösungen vervollständigen und vereinfachen (#1792)
* `0^y` liefert für positive, nicht ganzzahlige `y` jetzt 0
* Sehr kleiner Operand wird neben null nicht mehr als vernachlässigbar behandelt
* Fehlerhafte Erkennung von Vorzeichenwechseln im Laguerre-Verfahren bei der Nullstellensuche
* Ganzzahlige Potenz mit Rückfall auf Dezimalzahlen hinterlässt keinen veralteten Fehler mehr
* Potenz eines Bereichs mit geradem Exponenten, der null überspannt
* Symbolische `==`-Vergleiche bleiben symbolisch statt numerisch erzwungen (#1811)
* `ShowAsDecimal` formatiert Gleichungen jetzt korrekt
* Statusleiste wird neu gezeichnet, wenn sich eine ihrer Einstellungen ändert (#1772)
* Korrektur beim Parsen der Simulator-Optionen ohne Leerzeichen danach

#### Parser und Auswertung

* Einzelnes `ⅈ` verschluckte das Folgende in einem Ausdruck (#1796)
* Aufrufe undefinierter Funktionen bleiben symbolisch statt einen Fehler zu melden (#1795)
* `√` und `∛` wurden als Zeichen in Namen abgelehnt (#1794)
* Fehler in `PEval` bei ungültiger Eingabe (#1791)
* Zahlen mit zwei Dezimalpunkten werden abgelehnt (#1811)
* Ein Operand direkt nach einem anderen Operanden wird abgelehnt (#1811)
* Verbessertes Parsen von Konstanten und Bibliothekselementen (#1809)
* Symbolische Flags in algebraischen Ausdrücken (#1814)
* Exponentielle Neuauswertung symbolischer Summen
* Auswertung von Funktionsaufrufen ohne C-Rekursion
* Musterabgleich beim Umschreiben probiert jede Position nur einmal (Leistung)
* `CrDir` mit einer Liste ist jetzt atomar und GC-sicher
* Nummerierte Menüs werden nicht mehr auf den Stack gelegt (#1819)
* Bild-auf in der Hilfe über Themengrenzen hinweg landet an der richtigen Stelle (#1818)

### Plattform und Build

* Dateizugriff und Extraktion von Ressourcen unter Android (#1816)
* Android: haptisches Feedback, Zurück-Taste, Hilfe per langem Druck, Aktualisierung im Vordergrund
* Android: Startbildschirm, 16K-Seitenausrichtung, Korrektur des schwarzen Bildschirms
* Korrektur der Installationsanleitung für Windows (#1777)
* Beschädigung der Hilfedatei unter Windows behoben (LF-Normalisierung, Korrekturen an `rfind`)
* Windows: Wechsel von MinGW zu UCRT, Korrektur von 32-Bit-Masken und `SIZE_MAX`
* Windows: Korrektur der RGB565-Farbpackung für DM32-Bildschirmfotos
* Linux: Build mit GCC 16 korrigiert
* Hilfe: Links mit Nicht-ASCII-Ankern folgen, Bild-auf über Themengrenzen hinweg
* Simulator: Tastenbelegung am Tastaturbild vermessen, Druck geht an die nächstgelegene Taste
* GitHub-CI und Windows-Builds wieder grün (Qt 6.9.2, macOS 26, Test-Timeouts,
  Aufbewahrung von Artefakten, Fedora-/Arch-Builds)
* GitLab-CI verwendet gemeinsame Runner
* Aktualisierung der Submodule recorder und make-it-quick
* Zwischenspeichern der Installationsabhängigkeiten zur Beschleunigung der CI
* Effizientere Erzeugung von QRC-Dateien, um die Grenzen von Windows einzuhalten
* Korrektur eines Linkerfehlers beim Bildvergleich unter WASM

### Verbesserungen

* Neuordnung der Demoprogramme in `library/Demo/` mit Bibliotheksverweisen
* `Demo.48s` verwendet jetzt Bibliotheksverweise mit `Ⓛ` statt eingebetteten Codes
  und ist damit ein schlanker Standardzustand für nicht initialisierte Rechner
* Muster `cleaner purge` für logische, statistische und Vergleichsoperationen
* `MCPropagate` verwendet den Welford-Algorithmus mit O(1) Speicher
* `recorder_dump()` bei `object_error()` für einfacheres Debuggen
* GC-Zeigeradapter für den Recorder (Format `%t`)
* Dateien werden im Binärmodus geöffnet, damit Positionierungen dort landen, wo sie sollen
* Deterministisches `Sort` über alle Plattformen bei gleichwertigen Werten
* `char32_t`-Literale statt `wchar_t` für Unicode-Codepunkte
* Dokumentation der Hierarchie der Konstantenbibliothek und der Bibliothekskonfiguration
* Aktualisierter Schnelleinstieg
* Aktualisierter Implementierungsstand
* George Campbell und Ed van Gasteren zu AUTHORS hinzugefügt
* Option `-Dall` zum Ausgeben aller Traces bei fehlgeschlagenen Tests
* Optimierte Auswertung von Namen, die Namen enthalten, Einstellung `MaxNameChainLength`
* Viele CI-Verbesserungen, um endlich einen „komplett grünen“, einigermaßen schnellen Test zu erhalten
* Aktualisierung der Richtlinien für Agenten

## Version 0.9.20 "Corpus" - Polynome und algebraische Ausdrücke

Diese Version konzentriert sich auf die Unterstützung von Polynomen,
Nullstellensuche und algebraischen Ausdrücken sowie darauf, die Auswertung
algebraischer Ausdrücke näher an den algebraischen Modus des HP50G anzugleichen,
d. h. `'` so zu behandeln, wie der HP50G einen Ausdruck in Backquotes oder einen
im algebraischen Modus eingegebenen Ausdruck behandelt.

### Neue Funktionen

* Befehl `LU` zur LU-Zerlegung von Matrizen
* Befehle `REF`, `RREF` und `RREFP`, um Matrizen auf Zeilenstufenform zu bringen
* Befehl `Order` zum Umordnen der Variablen im aktuellen Verzeichnis
* Befehle `PEval`, `PRoot` und `Zeros` für Polynome und Ausdrücke
* Befehle `Unique` und `QuickUnique`, um nur eindeutige Werte einer Liste zu behalten
* Befehle `DEPND` und `INDEP` zum Festlegen der abhängigen/unabhängigen Variablen
* `xlib` und `constants` werden implizit über ihren Namen erkannt, z. B. `c` oder `Dedicace`
* Flags zur Steuerung dessen, `AutomaticConstants` und `AutomaticXLibs`
* Groß-/Kleinschreibung von Symbolen bleibt bei vorhandenen Variablen erhalten
* Anlegen von Symbolen, die eingebauten Namen entsprechen, mit dem Präfix `Ⓥ`, z. B. `ⓋHelp`
* Wertvergleich für `Sort` oder `Unique` funktioniert jetzt mit Ausdrücken
* Vereinfachung klammert jetzt gemeinsame Faktoren aus, z. B. `A*X+B*X`
* Stammfunktion und Ableitung eines Polynoms
* Mehrere neue Konstanten aus dem Konstantenkatalog des R47
* Hyperbolische Sekansfunktionen `sech`, `csch`, `coth` und ihre Umkehrfunktionen
* `CrDir` akzeptiert jetzt eine Liste, um mehrere Verzeichnisse anzulegen

### Fehlerbehebungen

* Absturz im Löser bei einem Fehler in der Auswertung eines Zwischenschritts
* Korrekte Klammerung von `'sin(x+1)'` in der Textdarstellung
* Gelegentlicher `object_error` in `as_text()` im Simulator
* Absturz in `IFT` / `IFTE` bei ungültiger Eingabe
* Unterscheidung zwischen Ausdrücken und RPL-Programmen bei der Auswertung
* Absturz bei Quotienten- oder Dezimalumwandlungen mit fehlerhafter Eingabe
* `0+ⅈ` wurde fälschlich als `0ⅈ` geparst
* Negieren von `0` zeigt nicht mehr `-0` an
* Fehlerhaftes Mischen von Bereichen und unsicheren Zahlen ist nicht mehr möglich
* Division eines Polynoms durch eine Zahl dividiert jetzt auch die konstanten Terme
* Ausdrücke mit nur einem Term werden beim Testen von Gleichungen korrekt aufgeteilt
* Korrektur einer Race Condition im Simulator beim Laden der Tastenbelegung
* `STO` überschreibt ein Verzeichnis nicht mehr mit einem Wert, der kein Verzeichnis ist
* `Purge` löscht keine nicht leeren Verzeichnisse mehr, dafür ist jetzt `PGDir` nötig
* Die Unsicherheit der Konstanten `RAr` war fälschlich auf 0 gesetzt
* Vertauschen der Tastenbelegungen „legacy“ und „42k“ im Simulator

### Verbesserungen

* Rein imaginäre Werte wie `0+3ⅈ` werden jetzt als `3ⅈ` dargestellt
* Der Befehl `LNAME` liefert in algebraischen Ausdrücken jetzt eine Liste
* `Σ`, `∏`, `∂` und `∫`, `COMB` und `PERM` werden jetzt wie beim HP50G teilweise ausgewertet
* Überarbeitete Erkennung symbolischer Argumente in Funktionen für bessere Skalierbarkeit
* Überarbeitete Erkennung algebraischer Funktionen für bessere Skalierbarkeit
* Meldung, wenn `ui_refresh()` wegen einer internen Race Condition zu lange dauert
* Im Mehrgleichungslöser wird die Eingabe bei einem falschen Wert nicht mehr verworfen
* Schneller Abbruch beim Parsen leerer Befehle
* Rundung bei `→ℚ` berücksichtigt die angezeigte Genauigkeit genauer
* Interne Faktorisierung mit Quadratwurzeln und Brüchen `to_sqrt`, verwendet in `PRoot`
* Interne Quadratwurzel für Ganzzahlen und Brüche, verwendet bei der Vereinfachung
* Neuordnung des Polynommenüs, damit nützliche Funktionen auf der ersten Ebene liegen
* Plot-Befehle akzeptieren Polynome und Ausdrücke mit Tag
* In `complex::make` wird der Imaginärteil nicht mehr standardmäßig auf 1 gesetzt (fehleranfällig)
* Optimierung des Falls ganzzahliger Potenzen bei Bereichsobjekten
* Nullerkennung für Ausdrücke und Polynome bei Vereinfachungen
* Makefiles geben bei `make compare` keine verwirrenden `mv`-Ausgaben mehr aus
* Neue Funktion `stack_buffer` in der Laufzeitumgebung, um mehrere Erweiterungen auf dem Stack zu halten
* Tests für `ISOL` mit den Funktionen `sec`, `csc`, `cot` hinzugefügt
* Zusammenführung der Projektrichtlinien in `AGENTS.md`
* Vereinfachte Steuerung der Signaltöne im Simulator: `-N` unterdrückt Töne, `-n` stellt sie wieder her
* Aktualisierter Implementierungsstand
* Aktualisierte Dokumentation zu den neuen Möglichkeiten von `PGDIR`, `STO` und `RCL`
* Interne Funktion zum Vertauschen beliebiger Stack-Ebenen
* Aktualisierte Manpage
* Instrumentierung kompatibel mit recorder_scope für GC und verfügbaren Speicher
* Schnellere Anzeige der Menüs für Konstanten, Gleichungen und Bibliothek


## Version 0.9.19 "Spirit" - Mehr Konstanten, mehr freier Platz

Diese Version enthält mehr Änderungen als üblich, die meisten davon, um Platz für
weitere Konstanten zu schaffen. Als Nebeneffekt haben wir auf dem DM42 viel
zusätzlichen Platz gewonnen, was reichlich Spielraum für künftige Entwicklungen
lässt. Andererseits kann dies unerwartete Fehler verursachen. Wer DB48x auf einem
DM42 betreibt, sollte bitte auf Ungewöhnliches achten und es melden.

### Neue Funktionen

* Hierarchische Konstantenbibliothek mit astronomischen Daten der Planeten
* fonts: Astronomiebezogene und einige weitere Glyphen hinzugefügt
* simulator: RPL-Auswertung mit -e, um den Rechner vorab zu laden
* simulator: RPL-Konsolenauswertung mit -E (Ausgabe auf der Konsole)
* simulator: RPL-Auswertung aus einer Datei mit -f und -F
* simulator: Headless-Modus mit -H (ohne sichtbares Fenster)
* simulator: Bildschirmaufnahme mit -C für Skripte
* simulator: Fenstergeometrie bleibt zwischen Läufen erhalten
* simulator: Zustand des Rechners bleibt beim Beenden erhalten
* ui: Verbessertes Verhalten der Taste EEX (springt zum Exponenten)
* variables: Speichern und Abrufen über Pfade
* GCD (größter gemeinsamer Teiler) und LCM (kleinstes gemeinsames Vielfaches)
* Befehl Quote
* EXIT während der Bearbeitung löscht das Menü

### Fehlerbehebungen

* variables: Speicherbeschädigung beim Ersetzen eines Objekts durch ein Teilobjekt
* Korrektur eines Parse-Fehlers, durch den .48k-Tastenbelegungen nach „@“ nur teilweise geladen wurden
* arrays: Tags von Array und Index in `get` und `put` entfernen
* solver: Verbesserte Genauigkeit des Lösers im Modus Std
* constants: Korrektur der Standardunsicherheit mehrerer Konstanten.
* constants: Korrektur der relativen Unsicherheit der Tau-Masse.
* Simulatoren erhalten die richtige Hilfedatei (getrennte .qrc-Dateien)
* Leeres Menü beim Betreten eines leeren Verzeichnisses im einzeiligen Modus anzeigen
* Dezimal-/Bruchumwandlungen für Arrays mit Namen akzeptieren
* `Demo.48s` kann nach dem ersten Lauf auf dem DM42 neu geladen werden
* Fehlermeldungen beim Laden von Dateien werden korrekt angezeigt
* ui: `-` wird bei Verwendung von CHS in einem Ausdruck wie `5-3` nicht mehr entfernt.
* bignum: Übrig gebliebene printf-Anweisung entfernt
* menu: `CustomMenu` wird aktualisiert, wenn es während der Anzeige geändert wird
* simulator: Race Condition im Befehl Einfügen behoben
* ci: Android-AABs unter `android/` aufbewahren
* ci: Windows-Simulator für db50x aus dem richtigen Pfad paketieren
* wasm: Recorder und Host-Werkzeuge korrekt initialisieren
* ci: libsystre in der Windows-Paketierung verwenden
* doc: Beschreibung der Simulator-Option -m korrigiert
* ids: Aliasnamen für EquationValue und XLibValue korrigiert
* menus: Fälschlich als nicht implementiert markierte Menüeinträge angebunden
* Hilfethemen für verschiedene Konstanten / Konstantengruppen korrigiert

### Verbesserungen

* fw: Alle C-/C++-Strings beim DM42 in den QSPI verschoben (spart >80K Flash)
* tests: `LSHIFT, I` zur besseren Lesbarkeit durch `ID_ConstantsMenu` ersetzt
* tests: Tests von cstlib / eqlib laufen über den ersten Fehler hinaus weiter
* tests: `STD` statt `12 SIG` verwenden
* tests: Nach der Testsuite keine Zustandsdatei speichern
* Keine Speicherverschwendung beim Umwandeln von `<<`, `>>` und `->`
* Verbesserter Neubau bei QSPI-CRC-Abweichung
* `make TAR_EXTRA_FILES= install` ermöglicht, nur die Binärdateien zu installieren
* makefile: Listing-Dateien wie in den alten Makefiles erzeugen
* makefile: Ziele für Bildvergleiche wie im alten Makefile hinzugefügt
* makefile: Überflüssige / in Pfaden vermieden
* makefile: DB48X_VERSION über die Befehlszeile übergeben
* debug: debug_printf verwendet alle 12 Zeilen
* commands: Mikrooptimierung durch Ausklammern des Tests cmp == 0
* chuck: Befehl CHUCK für reproduzierbare Builds optional gemacht
* install: Variablen `DISK_NAME` zur Angabe des Datenträgernamens hinzugefügt
* ui: Vereinfachte Anzeige der Alpha- und Benutzermodus-Anzeigen
* doc: Informationen zum Starten von Fedora unter WSL hinzugefügt
* ui: Tippfehler in einem Kommentar korrigiert
* doc: LEGAL-NOTICE zur Altersprüfung allgemeiner formuliert
* chore(ci): Paketversionen angehoben
* doc: Pasquale Pigazzini als Autor hinzugefügt
* solver: Compilerwarnung zu signed/unsigned behoben
* library: Kommentar korrigiert und doppelten Eintrag entfernt
* commands: Alias `Γ` für `Gamma` hinzugefügt
* menus: Menü „parts“ aktualisiert und neu geordnet
* locals: Falsche Argumentanzahl in algebraischen Funktionsaufrufen erkennen
* locals: Als Argument übergebene algebraische Ausdrücke nicht auswerten
* version: Copyright-Jahr auf 2026 aktualisiert
* parser: `,` als Trennzeichen in algebraischen Funktionsaufrufen akzeptiert
* Konstantenmenü aus Effizienzgründen neu geordnet


## Version 0.9.18 „Chuck“ – Erfolg beginnt im Inneren

Diese Version enthält eine Reihe von Verbesserungen unter der Haube, die den
Betreuern auf lange Sicht die Arbeit erleichtern.

### Neue Funktionen

* Befehl `Chuck` implementiert
* `xq` erkennt bei der Vereinfachung mehr Muster
* Menüs werden in der Hilfedatei aufgelistet
* Unterstützung für Tabellen in der Hilfedatei
* Einstellung `ListRecursionDepth` für `map`, `reduce`, `filter`

### Fehlerbehebungen

* Option `-fsanitize` unter macOS entfernt (hängt unter macOS 26.4)
* Falsche Auswertung von Konstanten bei der Vereinfachung behoben

### Verbesserungen

* Wechsel zum Build-System make-it-quick
* Gemeinsamer plattformübergreifender Code für die Zwischenablage
* Automatisierter Build der Versionen
* Muster für die Benennung von Variablen in Ausdrücken in einen Namespace verschoben
* Verbesserte Anweisungen für KI-Agenten
* GitHub Actions repariert
* Verbessertes Umverteilen im Löser um Singularitäten und Fehler herum
* Pfad für grep-Tests bei fehlgeschlagenem Beispieltest korrigiert

## Version 0.9.17 - Rationale Näherung, Indizierung, Android-Korrekturen

Diese inkrementelle Version bringt neue Funktionen und behebt eine Reihe von Fehlern.

### Neue Funktionen

* Befehl `→Qπ` zur rationalen Näherung mit π, √n, ln(n) und e hinzugefügt
* `→ℚ` und `→Qπ` auf Zahlen in Ausdrücken anwenden
* Unterstützung der Indizierung von Arrays/Listen in algebraischen Ausdrücken, z. B. `'L(1)'`
* `Store` / `Copy` nach `L(1)` möglich
* „Echte“ Befehle `ConstantName` und `ConstantValue` hinzugefügt

### Fehlerbehebungen

* Klammern um Exponenten in der grafischen Darstellung von `'(a+b)^(c+d)'` korrigiert
* Beschriftung von `ToRelativeUncertainty` korrigiert: `→RelRnd` statt `→RelUnc`
* Zuordnung des Befehlsalias `RNrm` korrigiert
* Verbessertes Parsen der impliziten Multiplikation in einer Reihe von Grenzfällen
* `utf8_next` bei Datenmüll nach ASCII-Zeichen korrigiert
* Fehler wegen nicht aufgelöster Symbole mit gcc/emcc im WASM-Build behoben
* Systemzustand unter Android speichern, wenn die App angehalten oder ausgeblendet wird
* Sicherstellen, dass die Hilferessourcen unter Android zur Laufzeit extrahiert und verfügbar sind
* Bildtests im Test-Framework wiederhergestellt
* Veraltete Testbilder aktualisiert
* Fehler beim Speichern von Referenzdateien in Tests werden gemeldet
* Stack-Beschädigung / Absturz beim Parsen eines fehlerhaften Hilfeindex vermieden
* Berechnung von `DFC(2.3)` korrigiert
* Absturz durch Nullzeiger bei fehlschlagendem Mehrgleichungslöser behoben


### Erweiterungen

* Verhalten von `→ℚ` und `→Qπ` an die Einstellung FIX/SCI/ENG gebunden (wie bei HP)
* Kleine Optimierung für `program::run`
* Etwa 3,4K RAM auf echten Geräten eingespart
* Schnellere Testläufe bei gleichzeitig längerer Standard-Wartezeit für mehr Stabilität
* Bereinigung und Ergänzung der Dokumentation, mehr RPL-Beispiele
* Klare Fehlermeldung beim Build, wenn ein Hilfethema 80 Zeichen überschreitet
* Demo für die Verwendung interaktiver Menüs hinzugefügt
* Überflüssige Argumentprüfung wegoptimiert
* Dokumentation für DCF und DCF2F


## Version 0.9.16 - Faktorisierung, Genauigkeit und Dokumentation

Diese Version bringt Funktionen für Primzahlen und Faktorisierung, verbessert die
numerische Genauigkeit und erweitert die Dokumentation für Simulator und
Benutzer.

### Neue Funktionen

* Befehle `IsPrime`, `Factors`, `PrevPrime` und `NextPrime` hinzugefügt
* Einstellungen `MaxFactorsBits` und `MaxFactorIterations` für die Faktorisierung
* Befehl `TRIGSIN` zum Umschreiben mit dem trigonometrischen Pythagoras
* Unix-Manpage und Simulator-Dokumentation hinzugefügt
* Recorder-Ausgabe im Simulator auf `F16`; Demo-Wiedergabe auf `F13`-`F15` verschoben
* Navigationspfeile in `SHOW` zeichnen
* `CR/LF`-Zeilenenden beim Lesen von Windows-Dateien akzeptieren
* Tastaturzugangswege zu Befehlen in der Hilfe anzeigen

### Fehlerbehebungen

* Genauigkeitsverlust von `expm1` bei kleinen Argumenten behoben, auch bei komplexen Werten
* Genauigkeitsverlust von `ln1p` bei kleinen Argumenten behoben
* Shift-Verhalten nach vorübergehendem Alpha korrigiert, Shift/Doppel-Shift für vorübergehendes Alpha unterstützt
* `show_x` und `show_y` beim Verlassen von `SHOW` zurücksetzen
* Sicherstellen, dass der Simulator bei Bedarf das Verzeichnis `screens` anlegt
* Regression bei einer Optimierung für Unendlich in der Arithmetik behoben
* Fehlende Prüfungen auf Nullzeiger im Faktorisierungscode ergänzt
* `^` wie beim HP50G als rechtsassoziativ behandeln

### Erweiterungen

* Überarbeiteter und optimierter Codepfad für die dezimale Faktorisierung, mit erweiterten Tests
* Unterstützung der Umwandlung in `float` und `double` im Algebra-Code
* Aktualisierung auf recorder v1.2.3
* Aktualisierungen der Dokumentation (Verweis auf DeepWiki, Aktualisierung des rechtlichen Hinweises)
* Build-Vorbereitung für die anstehende Integration von make-it-quick
* Mehrere neue Autoren im Team begrüßt, siehe Datei AUTHORS
* LEGAL-NOTICE.md zur Einhaltung der Gesetze von Kalifornien und Colorado hinzugefügt
* Menüeinträge für `hypot` und `atan2` hinzugefügt

## Version 0.9.15 "Myriam" - GitHub-Automatisierung, Portabilität

Diese Version konzentrierte sich auf die Automatisierung mit GitHub und GitLab

### Neue Funktionen

* GitHub-Automatisierung baut automatisch verschiedene Pakete
* Vorbereitung der GitLab-Automatisierung (noch weitgehend ungetestet)
* Windows-Simulator
* Android-Paket
* WebAssembly-Anwendung (WASM) hat jetzt Hilfe- und Konfigurationsdateien
* DM42n-Build (unterscheidet sich vom DM32 nur in den Hilfedateien)
* Dockerfile zur Erstellung eines Containers mit dem Simulator
* `ρ` im `RangesMenu` hinzugefügt
* Einheiten beim Erzeugen eines Bereichs aus Komponenten akzeptieren
* Befehl `Range→` hinzugefügt, der Bereiche mit Einheiten zerlegt

### Fehlerbehebungen

* Tippfehler in einigen eingebauten Konstanten korrigiert
* Rechtschreib- und Grammatikkorrekturen in der Dokumentation
* Build-Fehler für wasm durch Verwendung von `source`, einer reinen `bash`-Syntax
* WebAssembly-Anwendung belegt nicht mehr 100 % CPU
* Der Simulator kann jetzt aus jedem Verzeichnis gestartet werden
* Der macOS-Simulator startet korrekt aus dem Finder oder dem Dock
* Portabilitätskorrekturen in der DMCP-Emulation
* Das Menü Settings wird nach `ResetModes` jetzt korrekt aktualisiert
* Pfeiltasten mit doppeltem Shift korrigiert
* Hilfe für `Swap`, `Negate` und `Cycle` wird korrekt angezeigt
* Reihenfolge auf dem Stack bei `Explode` auf einen Bereichswert korrigiert
* Fehlerbehebungen im Android-Build

### Erweiterungen

* osx-Programm in launch.json hinzugefügt
* Der Simulator überschreibt Konfigurationsdateien standardmäßig nicht mehr
* Builds mit `gcc` aktivieren jetzt mehr Warnungen
* Vereinfachte Shift-Logik


## Version 0.9.14 „Latran“ – Vorbereitung für Android

Dies ist eine sehr kleine Version mit Fehlerbehebungen, vor allem für Android

### Neue Funktionen

* Der Bildschirm wird beim Rendern aktualisiert, wenn `PICT` gesetzt ist

### Fehlerbehebungen

* `Wait` funktioniert im Simulator jetzt auch für Zeiten über 1 Sekunde
* `→%Range`, `→∆Range` und `Range→` verwenden jetzt die angezeigten Werte
* Regression aus 0.9.13: Übrig gebliebener Eingabewert nach einem Fehler beim Plotten

### Verbesserungen

* Teilweise funktionierender Android-Build


## Version 0.9.13 "Saints" - TruthPlot, Farben und Fehlerbehebungen

Diese Version konzentriert sich auf Grafik und einige von Benutzern gemeldete Fehler

### Neue Funktionen

* `bins` berechnet Häufigkeitsklassen aus Statistikdaten
* `Res` legt die Auflösung beim Plotten fest
* `HistogramPlot` zeichnet ein Histogramm (Häufigkeitsdiagramm) aus einem Array
* `HSV` erzeugt ein Farbmuster aus Farbton, Sättigung und Hellwert
* `Color` erzeugt ein Farbmuster aus einem Objekt, einschließlich Namen
* `TruthPlot` zeichnet einen Wahrheitswert-Plot mit Graustufen- und Farboptionen
* Neues Demo `XYPlots` zur Veranschaulichung von Varianten von `TruthPlot`

### Fehlerbehebungen

* Bildschirm in `Show` aktualisieren, wenn `Pict` gesetzt ist
* Absturz in `Date+` beim Addieren ungültiger Daten behoben
* `UserModeMenu` und Statusanzeige werden beim Wechsel des Benutzermodus korrekt aktualisiert
* Die Operation `STO` funktioniert jetzt sinnvoll mit Flags
* Seltener Absturz beim Start behoben, wenn Tests im Debugger liefen
* Schrift-Cache bei geänderten Einstellungen invalidieren (insbesondere `FixedWidthDigits`)
* Vorübergehende Validierungsfehler bei `Input` nach Fehlern im Texteditor behoben
* Zwei überzählige Klammern in der Dokumentation der Einstellungen entfernt

### Verbesserungen

* Vorübergehendes Alpha bewahrt jetzt den bestehenden Alpha-/Kleinbuchstabenmodus
* Abhängigkeit vom externen Werkzeug `crc32` entfernt, jetzt mit lokaler Implementierung
* Abhängigkeit von `tac` entfernt, ersetzt durch `tail -r`
* Gerenderte Grafiken bleiben bei automatischer Abschaltung erhalten
* Vorübergehende Build-Fehler bei fehlendem Hilfeverzeichnis vermieden
* Dokumentation für `ResetModes` und Anwendungsbeispiel für `Modes` hinzugefügt
* Negative Daten werden jetzt als `BC` statt mit Minuszeichen angezeigt


## Version 0.9.12 „Alive“ – Zurück im aktiven Dienst

Diese Version konzentriert sich auf Verbesserungen am Simulator, Fehlerbehebungen
und erweiterte mathematische Funktionen und markiert die Rückkehr zu aktiver
Entwicklung und Pflege nach der Pause, die durch den Umzug von Christophe de
Dinechin bedingt war.

### Neue Funktionen

* Verbesserte trigonometrische Funktionen mit exakter Winkelreduktion, wo möglich
* Verbesserte Grafik im Simulator durch Glättung der Ausgabe beim Skalieren

### Fehlerbehebungen

* Umrechnung der Julianischen Tageszahl mit negativen gregorianischen Jahren
* Absturz in der Funktion `lgamma` auf den Plattformen DM32 / DM42n behoben
* Problem mit undefiniertem Symbol in WASM-Builds behoben
* Plattformspezifische Kompilierfehler unter Android behoben
* Falsche Vereinfachung bei der Funktion `sqrt` behoben
* Anzeige der Prüfsumme im Info-Fenster behoben
* Hängen beim Lesen von CSV-Dateien mit Einheitenobjekten behoben
* Mittelwert und Standardabweichung in unsicheren Zahlen werden nicht mehr vertauscht
* Möglichen Nullzeigerzugriff in mehreren Statistikfunktionen vermieden

### Verbesserungen

* Der Simulator behält beim Ändern der Größe jetzt ein festes Seitenverhältnis bei
* Der Simulator lässt sich jetzt fehlerfrei mit Qt5 bauen
* 2 neue Tests für die Umrechnung der Julianischen Tageszahl hinzugefügt
* Copyright-Jahr in der About-Meldung aktualisiert
* Verbesserte Beschreibung der Befehle zur „Julianischen Tageszahl“ in der Dokumentation
* Verbessertes Build-System, das unter Arch Linux qmake6 wählt
* Schreibweise `→Num` im Kompatibilitätsmodus anzeigen
* Liste AUTHORS aktualisiert
* Dokumentation der newRPL-Befehle UDEFINE und UPURGE entfernt
* Verbesserter Abschnitt zum Implementierungsstand in der Dokumentation

## Version 0.9.11 „Prayer“ – Unsichere Zahlen

Diese Version implementiert Arithmetik und Grundfunktionen für unsichere Zahlen.
Die Unsicherheit wird mittels quadratischer Überlagerung fortgepflanzt, ähnlich
wie bei OpenRPNCalc, mit einer Verallgemeinerung für korrelierte Variablen.

### Neue Funktionen

* Arithmetik und Grundfunktionen für unsichere Zahlen
* Unterstützung komplexwertiger Einheitenobjekte, z. B. `5+3ⅈ Ω`
* Unterstützung bereichswertiger Einheitenobjekte, z. B. `1…3 Ω`
* Unterstützung arithmetischer Operationen mit Unendlich, z. B. `∞ 42 +`
* Befehle zum Erzeugen mathematischer Konstanten (π, ℮, ∞ und −∞)
* Parsen und Bearbeiten von Bereichen mit Unendlichkeiten
* Unendlichkeiten in `→Range` und Varianten akzeptieren
* Vergleich unendlicher und endlicher Werte
* Befehle für Vereinigung und Schnittmenge von Bereichen
* Operationen zum Bilden von Bereichen und unsicheren Zahlen aus Komponenten
* Ableitung für `erf` und `erfc` hinzugefügt

### Fehlerbehebungen

* Nach Fehlern bei Bereichen bleiben keine fehlerhaften Ausdrücke zurück
* Flag `InfinityError` bei der Erkennung einer Division durch null in Bereichen beachten
* Absturz durch Ablegen eines Nullzeigers nach einem Fehler bei der Auswertung von Einheiten vermieden
* Falsche Fehlermeldung über inkonsistente Einheiten durch Datumsberechnungen vermieden
* Nullzeigerschutz im variadischen `list::make` behebt einen Absturz

### Verbesserungen

* Schnellerer Fehlerausstieg bei arithmetischen Operationen
* Unsichere Zahlen werden als `110±σ15` statt `110±15σ` dargestellt
* `−` als gültige Eingabe in Konstanten akzeptieren (für `−∞`)
* Leistungsdaten für das iPhone 16 erfasst
* Schreibweise im `RangeMenu` zu `→σRange` geändert
* `ASSERT` für innere Prüfungen auf Division durch null verwenden (toten Code entfernt)


## Version 0.9.10 „Best“ – Bereiche und Dokumentation

Diese Version ist vor allem eine Verfeinerung der Bereiche und eine Aktualisierung
der Dokumentation.

### Neue Funktionen

* Unendliche Bereiche immer in Bereichsschreibweise anzeigen
* Konstante für `-∞` hinzugefügt
* Unterstützung von Bereichen in `Explode` / `Obj→`
* Unterstützung von Delta- und Prozent-Bereichen in `ToDecimal`
* `Copy` kann jetzt eine lokale Variable oder Einstellung zum Ziel haben
* Unterstützung von `True` und `False` in `→Num`

### Fehlerbehebungen

* `log` durch `ln` ersetzt, `log` ist jetzt der Zehnerlogarithmus
* Prüfung auf Division durch null in Bereichen
* Implementierung der trigonometrischen Funktionen für Bereiche korrigiert
* Falscher Befehl beim Alias `%T` korrigiert (sollte `%Total` sein)
* Hilfe für `log10` und `ln` angepasst
* Ablegen eines Nullzeigers auf dem Stack bei einem Fehler in der Auswertung von Konstanten vermieden
* Fehlendes Zeichen `Ⓒ` in der Unsicherheit von `Epl` ergänzt
* Auswertung von Konstanten, die auf `this` verwies, nachdem es verschoben worden sein konnte, korrigiert
* Fehlendes aktuelles Verzeichnis in `Purge` wird gemeldet
* Fehler beim Löschen ungültiger Objekte in `Purge` und `PurgeAll` werden gemeldet
* `ClearThingsMenu` in Tests vermieden, die Taste entspricht im Editor dem Löschen nach rechts

### Verbesserungen

* keyboard: Layout um das Zeichen `σ` ergänzt
* Datei `state/Test.48S` entfernt, sie ist nicht mehr relevant
* Fall `constant` zu `object::is_negative` hinzugefügt
* `DATE-` als Alias für `DDAYS` hinzugefügt
* `PgAll` als Alias für `PurgeAll` hinzugefügt
* Systematischeres Löschen von Umgebung und Variablen zwischen Tests
* Prüfung in der Testsuite, dass spezielle Variablen tatsächlich gelöscht wurden
* Liste der Autoren aktualisiert
* Dokumentation für `PPAR` nach `plot.md` verschoben
* Datumsumrechnungen bei der Auswertung von Konstanten vermieden
* Schnellere und bessere Anzeige von Konstantenwerten in Menüs
* `launch.json` und `tasks.json` als von Cursor erzeugte Build-Konfiguration hinzugefügt
* Zu Testbeginn wird ein Befehl `START_TEST` gesendet und die simulierte Batterie aktualisiert
* Cursor-gestützte Prüfung fehlender Befehlsdokumentation
* Cursor-gestützte Erstellung von Inhalten im Schnelleinstieg
* Cursor-gestützte Verbesserung von Grammatik und Rechtschreibung
* Dokumentation und Beispiele für die Varianten von `Blank`
* Dokumentation und Beispiele für `Gray` und `RGB`
* Dokumentation und Beispiele für `PMIN`, `PMAX`, `XRNG`, `YRNG`
* Dokumentation und Beispiele für `Eq` und Gleichungen
* Beispiele für die Befehle Listensumme, Listenprodukt und Listendifferenz hinzugefügt

## Version 0.9.9 „Headrest“ – Bereiche

Diese Version führt vier Bereichstypen zum Rechnen mit Bereichen ein und behebt
schwere grafische Regressionen, die von der Testsuite unentdeckt geblieben waren.

### Neue Funktionen

* Drei Bereichstypen, genannt _Intervall_ (`1…3`), _Delta-Bereich_ (`2±1`) und
  _Prozent-Bereich_ (`2±50%`), für die Arithmetik und die meisten Operationen
