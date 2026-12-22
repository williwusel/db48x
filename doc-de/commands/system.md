# Alarme und Systembefehle

Befehle für Datum und Uhrzeit sind in `datetime.md` beschrieben.

## ACK
Ältesten Alarm quittieren (verwerfen)


## ACKALL
Alle Alarme quittieren (verwerfen)


## RCLALARM
Angegebenen Alarm abrufen


## STOALARM
Einen neuen Alarm anlegen


## DELALARM
Einen vorhandenen Alarm löschen


## FINDALARM
Ersten Alarm ermitteln, der nach der angegebenen Zeit fällig ist
## ACK
Ältesten Alarm quittieren (verwerfen)


## ACKALL
Alle Alarme quittieren (verwerfen)


## RCLALARM
Angegebenen Alarm abrufen


## STOALARM
Einen neuen Alarm anlegen


## DELALARM
Einen vorhandenen Alarm löschen


## FINDALARM
Ersten Alarm ermitteln, der nach der angegebenen Zeit fällig ist


## Version

Liefert die Versionsinformationen von DB48X als Text.

 ▶ `"Version information"`

## Chuck

Der mächtigste Befehl in DB48x.

 ▶ `"Chuck pearl of wisdom"`

Der Befehl `CHUCK` ist mit Abstand der mächtigste Befehl in DB48x.
Benutzer müssen ihn regelmäßig ausführen, um ihren Rechner in Form zu halten.

* `CHUCK` hat keine Argumente – er gewinnt jedes einzelne.
* `CHUCK` liefert nicht bloß ein Ergebnis, er liefert jedes Mal mühelos das
beste Ergebnis.
* `CHUCK` braucht keine Hilfe, er leistet Hilfe.
* `CHUCK` versagt nie, jeder Fehler ist ein Benutzerfehler.
* `CHUCK` entleert nicht die Batterie, er übt Macht aus.
* `CHUCK` ist so schnell, dass er langsamer werden muss, damit du mithalten kannst.
* `CHUCK` erkennt, ob dein DB48x-Build echt ist.


## FreeMemory

Liefert die Anzahl der sofort verfügbaren Bytes im Speicher, ohne temporäre Werte
zu bereinigen (Garbage Collection).

