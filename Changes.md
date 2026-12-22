# Änderungen vom 21.12.2026

Zusammenfassung: Das Projekt erfüllt jetzt die Lizenz LGPL-3.0 für eine
öffentliche Weitergabe. Die Web-App ist halb so groß, das Pages-Repository
behält nur noch die aktuelle Version. Die eigene Historie ist bereinigt und
ohne private E-Mail-Adresse auf GitHub veröffentlicht.

E-Mail-Schutz in Git und bei GitHub eingeschaltet (Abschnitt 6). Die
Web-App kann jetzt ausschalten sowie Zustände sichern, laden, exportieren und
importieren (Abschnitt 7). Nachträge dazu: Die Eingabezeile wird
mitgesichert, das Fenster „Sicherung“ kann Dateien laden, und ein Import aus
der offiziellen App oder eine fehlerhafte Datei überschreibt keinen Zustand
mehr.

Erstmals gepusht: Quellcode in den neuen Fork `williwusel/db48x`, Branch
`DB48xWIS`. Die Web-App läuft öffentlich unter
`https://williwusel.github.io/db50x-pwa/`.

| Commit     | Inhalt                                                      |
| ---------- | ----------------------------------------------------------- |
| `2c3b05af` | Lizenzhinweise für die veränderte Fassung                   |
| `4e53ac3d` | pwa: Lizenzseite, Quellcode-Link und Veröffentlichung ohne Historie |
| `f5c42c71` | pwa: WebAssembly-Datei von 17 auf 9 MB verkleinern          |
| `7c500ff5` | pwa: Commit-Verweise nach dem Bereinigen der Historie aktualisieren |
| `f7a76095` | wasm: Ausschalten anzeigen, Zustände sichern, laden, exportieren |
| `0da0a59b` | wasm: Im ausgeschalteten Zustand nur mit EXIT einschalten   |
| `88d19b4b` | wasm: Eingabezeile sichern, Zustände im Fenster Sicherung laden |
| `0c13724b` | wasm: Import unter eigenem Namen, Ladefehler ohne Datenverlust |
| `cae0d93f` | Changes.md: Arbeitsnotizen zu den Änderungen am Fork        |
| `c8edf0a4` | pwa: Zustände mit DM42n und Mac teilen beschreiben          |
| `1e746720` | Changes.md: Dokumentation und Neubau des Simulators eintragen |
| `9b5b3297` | Changes.md: Zweiten Neubau des Simulators eintragen         |
| `a98c6002` | pwa: Bibliothek für das Lib-Menü einbetten                  |
| `4c2aeb6f` | Web-App und Simulator: 2 MB Speicher statt 100 KB           |
| `391c3989` | Web-App: Tastenschleife fehlerfest, Hilfe hält am Dateiende an |
| `4f99de0b` | Web-App: Keine Tasten mehr verlieren, Abstürze des Rechners melden |
| `780a6841` | Web-App: Protokoll für Fehler und Abstürze des Rechners |
| `140c1eaf` | file: Beim Wiederöffnen die äußere Datei nicht vergessen |
| `c86b6636` | Demo Batterie-Kopfzeile: Spannung ohne Einheit an Σ+ übergeben |
| `51a9755e` | Changes.md: Demo Batterie-Kopfzeile und data-Ordner eintragen |
| `86c203f7` | pwa: Batterie-Kopfzeile der Demo stoppen beschreiben       |
| `9df15e3c` | Changes.md: Demo-Beschreibung und Neubau der DB50X-App eintragen |
| `59c335c5` | sim: DB50X-Simulator ebenfalls mit 2 MB Speicher            |

Alle Commit-Nummern vor dem 21.12. haben sich durch das Bereinigen der
Historie geändert (Abschnitt 4). In diesem Dokument und in `pwa/IPHONE.md`
sind sie auf die neuen Nummern umgestellt.


## 1. Lizenz (LGPL-3.0)

Wer eine veränderte Fassung öffentlich anbietet, muss die Lizenztexte
mitliefern, die Urheberhinweise erhalten, deutlich auf die Änderungen
hinweisen und den Quellcode genau dieses Builds zugänglich machen.

Neu im Repository:

- `COPYING`: Text der GNU GPL v3. Die LGPL in `LICENSE.txt` baut darauf auf,
  deshalb gehören beide dazu (übernommen aus `recorder/scope/COPYING`).
- `NOTICE.md`: veränderte Fassung von DB48X v0.10.0, Zeitraum, Liste der
  Änderungen, Lizenz, Gewährleistungsausschluss, Bezug des Quellcodes.
  Englisch mit deutscher Kurzfassung.
- `THIRD-PARTY-NOTICES.md` und `licenses/Apache-2.0.txt`: Komponenten
  anderer Autoren. Wichtig: Die eingebaute Schrift Fog Sans stammt von Intel
  Clear Sans (Apache 2.0), dafür fehlte bisher der Lizenztext. Dazu Recorder
  (LGPL), DMCP-SDK (BSD), Emscripten (MIT/NCSA), musl (MIT) und libc++
  (Apache 2.0 mit LLVM-Ausnahme).
- `README.md`: Hinweis ganz oben, dass dies ein Fork ist.


## 2. Web-App: Lizenzseite und Veröffentlichung

### Lizenzseite

- `pwa/about.html.in`: Seite „Lizenz & Quellcode“ mit Version, Commit, Link
  auf den Quellcode im Fork und Anleitung zum Nachbauen.
- `pwa/build.sh` legt alle Lizenztexte als `.txt` in den Build. Die Lizenzen
  von Emscripten, musl und libc++ kommen aus der tatsächlich benutzten
  Emscripten-Version. GitHub Pages würde `.md` und Dateien ohne Endung als
  Download ausliefern, deshalb `.txt`.
- `pwa/index.html`: Link „Lizenz & Quellcode“ oben rechts im freien Streifen
  über dem Display. Er öffnet ein eigenes Fenster, weil der Rechner beim
  Verlassen der Seite seinen Zustand erst noch asynchron sichert.
- `pwa/sw.js.in`: Fehler behoben. Der Service Worker lieferte bei jeder
  Seitennavigation `index.html` aus, die Lizenzseite war also nicht
  erreichbar. Jetzt kommt die angefragte Seite aus dem Cache und nur
  ersatzweise `index.html`.

### Veröffentlichen ohne Historie

- `publish` ersetzt `main` in `db50x-pwa` durch einen einzigen Commit ohne
  Vorgänger (`git checkout --orphan`) und räumt danach mit `git gc` auf. Das
  Repository wächst so nicht mehr mit jedem Build.
- `publish` bricht bei nicht committeten Änderungen ab, denn ein
  veröffentlichter Build muss einem abrufbaren Commit entsprechen. Builds mit
  `-dirty` sind auf der Lizenzseite markiert.
- Neu `pwa/build.sh push`: lädt zuerst den Quell-Commit in den Fork
  (`SOURCE_REPO`, Branch `SOURCE_BRANCH`) und danach die App mit `--force`.
- `pwa/IPHONE.md`: neuer Abschnitt „Lizenz“. Der Satz „Das Projekt wird
  nirgends gepusht“ ist entfallen.


