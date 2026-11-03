## config/library.csv

Mit dieser Datei lassen sich eigene Bibliothekseinträge hinzufügen oder
eingebaute überschreiben. Einträge sind RPL-Objekte, die der Rechner bei Bedarf
lädt und die man über ihren Namen aus dem Menü `Lib` oder mit dem Präfix `Ⓛ`
aufruft.

Die erste Spalte wird entweder interpretiert als:
- eine Menübeschriftung (wenn es keine zweite Spalte gibt);
- der Name eines Bibliothekseintrags.

Die zweite Spalte wird als Wert des Eintrags interpretiert.

Eine Menühierarchie entsteht, indem man in der Menübeschriftung einen
Schrägstrich als Trennzeichen zwischen den Ebenen verwendet.

```
"Astronomy"

"Astronomy/Ephemeris Orbital Elements"
	"PeriSel",	"=/library/PeriSel.48s"
```

Nur die tiefste Menüebene darf Einträge enthalten.


### Die drei Formen eines Werts

Der Wert wird auf eine von drei Arten gelesen:

- `"="` allein lädt das Objekt aus einer nach dem Eintrag benannten Datei im
  Verzeichnis `library/`;
- `"=path"` lädt es aus diesem Pfad;
- alles andere wird direkt als RPL-Objekt geparst.

```
	"KineticEnergy",	"="			; library/KineticEnergy.48s
	"PeriSel",	"=/library/PeriSel.48s"	; that exact path
	"Dedicace",	"""À tous ceux…"""	; a text object, inline
```


### Dateinamen müssen ASCII sein

Die Beschriftung darf beliebige Zeichen enthalten, der Dateiname nicht.

Der Rechner liest sein FAT-Dateisystem über FatFs, das keine Datei öffnen kann,
deren Name nicht aus ASCII-Zeichen besteht. Der Eintrag scheitert dann mit
`Invalid or unknown library entry` oder, wenn er indirekt über eine Gleichung
erreicht wird, mit der weit weniger offensichtlichen Meldung
`Root error: Unable to solve for all variables`.

Am stärksten trifft das die reine Form `"="`, die den Dateinamen aus dem Namen
des Eintrags ableitet. Ein Eintrag namens `☿Φf`, geschrieben als

```
	"☿Φf",	"="
```

sucht nach `library/☿Φf.48s`, was das Gerät nicht öffnen kann. Solchen Einträgen
einen expliziten ASCII-Pfad geben und die Beschriftung unverändert lassen:

```
	"☿Φf",	"=/library/Astronomy/MerPhif.48s"
```

Im Qt-Simulator ist davon nichts zu sehen: Er liest dieselben Dateien aus einem
Dateisystem, das solche Namen akzeptiert. Siehe #1722, wo 42 von 93 Programmen
auf einem DM32 unbrauchbar waren, im Simulator aber alle funktionierten.


### Die Reihenfolge in der Datei ist wichtig

Einträge werden nach ihrer Position nummeriert (Abschnitte nicht mitgezählt),
und `Attach` und `Detach` akzeptieren diese Nummern. Das Einfügen eines Eintrags
nummeriert alles danach neu.

Die Abschnitte der obersten Ebene belegen die Softkeys des Menüs `Lib` in der
Reihenfolge der Datei; das Einfügen eines Abschnitts verschiebt also jeden
darunterliegenden Abschnitt um eine Taste. Die Tests in `src/tests.cc`
navigieren dieses Menü über die Tastenposition und müssen nachgezogen werden:
Sie wechselten von `F3` zu `F4`, als ein Abschnitt `Astronomy` eingefügt wurde,
und zu `F5`, als `Astronautics` hinzukam.

Hinzufügen am Ende kostet nichts. Einfügen ist ebenfalls in Ordnung, aber dann
sollte man diese Tests im selben Commit anpassen.


### Dateien in Unterverzeichnissen müssen mitpaketiert werden

Das Makefile liefert `library/*.48[sSbB]` und `library/*/*.48[sSbB]` aus, also
eine Ebene von Unterverzeichnissen. Ein Programm zwei Ebenen tiefer wird nie auf
den Rechner kopiert, und `library.csv` verweist dann auf eine Datei, die nicht
vorhanden ist.
