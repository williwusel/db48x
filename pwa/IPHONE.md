# DB50X auf dem iPhone über GitHub Pages

Diese Anleitung beschreibt, wie der lokal gebaute DB50X als Offline-Web-App
(PWA) auf iPhone oder iPad kommt, ohne Root-Zertifikat auf dem Gerät und
ohne Apple-Developer-Account. Der Quellcode bleibt dabei nur lokal; auf
GitHub liegen ausschließlich die fertig gebauten Dateien.

Die ältere Variante mit eigenem HTTPS-Server und mkcert-Zertifikat steht in
`pwa/README.md`.

## Überblick

| Teil | Ort | Inhalt | Öffentlich |
| --- | --- | --- | --- |
| db48x-Projekt | `~/DokumenteLokal/GitHub/db48x` | Quellcode, `doc-de/`, Build-Skripte | GitHub `williwusel/db48x` (Fork), Branch `DB48xWIS` |
| Pages-Repository | `~/DokumenteLokal/GitHub/db50x-pwa` | nur der Inhalt von `pwa/dist/` | GitHub `williwusel/db50x-pwa` |
| Website | `https://williwusel.github.io/db50x-pwa/` | die App | ja, solange das Repository öffentlich ist |

Ablauf:

1. Commit im db48x-Projekt.
2. Der lokale Git-Hook `.git/hooks/post-commit` startet im Hintergrund
   `pwa/build.sh publish`.
3. Das baut die WASM-Version mit deutscher Hilfe nach `pwa/dist/`, kopiert sie
   in das Pages-Repository und ersetzt dort `main` durch einen einzigen
   Commit. Es pusht nicht und greift überhaupt nicht aufs Netz zu.
4. Gepusht wird nur von Hand, wenn eine neue Version aufs iPhone soll:
   `pwa/build.sh push`. Das pusht zuerst den Quell-Commit in den Fork und dann
   die App (siehe „Lizenz“).
5. GitHub Pages veröffentlicht den neuen Stand nach ein bis zwei Minuten.
6. Die App auf dem iPhone holt ihn beim nächsten Start, solange das Gerät
   online ist.

## Warum dieser Weg

Ohne Developer-Account und ohne eigenes Root-Zertifikat bleibt praktisch nur
eine Web-App:

- Native App: Das Projekt hat keine iOS-Version, nur den Qt-Simulator,
  WebAssembly und Android. Mit Xcode und kostenloser Apple-ID wäre eine
  selbst signierte App außerdem nur 7 Tage gültig.
- Lokaler Server (`pwa/build.sh serve`): Das iPhone verlangt HTTPS. Das
  mkcert-Zertifikat dafür erfordert ein Root-Zertifikat auf dem Gerät.
- Öffentlicher Hoster mit normalem Zertifikat: Kein Eingriff auf dem Gerät
  nötig. GitHub Pages ist kostenlos und hat eine feste Adresse. Die feste
  Adresse ist wichtig, weil der gespeicherte Zustand (Stack, Variablen) an
  die Adresse gebunden ist und Updates ihn sonst verlieren würden.

Alternativen, die auch funktionieren würden:

- Netlify oder Cloudflare Pages: Ordner hochladen oder aus einem privaten
  Repository veröffentlichen. Braucht ein kostenloses Konto. Bei Cloudflare
  kann man mit Cloudflare Access einen echten Zugangsschutz davorschalten.
- Cloudflare Quick Tunnel (`cloudflared tunnel --url …`): Kein Konto nötig,
  aber die Adresse ändert sich bei jedem Start. Taugt nur zum Ausprobieren.

## Technischer Hintergrund

Die WASM-Version nutzt Threads und braucht deshalb `SharedArrayBuffer`. Das
erlaubt der Browser nur, wenn die Seite cross-origin-isoliert ist, also mit
den Headern `Cross-Origin-Opener-Policy: same-origin` und
`Cross-Origin-Embedder-Policy: require-corp` ausgeliefert wird.

GitHub Pages kann keine eigenen Header setzen. Das übernimmt der Service
Worker `sw.js` (aus `pwa/sw.js.in`):

- Beim ersten Besuch registriert `index.html` den Service Worker. Der lädt
  alle Dateien in den Offline-Cache, rund 9 MB, davon fast alles
  `db50x.wasm`.
