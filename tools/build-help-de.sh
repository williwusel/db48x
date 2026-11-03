#!/bin/bash
# Build the built-in help (help/db48x.md, help/db50x.md and their .idx index)
# from the German documentation in doc-de/ instead of doc/.
#
# Usage, from the repository root:
#   tools/build-help-de.sh            # German help for DB48X and DB50X
#   tools/build-help-de.sh db50x      # only DB50X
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
NAMES=${*:-db48x db50x}

for NAME in $NAMES; do
    case $NAME in
        db48x) MODEL=dm42; PRODUCT_MACHINE=DM42; HELP_MACHINE=DM42 ;;
        db50x) MODEL=dm32; PRODUCT_MACHINE=DM32; HELP_MACHINE=DM32 ;;
        *) echo "Unknown target $NAME (use db48x or db50x)" >&2; exit 1 ;;
    esac
    PRODUCT_NAME=$(echo "$NAME" | tr '[:lower:]' '[:upper:]')

    SOURCES=$(ls $DOC/*.md $DOC/calc-help/*.md $DOC/commands/*.md \
                  | grep -v "^$DOC/8-menus-tree-" | sort)
    SOURCES="$SOURCES $DOC/8-menus-tree-$MODEL.md"

    mkdir -p help
    cat $SOURCES |
    sed -e "/<!--- $HELP_MACHINE --->/,/<!--- !$HELP_MACHINE --->/s/$HELP_MACHINE/KEEP_IT/g" \
        -e '/<!--- DM.* --->/,/<!--- !DM.* --->/d' \
        -e '/<!--- KEEP_IT --->/d' \
        -e '/<!--- !KEEP_IT --->/d' \
        -e "s/KEEP_IT/$PRODUCT_MACHINE/g" \
        -e "s/DB48X/$PRODUCT_NAME/g" \
        -e "s/db48x.md/$NAME.md/g" \
        -e "s/DM42/$PRODUCT_MACHINE/g" | tr -d '\r' > help/$NAME.md

    grep -b '^#\|^\* `[^`]*`' help/$NAME.md \
        | sed -e 's/:\(\* `[^`]*`\).*/:\1/g' | sort -k2 -t: > help/$NAME.idx
    if [ "$(wc -L < help/$NAME.idx)" -ge 80 ]; then
        echo "Warning: some help header in help/$NAME.idx exceeds 80 bytes" >&2
    fi
    echo "help/$NAME.md and help/$NAME.idx generated from $DOC/"
done

# Images are language-neutral: always take them from doc/
cp doc/*.png help/ 2>/dev/null || true
mkdir -p help/img
rsync -a --delete doc/img/*.bmp help/img/ 2>/dev/null || true
