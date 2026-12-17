#!/bin/bash
# Build the built-in help (help/db48x.md, help/db50x.md and their .idx index)
# from the German documentation in doc-de/ instead of doc/.
#
# Usage, from the repository root:
#   tools/build-help-de.sh            # German help for DB48X and DB50X
#   tools/build-help-de.sh db50x      # only DB50X (DM32)
#   tools/build-help-de.sh dm42n      # DB50X for the DM42n (help/db50x.md)
#   OUT=/some/dir tools/build-help-de.sh dm42n   # write elsewhere than help/
#   make sims    (or make release / make install)
#
# The generated help files are newer than the English sources in doc/, so make
# keeps them as long as doc/ is not modified. Run this script again after each
# change in doc-de/ or after a "git pull" that touched doc/.
# To return to the English help: "touch doc/*.md" and run make again.
#
# Pipeline identical to the help/$(NAME).md rule of the Makefile.

set -euo pipefail
cd "$(dirname "$0")/.."

DOC=${DOC:-doc-de}
OUT=${OUT:-help}
NAMES=${*:-db48x db50x}

for TARGET in $NAMES; do
    NAME=$TARGET
    case $TARGET in
        db48x) MODEL=dm42; PRODUCT_MACHINE=DM42; HELP_MACHINE=DM42 ;;
        db50x) MODEL=dm32; PRODUCT_MACHINE=DM32; HELP_MACHINE=DM32 ;;
        dm42n) NAME=db50x; MODEL=dm42; PRODUCT_MACHINE=DM42n; HELP_MACHINE=DM42 ;;
        *) echo "Unknown target $TARGET (use db48x, db50x or dm42n)" >&2; exit 1 ;;
    esac
    PRODUCT_NAME=$(echo "$NAME" | tr '[:lower:]' '[:upper:]')

    SOURCES=$(ls $DOC/*.md $DOC/calc-help/*.md $DOC/commands/*.md \
                  | grep -v "^$DOC/8-menus-tree-" | sort)
    SOURCES="$SOURCES $DOC/8-menus-tree-$MODEL.md"

    mkdir -p "$OUT"
    cat $SOURCES |
    sed -e "/<!--- $HELP_MACHINE --->/,/<!--- !$HELP_MACHINE --->/s/$HELP_MACHINE/KEEP_IT/g" \
        -e '/<!--- DM.* --->/,/<!--- !DM.* --->/d' \
        -e '/<!--- KEEP_IT --->/d' \
        -e '/<!--- !KEEP_IT --->/d' \
        -e "s/KEEP_IT/$PRODUCT_MACHINE/g" \
        -e "s/DB48X/$PRODUCT_NAME/g" \
        -e "s/db48x.md/$NAME.md/g" \
        -e "s/DM42/$PRODUCT_MACHINE/g" | tr -d '\r' > "$OUT/$NAME.md"

    grep -b '^#\|^\* `[^`]*`' "$OUT/$NAME.md" \
        | sed -e 's/:\(\* `[^`]*`\).*/:\1/g' | sort -k2 -t: > "$OUT/$NAME.idx"
    if [ "$(wc -L < "$OUT/$NAME.idx")" -ge 80 ]; then
        echo "Warning: some help header in $OUT/$NAME.idx exceeds 80 bytes" >&2
    fi
    echo "$OUT/$NAME.md and $OUT/$NAME.idx generated from $DOC/"
done

# Images are language-neutral: always take them from doc/
cp doc/*.png "$OUT"/ 2>/dev/null || true
mkdir -p "$OUT"/img
rsync -a --delete doc/img/*.bmp "$OUT"/img/ 2>/dev/null || true
