#!/bin/bash
# Build the DB50X WASM version as an offline web app (PWA) in pwa/dist.
#
#   pwa/build.sh          build WASM (make wasm NAME=db50x) and assemble pwa/dist
#   pwa/build.sh certs    create HTTPS certificates with mkcert in pwa/certs
#   pwa/build.sh serve    build, then start the HTTPS server
#   pwa/build.sh publish  build, then replace the main branch of the GitHub
#                         Pages repository by one commit holding pwa/dist
#   pwa/build.sh push     push the source commit to SOURCE_REPO, then
#                         force-push the Pages repository (in that order)
#
# The Pages repository is a separate clone holding only the built files,
# by default ../db50x-pwa next to this repository (PAGES_REPO=... to change).
# It keeps no history: each publish replaces the previous build, so that the
# repository does not grow with every 9 MB WebAssembly file.
#
# LGPL-3.0: the web app carries the license texts and a page (about.html)
# naming the exact source commit, which must be public in SOURCE_REPO for as
# long as the build is online. publish therefore refuses uncommitted changes,
# and push publishes the source before the app.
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
# Optimization of the WebAssembly link step (wasm-opt)
WASM_LINK_OPT="${WASM_LINK_OPT:--O2}"
DIST="$PWA/dist"
PAGES_REPO="${PAGES_REPO:-$TOP/../db50x-pwa}"
# Public repository holding the source of the published web app
SOURCE_REPO="${SOURCE_REPO:-https://github.com/williwusel/db48x}"
SOURCE_BRANCH="${SOURCE_BRANCH:-DB48xWIS}"
EMSCRIPTEN="$TOP/emsdk/upstream/emscripten"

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
    # Same link flags as recorder/make-it-quick/config.wasm.mk, plus:
    # - IDBFS (IndexedDB file system) so that the state/ directory persists;
    # - an optimization level for the link step: without one, emcc links at
    #   -O0 and skips wasm-opt, and the unoptimized ASYNCIFY code is huge;
    # - only the help files this model reads (help/ also holds the other
    #   model's help, PNG files the calculator cannot display, .DS_Store);
    # - library/, which the entries of config/library.csv (Lib menu) load;
    # - larger stacks than the 64 KB C stack and 4 KB ASYNCIFY buffer of
    #   Emscripten: the calculator thread sleeps deep inside help and menus;
    # - pre.js and function names, so that a crash of the calculator thread
    #   reaches the log of the page with a readable call stack.
    local wasm_ldflags="-pthread -fexceptions -sMODULARIZE=0 -sRESERVED_FUNCTION_POINTERS=20 -sPTHREAD_POOL_SIZE=4 --bind $WASM_LINK_OPT"
    wasm_ldflags+=' --embed-file $(TOP)config'
    local f
    for f in "help/$NAME.md" "help/$NAME.idx" help/shifts.bmp help/img library; do
        wasm_ldflags+=" --embed-file \$(TOP)$f@$f"
    done
    wasm_ldflags+=" --exclude-file '*.DS_Store' -sASYNCIFY -lidbfs.js"
    wasm_ldflags+=" -sSTACK_SIZE=1MB -sASYNCIFY_STACK_SIZE=65536"
    wasm_ldflags+=' --pre-js $(TOP)pwa/pre.js --profiling-funcs'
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

    # License texts and notices (LGPL-3.0 and third-party components).
    # Plain .txt, since GitHub Pages serves .md and extensionless files as
    # downloads.
    cp LICENSE.txt "$DIST/LICENSE.txt"
    cp COPYING "$DIST/COPYING.txt"
    cp AUTHORS "$DIST/AUTHORS.txt"
    cp NOTICE.md "$DIST/NOTICE.txt"
    cp THIRD-PARTY-NOTICES.md "$DIST/THIRD-PARTY-NOTICES.txt"
    cp licenses/Apache-2.0.txt "$DIST/Apache-2.0.txt"
    # From the Emscripten actually used, as its runtime and libc are linked in
    cp "$EMSCRIPTEN/LICENSE" "$DIST/Emscripten-LICENSE.txt"
    cp "$EMSCRIPTEN/system/lib/libc/musl/COPYRIGHT" "$DIST/musl-COPYRIGHT.txt"
    cp "$EMSCRIPTEN/system/lib/libcxx/LICENSE.TXT" "$DIST/LLVM-LICENSE.txt"
    local commit commit_text
    commit="$(git rev-parse HEAD)"
    commit_text="$commit"
    case "$version" in
        *-dirty-*) commit_text="$commit (mit lokalen Änderungen, nicht zur Veröffentlichung)" ;;
    esac
    sed -e "s|__VERSION__|$version|" -e "s|__COMMIT_TEXT__|$commit_text|" -e "s|__COMMIT__|$commit|g" \
        -e "s|__SOURCE_REPO__|$SOURCE_REPO|" \
        -e "s|__SOURCE_URL__|$SOURCE_REPO/tree/$commit|g" \
        "$PWA/about.html.in" > "$DIST/about.html"
    local assets
    assets="$(cd "$DIST" && { echo './'; ls -1; } | grep -v '^sw.js$' \
              | awk 'BEGIN{printf "["} {printf "%s\"%s\"", (NR>1?", ":""), $0} END{printf "]"}')"
    sed -e "s|__VERSION__|$version|" -e "s|__ASSETS__|$assets|" \
        "$PWA/sw.js.in" > "$DIST/sw.js"

    echo "==> fertig: $DIST (Version $version)"
    ls -la "$DIST"
}