## 3. WebAssembly-Datei verkleinert

`db50x.wasm` schrumpft von 17,0 auf 8,6 MB, komprimiert von 6,1 auf 2,1 MB.

- Ursache: Beim Linken fehlte jede Optimierungsstufe. `emcc` linkte daher mit
  `-O0`, ließ `wasm-opt` weg, und der unoptimierte `ASYNCIFY`-Code war sehr
  groß (11,5 MB Code). Jetzt `-O2`, einstellbar über `WASM_LINK_OPT`. `-Os`
  war nur 0,1 MB kleiner, komprimiert aber größer.
- Eingebettet werden nur noch `help/db50x.md`, `help/db50x.idx`,
  `help/shifts.bmp` und `help/img/`. Entfallen sind die DB48X-Hilfe
  (1,3 MB), PNG-Dateien, die der Rechner nicht anzeigen kann, und
  `.DS_Store`.
- Geprüft in Chrome (headless, lokal und später online): Start,
  `1 ENTER 2 +` ergibt 3, deutsche Hilfe per langem Druck, Lizenzseite über
  den Service Worker.


## 4. Historie bereinigt

Umgeschrieben mit `git filter-branch`, nur der Bereich
`origin/stable..DB48xWIS`. `stable` und die Historie von DB48X sind
unverändert (`5d5a638a`).

- E-Mail-Adresse in allen eigenen Commits (Autor, Committer, Signed-off-by)
  ersetzt durch `56167826+williwusel@users.noreply.github.com`. Diese Adresse
  ist jetzt auch global in Git eingestellt (`git config --global`) und gilt
  damit für alle Projekte.
- Aus der ganzen eigenen Historie entfernt: `.npp-md-preview.html` (3,3 MB),
  alle `.gradle`-Ordner, `help/left-shift.png` und `sim/help/img.qrc` (beide
  werden beim Bauen erzeugt, jetzt in `.gitignore`), die nicht mehr
  anwendbaren `tools/help-lang.patch` und `tools/makefile-doc-de.patch`.
- Der Commit „dmcp commit“ enthielt nur `.gradle` und ist entfallen. Aus 18
  eigenen Commits wurden 17, mit dem Korrektur-Commit `7c500ff5` sind es
  jetzt 18.
- Endstand geprüft: gleich wie vorher bis auf die entfernten Dateien.
  Sicherungs-Branch, `refs/original` und Reflog danach gelöscht.


## 5. Veröffentlichung auf GitHub

- Fork `williwusel/db48x` von `c3d/db48x` angelegt, lokal als Remote `fork`.
- Anmeldung an der Kommandozeile: GitHub nimmt dort keine Kontopasswörter
  an. Gelöst mit `brew install gh` und `gh auth login`. Git nutzt jetzt
  `gh` als Anmeldehilfe.
- `pwa/build.sh push`: Branch `DB48xWIS` (`7c500ff5`) in den Fork, danach
  `db50x-pwa` mit einem Commit (`9cf2b77`) per Force-Push.
- `db50x-pwa` öffentlich gestellt, GitHub Pages auf `main`, `/ (root)`.
- Alten Branch `db50x-pwa-wis` gelöscht (alter 17-MB-Build, Commits mit der
  t-online-Adresse). Lokal aufgeräumt: `db50x-pwa/.git` belegt 2,5 MB statt
  66 MB.
- Online geprüft: alle 18 Dateien erreichbar, `db50x.wasm` mit
  `application/wasm`, App und Hilfe laufen, die Lizenzseite verweist auf den
  Commit im Fork.


## 6. Schutz der E-Mail-Adresse

### Git auf dem Mac

- Globale Git-E-Mail (`~/.gitconfig`) von der t-online-Adresse auf
  `56167826+williwusel@users.noreply.github.com` umgestellt. Sie gilt für
  alle Projekte, auch ESP32Marauder, MeshCore und
  MeshCore-Low-Power-Firmware.
- Die eigenen Einträge in `db48x` und `db50x-pwa` waren damit überflüssig und
  sind entfernt.
- Früher gemachte Commits in den anderen Projekten behalten die
  t-online-Adresse; die Einstellung wirkt nur auf neue Commits.

### GitHub (Settings → Emails)

- Eingeschaltet: „Keep my email addresses private“. Änderungen über die
  GitHub-Website (Dateien bearbeiten, Merges, Branches löschen) tragen damit
  die noreply-Adresse.
- Eingeschaltet: „Block command line pushes that expose my email“. GitHub
  lehnt Pushes mit Commits ab, die die t-online-Adresse enthalten.
- Geprüft über die GitHub-Schnittstelle: Die t-online-Adresse ist als privat
  markiert, die noreply-Adresse steht in der Liste (das tut sie nur bei
  aktivem Schutz), im öffentlichen Profil steht keine Adresse. Die
  Push-Sperre lässt sich über die Schnittstelle nicht abfragen. Ein
  Probe-Push mit der t-online-Adresse unterblieb absichtlich, weil er sie
  bei fehlender Sperre veröffentlicht hätte.

### Berechtigungen der GitHub CLI

- Für die Prüfung erhielt `gh` zusätzlich die Berechtigung `user` (Lesen und
  Ändern von Profil- und E-Mail-Einstellungen):
  `gh auth refresh -h github.com -s user`. Jetzt: `gist`, `read:org`, `repo`,
  `user`, `workflow`.
- Zurücknehmen nur dieser Berechtigung: `gh auth refresh -h github.com -r user`.
- Nach den Prüfungen wieder zurückgenommen. Jetzt: `gist`, `read:org`,
  `repo`, `workflow`. Anmeldung und `pwa/build.sh push` funktionieren weiter.
- Nicht über Settings → Applications → Authorized OAuth Apps → GitHub CLI →
  „Revoke“: Das entzieht den gesamten Zugriff, danach funktioniert auch
  `pwa/build.sh push` nicht mehr.


## 7. Web-App: Ausschalten und Zustände sichern

### Ausgangslage

- Ausschalten (gelbe Umschalttaste, EXIT) speicherte zwar den Zustand, das
  Display blieb aber unverändert. Angezeigt wurde nur der Befehlsname
  `PowerOffWithImage`. Ursache: `draw_power_off_image` war im Simulator und
  in der Web-App ein leerer Platzhalter.
- SETUP → State → Load/Save/Merge State und Load keymap taten nichts. Ursache:
  `ui_file_selector` gab in der Web-App nur `0` zurück.
- Beim automatischen Abschalten wurde nicht gespeichert.

### Umsetzung (Commit `f7a76095`, nur Code hinter `#if WASM`)

- `sim/dmcp.cpp`: Ausschalt-Bildschirm „DB50X / Switched off / State saved /
  Press EXIT to switch on“.
- `src/dmcp/main.cc`: In `power_check` wird bei jedem Ausschalten gespeichert,
  auch beim automatischen, aber nicht mitten in einem laufenden Programm.
  Neu `wasm_files_changed()`, damit JavaScript geänderte Dateien in IndexedDB
  sichert. `src/dmcp/sysmenu.cc`: Speichern aus `power_off` entfernt.
