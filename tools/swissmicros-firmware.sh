#!/bin/bash
#******************************************************************************
# swissmicros-firmware.sh                                         DB48X project
#******************************************************************************
#
#  Lädt die aktuelle Original-Firmware von SwissMicros herunter
#
#  Liest die Verzeichnisliste auf technical.swissmicros.com, lädt alle
#  Dateien der aktuellen Version samt Unterordnern (außer älteren
#  Versionen) und legt sie in einem Ordner pro Version ab. Ist die
#  Version schon vollständig vorhanden, wird nichts erneut geladen.
#
#******************************************************************************

set -euo pipefail

MODEL="dm42n"
DEST="$HOME/DokumenteLokal/SwissMicros/Firmware"
BASE="https://technical.swissmicros.com"

usage()
{
    cat <<EOF
Aufruf: $(basename "$0") [Optionen]

  -m MODELL  dm42n, dm42 oder dm32 (Standard: $MODEL)
  -d ORDNER  Zielordner (Standard: $DEST)
  -h         Diese Hilfe

Ablage: ORDNER/MODELL/<Version>/, dazu ein Verweis ORDNER/MODELL/latest
EOF
}

while [ $# -gt 0 ]
do
    case "$1" in
        -m) MODEL="$2"; shift 2 ;;
        -d) DEST="$2"; shift 2 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unbekannte Option: $1" >&2; usage >&2; exit 2 ;;
    esac
done

case "$MODEL" in
    dm42n) DIR="dm42/firmware_dm42n" ;;
    dm42)  DIR="dm42/firmware" ;;
    dm32)  DIR="dm32/firmware" ;;
    *) echo "Unbekanntes Modell: $MODEL" >&2; exit 2 ;;
esac

CURL=(curl --fail --silent --show-error --location --proto =https
      --retry 3 --connect-timeout 20)

# Einträge einer Apache-Verzeichnisliste: Dateien und Unterordner
listing()
{
    "${CURL[@]}" "$BASE/$1/" |
        grep -oE 'href="[^"]*"' |
        sed -e 's/^href="//' -e 's/"$//' |
        grep -vE ':|^[/?#.]|^previous_versions/$' |
        awk '!seen[$0]++'
}

echo "==> Verzeichnisliste $BASE/$DIR/"
ENTRIES="$(listing "$DIR")"

# Version aus dem Namen der Kombi-Datei (DMCP + Programm) oder des Programms
VERSION="$(printf '%s\n' "$ENTRIES" | grep -E '^DMCP[0-9]*_flash_.*\.bin$' |
           head -1 | sed 's/\.bin$//')"
if [ -z "$VERSION" ]
then
    VERSION="$(printf '%s\n' "$ENTRIES" | grep -E '\.(pg5|pgm)$' |
               head -1 | sed -E 's/\.(pg5|pgm)$//')"
fi
if [ -z "$VERSION" ]
then
    echo "FEHLER: Keine Firmware in der Liste gefunden; Seite geändert?" >&2
    printf '%s\n' "$ENTRIES" >&2
    exit 1
fi
echo "    Aktuell: $VERSION"

# Dateien sammeln: oberste Ebene und eine Ebene Unterordner
FILES=""
while IFS= read -r e
do
    case "$e" in
        */)
            while IFS= read -r f
            do
                case "$f" in
                    */) ;;
                    *) FILES="$FILES$e$f"$'\n' ;;
                esac
            done < <(listing "$DIR/${e%/}")
            ;;
        *)  FILES="$FILES$e"$'\n' ;;
    esac
done <<< "$ENTRIES"

TARGET="$DEST/$MODEL/$VERSION"
if [ -f "$TARGET/SHA256SUMS" ]
then
    echo "==> $VERSION ist schon vorhanden: $TARGET"
    if ! ( cd "$TARGET" && shasum -a 256 -c --quiet SHA256SUMS )
    then
        echo "FEHLER: Dateien in $TARGET sind verändert oder beschädigt." >&2
        exit 1
    fi
    echo "    Prüfsummen in Ordnung"
    exit 0
fi

mkdir -p "$DEST/$MODEL"
TMP="$(mktemp -d "$DEST/$MODEL/.download.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo "==> Herunterladen nach $TARGET"
while IFS= read -r f
do
    [ -n "$f" ] || continue
    mkdir -p "$TMP/$(dirname "$f")"
    URL="$BASE/$DIR/$f"
    SIZE="$("${CURL[@]}" --head "$URL" |
            tr -d '\r' | awk 'tolower($1)=="content-length:" { n=$2 } END { print n }')"
    "${CURL[@]}" --remote-time -o "$TMP/$f" "$URL"
    GOT="$(stat -f %z "$TMP/$f")"
    if [ -n "$SIZE" ] && [ "$SIZE" != "$GOT" ]
    then
        echo "FEHLER: $f hat $GOT statt $SIZE Bytes" >&2
        exit 1
    fi
    printf '    %-45s %9s Bytes\n' "$f" "$GOT"
done <<< "$FILES"

SUMS="$( cd "$TMP" && find . -type f | LC_ALL=C sort | sed 's|^\./||' |
          while IFS= read -r f; do shasum -a 256 "$f"; done )"
printf '%s\n' "$SUMS" > "$TMP/SHA256SUMS"
{
    echo "Modell:  $MODEL"
    echo "Version: $VERSION"
    echo "Quelle:  $BASE/$DIR/"
    echo "Geladen: $(date '+%Y-%m-%d %H:%M:%S')"
} > "$TMP/QUELLE.txt"

chmod 755 "$TMP"
mv "$TMP" "$TARGET"
trap - EXIT
ln -sfn "$VERSION" "$DEST/$MODEL/latest"

echo "==> Fertig: $TARGET"
