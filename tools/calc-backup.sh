#!/bin/bash
#******************************************************************************
# calc-backup.sh                                                  DB48X project
#******************************************************************************
#
#  Sichert den USB-Datenträger eines SwissMicros-Rechners (DM42n, DM42, DM32)
#
#  Kopiert alle Dateien des Rechner-Datenträgers in einen Ordner mit
#  Zeitstempel, prüft die Kopie per SHA-256 und legt optional ein
#  Rohabbild (dd) des ganzen Datenträgers an. Der Rechner wird dabei nur
#  gelesen, nie beschrieben.
#
#  Hinweis: Das installierte Programm (Firmware) liegt im internen Flash
#  und ist über USB nicht auslesbar. Zur Wiederherstellung der
#  Original-Firmware dient der Download bei SwissMicros.
#
#******************************************************************************

set -euo pipefail

VOLNAME="DM42N"
DEST="$HOME/DokumenteLokal/SwissMicros/Backup"
IMAGE=0
EJECT=0

usage()
{
    cat <<EOF
Aufruf: $(basename "$0") [Optionen]

  -v NAME    Name des Rechner-Datenträgers (Standard: $VOLNAME)
  -d ORDNER  Zielordner für Sicherungen (Standard: $DEST)
  --image    Zusätzlich Rohabbild des ganzen Datenträgers anlegen (sudo)
  --eject    Datenträger am Ende auswerfen (Rechner verlässt USB-Modus)
  -h         Diese Hilfe

Vorher am Rechner den USB-Disk-Modus aktivieren (siehe INSTALL.md).
EOF
}

while [ $# -gt 0 ]
do
    case "$1" in
        -v)      VOLNAME="$2"; shift 2 ;;
        -d)      DEST="$2"; shift 2 ;;
        --image) IMAGE=1; shift ;;
        --eject) EJECT=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unbekannte Option: $1" >&2; usage >&2; exit 2 ;;
    esac
done

[ "$(uname -s)" = "Darwin" ] || { echo "Nur für macOS geschrieben." >&2; exit 1; }

MP="/Volumes/$VOLNAME"
if [ ! -d "$MP" ]
then
    echo "Datenträger $MP nicht gefunden." >&2
    echo "USB-Disk-Modus am Rechner aktiv? Eingehängte Datenträger:" >&2
    ls /Volumes >&2
    exit 1
fi

INFO="$(diskutil info "$MP")"
field() { printf '%s\n' "$INFO" | sed -n "s/^ *$1: *//p" | head -1; }

FSTYPE="$(field 'Type (Bundle)')"
LOCATION="$(field 'Device Location')"
WHOLE="$(field 'Part of Whole')"
SIZE="$(field 'Disk Size' | sed 's/ (.*//')"

if [ "$FSTYPE" != "msdos" ]
then
    echo "Warnung: $MP ist kein FAT-Datenträger (Typ: $FSTYPE)." >&2
    echo "Ist das wirklich der Rechner? Abbruch." >&2
    exit 1
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$DEST/$VOLNAME-$STAMP"
mkdir -p "$OUT/files"

echo "==> Sichere $MP ($SIZE, /dev/$WHOLE) nach $OUT"
sync

# Dateien listen und Prüfsummen bilden; macOS-Hilfsdateien ignorieren
checksums()
{
    ( cd "$1" &&
      find . \( -name .Spotlight-V100 -o -name .fseventsd -o -name .Trashes \
                -o -name .TemporaryItems \) -prune -o \
             -type f ! -name '._*' ! -name .DS_Store -print |
      LC_ALL=C sort |
      while IFS= read -r f
      do
          shasum -a 256 "$f"
      done )
}

echo "==> Dateien kopieren"
rsync -rt \
      --exclude .Spotlight-V100 --exclude .fseventsd --exclude .Trashes \
      --exclude .TemporaryItems --exclude '._*' --exclude .DS_Store \
      "$MP/" "$OUT/files/"

echo "==> Kopie prüfen (SHA-256)"
checksums "$MP" > "$OUT/sha256-rechner.txt"
checksums "$OUT/files" > "$OUT/sha256.txt"
if ! cmp -s "$OUT/sha256-rechner.txt" "$OUT/sha256.txt"
then
    echo "FEHLER: Kopie weicht vom Rechner ab:" >&2
    diff "$OUT/sha256-rechner.txt" "$OUT/sha256.txt" >&2 || true
    exit 1
fi
rm "$OUT/sha256-rechner.txt"
COUNT="$(wc -l < "$OUT/sha256.txt" | tr -d ' ')"
echo "    $COUNT Dateien identisch"

if [ "$IMAGE" = 1 ]
then
    if [ "$LOCATION" != "External" ]
    then
        echo "FEHLER: /dev/$WHOLE ist nicht extern ($LOCATION); kein Abbild." >&2
        exit 1
    fi
    echo "==> Rohabbild von /dev/r$WHOLE (sudo fragt nach dem Passwort)"
    sudo dd if="/dev/r$WHOLE" of="$OUT/$VOLNAME.img" bs=1m
    sudo chown "$(id -u):$(id -g)" "$OUT/$VOLNAME.img"
    shasum -a 256 "$OUT/$VOLNAME.img" | sed "s|$OUT/||" > "$OUT/$VOLNAME.img.sha256"
fi

{
    echo "Sicherung:   $STAMP"
    echo "Datenträger: $MP (/dev/$WHOLE, $SIZE)"
    echo "Dateien:     $COUNT"
    [ "$IMAGE" = 1 ] && echo "Rohabbild:   $VOLNAME.img"
    echo
    echo "Firmware-Version (am Rechner unter Setup ablesen und eintragen):"
    echo "  Programm: "
    echo "  DMCP:     "
    echo
    echo "---- diskutil info ----"
    printf '%s\n' "$INFO"
} > "$OUT/info.txt"

echo "==> Inhalt"
( cd "$OUT/files" && ls -la )

if [ "$EJECT" = 1 ]
then
    echo "==> Auswerfen"
    sync
    diskutil eject "$MP"
fi

echo "==> Fertig: $OUT"