- `sim/sim-window.cpp`: Dateiauswahl auf dem Display für `state/`:
  Pfeiltasten, ENTER, 1–7, EXIT, Blättern bei mehr als 7 Dateien.
  „New file...“ fragt den Namen über das Eingabefeld des Browsers ab
  (Vorschlag `DB50X-JJJJ-MM-TT`), `.48S` wird ergänzt, Überschreiben nur nach
  Bestätigung mit ENTER.
- `pwa/index.html`: Seite „Sicherung“ (Link links oben). Sie sichert zuerst
  den aktuellen Zustand und listet dann alle Zustandsdateien mit Datum und
  Größe: Exportieren (iPhone: Teilen-Menü, sonst Download), Importieren,
  Löschen (nicht für die aktuelle Datei). Teilen und Dateiauswahl brauchen
  einen direkten Fingertipp, deshalb liegen sie auf der Seite und nicht in
  den Menüs des Rechners.
- `pwa/IPHONE.md`: neuer Abschnitt „Ausschalten, Zustände sichern und laden“.

### Fehler beim Entwickeln

- Die Namensabfrage erschien zunächst nicht. Ursache: Die Zifferntasten haben
  keine fortlaufenden Codes (7 = 19 … 9 = 21, 1 = 29 … 3 = 31). Die Prüfung
  „zwischen Taste 1 und Taste 9“ war daher nie erfüllt. Jetzt wird über eine
  Liste der Tastencodes verglichen.
- Eingebettetes JavaScript (`EM_ASM`) darf keine Kommas außerhalb von
  Klammern enthalten. Die Abfrage steckt deshalb in der Seitenfunktion
  `db50xAskName` in `index.html`.

### Tests

- Chrome (headless), lokal und online: Ausschalten und Einschalten, Save State
  unter neuem Namen, Load State mit Sicherheitsabfrage (danach wieder der
  gesicherte Stack), Export als Download, Import, Dateien und Zustand nach
  Neuladen erhalten. Das Teilen-Menü auf dem iPhone ist noch nicht getestet.
- Qt-Simulator baut fehlerfrei.
- Testsuite: erster Lauf 44 Fehlschläge in 7105 Tests, keiner durch die
  Änderungen:
  - 42 in `help` und `examples`: Im Datenordner des Simulators
    (`~/Library/Application Support/DB48X/DB48X/help`) lag nur die deutsche
    DB50X-Hilfe vom 3.11., die englische `db48x.md` fehlte. Ergänzt aus
    `help/`; danach `help` 32/32 und `examples` 1346/1346 fehlerfrei.
  - 2 in `primes` und `xq`: Zeitüberschreitungen im langen Lauf, einzeln
    wiederholt fehlerfrei.
  - Die dabei entstandenen Vergleichsbilder in `images/bad/` sind gelöscht.

### Nachtrag: Der Rechner war nie wirklich aus (Commit `0da0a59b`)

- Beobachtet: Im ausgeschalteten Zustand blieb die Statuszeile mit Uhrzeit
  über dem Ausschalt-Bild sichtbar.
- Ursache: `sys_sleep` des Simulators hob den Aus-Zustand bei jedem Ereignis
  auf, schon beim Loslassen der Taste nach dem Ausschalten. Der Rechner lief
  weiter, zeichnete nur die Statuszeile neu, und jede weitere Taste wurde
  ausgeführt.
- Behoben in `sim/dmcp.cpp` (nur Web-App): Wie auf dem Rechner weckt nur
  EXIT. Andere Tasten und Uhr-Weckrufe werden ignoriert, `STAT_OFF` bleibt
  gesetzt, damit `power_check` den Bildschirm vollständig neu aufbaut. Die
  EXIT-Taste selbst wird nicht ausgeführt.
- Getestet in Chrome: Aus-Bild ohne Statuszeile, Tasten im Aus-Zustand ohne
  Wirkung, EXIT schaltet ein, Stack erhalten, danach normales Rechnen.

### Nachtrag 2: Eingabezeile sichern, Knopf „Laden“ (Commit `88d19b4b`)

- Beobachtet auf dem iPhone: Der Stack schien beim Ausschalten nicht
  gesichert zu werden, und im Fenster „Sicherung“ ließ er sich nicht laden.
- Ursache 1: Die Zustandsdatei enthält Variablen, Stack und Einstellungen,
  aber nicht die Eingabezeile. Auf dem Rechner bleibt sie im Speicher
  erhalten, im Browser ging sie beim Neuladen verloren. Bei „4 ENTER 5“ und
  Ausschalten war danach nur die 4 da.
- Behoben in `src/dmcp/main.cc` (nur Web-App): Bei jedem Sichern wird die
  Eingabezeile in `state/.editor` geschrieben (bei leerer Eingabezeile
  gelöscht) und beim Start nach dem Zustand wiederhergestellt.
- Ursache 2: Das Fenster „Sicherung“ konnte nur exportieren, importieren und
  löschen. Laden ging nur über SETUP → State → Load State.
- Neu: Knopf „Laden“ bei jeder Datei außer der aktuellen. Nach Rückfrage
  schreibt die Seite den Namen in `state/.load` und schickt dem Rechner die
  Sondertaste 109 (`WASM_LOAD_KEY`). Der Rechner sichert zuerst den
  aktuellen Zustand in seine Datei und lädt dann die gewählte, ohne eigene
  Sicherheitsabfrage auf dem Display (`STATE_IO_REPLACE` in
  `src/dmcp/sysmenu.cc`). Die geladene Datei wird zur aktuellen
  Zustandsdatei. Eine noch offene Eingabezeile geht beim Laden verloren,
  wie bei Load State auf dem Rechner.
- `pwa/IPHONE.md` und der Hinweis im Fenster „Sicherung“ angepasst.
- Getestet in Chrome: Eingabezeile nach Ausschalten und Neuladen erhalten,
  `+` rechnet damit weiter. Andere Datei laden zeigt deren Stack und Namen
  in der Statuszeile, zurückladen bringt den vorherigen Stack wieder.
- Qt-Simulator baut fehlerfrei. Testsuite: 8445 Tests, 0 Fehlschläge.

### Nachtrag 3: Import aus der offiziellen App (Commit `0c13724b`)

- Beobachtet: Ein mit der offiziellen DB50X-App gesicherter Zustand war
  nach Import und Laden manchmal ohne Stack.
- Ursache 1: Die offizielle App sichert wie die Web-App als `DB50X.48S`.
  Der Import ersetzte damit die aktuelle Zustandsdatei, für die es keinen
  Knopf „Laden“ gibt. Beim nächsten Ausschalten oder Verlassen der App
  (auf dem iPhone schon beim Öffnen der Dateiauswahl) schrieb der Rechner
  seinen laufenden Zustand in diese Datei und überschrieb den Import. Je
  nach Reihenfolge klappte es also mal, mal nicht.
- Behoben in `pwa/index.html`: Bei gleichem Namen fragt die Seite nach
  einem anderen (Vorschlag `DB50X-JJJJ-MM-TT.48S`). Nach jedem Import bietet
  sie an, die Datei gleich zu laden.