- Danach lädt die Seite sich einmal neu. Jetzt kommen alle Antworten aus dem
  Service Worker, und er fügt die beiden Header hinzu.
- Damit ist die Seite isoliert, und der Rechner startet. Beim Start steht
  unten für drei Sekunden die Build-Version, zum Beispiel
  `Build v0.10.0-6-g51651dbf-pwa-20261103-1230`.
- Der Zustand liegt im Verzeichnis `state/`, das in IndexedDB gespeichert
  wird. Die Meldung `No such file or directory opening state/DB50X.48S` beim
  allerersten Start ist normal.

In Chrome ist dieser Ablauf mit der Live-Seite getestet; auf dem iPhone läuft
die App in Safari.

## Ausschalten, Zustände sichern und laden

Ein Browser hat keinen batteriegepufferten Speicher wie der Rechner. Die
App sichert den Zustand deshalb nach zwei Sekunden ohne Tastendruck, beim
Verlassen der App und bei jedem Ausschalten in `state/DB50X.48S` (oder der
zuletzt geladenen bzw. gesicherten Zustandsdatei).

### Ausschalten

Gelbe Umschalttaste, dann **EXIT** (OFF). Statt eines Ausschaltbildes zeigt
die App „Switched off / State saved“. **EXIT** schaltet wieder ein. Das gilt
auch für das automatische Abschalten. Gesichert wird auch, was gerade in
der Eingabezeile steht; nach dem Neuladen der App ist es wieder da.

### Im Rechner: SETUP → State

SETUP ist gelbe Umschalttaste, dann **0**. Unter **State** arbeiten
**Load State**, **Save State** und **Merge State** mit den Dateien im
Speicher der App, ebenso **Load keymap**:

- Die Liste erscheint auf dem Display. Auswahl mit den Pfeiltasten und
  **ENTER** oder direkt mit **1** bis **7**, Abbruch mit **EXIT**.
- **Save State** bietet als ersten Eintrag „New file...“. Der Name wird über
  ein Eingabefeld des Browsers abgefragt, Vorschlag `DB50X-JJJJ-MM-TT`.
  `.48S` wird ergänzt. Eine vorhandene Datei wird nur nach Bestätigung mit
  **ENTER** überschrieben.
- Wie auf dem Rechner wird die gesicherte oder geladene Datei zur aktuellen
  Zustandsdatei; die Statuszeile zeigt ihren Namen.

### Auf dem Gerät sichern: „Sicherung“

Links oben steht „Sicherung“. Die Seite sichert zuerst den aktuellen Zustand
und listet dann alle Zustandsdateien der App mit Datum und Größe:

- **Laden**: die Datei in den Rechner laden, nach Rückfrage. Der aktuelle
  Zustand wird vorher in seine Datei gesichert, geht also nicht verloren.
  Die geladene Datei wird zur aktuellen Zustandsdatei. Lässt sie sich
  nicht laden, zeigt der Rechner den Fehler; nach einem Tastendruck ist der
  vorherige Zustand wieder da.
- **Exportieren**: auf dem iPhone über das Teilen-Menü („In Dateien
  sichern“), am Computer als Download.
- **Datei importieren …**: eine `.48S`-Datei vom Gerät übernehmen, etwa aus
  der offiziellen DB50X-App. Danach fragt die Seite, ob sie gleich geladen
  werden soll. Hat die Datei den Namen des aktuellen Zustands (meist
  `DB50X.48S`), fragt die Seite nach einem anderen Namen. Sonst würde der
  Rechner sie beim nächsten Ausschalten mit seinem eigenen Zustand
  überschreiben.
- **Löschen**: nur in der App, nach Rückfrage. Die aktuelle Zustandsdatei
  lässt sich nicht löschen.

Nur exportierte Dateien sind wirklich gesichert. Räumt iOS die Daten der
Website auf oder wird die App gelöscht, ist der Speicher der App leer.

Teilen und Dateiauswahl brauchen im Browser einen direkten Fingertipp.
Deshalb liegen Export und Import auf dieser Seite und nicht in den Menüs des
Rechners.

### Zustände mit DM42n und Mac teilen

Web-App, DB50X auf dem DM42n und der Simulator auf dem Mac verwenden
dasselbe Dateiformat, weil sie aus demselben Quellcode gebaut sind. Eine
`.48S`-Datei ist reiner RPL-Text, den der Rechner beim Laden wie
eingetippt ausführt. So lässt sich auch ein umfangreiches Setup zwischen
den Geräten austauschen.

