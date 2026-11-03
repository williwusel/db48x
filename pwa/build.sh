#!/bin/bash
# Build the DB50X WASM version as an offline web app (PWA) in pwa/dist.
#
#   pwa/build.sh          build WASM (make wasm NAME=db50x) and assemble pwa/dist
#   pwa/build.sh certs    create HTTPS certificates with mkcert in pwa/certs
#   pwa/build.sh serve    build, then start the HTTPS server
#   pwa/build.sh publish  build, then commit pwa/dist to the main branch of
#                         the GitHub Pages repository (pushing is left to you)
#
# The Pages repository is a separate clone holding only the built files,
# by default ../db50x-pwa next to this repository (PAGES_REPO=... to change).
#
# The built-in help is German (doc-de/) by default; HELP_LANG=en for English.
#
set -euo pipefail

PWA="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "$PWA/.." && pwd)"
NAME="${NAME:-db50x}"
# Colour build like the DB50X App Store app (COLOR= for black and white)
COLOR="${COLOR-color}"
# Language of the built-in help: de (doc-de/) or en (doc/)
HELP_LANG="${HELP_LANG:-de}"
DIST="$PWA/dist"
PAGES_REPO="${PAGES_REPO:-$TOP/../db50x-pwa}"

certs() {
    command -v mkcert >/dev/null || { echo "mkcert fehlt: brew install mkcert"; exit 1; }
    mkcert -install
    local host
    host="$(scutil --get LocalHostName 2>/dev/null || hostname -s).local"
    local ips
    ips="$(ifconfig | awk '/inet / && $2 != "127.0.0.1" {print $2}')"
    mkdir -p "$PWA/certs"
    # shellcheck disable=SC2086
    mkcert -cert-file "$PWA/certs/cert.pem" -key-file "$PWA/certs/key.pem" \
           "$host" localhost 127.0.0.1 $ips
    echo
    echo "Root-Zertifikat für iPhone/iPad (per AirDrop schicken):"
    echo "  $(mkcert -CAROOT)/rootCA.pem"
}