- Ursache 2: Ließ sich eine Datei nicht laden, war der Rechner danach leer,
  und das anschließende Sichern schrieb diesen leeren Zustand in die
  bisherige Zustandsdatei.
- Behoben in `src/dmcp/main.cc`: Schlägt das Laden fehl, zeigt der Rechner
  den Fehler, lädt nach einem Tastendruck den gerade gesicherten vorherigen
  Zustand wieder und sichert nur nach Erfolg.
- Getestet in Chrome: Import von `DB50X.48S` landet als `Imp.48S`, wird
  geladen, `DB50X.48S` bleibt unverändert. Eine fehlerhafte Datei
  (`1 2 « 3`) zeigt „Unterminated“, danach ist der vorherige Stack ohne
  Fehlermeldung zurück.
- Qt-Simulator baut fehlerfrei. Testsuite: 8445 Tests, 0 Fehlschläge.

### Veröffentlicht

- Quellcode `f7a76095` in den Fork, Web-App `v0.10.0-19-gf7a76095` auf
  GitHub Pages (`db50x-pwa` weiter mit einem Commit).
- Nachtrag: Quellcode `0da0a59b` in den Fork, Web-App
  `v0.10.0-20-g0da0a59b` auf GitHub Pages. Online geprüft: Aus-Bild ohne
  Statuszeile, Tasten im Aus-Zustand ohne Wirkung, EXIT schaltet ein.
- Nachtrag 2: Quellcode `88d19b4b` in den Fork, Web-App
  `v0.10.0-21-g88d19b4b` auf GitHub Pages (Commit `d3e910e`). Online
  geprüft: Eingabezeile nach Ausschalten und Neuladen erhalten, Knopf
  „Laden“ lädt eine andere Datei samt Namen in der Statuszeile.
- Nachtrag 3: Quellcode `0c13724b` in den Fork, Web-App
  `v0.10.0-22-g0c13724b` auf GitHub Pages (Commit `e60868f`). Online
  geprüft: Import von `DB50X.48S` unter neuem Namen und gleich geladen,
  `DB50X.48S` unverändert; nach einer fehlerhaften Datei ist der vorherige
  Stack zurück.
- Auf dem iPhone bestätigt: Mit `v0.10.0-22-g0c13724b` funktioniert es.



## 8. Dokumentation und Simulator

- `Changes.md` erstmals committet (`cae0d93f`) und in den Fork gepusht.
  Vorher geprüft: Die t-online-Adresse steht nicht darin.
- `pwa/IPHONE.md`: neuer Abschnitt „Zustände mit DM42n und Mac teilen“
  (`c8edf0a4`, in den Fork gepusht). Inhalt: Die Zustandsdatei ist auf
  Web-App, DM42n und Mac-Simulator gleich. Sie enthält Variablen samt
  Unterverzeichnissen, Stack, Einstellungen und aktuelles Verzeichnis, aber
  weder die Eingabezeile noch die Tastenbelegung. Dazu eine Tabelle, wo die
  Dateien liegen und wie man sie lädt, und Hinweise zu Version, Speicher
  (Web-App und Simulator je 100 KB), Load State gegenüber Merge State und
  DB48X- gegenüber DB50X-Variante.
- Mac-Simulator komplett neu gebaut (Makefile `sim/db48x-sim-release.mak`
  und Objektdateien gelöscht). Vorher meldete `Version` noch
  „0.10.0-21-88d1Z“, weil die Nummer nur beim Erzeugen des Makefiles
  eingetragen wird. Jetzt: „0.10.0-24-c8ed“. Inhaltlich war der Simulator
  schon aktuell; die Änderungen für die Web-App betreffen ihn nicht.
- Nach dem Commit von `Changes.md` (`1e746720`) noch einmal komplett neu
  gebaut: `Version` meldet „0.10.0-25-1e74“. Jeder weitere Commit, auch
  dieser Eintrag, lässt die angezeigte Nummer wieder um einen Commit
  zurückfallen; der Code bleibt derselbe.
- Die Web-App bleibt bei `v0.10.0-22-g0c13724b`, seitdem hat sich nur
  Dokumentation geändert.
- Geklärt: Das Tools-Menü (⚙️) wählt sein Menü nach dem Objekt in Ebene 1.
  Liegt dort ein Vektor, erscheint das Vektormenü. Das ist so gewollt.



## 9. Web-App: Lib-Menü meldete „Invalid library“

- Beobachtet: Jeder Eintrag im Lib-Menü (z. B. Demo) meldete in der Web-App
  „Invalid library“.
- Ursache: Die Einträge in `config/library.csv` laden ihre Programme aus
  dem Ordner `library/` (z. B. `=/library/Demo/CountPrimes.48s`). In die
  Web-App wurden nur `config/` und die Hilfe eingebettet, `library/` fehlte.
  Das war schon im ursprünglichen Build so, nicht erst seit dem
  Verkleinern. Mac-Simulator und DM42n sind nicht betroffen, dort liegt der
  Ordner im Datenverzeichnis bzw. auf dem Rechner.
- Behoben in `pwa/build.sh`: `library/` wird mit eingebettet (488 Dateien,
  0,6 MB, `.DS_Store` ausgenommen). Alle 441 Verweise in
  `config/library.csv` zeigen auf vorhandene Dateien.
- `db50x.wasm` wächst von 8,6 auf 9,2 MB, komprimiert von 2,1 auf 2,2 MB.
- `pwa/IPHONE.md`: Abschnitt „Deutsche Hilfe“ um die eingebetteten Ordner
  ergänzt.
- Getestet in Chrome (lokal): Lib → Demo → Mathematics öffnet sich,
  CountPrimes mit 100 liefert 25.



## 10. Mehr Speicher für Web-App und Mac-Simulator

- Vorher: Web-App und Mac-Simulator (DB48X-Variante) gaben dem Rechner je
  100 KB Arbeitsspeicher.
- Jetzt je 2 MB: `memory_size = 2048` in `src/dmcp/main.cc` (nur Web-App)
  und `MEMORY=2048` in `sim/db48x.pro`. `sim/db50x.pro` (DM32-Simulator)
  nimmt den geerbten Wert mit `DEFINES-=` heraus und musste deshalb
  mitgeändert werden; dort bleiben es 500 KB.
- Die Web-App hat insgesamt 16 MB, davon belegen Programm, Hilfe und
  Bibliothek einen Teil. 2 MB Rechnerspeicher passen ohne weitere
  Einstellung.
- Mac-Simulator weiter mit anderer Größe startbar: `-m <KB>`.
- Hinweis in `pwa/IPHONE.md`: Ein Setup, das die 2 MB ausnutzt, passt nicht
  unbedingt auf den DM42n (dort `AvailableMemory` prüfen).
- Getestet: `AvailableMemory` im Simulator 2 096 172 Byte, in der Web-App
  2 095 943 Byte. In der Web-App eine Liste mit 50 000 Zahlen erzeugt.