Die Zustandsdatei enthält:

- alle Variablen, auch Unterverzeichnisse mit ihrem Inhalt, Programme und
  Gleichungen
- alle Stack-Elemente in der richtigen Reihenfolge
- die Einstellungen (Anzeigeformat, Winkelmodus, Dezimalstellen …)
- das Verzeichnis, in dem man gerade war

Nicht enthalten sind die Eingabezeile (die Web-App sichert sie getrennt,
nur für sich selbst) und die Tastenbelegung (eigene Dateien).

So kommt die Datei von einem Gerät zum anderen:

| Gerät   | Ort der Dateien                                                         | Laden                          |
| ------- | ----------------------------------------------------------------------- | ------------------------------ |
| DM42n   | Ordner `STATE` auf dem USB-Laufwerk (SETUP → State → Activate USB Disk) | SETUP → State → Load State     |
| Mac     | `~/Library/Application Support/DB48X/DB48X/state`                       | SETUP → State → Load State     |
| Web-App | „Sicherung“ → „Datei importieren …“ bzw. „Exportieren“                  | „Laden“ im Fenster „Sicherung“ |

Worauf man achten sollte:

- **Gleiche Version:** Am sichersten haben alle Geräte dieselbe Version
  (hier v0.10.0). Eine Datei aus einer neueren Version kann Befehle oder
  Einstellungen enthalten, die eine ältere nicht kennt. In der Web-App
  bleibt dann wenigstens der vorherige Zustand erhalten.
- **Speicher:** Web-App und beide Mac-Simulatoren (DB48X und DB50X)
  haben je 2 MB Arbeitsspeicher (bis Dezember 2026 waren es 100 KB, beim
  DB50X-Simulator 500 KB). Beim DM42n hängt es vom freien
  Speicher des Geräts ab, dort zeigt ihn der Befehl `AvailableMemory`. Ein
  Setup, das Web-App oder Mac ausnutzt, passt deshalb nicht unbedingt auf
  den DM42n. Den Simulator kann man mit `-m <KB>` auch mit einer anderen
  Größe starten, z. B. `-m 100` wie früher.
- **Laden ersetzt alles:** Load State ersetzt den gesamten Zustand. Um nur
  Variablen hinzuzufügen, gibt es SETUP → State → Merge State (auf allen
  drei Geräten, in der Web-App nicht im Fenster „Sicherung“).
- **Variante:** Der Mac-Simulator aus `make sim` ist die DB48X-Variante,
  auf dem DM42n und in der Web-App läuft DB50X. Das Dateiformat ist bei
  beiden gleich.

Am besten zuerst mit einem kleinen Setup ausprobieren: auf einem Gerät
sichern, auf dem anderen laden und vergleichen.

## Demos aus dem Lib-Menü

### Batterie-Kopfzeile stoppen (Demo/Examples → BatteryStatsHeader)

Die Demo startet kein Programm, das im Hintergrund läuft. Sie richtet drei
Dinge ein, die der Rechner beim Neuzeichnen der Kopfzeile auswertet:

- eine eigene Kopfzeile in der Variable `Header`: Anzahl der Messwerte,
  Batteriespannung, Uhrzeit und `LowBattery`,
- `10000 CustomHeaderRefresh`: die Kopfzeile wird alle 10 Sekunden neu
  berechnet und hängt dabei mit `Σ+` einen Messwert an,
- `"BATTERY.CSV" 'ΣData' STO`: die Messwerte landen in der Datei
  `BATTERY.CSV`.

Zum Stoppen diese drei Einträge löschen, dann ENTER:

```rpl
'Header' PURGE 'CustomHeaderRefresh' PURGE 'ΣData' PURGE
```

Danach zeigt die Kopfzeile wieder das Übliche, und die Aktualisierung steht
wieder auf dem Standard von 1 Sekunde.

Die gesammelten Messwerte bleiben in `BATTERY.CSV`. Auf den Stack holen
mit `"BATTERY.CSV" RCL`, löschen mit:

```rpl
"BATTERY.CSV" PURGE
```

