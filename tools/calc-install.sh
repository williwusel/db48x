#!/bin/bash
#******************************************************************************
# calc-install.sh                                                 DB48X project
#******************************************************************************
#
#  Installiert ein DB50X-Paket in zwei Durchgängen auf einen DM42n / DM32
#
#  Das vollständige Paket ist größer als das FAT-Laufwerk des Rechners
#  (6 MB, 4-KB-Cluster). Deshalb:
#
#    1  Entfernt die Reste der Original-Firmware (HELP, PROGRAMS,
#       HISTORY.md, OFFIMG; nur wenn eine Sicherung sie enthält) und kopiert
#       Programm, QSPI, Tastenbelegung, Konfiguration und Hilfetext.
#       Danach am Rechner QSPI und Programm laden.
#    2  Löscht Programm- und QSPI-Datei (sie liegen dann im Flash) und
#       kopiert Hilfebilder und Bibliothek.
#
#  Jede kopierte Datei wird byteweise mit dem Paket verglichen.
#
#******************************************************************************

set -euo pipefail

VOLNAME="DM42N"
PKG="$HOME/DokumenteLokal/SwissMicros/DB50X/v0.10.0-dm42n-de"
BACKUPS="$HOME/DokumenteLokal/SwissMicros/Backup"
NAME="db50x"
EJECT=1

PHASE1_FILES="$NAME.pg5 ${NAME}_qspi.bin keymap.bin config state
              help/$NAME.md help/$NAME.idx help/shifts.bmp"
PHASE2_FILES="help/img library"
STOCK_FILES="HELP PROGRAMS HISTORY.md OFFIMG"

usage()
{
    cat <<EOF
Aufruf: $(basename "$0") [Optionen] 1|2|n|p

  1, 2       Durchgang 1 bzw. 2 (siehe Kopf des Skripts)
  n          Neu nach dem Formatieren: alles außer Programm, QSPI und
             Tastenbelegung (die liegen schon im Flash)
  p          Nur prüfen, ob alles Installierte dem Paket entspricht

  -v NAME    Name des Rechner-Datenträgers (Standard: $VOLNAME)
  -p ORDNER  Entpacktes Paket (Standard: $PKG)
  -n         Datenträger am Ende nicht auswerfen
  -h         Diese Hilfe
EOF
}

while [ $# -gt 0 ]
do
    case "$1" in
        -v) VOLNAME="$2"; shift 2 ;;
        -p) PKG="$2"; shift 2 ;;
        -n) EJECT=0; shift ;;
        -h|--help) usage; exit 0 ;;
        1|2|n|p) PHASE="$1"; shift ;;
        *) echo "Unbekannte Option: $1" >&2; usage >&2; exit 2 ;;
    esac
done
[ -n "${PHASE:-}" ] || { usage >&2; exit 2; }

MP="/Volumes/$VOLNAME"
[ -d "$MP" ] || { echo "Datenträger $MP nicht gefunden (USB-Disk aktiv?)" >&2; exit 1; }
FSTYPE="$(diskutil info "$MP" | sed -n 's/^ *Type (Bundle): *//p')"
[ "$FSTYPE" = "msdos" ] || { echo "$MP ist kein FAT-Datenträger ($FSTYPE)" >&2; exit 1; }
[ -f "$PKG/$NAME.pg5" ] || { echo "Paket $PKG unvollständig" >&2; exit 1; }

free_space() { df -k "$MP" | awk 'NR==2 { printf "%.2f MB frei", $4/1024 }'; }

# Wahr, wenn eine Sicherung Dateien unter dem Namen $1 enthält
in_backup()
{
    grep -qsE "  \./$1(/|$)" "$BACKUPS"/*/sha256.txt
}

# DMCP 3.55 ist bei Dauerlast über USB schon abgestürzt: kurze Pausen
pause_every()
{
    if [ $(($1 % 50)) = 0 ]
    then
        sync
        sleep 1
    fi
}

# Dateien des Pakets auflisten, ohne macOS-Hilfsdateien
package_files()
{
    ( cd "$PKG" && find "$@" -type f ! -name '._*' ! -name .DS_Store |
          LC_ALL=C sort )
}

# Dateien einzeln kopieren und prüfen
#
# macOS hängt neuen Dateien Attribute an (com.apple.provenance), die auf
# FAT als "._Name" mit eigenem 4-KB-Cluster landen. Bei Hunderten Dateien
# würde das Laufwerk volllaufen, darum wird jede sofort wieder gelöscht.
install_files()
{
    echo "==> Kopieren: $*"
    local f d bad=0 n=0
    while IFS= read -r f
    do
        d="$(dirname "$f")"
        if [ ! -d "$MP/$d" ]
        then
            mkdir -p "$MP/$d"
            find "$MP" -name '._*' -delete
        fi
        cp -X "$PKG/$f" "$MP/$f"
        rm -f "$MP/$d/._$(basename "$f")"
        n=$((n + 1))
        pause_every "$n"
    done < <(package_files "$@")
    find "$MP" -name '._*' -delete
    sync
    echo "    $n Dateien kopiert"
    verify_files "$@"
}

# Dateien auf dem Rechner byteweise mit dem Paket vergleichen
verify_files()
{
    echo "==> Prüfen: $*"
    local f bad=0 n=0
    while IFS= read -r f
    do
        if [ ! -d "$MP" ]
        then
            echo "FEHLER: $MP ist weg (USB-Disk beendet?), Prüfung abgebrochen." >&2
            echo "USB-Disk wieder aktivieren und '$(basename "$0") p' ausführen." >&2
            exit 1
        fi
        if ! cmp -s "$PKG/$f" "$MP/$f"
        then
            echo "    FEHLER: $f" >&2
            bad=1
        fi
        n=$((n + 1))
        pause_every "$n"
    done < <(package_files "$@")
    [ "$bad" = 0 ] || { echo "Kopie fehlerhaft, bitte wiederholen." >&2; exit 1; }
    echo "    $n Dateien in Ordnung"
}

echo "==> $MP: $(free_space)"

case "$PHASE" in
1)
    for f in $STOCK_FILES
    do
        [ -e "$MP/$f" ] || continue
        if ! in_backup "$f"
        then
            echo "FEHLER: $f ist in keiner Sicherung unter $BACKUPS." >&2
            echo "Zuerst tools/calc-backup.sh ausführen." >&2
            exit 1
        fi
        echo "==> Entfernen (gesichert): $f"
        rm -rf "${MP:?}/$f"
    done
    # shellcheck disable=SC2086
    install_files $PHASE1_FILES
    ;;
2)
    for f in "$NAME.pg5" "${NAME}_qspi.bin"
    do
        if [ -e "$MP/$f" ]
        then
            echo "==> Entfernen (im Flash geladen): $f"
            rm -f "${MP:?}/$f"
        fi
    done
    # shellcheck disable=SC2086
    install_files $PHASE2_FILES
    ;;
n)
    # shellcheck disable=SC2086
    install_files config state help library
    ;;
p)
    # Programm, QSPI und Tastenbelegung übernimmt DMCP und löscht sie dann
    verify_files config state "help/$NAME.md" "help/$NAME.idx" \
                 help/shifts.bmp $PHASE2_FILES
    ;;
esac

echo "==> $MP: $(free_space)"

if [ "$EJECT" = 1 ]
then
    echo "==> Auswerfen"
    sync
    diskutil eject "$MP"
fi
echo "==> $([ "$PHASE" = p ] && echo Prüfung || echo "Durchgang $PHASE") fertig"