- Mac-Simulator komplett neu gebaut. Testsuite: 8445 Tests, 0 Fehlschläge.
- Veröffentlicht zusammen mit Abschnitt 9: Quellcode `a98c6002` und
  `4c2aeb6f` in den Fork, Web-App `v0.10.0-28-g4c2aeb6f` auf GitHub Pages
  (Commit `b8c0179`). Online geprüft: `library/Demo` vorhanden,
  `AvailableMemory` 2 095 998 Byte, Bibliotheksprogramm CountPrimes mit
  100 liefert 25.



## 11. Web-App: Rechner blieb nach Hilfeseiten hängen

- Beobachtet auf dem iPhone: Nach dem Anzeigen einer Hilfeseite, geöffnet
  per langem Tastendruck, reagierten die Tasten nicht mehr. Die App musste
  hart beendet werden. Tritt bei verschiedenen Hilfeseiten gelegentlich auf.
- Nicht reproduzierbar in Chrome auf dem Mac (lokale Web-App, automatisch
  gesteuert): rund 1000 zufällige Hilfetasten, jede Taste lang gedrückt
  (1 s, alle Umschaltebenen), Hilfetasten 4 s gehalten, alle 65
  Hilfeseiten mit Tabellen, das Ende der Hilfedatei. Jede Hilfeaktion
  dauert 0,1–0,2 s. Kein Xcode, also kein iOS-Simulator.
- Gefunden in `pwa/index.html`: Eine einzige Schleife gibt die Tasten an
  den Rechner weiter und holt neue Bilder für die Anzeige. Wirft ein
  Durchlauf einen JavaScript-Fehler, plante sie sich nie wieder ein. In der
  veröffentlichten Version nachgestellt: Ein künstlicher Fehler genügt, die
  Tasten bleiben in der Warteschlange und die Anzeige steht. Das entspricht
  dem beobachteten Bild. Ob Safari auf dem iPhone tatsächlich so einen
  Fehler wirft, ist offen.
- Behoben: Die Schleife plant sich auch nach einem Fehler neu ein
  (`try`/`finally`). Das Zeichnen gibt das Bild vor dem Zeichnen frei, damit
  ein Fehler dabei spätere Bilder nicht blockiert. Abgefangene Fehler
  erscheinen 15 Sekunden lang über dem Display („Fehler (Tastenschleife):
  …“ bzw. „Fehler (Anzeige): …“), weil das iPhone keine Konsole hat.
  Getestet mit künstlichen Fehlern: Tasten und Anzeige laufen weiter.
- Zusätzlich in `src/user_interface.cc` (`draw_help`): Mehrere
  Leseschleifen der Hilfe warteten auf ein bestimmtes Zeichen oder auf
  `EOF`. Das Lesen liefert am Dateiende aber `0`, nie `EOF`. Am Dateiende
  hätten sie sich endlos gedreht: Tabellenzeilen, HTML-Tags, Bildlinks,
  Code-Namen in Backticks, Link-Ziele, offene Codeblöcke und das
  Hochblättern über Themengrenzen. Alle enden jetzt am Dateiende. Die
  Hilfedateien enden mit gewöhnlichem Text, deshalb ist das eine
  Absicherung, keine Erklärung des Hängers; der alte Code besteht den neuen
  Test ebenfalls.
- Neuer Test in `tests::online_help`: am Ende der Hilfedatei blättern,
  Links suchen, hoch und runter blättern, danach normal weiterrechnen.
- `pwa/IPHONE.md`, Abschnitt „Fehlersuche“: Was bei nicht reagierenden
  Tasten zu prüfen ist.
- Commit `391c3989`. Testsuite: 8446 Tests (einer neu), 0 Fehlschläge.
- Veröffentlicht: Quellcode `a1e78435` in den Fork, Web-App
  `v0.10.0-30-ga1e78435` auf GitHub Pages (Commit `ad5f2ed`). Online mit
  künstlichem Fehler geprüft: Meldung über dem Display, Tasten und Anzeige
  laufen weiter (`1 ENTER 2 +` ergibt 3), Hilfe öffnet sich.


## 12. Web-App: Verlorene Tasten und Abstürze des Rechners (22.12.)

- Neue Beobachtung auf dem iPhone: Das Fenster „Sicherung“ öffnet sich
  noch, wenn der Rechner hängt. Die Seite läuft also, der Rechner-Thread
  steht. Der Hänger kommt beim Öffnen und Blättern in der Hilfe, die
  manchmal langsam erscheint. Auf dem iPad passiert er nicht. Beim Tippen
  auf die Link-Tasten erschien außerdem „Invalid ΣData“, die Meldung eines
  Statistik-Befehls.
- Ursache, die dazu passt: Der Tastenpuffer des Rechners fasst nur vier
  Ereignisse, jeder Tipp ergibt zwei (Drücken, Loslassen). Die Web-App
  verwarf alles darüber hinaus. Auf dem langsameren iPhone gingen so
  während des Aufbaus einer Hilfeseite Ereignisse verloren. Fehlt ein
  Loslassen oder ein Drücken, verwechselt der Rechner Tasten und führt etwa
  einen Menübefehl aus. In Chrome mit absichtlich verlorenen Ereignissen
  nachgestellt; einen Hänger lösten sie dort nicht aus.
- Behoben: Die Web-App übergibt eine Taste erst, wenn im Puffer Platz ist
  (neue Bindung `ui_keys_free` in `src/wasm/emcc.h`). Getestet: 13 schnell
  getippte Ziffern kommen vollständig an.
- Wächter: Holt der Rechner 8 Sekunden lang keine Taste ab, steht über dem
  Display „Rechner reagiert seit 8 s nicht auf Tasten“. Stürzt sein Thread
  ab, steht dort „Absturz des Rechners: …“. Ein Tipp auf die Meldung
  startet die Seite neu. Der Text eines Absturzes wird gespeichert und
  beim nächsten Start als „Letzter Absturz: …“ angezeigt.
- Größere Stacks für den Rechner-Thread (`pwa/build.sh`): 1 MB C-Stack
  statt 64 KB, 64 KB ASYNCIFY-Puffer statt 4 KB.
- `pwa/IPHONE.md`, Abschnitt „Fehlersuche“, um die neuen Meldungen ergänzt.
- Commit `4f99de0b`. Die Simulator-Testsuite ist nicht betroffen (die
  einzige C-Änderung wird nur für die Web-App übersetzt).
- Veröffentlicht: Quellcode `b0e06cdd` in den Fork, Web-App
  `v0.10.0-32-gb0e06cdd` auf GitHub Pages (Commit `4c58538`).


## 13. Web-App: Protokoll für Fehler und Abstürze (22.12.)

- Mit `v0.10.0-32` zeigte das iPhone beim Hänger erstmals eine Meldung:
  „Absturz des Rechners: worker sent an error! …db50x.js:1: RuntimeError:
  call_indirect to a signature that does not match (evaluating
  'original(...args)')“. Der Rechner-Thread ruft eine Funktion über einen
  Zeiger mit falschem Typ auf, Safari bricht den Thread ab. Der Wrapper
  `original(...args)` gehört zu Asyncify, das den Thread nach jeder Pause
  wieder aufnimmt. Chrome bricht bei so einem Aufruf ebenso ab, dort tritt
  er also nicht auf. Ursache noch offen.