Solche Dateien, die über einen Text als Namen gespeichert werden, liegen
im Ordner `data/`. In der Web-App gehört er seit `v0.10.0-38` zum
gesicherten Bereich und bleibt über Neustarts erhalten. Bis `v0.10.0-36`
fehlte er, und die Demo meldete alle 10 Sekunden „Invalid ΣData“. Das lag
außerdem an der Demo selbst: `BatteryVoltage` liefert Millivolt mit
Einheit, und Statistikdaten dürfen nur Zahlen enthalten. Eine vor
`v0.10.0-38` gestartete Demo behält die alte Kopfzeile im Zustand: einmal
stoppen wie oben und neu starten.

## Einmalige Einrichtung

### Pages-Repository (erledigt)

1. Auf GitHub das leere Repository `db50x-pwa` anlegen, ohne README,
   `.gitignore` oder Lizenz.
2. Lokal als eigenen Ordner neben dem Projekt anlegen, nicht in `pwa/dist`,
   denn `build.sh` löscht diesen Ordner bei jedem Build:

   ```bash
   mkdir ../db50x-pwa && cd ../db50x-pwa
   git init -b main
   rsync -a --exclude .DS_Store ../db48x/pwa/dist/ ./
   touch .nojekyll
   git add -A && git commit -s -m "DB50X PWA"
   git remote add origin https://github.com/williwusel/db50x-pwa.git
   git push -u origin main
   ```

   `.nojekyll` sorgt dafür, dass GitHub Pages die Dateien unverändert
   ausliefert.
3. Repository auf öffentlich stellen: Settings → General → Danger Zone →
   „Change visibility“ → Public. Bei einem kostenlosen GitHub-Konto
   funktioniert Pages nur mit öffentlichen Repositories.
4. Pages einschalten: Settings → Pages → „Deploy from a branch“, Branch
   `main`, Ordner `/ (root)`, Save.

### Warum nur von Hand gepusht wird

Ein Push aus dem Hook bräuchte Zugangsdaten, die ein Hintergrundprozess ohne
Rückfrage verwenden kann. Die Anmeldung von VS Code steht ihm nicht zur
Verfügung, und im macOS-Schlüsselbund liegen keine GitHub-Zugangsdaten. Der
erste Versuch mit automatischem Push ist daran gescheitert (siehe Chronik).

Statt dafür ein Token oder einen SSH-Schlüssel einzurichten, committet der
Hook nur lokal. Gepusht wird von Hand mit der gewohnten Anmeldung. Damit
entscheidest du selbst, wann eine neue Version aufs iPhone kommt.

Wer später doch automatisch pushen will, hat zwei Möglichkeiten:

- Fine-grained Personal Access Token, nur für `db50x-pwa`, Berechtigung
  „Contents: Read and write“, im Schlüsselbund gespeichert. Gilt nur für
  dieses eine Repository, läuft nach höchstens einem Jahr ab.
- SSH-Schlüssel bei GitHub eintragen und das Remote auf
  `git@github.com:williwusel/db50x-pwa.git` umstellen. Läuft nicht ab, gilt
  aber für alle eigenen Repositories.

Dann in `publish` in `pwa/build.sh` nach dem Commit wieder
`git push -q origin main` ergänzen.

### iPhone

1. In Safari `https://williwusel.github.io/db50x-pwa/` öffnen. Die Seite lädt
   sich einmal neu, dann erscheint der Rechner.
2. Teilen → „Zum Home-Bildschirm“ → Hinzufügen. Ohne diesen Schritt bleibt es
   eine normale Webseite. Einen Installationsknopf wie bei Android gibt es auf
   dem iPhone nicht.
3. Die App ab jetzt über das Symbol auf dem Home-Bildschirm starten. Sie hat
   einen eigenen Speicher, getrennt von Safari, und lädt beim ersten Start
   alles noch einmal. Danach läuft sie auch im Flugmodus.

Was in Safari eingegeben wurde, ist in der App vom Home-Bildschirm nicht
sichtbar und umgekehrt.

## `pwa/build.sh`

```bash
pwa/build.sh           # bauen nach pwa/dist
pwa/build.sh publish   # bauen und Pages-Repository ersetzen (ohne Push)
pwa/build.sh push      # erst Quellcode in den Fork, dann die App pushen
pwa/build.sh serve     # bauen und lokal per HTTPS ausliefern (mkcert)
pwa/build.sh certs     # mkcert-Zertifikate erzeugen
```