require_clean() {
    # A published build must correspond to a commit anyone can check out
    local source
    source="$(git -C "$TOP" describe --always --dirty)"
    case "$source" in
        *-dirty) echo "Nicht committete Änderungen: zuerst committen (LGPL:" \
                      "der Quellcode des Builds muss veröffentlicht sein)"
                 exit 1 ;;
    esac
}

publish() {
    [ -d "$PAGES_REPO/.git" ] || { echo "Pages-Repository $PAGES_REPO fehlt"; exit 1; }
    require_clean
    local source commit
    source="$(git -C "$TOP" describe --always)"
    commit="$(git -C "$TOP" rev-parse HEAD)"
    echo "==> $PAGES_REPO (main) ersetzen"
    cd "$PAGES_REPO"
    git switch -q main
    rsync -a --delete --exclude .git --exclude .nojekyll --exclude .DS_Store \
          "$DIST/" ./
    touch .nojekyll
    # One commit without parent replaces the previous build: only the
    # current version is kept, so the repository does not grow
    git checkout -q --orphan pwa-build
    git add -A
    git commit -q -s -m "DB50X PWA $source" -m "Quellcode: $SOURCE_REPO/tree/$commit"
    git branch -q -M main
    git reflog expire --expire=now --all
    git gc -q --prune=now
    echo "==> committet: $(git log -1 --format='%h %s')"
    echo "    Veröffentlichen (erst Quellcode, dann App): $0 push"
}

push() {
    [ -d "$PAGES_REPO/.git" ] || { echo "Pages-Repository $PAGES_REPO fehlt"; exit 1; }
    local commit path remote
    commit="$(git -C "$PAGES_REPO" log -1 --format=%B main \
              | sed -n 's|^Quellcode: .*/tree/||p')"
    [ -n "$commit" ] || { echo "Kein Quellcode-Commit im Build, zuerst: $0 publish"; exit 1; }
    # Remote of this repository pointing to SOURCE_REPO (https or ssh URL)
    path="${SOURCE_REPO#*github.com/}"
    remote="$(git -C "$TOP" remote -v | awk -v p="$path" '
        $3 == "(push)" && ($2 ~ "[:/]" p "(\\.git)?$") { print $1; exit }')"
    if [ -z "$remote" ]; then
        echo "Kein Remote für $SOURCE_REPO. Einmalig anlegen:"
        echo "  git remote add fork $SOURCE_REPO.git"
        exit 1
    fi
    echo "==> Quellcode $commit nach $remote/$SOURCE_BRANCH"
    git -C "$TOP" push "$remote" "$commit:refs/heads/$SOURCE_BRANCH"
    echo "==> Web-App nach $(git -C "$PAGES_REPO" remote get-url origin)"
    git -C "$PAGES_REPO" push --force origin main
    git -C "$PAGES_REPO" gc -q --prune=now
}

case "${1:-build}" in
    certs) certs ;;
    build) build ;;
    serve) build; exec node "$PWA/serve.mjs" ;;
    publish) require_clean; build; publish ;;
    push) push ;;
    *) echo "Verwendung: $0 [build|certs|serve|publish|push]"; exit 1 ;;
esac