build() {
    cd "$TOP"
    # Build tag, shown by the Version command and at app start
    local tag
    tag="pwa-$(date +%Y%m%d-%H%M)"
    # Workaround for an upstream build issue: recorder/recorder.c includes
    # config.h, but the WASM build has an empty CONFIG_wasm, so none is
    # generated. Letting make-it-quick probe the features does not help
    # either: it runs each test program after compiling it, and emcc output
    # (JavaScript named .exe) cannot be executed, so every probe says "no"
    # and recorder.c then defines MinGW fallbacks that clash with
    # Emscripten's libc. So write the correct values for Emscripten here.
    local target="${TARGET:-release}"
    local cfgdir="$TOP/.build/wasm/${COLOR:+color-}dm32-wasm/$target"
    mkdir -p "$cfgdir"
    cat > "$cfgdir/config.h" <<'CFG'
/* Written by pwa/build.sh: feature set of Emscripten's libc (musl) */
#define HAVE_SIGACTION 1
#define HAVE_REGEX_H 1
#define HAVE_SYS_MMAN_H 1
#define HAVE_SIGNAL_H 1
#define HAVE_DRAND48 1
/* #undef HAVE_LIBREGEX */
#define HAVE_SETLINEBUF 1
#define HAVE_SIGSTKSZ 1
#define HAVE_STRSIGNAL 1
CFG
    # Same link flags as recorder/make-it-quick/config.wasm.mk, plus IDBFS
    # (IndexedDB file system) so that the state/ directory can persist.
    local wasm_ldflags='-pthread -fexceptions -sMODULARIZE=0 -sRESERVED_FUNCTION_POINTERS=20 -sPTHREAD_POOL_SIZE=4 --bind --embed-file $(TOP)config --embed-file $(TOP)help -sASYNCIFY -lidbfs.js'
    # Colour: the Makefile only sets CONFIG_COLOR for Qt (qmake) builds, so
    # add it through the (otherwise unused) platform defines.
    local make_target=wasm color_defines=
    if [ -n "$COLOR" ]; then
        make_target=color-wasm
        color_defines=CONFIG_COLOR
    fi
    # The tag is a define, which make does not track: recompile the one
    # file that uses it (Version command) so that it is always current.
    local extra_defines="$color_defines WASM_BUILD_TAG=\\\"$tag\\\""
    touch src/command.cc
    # Always regenerate the help: make only rebuilds it when doc/ is newer,
    # so it would otherwise keep whichever language was generated last.
    case "$HELP_LANG" in
        de) echo "==> deutsche Hilfe aus doc-de/"
            bash tools/build-help-de.sh "$NAME" ;;
        en) echo "==> englische Hilfe aus doc/"
            rm -f "help/$NAME.md" "help/$NAME.idx" ;;
        *)  echo "HELP_LANG=$HELP_LANG unbekannt (de oder en)"; exit 1 ;;
    esac
    echo "==> make $make_target NAME=$NAME"
    make "$make_target" NAME="$NAME" TARGET="$target" \
         LDFLAGS_BUILDENV_wasm="$wasm_ldflags" DEFINES_dmcp="$extra_defines"

    local js="wasm/$NAME.js" wasm="wasm/$NAME.wasm"
    [ -f "$js" ] && [ -f "$wasm" ] || { echo "Build-Ausgabe $js / $wasm fehlt"; exit 1; }

    echo "==> pwa/dist zusammenstellen"
    rm -rf "$DIST"
    mkdir -p "$DIST"
    cp "$js" "$wasm" "$DIST/"
    # Older Emscripten versions emit a separate pthread worker script
    [ -f "wasm/$NAME.worker.js" ] && cp "wasm/$NAME.worker.js" "$DIST/"
    [ -f "wasm/$NAME.data" ] && cp "wasm/$NAME.data" "$DIST/"
    cp wasm/keyboard-db48x.png "$DIST/keyboard.png"
    cp wasm/logo.png "$DIST/icon.png"
    cp "$PWA/manifest.webmanifest" "$DIST/"
    local version
    version="$(git describe --always --dirty 2>/dev/null || echo dev)-$tag"
    sed -e "s/__WASM_JS__/$NAME.js/" -e "s/__BUILD_VERSION__/$version/" \
        -e "s/__COLOR__/$([ -n "$COLOR" ] && echo true || echo false)/" \
        "$PWA/index.html" > "$DIST/index.html"
    local assets
    assets="$(cd "$DIST" && { echo './'; ls -1; } | grep -v '^sw.js$' \
              | awk 'BEGIN{printf "["} {printf "%s\"%s\"", (NR>1?", ":""), $0} END{printf "]"}')"
    sed -e "s|__VERSION__|$version|" -e "s|__ASSETS__|$assets|" \
        "$PWA/sw.js.in" > "$DIST/sw.js"

    echo "==> fertig: $DIST (Version $version)"
    ls -la "$DIST"
}

publish() {
    [ -d "$PAGES_REPO/.git" ] || { echo "Pages-Repository $PAGES_REPO fehlt"; exit 1; }
    local source
    source="$(git -C "$TOP" describe --always --dirty)"
    echo "==> $PAGES_REPO (main) aktualisieren"
    cd "$PAGES_REPO"
    git switch -q main
    rsync -a --delete --exclude .git --exclude .nojekyll --exclude .DS_Store \
          "$DIST/" ./
    touch .nojekyll
    git add -A
    git commit -q -s -m "DB50X PWA $source"
    echo "==> committet: $(git log -1 --format='%h %s')"
    echo "    Veröffentlichen: git -C $PAGES_REPO push"
}

case "${1:-build}" in
    certs) certs ;;
    build) build ;;
    serve) build; exec node "$PWA/serve.mjs" ;;
    publish) build; publish ;;
    *) echo "Verwendung: $0 [build|certs|serve|publish]"; exit 1 ;;
esac