Einstellungen über Umgebungsvariablen:

| Variable | Standard | Bedeutung |
| --- | --- | --- |
| `HELP_LANG` | `de` | Sprache der eingebauten Hilfe: `de` aus `doc-de/`, `en` aus `doc/` |
| `PAGES_REPO` | `../db50x-pwa` | Klon des Pages-Repositorys für `publish` |
| `SOURCE_REPO` | `https://github.com/williwusel/db48x` | öffentlicher Quellcode, auf den die App verweist |
| `SOURCE_BRANCH` | `DB48xWIS` | Branch, in den `push` den Quell-Commit schiebt |
| `COLOR` | `color` | Farb-Build; `COLOR=` für Schwarz-Weiß |
| `WASM_LINK_OPT` | `-O2` | Optimierung beim Linken (`wasm-opt`); ohne sie war `db50x.wasm` 17 statt 9 MB groß |
| `NAME` | `db50x` | Zielmodell |

`publish` macht nach dem Build im Pages-Repository:

1. `git switch main`.
2. `rsync --delete` von `pwa/dist/`, wobei `.git` und `.nojekyll` erhalten
   bleiben.
3. Ein Commit ohne Vorgänger (`git checkout --orphan`) mit der Nachricht
   `DB50X PWA <git describe>` und der Zeile `Quellcode: <Link zum Commit>`,
   der `main` ersetzt. Danach räumt `git gc` die alten Builds weg.

Das Pages-Repository hat damit nie mehr als einen Commit, also nur eine
`db50x.wasm` (rund 9 MB). Ältere Builds sind nach `push` auch auf GitHub nicht
mehr Teil des Repositorys. Deshalb pusht `push` mit `--force`.

`publish` bricht ab, wenn das db48x-Projekt nicht committete Änderungen hat:
Ein veröffentlichter Build muss einem Commit entsprechen, den jeder abrufen
kann. Ein `-dirty`-Build entsteht nur noch mit `build` oder `serve` und ist
auf der Seite „Lizenz & Quellcode“ entsprechend markiert.

`push` sucht unter den Remotes des db48x-Projekts das für `SOURCE_REPO`.
Einmalig anlegen, nachdem auf GitHub der Fork `williwusel/db48x` erstellt
wurde:

```bash
git remote add fork https://github.com/williwusel/db48x.git
```

## Deutsche Hilfe

Die Hilfe des Rechners kommt aus `help/db50x.md` und `help/db50x.idx`. Beide
werden beim Build in `db50x.wasm` eingebettet.

- `tools/build-help-de.sh db50x` erzeugt beide Dateien aus `doc-de/`.
- `pwa/build.sh` ruft das bei jedem Build auf. Ohne diesen Schritt würde
  `make` die Hilfe nur dann neu erzeugen, wenn `doc/` neuer ist, und zwar
  auf Englisch. Ein `git pull`, der `doc/` ändert, hätte die deutsche Hilfe
  sonst unbemerkt ersetzt.
- Der normale `make`-Weg baut weiterhin die englische Hilfe.
- In `db50x.wasm` eingebettet werden von der Hilfe nur `help/db50x.md`,
  `help/db50x.idx`, `help/shifts.bmp` und `help/img/`, nicht die Hilfe des
  DB48X und keine PNG-Dateien, die der Rechner nicht anzeigen kann.
- Außerdem eingebettet sind `config/` und `library/` (0,6 MB). Aus
  `library/` laden die Einträge des Lib-Menüs (`config/library.csv`) ihre
  Programme; ohne den Ordner meldete jeder Eintrag „Invalid library“.

Grenze für Überschriften: Der Rechner liest den Index zeilenweise in einen
Puffer von 80 Byte (`byte ref[80]` in `src/user_interface.cc`). Eine
Index-Zeile, also Byte-Position, Doppelpunkt und Überschrift, darf deshalb
höchstens 79 Byte lang sein. Umlaute zählen doppelt. Ist sie länger, findet
die Hilfe diesen Abschnitt nicht. `tools/build-help-de.sh` warnt dann mit
`Warning: some help header in help/db50x.idx exceeds 80 bytes`. Deshalb
wurde in `doc-de/5-ReleaseNotes.md` „Android-Korrekturen“ zu „Android-Fixes“
gekürzt (Commit `ce9bee89`).