- `pwa/pre.js` (neu, per `--pre-js` eingebunden): fängt im Rechner-Thread
  unbehandelte Fehler ab und schickt Meldung, Aufrufkette und die gerade
  laufenden Asyncify-Exporte an die Seite. Bisher kam dort nur eine Zeile
  ohne Aufrufkette an.
- `--profiling-funcs`: Die WebAssembly-Datei behält die Funktionsnamen, die
  Aufrufkette zeigt damit C++-Namen. Die Datei wächst von 9,2 auf 9,4 MB.
- Protokoll in `pwa/index.html`: Fehler, Abstürze, Meldungen des
  Rechnerkerns und jeder Start (Version, Browser) landen im `localStorage`
  (letzte rund 50 000 Zeichen). Im Fenster „Sicherung“ zeigt „Protokoll“
  den Text; „Kopieren“ und „Leeren“ darunter. Die Absturzmeldung über dem
  Display verweist darauf, statt den langen Text abgeschnitten zu zeigen.
- Getestet in Chrome mit einem künstlichen Fehler in den Rechner-Threads:
  Meldung, Aufrufkette und Folgemeldungen stehen im Protokoll.
- Commit `780a6841`.
- Veröffentlicht: Quellcode `b72b6238` in den Fork, Web-App
  `v0.10.0-34-gb72b6238` auf GitHub Pages (Commit `5ab5b42`).


## 14. Ursache des Hängers: Hilfedatei blieb nach dem Sichern zu (22.12.)

- Das Protokoll vom iPhone zeigte die Aufrufkette: `redraw_lcd` →
  `fseek` → `__fseeko_unlocked`. Die Hilfe las aus einer geschlossenen
  Datei. In WebAssembly gibt das keinen Speicherfehler, sondern einen
  Funktionsaufruf über Müll aus dem Speicher („call_indirect … does not
  match“, in Chrome „null function“).
- Mit dem exportierten Zustand vom iPhone in Chrome nachgestellt. Auslöser
  ist eine einzige Variable wie `'sin X' 'SINUS' STO`, dazu die
  automatische Sicherung 2 Sekunden nach einem Tastendruck, während die
  Hilfe offen ist. Danach stürzt das nächste Blättern ab. Das iPad hatte
  einen anderen Zustand.
- Ursache in `src/file.cc`: DMCP erlaubt nur eine offene Datei. Öffnen
  schließt die bisher offene und merkt sie sich, Schließen öffnet sie
  wieder. Beim Sichern ist das eine Kette: Hilfedatei → Zustandsdatei →
  `config/*.csv`, die beim Schreiben eines Namens gelesen wird.
  `file::reopen()` überschrieb beim Wiederöffnen der Zustandsdatei den
  Verweis auf die Hilfedatei. Die blieb danach geschlossen.
- Behoben: `reopen()` behält den Verweis. Zusätzlich prüft die Hilfe vor
  dem Zeichnen und vor jeder Hilfe-Taste, ob ihre Datei offen ist
  (`help_file_ready`). Sonst öffnet sie sie neu oder schließt sich, statt
  aus einer geschlossenen Datei zu lesen.
- Neuer Test in `tests::online_help`: drei verschachtelte Dateien, danach
  muss die äußere wieder offen und an derselben Stelle sein. Schlägt mit
  dem alten `file.cc` fehl.
- In Chrome mit dem iPhone-Zustand: vorher Absturz nach der ersten
  Sicherung, jetzt 11 Sicherungen beim Blättern ohne Fehler; die Hilfe
  bleibt nach dem Sichern offen und blättert weiter.
- Auf dem iPad bestätigt: `'SIN(X)' 'SINUS' STO`, dann Aus- und
  Einschalten (Sichern) führt dort zum selben Hänger.
- Commit `140c1eaf`. Testsuite: 8447 Tests (einer neu), 0 Fehlschläge.
- Veröffentlicht: Quellcode `eb2187c5` in den Fork, Web-App
  `v0.10.0-36-geb2187c5` auf GitHub Pages (Commit `2331021`). Auf dem
  iPhone bestätigt: Die Hilfe hängt nicht mehr.


## 15. „Invalid ΣData“ alle 10 Sekunden: Demo Batterie-Kopfzeile (22.12.)

- Der aktuelle Zustand auf dem iPhone war `Demo.48S`, nicht `DB50X.48S`.
  Er enthält die Demo `library/Demo/BatteryStatsHeader.48s`: eine eigene
  Kopfzeile, die alle 10 Sekunden (`10000 CustomHeaderRefresh`) Uhrzeit
  und Batteriespannung mit `Σ+` an die Statistikdaten hängt, die in der
  Datei `BATTERY.CSV` liegen (`"BATTERY.CSV" 'ΣData' STO`).
- Erster Fehler, auch im Mac-Simulator: `BatteryVoltage` liefert seit
  `0aefce17` (Original-Projekt) Millivolt mit Einheit (`2960_mV`). Die
  Demo legt den Wert so in den Vektor für `Σ+`, Statistikdaten dürfen aber
  nur Zahlen enthalten: „Invalid ΣData“. Behoben: `DUP2 UVAL` statt
  `DUP2`; die Kopfzeile zeigt die Spannung weiter mit `mV`.
- Doku zu `BatteryVoltage` (englisch und deutsch) beschrieb noch einen
  Dezimalwert. Jetzt: Wert mit Einheit in Millivolt, `UVAL` für die Zahl.
- Zweiter Fehler, nur in der Web-App: Mit einem Text als Name speichert
  der Rechner in den Ordner `data/`, den es dort nicht gab. `pwa/index.html`
  legt jetzt `/state/data` an und verweist `/data` darauf. So bleiben
  solche Dateien wie der Zustand über Neustarts erhalten.
- In Chrome geprüft: Kopfzeile „3 2840mV 14.34667 False“, `BATTERY.CSV`
  wächst alle 10 Sekunden um eine Zeile. Nur beim allerersten Mal meldet
  das Lesen einmal „No such file or directory“, weil die Datei noch fehlt.
- `help/db50x.md` mit der geänderten deutschen Doku neu erzeugt.
- Wer die Demo schon geladen hat, behält die alte Kopfzeile im Zustand:
  Demo im Lib-Menü neu starten.
- Commit `c86b6636`. Testsuite: 8447 Tests, 0 Fehlschläge.
- Veröffentlicht: Quellcode `51a9755e` in den Fork, Web-App
  `v0.10.0-38-g51a9755e` auf GitHub Pages (Commit `a5ce222`). Auf dem
  iPhone bestätigt: kein „Invalid ΣData“ mehr.
- `pwa/IPHONE.md`, neuer Abschnitt „Demos aus dem Lib-Menü“: Was die
  Batterie-Kopfzeile einrichtet und wie man sie stoppt
  (`'Header' PURGE 'CustomHeaderRefresh' PURGE 'ΣData' PURGE`, danach
  Kopfzeile wie üblich und Aktualisierung wieder 1 Sekunde), Messwerte mit
  `"BATTERY.CSV" RCL` abrufen oder mit `"BATTERY.CSV" PURGE` löschen.
  Commit `86c203f7`, in den Fork gepusht.