Siehe auch: [GarbageCollect](#GarbageCollect), [FreeMemory](#FreeMemory)


## AvailableMemory

Liefert die Anzahl der verfügbaren Bytes im Speicher.

*Hinweis*: Die gelieferte Zahl ist nur ein grober Anhaltspunkt für den nutzbaren
Speicher. Insbesondere verbrauchen bzw. geben die
[Wiederherstellungsfunktionen](#LastThingsMenu) bei jeder Operation
unterschiedlich viel Speicher frei.

Bevor `AvailableMemory` den verfügbaren Speicher ermitteln kann, entfernt es nicht
mehr verwendete Objekte aus dem temporären Speicher. Wie beim HP48 kann man daher
mit `MEM` `DROP` eine Garbage Collection erzwingen. Es gibt dafür aber auch einen
eigenen Befehl, [GarbageCollect](#GarbageCollect).

Siehe auch: [FreeMemory](#FreeMemory), [GarbageCollect](#GarbageCollect)


## GarbageCollect

Bereinigt temporäre Objekte und liefert die Anzahl der zurückgewonnenen Bytes.

Um den normalen Betrieb zu beschleunigen, werden temporäre Objekte nur dann
verworfen, wenn Platz benötigt wird. Dieser Bereinigungsvorgang, auch
*Garbage Collection* (Speicherbereinigung) genannt, läuft automatisch ab, wenn der
Speicher voll ist. Da die Speicherbereinigung den Rechner zu ungünstigen
Zeitpunkten verlangsamen kann, lässt sie sich durch Ausführen von
[GarbageCollect](#GarbageCollect) zu einem gewünschten Zeitpunkt erzwingen.

Siehe auch: [FreeMemory](#FreeMemory), [Purge](#Purge)

## GarbageCollectorStatistics

Liefert ein Array mit Statistiken der Speicherbereinigung, darunter:

* Die Anzahl der Bereinigungszyklen
* Die Gesamtzahl der bereinigten Bytes
* Die insgesamt für die Bereinigung aufgewendete Zeit
* Die Anzahl der im letzten Zyklus bereinigten Bytes
* Die Dauer des letzten Zyklus
* Die Anzahl der durch das Aufräumen temporärer Objekte freigegebenen Bytes


## RuntimeStatistics

Liefert ein Array mit Laufzeitstatistiken, darunter:

* Die Zeit im aktiven Betrieb (d. h. der Rechner ist im Hochleistungszustand)
* Die Zeit im Ruhezustand (d. h. der Rechner ist im Energiesparzustand)
* Wie oft der Rechner in den Hochleistungszustand gewechselt ist

Am USB-Netzteil verbringt der Rechner tendenziell mehr Zeit im aktiven Zustand,
da dann zusätzliche Animationen oder aufwändigere grafische Darstellungen
verwendet werden.


## Bytes

Liefert die Größe des Objekts und einen Hashwert seines Inhalts. Bei klassischen
RPL-Systemen ist der Hashwert ein CRC32 aus 5 Nibbles. Bei DB48X ist der Hashwert
eine Zahl mit Basis in der aktuellen [Wortgröße](#stws), die der binären
Darstellung des Objekts entspricht.

Zum Beispiel hat der Hashwert der Ganzzahl `7` die Form `#7xx`, wobei `7` der Wert
der Ganzzahl ist und `xx` für den Ganzzahltyp steht, wie ihn der Befehl
[Type](#type) liefert.

`X` ▶ `Hash` `Size`


## Type

Liefert den Typ des Objekts als Zahlenwert. Es ist nicht garantiert, dass der
Wert zwischen verschiedenen DB48X-Versionen übertragbar ist (im aktuellen
Entwicklungsstadium ist so gut wie garantiert, dass er es _nicht_ ist).

### HP-kompatible Typen

Ist die Einstellung `CompatibleTypes` aktiv, entspricht der gelieferte Wert in
etwa dem Wert des HP50G. Für Arrays wird stets `29` geliefert, nicht `3`
(reelles Array) oder `4` (komplexes Array). Für komplexe Zahlen in Polar- wie in
kartesischer Form wird unabhängig von ihrer Genauigkeit `1` geliefert.
128-Bit-Dezimalwerte liefern `21` (erweiterte reelle Zahl), 32- und 64-Bit-Werte
liefern `0` (reelle Zahl). Die Trennung zwischen `18` (eingebaute Funktion) und
`19` (eingebauter Befehl) ist möglicherweise nicht genau.

Im HP-kompatiblen Modus liefert `Type` folgende Werte:

* 0: Reelle Zahl
* 1: Komplexe Zahl
* 2: Text (in HP-Handbüchern *Zeichenkette* genannt)
* 3: Reelles Array (DB48x liefert 29)
* 4: Komplexes Array (DB48x liefert 29)
* 5: Liste
* 6: Globaler Name
* 7: Lokaler Name
* 8: Programm
* 9: Ausdruck
* 10: Ganzzahl mit Basis (in HP-Handbüchern Binärzahl genannt)
* 11: Grafikobjekt
* 12: Objekt mit Tag
* 13: Einheitenobjekt
* 14: Bibliotheksverweis (XLIB-Name)
* 15: Verzeichnis
* 16: Bibliothek (nicht bei DB48x)
* 17: Sicherungsobjekt (nicht bei DB48x)
* 18: Eingebaute Funktion (DB48x liefert 19)
* 19: Eingebauter Befehl
* 20: System-Binärzahl (nicht bei DB48x)
* 21: Erweiterte reelle Zahl (DB48x liefert 0)
* 22: Erweiterte komplexe Zahl (DB48x liefert 1)
* 23: Verknüpftes Array (nicht bei DB48x)
* 24: Zeichen (nicht bei DB48x)
* 25: Code-Objekt (nicht bei DB48x)
* 26: Bibliotheksdaten (nicht bei DB48x)
* 27: Mini-Schriftart (bei DB48x dichte Schriftart)
* 28: Reelle Ganzzahl
* 29: Symbolischer Vektor/symbolische Matrix (bei DB48x alle Arrays)
* 30: Schriftart (bei DB48x dünn besetzte Schriftarten)
* 31: Erweitertes Objekt (nicht bei DB48x)


### Detaillierte DB48x-Typen

Ist die Einstellung `DetailedTypes` aktiv, ist der Rückgabewert negativ und
entspricht genau der internen Darstellung. So werden z. B. für Brüche und
Ausdrücke unterschiedliche Werte geliefert.

*Hinweis*: Der Befehl [TypeName](#typename) liefert den Typ als Text, und dieser
ändert sich von Version zu Version weniger wahrscheinlich. Reiner DB48X-Code
sollte daher sowohl wegen der Portabilität als auch wegen der Lesbarkeit
`TypeName` bevorzugen.

Die von `Type` gelieferten Werte sind negativ, beginnen bei `-2` und folgen der
Reihenfolge der Tabelle bei `TypeName` unten. Befehle haben jeweils eine eigene
Typnummer. Die gelieferten Werte sind von Version zu Version nicht garantiert und
können je nach Build-Optionen oder Hardwareplattform abweichen (z. B. können die
Werte auf DM32 oder DM42 verschieden sein). Die Werte der Datentypen sind auch
nicht unbedingt lückenlos. Zum Beispiel kann der `Type` eines Objekts mit Tag in
Version 0.9.1 `-1473` sein und sich im Lauf der Zeit ändern (selten verwendete
Typen haben ein zwei Byte langes Typpräfix).

Für Portabilität `TypeName` verwenden.

## TypeName

Liefert den [Typ](#Type) des Objekts als Text. Zum Beispiel:

```rpl
12 typename`
@ Expecting "integer"
```

Im detaillierten Modus liefert `Type` folgende Werte; die Schreibweise ist
diejenige, die `TypeName` liefert:

* directory (Verzeichnis)
* text (Text)
* list (Liste)
* program (Programm)
* block (Codeblock ohne Anführungszeichen)
* locals (Struktur lokaler Variablen)
* expression (Ausdruck)
* funcall (Funktionsaufruf in einem Ausdruck, z. B. `F(1;2;3)`)
* local (Name einer lokalen Variablen)
* symbol (Name einer globalen Variablen)
* constant (Verweis auf die Konstantenbibliothek, z. B. `ⒸNA`)
* equation (Verweis auf die Gleichungsbibliothek, z. B. `ⒺSimple Shear`)
* xlib (Verweis auf die Bibliothek, z. B. `ⓁDedicace`)
* array (Array)
* menu (Menü)
* unit (z. B. `1_km`)
* assignment (z. B. `X=3`)
* rectangular (komplexe Zahlen wie `2+3ⅈ`)
* polar (komplexe Zahlen wie `2∡30°`)
<!--- DM32 --->
* hex_integer (Zahl mit fester Basis 16)
* dec_integer (Zahl mit fester Basis 10)
* oct_integer (Zahl mit fester Basis 8)
* bin_integer (Zahl mit fester Basis 2)
<!--- !DM32 --->
* based_integer (Zahl in der aktuellen Basis)
<!--- DM32 --->
* hex_bignum (große Zahl mit fester Basis 16)
* dec_bignum (große Zahl mit fester Basis 10)
* oct_bignum (große Zahl mit fester Basis 8)
* bin_bignum (große Zahl mit fester Basis 2)
<!--- !DM32 --->
* based_bignum (große Zahl in der aktuellen Basis)
* bignum (große Ganzzahl, typischerweise mehr als 64 Bit)
* neg_bignum (negative große Ganzzahl)
* integer (typischerweise für Ganzzahlen, deren Wert weniger als 64 Bit belegt)
* neg_integer (negative kleine Ganzzahl)
* fraction (Bruch)
* neg_fraction (negativer Bruch)
* big_fraction (großer Bruch)
* neg_big_fraction (negativer großer Bruch)
* hwfloat (hardwarebeschleunigte binäre 32-Bit-Gleitkommazahl)
* hwdouble (hardwarebeschleunigte binäre 64-Bit-Gleitkommazahl)
* decimal (Dezimalzahl mit variabler Genauigkeit)
* neg_decimal (negative Dezimalzahl mit variabler Genauigkeit)
* comment (Kommentar)
* grob (HP-kompatibles Grafikobjekt)
* bitmap (hardwareoptimierte Bitmap)
* Drop (Befehle haben ihren Namen als Typnamen)
* font (Schriftart)
* dense_font (dichte Schriftart)
* sparse_font (dünn besetzte Schriftart)
* dmcp_font (DMCP-Schriftart)
* tag (Tag)
* polynomial (Polynom)
* standard_uncertainty (Standardunsicherheit)
* relative_uncertainty (relative Unsicherheit)


## PEEK
Low-Level-Lesezugriff auf eine Speicheradresse


## POKE
Low-Level-Schreibzugriff auf eine Speicheradresse


## NEWOB
Eine neue Kopie des gegebenen Objekts erzeugen


## USBFWUPDATE


## PowerOff

Schaltet den Rechner programmgesteuert aus


## SystemSetup

Zeigt das eingebaute System-Setup an


## SaveState

Speichert den Zustand der Maschine auf der Festplatte, wobei der aktuelle
Zustand verwendet wird, falls zuvor einer geladen wurde. Gedacht ist dies z. B.
zum schnellen Sichern des Zustands vor einem System-Upgrade.


## ScreenCapture

Speichert den aktuellen Bildschirminhalt in einer datierten Datei im Flash-Speicher im Verzeichnis `SCREENS/`. Ausgelöst wird dies durch gleichzeitiges *Halten* von 🟨 und _O_. Drückt man die Tasten nacheinander, wird das [DisplayMenu](#displaymenu) aktiviert.


## BatteryVoltage

Liefert die aktuelle Batteriespannung als Wert mit Einheit in Millivolt,
z. B. `2960_mV`. `UVAL` liefert die Zahl allein, etwa für Statistiken.

## USBPowered

Liefert `True`, wenn der Rechner an die USB-Stromversorgung angeschlossen ist.

Programmierer können diesen Befehl in lang laufenden Programmen nutzen, um die
Häufigkeit stromhungriger Operationen wie Bildschirmausgaben anzupassen.

Zum Beispiel zeigt das Bibliotheksprogramm `CollatzConjecture` den belegten
Speicher nur bei USB-Stromversorgung an:

```rpl
ⓁCollatzBenchmark
```

## LowBattery

Liefert `True`, wenn die Batterie des Rechners schwach ist; das ist definiert als
weniger als 1/4 der Ladung zwischen 3000 mV und dem in `MinimumBatteryVoltage`
festgelegten Wert.

Programmierer können diesen Befehl in lang laufenden Programmen nutzen, um ihre
Programme automatisch anzuhalten, damit die Batterie nicht leer wird und der
Speicherinhalt verloren geht.

## DMCPLowBattery

Liefert `True`, wenn die Batterie des Rechners laut der DMCP-Funktion
`get_lowbat_state()` schwach ist. Experimentell erkennt diese Funktion eine
schwache Batterie nicht sehr zuverlässig. Stattdessen `LowBattery` verwenden.

## MinimumBatteryVoltage

Diese Einstellung legt die minimale Batteriespannung in Millivolt fest, bei der
sich der Rechner zum Schutz der Batterie automatisch abschaltet. Der Standardwert
ist 2600 mV, was selbst mit No-Name-Batterien sicher zu sein scheint.

Experimentell kann der DM42 bei deutlich niedrigeren Spannungen als 2,4 V
arbeiten, manche Operationen werden dann aber unzuverlässig oder lösen sogar
einen Reset aus. Insbesondere kann der Rechner möglicherweise nicht ohne Neustart
aufwachen, wobei Benutzerdaten verloren gehen.

Sinkt die Batteriespannung unter `MinimumBatteryVoltage`, schaltet sich der
Rechner automatisch ab und fordert auf dem Bildschirm dazu auf, ihn an die
USB-Stromversorgung anzuschließen oder die Batterie zu wechseln. Mit einem höheren
Wert als dem Standardwert erhält man eine frühzeitige Erinnerung, dass
Ersatzbatterien gekauft werden müssen.


## BatteryRefresh

Diese Einstellung legt das Aktualisierungsintervall in Millisekunden zwischen Prüfungen bzw. Aktualisierungen des Batteriestands fest. Der Standardwert ist `5000` (5 Sekunden).

Ein expliziter Aufruf von `BatteryVoltage`, `USBPowered` oder `LowBattery`
aktualisiert die entsprechenden Werte sofort, aktualisiert aber nicht unbedingt
die Batterieanzeige auf dem Bildschirm.


## DMCPDisplayRefresh

Verwendet auf Hardware-Rechnern die Hintergrund-Bildschirmaktualisierung des
DMCP-Systems. Das ist die Standardeinstellung und dürfte weniger Energie
verbrauchen.


## SoftwareDisplayRefresh

Verwendet auf Hardware-Rechnern die Software-Bildschirmaktualisierung.
Dies sollte nur zum Debuggen verwendet werden.