Prüfen, ob die deutsche Hilfe in der App steckt und der Index stimmt:

```bash
LC_ALL=C grep -c -a -F "Das Projekt DB50X will das Benutzererlebnis" pwa/dist/db50x.wasm
LC_ALL=C awk '{ if (length($0) > m) m = length($0) } END { print m " Byte" }' help/db50x.idx
```

Die erste Zeile muss `1` ausgeben, die zweite höchstens `79 Byte`.

## Git-Hook für den automatischen Build

Der Hook liegt in `.git/hooks/post-commit`. Er ist nicht Teil des
Repositorys und existiert nur auf diesem Mac. Nach einem neuen Klon muss er
neu angelegt und mit `chmod +x .git/hooks/post-commit` ausführbar gemacht
werden.

Verhalten:

- Läuft nach jedem Commit im Hintergrund; der Commit selbst wartet nicht.
- Ausgabe in `.git/pwa-publish.log`, am Ende eine macOS-Mitteilung
  „Bereit zum Push: …“ oder „FEHLER, siehe .git/pwa-publish.log“.
- Mehrere schnelle Commits werden über `lockf` nacheinander gebaut.
- Während eines Rebases oder Cherry-Picks wird nichts gebaut.
- Pusht nicht und braucht keine Zugangsdaten.
- Für einen einzelnen Commit abschalten: `PWA_PUBLISH=0 git commit …`
- Von Hand auslösen: `pwa/build.sh publish`
- Gespeicherte, aber nicht committete Änderungen lösen nichts aus.

Inhalt:

```bash
#!/bin/bash
# Local hook (not part of the repository): after each commit, build the
# DB50X web app and commit it to the main branch of ../db50x-pwa.
# Pushing that repository is left to the user.
# The build runs in the background; output goes to .git/pwa-publish.log.
# Disable temporarily with: PWA_PUBLISH=0 git commit ...

[ "${PWA_PUBLISH:-1}" = 0 ] && exit 0

GITDIR="$(git rev-parse --absolute-git-dir)"
TOP="$(git rev-parse --show-toplevel)"

# Not for each commit of a rebase, cherry-pick sequence or merge in progress
[ -d "$GITDIR/rebase-merge" ] || [ -d "$GITDIR/rebase-apply" ] && exit 0
[ -f "$GITDIR/CHERRY_PICK_HEAD" ] || [ -f "$GITDIR/sequencer/todo" ] && exit 0

# GUI clients (VS Code, Fork...) often start hooks without the Homebrew PATH
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

LOG="$GITDIR/pwa-publish.log"
COMMIT="$(git log -1 --format='%h %s')"

(
    cd "$TOP" || exit 1
    echo "==> $(date '+%F %T') Start: $COMMIT"
    # lockf queues builds of commits made while a build is still running
    if lockf -k "$GITDIR/pwa-publish.lock" pwa/build.sh publish; then
        msg="Bereit zum Push: $COMMIT"
    else
        msg="FEHLER, siehe .git/pwa-publish.log"
    fi
    echo "==> $(date '+%F %T') $msg"
    osascript -e "display notification \"${msg//\"/}\" with title \"DB50X PWA\"" \
              >/dev/null 2>&1
) </dev/null >>"$LOG" 2>&1 &

echo "DB50X PWA: Build läuft im Hintergrund ($LOG)"
exit 0
```

## Updates auf dem iPhone

1. Im db48x-Projekt committen; der Hook baut und meldet „Bereit zum Push“.
2. `pwa/build.sh push`
3. Ein bis zwei Minuten warten, bis GitHub Pages den Stand veröffentlicht hat.

Dann die App einmal online öffnen. Der Service Worker
erkennt die neue Version, lädt sie, startet die App neu und sichert vorher
den Zustand. Unten erscheint kurz die neue Build-Version. Zur Sicherheit noch
einmal schließen und öffnen.

## Repository zwischendurch privat schalten

Das geht. Die installierte App läuft weiter, weil sie aus dem Offline-Cache
startet. Ist die Seite nicht erreichbar, schlägt nur die Update-Prüfung fehl.

Für ein Update:

1. Repository öffentlich stellen. Falls nötig, Pages erneut einschalten
   (Settings → Pages → `main`, `/ (root)`).
