#!/bin/bash
# German help for the DB50X macOS simulator.
#
#   bash tools/install-help-de-mac.sh          # help only (seconds)
#   bash tools/install-help-de-mac.sh --build  # also rebuild db50x.app
#
# The simulator does not read help/ from the repository: on first start it
# copies its resources to ~/Library/Application Support/DB48X/DB48X and then
# only uses that copy. This script refreshes the help files there.

set -euo pipefail
cd "$(dirname "$0")/.."

bash tools/build-help-de.sh db50x

if [ "${1:-}" = "--build" ]; then
    make color-dm32-sim
fi

DATA="$HOME/Library/Application Support/DB48X/DB48X"
mkdir -p "$DATA/help/img"
cp help/db50x.md help/db50x.idx "$DATA/help/"
cp help/img/*.bmp "$DATA/help/img/" 2>/dev/null || true
echo "German help installed in $DATA/help"
echo "Quit and restart db50x.app to see it."