## 16. DB50X-App auf dem Mac neu gebaut (22.12.)

- `db50x.app` (Farbvariante, deutsche Hilfe) war vom 3. November. Neu
  gebaut mit `make -j dm32-sim`, vorher `sim/db50x-sim-release.mak` und
  den alten Build-Ordner gelöscht, damit die Versionsnummer stimmt.
- `Version` zeigt jetzt `0.10.0-38-51a97Z`, also den Stand der Web-App
  mit allen Korrekturen von heute (Hilfe nach dem Sichern, Demo
  Batterie-Kopfzeile). Die Rechnung der Demo liefert dort ohne Fehler
  einen Messwert.
- Speicher zunächst 500 KB (`AvailableMemory` 510 523), wie bisher für
  die DM32-Variante festgelegt. Danach auf 2 MB umgestellt wie Web-App und
  DB48X-Simulator: In `sim/db50x.pro` die Zeilen `DEFINES-=MEMORY=2048`
  und `DEFINES+=MEMORY=500` entfernt, damit gilt `MEMORY=2048` aus
  `sim/db48x.pro`. Komplett neu gebaut, `AvailableMemory` jetzt
  2 095 838. `pwa/IPHONE.md` (Abschnitt Zustände teilen) entsprechend.
- Commits `9df15e3c` (Neubau) und `59c335c5` (2 MB), in den Fork gepusht.


## Offen

- Optional: Alte Commits mit der t-online-Adresse sind auf GitHub noch eine
  Weile per Direktlink abrufbar. Sofort entfernen lässt sich das nur über
  den GitHub Support.
- Branch `DB48xWIS` im Fork nicht mehr umschreiben, solange ein Build daraus
  online ist.
- Optional: Absturzbericht an SwissMicros (siehe 17.12., Abschnitt 3).


---

# Änderungen vom 17.12.2026

Zusammenfassung aller Arbeiten an diesem Tag: Aufräumen der Entwicklungsumgebung,
neue Werkzeuge für SwissMicros-Rechner, Installation von DB50X mit deutscher
Hilfe auf dem DM42n und Verbesserungen für die Web-App.

Alle Commits liegen auf dem Branch `DB48xWIS` und sind nicht gepusht.

| Commit     | Inhalt                                                      |
|------------|-------------------------------------------------------------|
| `db54a0c0` | Editor-Artefakte entfernen und ignorieren                   |
| `61e1efe4` | tools: Sicherungsskript für SwissMicros-Rechner             |
| `4b395ca4` | tools: Firmware-Download von SwissMicros, Ablage unter DokumenteLokal |
| `4af37569` | tools: DB50X-Installation auf DM42n mit deutscher Hilfe     |
| `a3c00c8a` | doc: Einstellungen zur Datumsanzeige beschreiben (20.12.)   |
| `c0afa15a` | help: Deutsche DB50X-Hilfe mit Datumseinstellungen neu erzeugen (20.12.) |
| `6b04a157` | sim: Hinweis für DMCP-Menüpunkte in Web-App und Simulator (20.12.) |


## 1. Entwicklungsumgebung aufgeräumt

### Java-Fehlermeldung beim Öffnen des Projekts

Die Meldung „Unsupported Java Runtime: Java 27 … Gradle 9.6.1“ kam von der
VS-Code-Erweiterung „Java by Oracle“. Sie hatte die Android-Vorlagen unter
`sim/android*` als Gradle-Projekte erkannt und zu synchronisieren versucht.
Eine Android-Version ist nicht geplant.

- Erweiterung für diesen Arbeitsbereich deaktiviert und ihren noch laufenden
  Java-Server beendet.
- Die beim Sync erzeugten Ordner `.gradle/` in `sim/android/db50x`,
  `sim/android/db48x` und `sim/android-db48x` entfernt. Sie waren versehentlich
  im Commit `6a121e5a` (beim Bereinigen der Historie entfallen) eingecheckt.
- `.gitignore` um `.gradle/` ergänzt.

### Weitere Editor-Artefakte

- `.npp-md-preview.html` (Markdown-Vorschau von Notepad++) entfernt und in
  `.gitignore` aufgenommen.

### Java-Installationen (außerhalb des Repos)

- Die drei Intel-JDKs entfernt: Temurin 26, Oracle JDK 13.0.2, OpenLogic JDK 8.
- Übrig sind nur arm64-Versionen: Temurin 27 (systemweit) sowie die
  Homebrew-Formeln `openjdk` (27) und `openjdk@21`.

### Repo `db50x-pwa`

- Den Build `93c4a7f` mit Zusatz `-dirty` aus der Historie entfernt; der
  folgende Build hat denselben Inhalt mit neuer ID `06880db`.
- Gepusht hat der Benutzer selbst, weil die Shell des Assistenten keine
  GitHub-Zugangsdaten hat.


## 2. Neue Werkzeuge für SwissMicros-Rechner

Alle Skripte sind für macOS geschrieben und speichern unter
`~/DokumenteLokal/SwissMicros/`. `~/Documents` wird nicht verwendet, weil es
mit iCloud synchronisiert wird und der Zugriff dort Probleme machte.

```
~/DokumenteLokal/SwissMicros/
├── Backup/     Sicherungen des Rechner-Laufwerks (calc-backup.sh)
├── Firmware/   Original-Firmware von SwissMicros (swissmicros-firmware.sh)
└── DB50X/      Installationspaket mit deutscher Hilfe (für calc-install.sh)
```

### `tools/calc-backup.sh`

Sichert das USB-Laufwerk eines DM42n, DM42 oder DM32.

- Kopiert alle Dateien in einen Ordner mit Zeitstempel und vergleicht jede
  Datei per SHA-256 mit dem Original.
- Prüft vorher, dass das Laufwerk ein FAT-Laufwerk ist; schreibt nie auf den
  Rechner.
- `--image` legt zusätzlich ein Rohabbild an (braucht `sudo`), `--eject` wirft
  das Laufwerk danach aus.
- Die Firmware selbst lässt sich nicht sichern: Sie liegt im internen Flash und
  ist über USB nicht lesbar. Dafür gibt es das nächste Skript.

### `tools/swissmicros-firmware.sh`

Lädt die aktuelle Original-Firmware von `technical.swissmicros.com`.

- Modelle `dm42n` (Standard), `dm42` und `dm32`.
- Lädt alle Dateien der aktuellen Version samt Unterordnern (ohne ältere
  Versionen) erst in einen Hilfsordner, prüft die Größen gegen die Angaben des
  Servers und legt `SHA256SUMS` und `QUELLE.txt` an.
- Ablage pro Version, dazu ein Verweis `latest`. Ist eine Version schon da,
  wird nur gegen die Prüfsummen geprüft.
- Heruntergeladen: DM42n 3.26 mit DMCP5 3.55.

### `tools/calc-install.sh`

Installiert ein DB50X-Paket auf das Rechner-Laufwerk. Modi:

| Modus | Zweck |
|-------|-------|
| `1`   | Erstinstallation, Teil 1: entfernt gesicherte Reste der Original-Firmware, kopiert Programm, QSPI, Tastenbelegung, Konfiguration und Hilfetext |
| `2`   | Erstinstallation, Teil 2: löscht Programm- und QSPI-Datei, kopiert Hilfebilder und Bibliothek |
| `n`   | Neuinstallation nach dem Formatieren: alles außer Programm, QSPI und Tastenbelegung |
| `p`   | Nur prüfen, ob alles Installierte dem Paket entspricht |

Besonderheiten:

- Löscht Dateien der Original-Firmware nur, wenn eine Sicherung sie enthält.
- Kopiert jede Datei einzeln und vergleicht sie danach byteweise.
- macOS legt auf FAT-Laufwerken für jede neue Datei eine versteckte
  `._`-Datei an (Attribut `com.apple.provenance`). Bei 4-KB-Clustern hätte das
  rund 2,6 MB belegt; das Skript löscht jede sofort.
- Alle 50 Dateien eine kurze Pause, um DMCP zu schonen (siehe Abschnitt 3).
- Bricht mit klarer Meldung ab, wenn das Laufwerk während der Prüfung
  verschwindet.

### `tools/build-help-de.sh`

- Neues Ziel `dm42n`: erzeugt `db50x.md`/`.idx` mit den Einstellungen des
  Makefiles für den DM42n (Tasten und Menüs wie DM42, Name „DM42n“). Bisher gab
  es für `db50x` nur die DM32-Fassung.
- Mit `OUT=` lässt sich ein anderer Ausgabeordner als `help/` wählen.
- Geprüft: Mit den englischen Quellen erzeugt das Skript die Hilfe des
  offiziellen Release v0.10.0 byteweise identisch.


## 3. DB50X mit deutscher Hilfe auf dem DM42n

### Vorgehen

1. Laufwerk mit `calc-backup.sh` gesichert (97 Dateien).
2. Original-Firmware mit `swissmicros-firmware.sh` heruntergeladen.
3. Installationspaket erstellt: offizielles Release `db50x-v0.10.0.tgz`
   (SHA-256 gegen GitHub geprüft), Hilfe ersetzt durch die deutsche
   DM42n-Fassung aus `doc-de/`. Seit v0.10.0 ändert dieser Branch nur Code
   hinter `#if WASM`, die Firmware ist also identisch mit dem Release. Ein
   ARM-Compiler war daher nicht nötig.
4. Durchgang 1, dann am Rechner QSPI und Programm geladen, dann Durchgang 2.

### Platzproblem

Das Laufwerk war mit FAT12 und 4-KB-Clustern formatiert (6,3 MB). Das
vollständige Paket hätte dort 6,4 MB belegt, weil die rund 670 meist kleinen
Dateien jeweils einen ganzen Cluster brauchen. Entscheidung: Die 59
Ausschaltbilder (`OFFIMG`) entfallen; sie liegen in der Sicherung.

### Absturz von DMCP und Neuformatierung

- Während der Prüfung nach Durchgang 2 stürzte der Rechner ab (HardFault,
  DMCP 3.55). Die Absturzadressen (`pc 08021a8a`, `lr 0802199b`) liegen im
  Code von DMCP, nicht von DB50X (DB50X beginnt bei `0x080A0000`). Der
  Zugriff ging auf den Laufwerksbereich im externen Flash (`r0 9062ec00`).
- Danach war das Laufwerk unlesbar. Ein Abbild zeigte: Die Sektoren 0–37
  (Bootsektor, beide FAT-Kopien, Hauptverzeichnis) waren mit Nullen
  überschrieben, die Daten dahinter intakt.
- Abbild aufbewahrt unter
  `~/DokumenteLokal/SwissMicros/Backup/DM42N-defekt-20261217.img`, etwa für eine
  Fehlermeldung an SwissMicros.
- Am Rechner neu formatiert. DMCP legt jetzt FAT16 mit 1-KB-Clustern an
  (Laufwerksname `DMCP`). Das bietet etwa 43 KB weniger Rohkapazität, aber gut
  1 MB mehr nutzbaren Platz.
- Mit `calc-install.sh n` neu installiert: 667 Dateien kopiert und geprüft,
  ohne erneuten Absturz, 2,2 MB frei.

### Ergebnis

DB50X v0.10.0 läuft auf dem DM42n mit deutscher Hilfe, Bibliothek und
Konfiguration.


## 4. Web-App

### GitHub Pages

Anleitung für die Veröffentlichung unter
`https://williwusel.github.io/db50x-pwa/`: Repo öffentlich machen (bei einem
kostenlosen Konto Voraussetzung für Pages), Pages auf Branch `main`, Ordner
`/ (root)`, dann in Safari „Zum Home-Bildschirm“. Die nötigen
Cross-Origin-Header setzt der Service Worker selbst.

### Hinweis bei DMCP-Menüpunkten (`sim/dmcp.cpp`)

„Set Time“, „Set Date“ und weitere Punkte führt auf dem Rechner DMCP aus. In
der Web-App und im Simulator passierte bei *ENTER* bisher nichts.

- Neu: Solche Punkte zeigen einen Hinweis. Bei Uhrzeit und Datum: „Date and
  time come from the device clock. Date format: Setup > Status bar“, sonst
  „Not available in the web app“ bzw. „in the simulator“.
- `src/wasm/dmcp.cc` ist ein Verweis auf `sim/dmcp.cpp`; die Änderung gilt
  daher für Web-App und Qt-Simulator.

### Dokumentation der Datumsanzeige

Die Befehle für das Datumsformat waren implementiert, aber nicht beschrieben.
Neuer Abschnitt „Date display settings“ in `doc/commands/settings.md` und
„Einstellungen für die Datumsanzeige“ in `doc-de/commands/settings.md`:

- `DateSlash`, `DateDash`, `DateDot`, `DateSpace`
- `DayBeforeMonth` / `MonthBeforeDay`, `YearLast` / `YearFirst`
- `ShowMonthName` / `HideMonthName`, `ShowDayOfWeek` / `HideDayOfWeek`
- `FourDigitYear` / `TwoDigitYear`, `ShowDate` / `HideDate`

Zwei getestete Beispiele zeigen die deutsche Schreibweise `17.12.2026` und
ISO 8601 `2026-12-17`. Dazu wurde `help/db48x.md` neu erzeugt.


## Offen

- ~~Commit für Abschnitt 4 (Hinweis und Doku), sobald die Testsuite durch ist.~~
  Erledigt am 20.12.
- ~~`db50x-pwa` enthält nach jedem Commit einen neuen PWA-Build, der noch
  gepusht werden muss.~~ Erledigt am 21.12., jetzt mit `pwa/build.sh push`.
- ~~GitHub Pages für `db50x-pwa` einschalten~~ (erledigt am 21.12.) und auf
  dem iPhone testen.
- Optional: Absturzbericht an SwissMicros melden. DMCP5 3.57 und 3.58 bringen
  laut Versionshinweisen Verbesserungen bei Flash/QSPI und einen neuen
  USB-Stack, für den DM42n wird aber bisher 3.55 angeboten.