2. Ein bis zwei Minuten warten, bis die Seite erreichbar ist.
3. App auf dem iPhone öffnen, schließen und wieder öffnen.
4. Repository wieder auf privat stellen.

Pushen geht auch, während das Repository privat ist. Beim Öffentlichmachen
ist dann sofort der neueste Stand da.

Einschränkungen:

- Solange das Repository privat ist, kann die App nicht neu installiert
  werden: kein neues Gerät, keine gelöschte App. Räumt iOS bei Speichermangel
  Website-Daten auf, ist die App bis zum nächsten öffentlichen Zeitraum weg,
  zusammen mit dem gespeicherten Zustand.
- Was einmal öffentlich war, kann jemand kopiert haben. Privat schalten holt
  das nicht zurück.

## Was öffentlich ist und was nicht

- Öffentlich: der aktuelle Build im Pages-Repository (ein Commit) und der
  Branch `DB48xWIS` im Fork `williwusel/db48x` bis zum Commit dieses Builds,
  einschließlich `doc-de/`. Die Commits tragen Name und E-Mail-Adresse aus
  `git config`.
- Die deutsche Hilfe steckt als lesbarer Text in `db50x.wasm` und lässt sich
  von dort herausziehen.

## Lizenz

DB48X steht unter der GNU LGPL Version 3, die auf der GNU GPL Version 3
aufbaut. Wer einen veränderten Build öffentlich anbietet, muss:

- die Lizenztexte mitliefern: `LICENSE.txt` (LGPL) und `COPYING` (GPL),
- die Urheberhinweise erhalten (`AUTHORS`, Kopfzeilen der Quelldateien),
- deutlich auf die Änderungen mit Datum hinweisen: `NOTICE.md`,
- den vollständigen Quellcode genau dieses Builds zugänglich machen,
  solange der Build angeboten wird, mit einem Hinweis an derselben Stelle,
  wo er zu finden ist,
- die Hinweise der Fremdkomponenten weitergeben: `THIRD-PARTY-NOTICES.md`
  (Schrift Fog Sans: Apache 2.0, Emscripten und musl: MIT, libc++: Apache 2.0
  mit LLVM-Ausnahme).

Umsetzung in der App: `build.sh` legt alle Lizenztexte als `.txt` in den
Build, dazu `about.html` mit Version, Commit und Link auf den Quellcode. Die
App zeigt oben rechts den Link „Lizenz & Quellcode“; er öffnet ein eigenes
Fenster, damit der Rechner weiterläuft und seinen Zustand sichern kann. Der
Service Worker legt die Seite mit in den Offline-Cache.

`publish` nimmt nur committete Stände, `push` veröffentlicht den Quell-Commit
vor der App. Den Branch `DB48xWIS` auf GitHub danach nicht mehr umschreiben
(kein Rebase, kein Force-Push), solange ein Build daraus online ist, sonst
zeigt der Link ins Leere.

Das ist keine Rechtsberatung.

## Fehlersuche

Rechner reagiert nicht mehr auf Tasten:

- Tippe oben links auf „Sicherung“. Öffnet sich das Fenster, lebt die Seite
  noch, und nur der Rechner hängt. Reagiert gar nichts, ist die ganze Seite
  eingefroren.
- Steht über dem Display „Fehler (Tastenschleife): …“ oder „Fehler
  (Anzeige): …“, hat die Seite einen JavaScript-Fehler abgefangen. Die
  Tasten funktionieren trotzdem weiter. Den Text bitte notieren: Er zeigt,
  wo der Fehler entstand. Er verschwindet nach 15 Sekunden.
- Bis Version `v0.10.0-28` hielt schon ein einziger solcher Fehler die
  Übergabe der Tasten an den Rechner für immer an, und die Anzeige blieb
  stehen.
- Der Rechner selbst läuft in einem eigenen Thread. Stürzt dieser ab,
  steht über dem Display „Absturz des Rechners: …“. Holt er 8 Sekunden lang
  keine Taste ab, steht dort „Rechner reagiert seit 8 s nicht auf Tasten“.
  Die zweite Meldung verschwindet von selbst, wenn er wieder Tasten annimmt,
  etwa nach einer langen Rechnung. Ein Tipp auf die Meldung startet die
  Seite neu. Der Rechner kommt dann mit dem zuletzt automatisch gesicherten
  Zustand zurück.
- Der Text eines Absturzes wird gespeichert und beim nächsten Start
  30 Sekunden lang als „Letzter Absturz: …“ angezeigt.
- Den vollständigen Text samt Aufrufkette zeigt das Protokoll: „Sicherung“
  → „Protokoll“. „Kopieren“ legt es in die Zwischenablage, zum Einfügen in
  eine Nachricht. „Leeren“ löscht es. Es hält die letzten rund 50 000
  Zeichen und bleibt über Neustarts erhalten.
- Tasten, die man tippt, während der Rechner beschäftigt ist, warten jetzt,
  bis er sie abholt. Vorher gingen ab der fünften Taste welche verloren.

Seite liefert 404:

- Repository privat: Pages funktioniert mit kostenlosem Konto nur bei
  öffentlichen Repositories.
- Pages nicht eingeschaltet. Prüfen mit

  ```bash
  curl -s https://api.github.com/repos/williwusel/db50x-pwa | grep -E '"(visibility|has_pages)"'
  ```

  Erwartet: `"visibility": "public"` und `"has_pages": true`.
- Gleich nach dem Einschalten oder einem Push braucht GitHub ein bis zwei
  Minuten. Fortschritt im Reiter Actions („pages build and deployment“).

Prüfen, ob alle Dateien ausgeliefert werden:

```bash
for f in "" sw.js db50x.js db50x.wasm db50x.worker.js; do
  curl -s -o /dev/null -w "%{http_code} %{content_type} %{size_download} $f\n" \
       "https://williwusel.github.io/db50x-pwa/$f"
done
curl -s https://williwusel.github.io/db50x-pwa/sw.js | grep "const VERSION"
```

Alle Zeilen müssen `200` zeigen, `db50x.wasm` mit `application/wasm` und
rund 9 MB. Die letzte Zeile zeigt die veröffentlichte Version.

Meldungen unten auf der Seite:

- „Lade …“ und nichts passiert: Der Service Worker konnte die Dateien nicht
  speichern. Neu laden, im WLAN.
- „Fehler: Seite ist nicht cross-origin-isoliert …“: Der Service Worker hat
  die Seite nicht übernommen. Tab schließen und die Seite neu öffnen.
- „Konnte db50x.js nicht laden.“: Datei fehlt auf der Seite, siehe oben.

Der Hook meldet FEHLER: Ende von `.git/pwa-publish.log` ansehen.

- `Build-Ausgabe … fehlt` oder Compilerfehler: Build-Problem. Im Projekt
  `pwa/build.sh` von Hand laufen lassen.
- `Pages-Repository … fehlt`: `../db50x-pwa` gibt es nicht, oder
  `PAGES_REPO` zeigt woanders hin.
- Fehler bei `git switch main`: Im Pages-Repository gibt es nicht committete
  Änderungen. Dort aufräumen.

Einen ausgefallenen Build von Hand nachholen:

```bash
pwa/build.sh publish
```

## Chronik der Einrichtung (3. November 2026)

- `7eb0f2e3` (vorher vorhanden): deutsche Hilfe in `doc-de/` und
  `tools/build-help-de.sh`.
- Pages-Repository `db50x-pwa` angelegt. Erster Build `v0.10.0-3-g7eb0f2e3`,
  geprüft: deutsche Hilfe eingebettet, alle 5932 Index-Einträge korrekt.
- `868e6f6a`: `pwa/build.sh` erzeugt die deutsche Hilfe bei jedem Build.
- `ce9bee89`: zu lange Überschrift in `doc-de/5-ReleaseNotes.md` gekürzt.
- Pages-Repository: Build `v0.10.0-5-gce9bee89` von Hand gepusht. Repository
  öffentlich gemacht, Pages eingeschaltet. Die App läuft auf dem iPhone.
- `51651dbf`: `pwa/build.sh publish` und der lokale Hook, damals noch mit
  `git pull` und `git push`. Der erste automatische Lauf scheiterte mit
  „Repository not found / Authentication failed“: Der Hintergrundprozess hat
  keine GitHub-Zugangsdaten, und das Repository war zu dem Zeitpunkt noch
  privat. Der Lauf brauchte rund eine Stunde, vermutlich weil git auf eine
  Anmeldung wartete.
- Danach umgestellt: `publish` committet nur noch lokal, gepusht wird von
  Hand.
