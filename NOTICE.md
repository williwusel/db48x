# Notice: modified version of DB48X

This repository (branch `DB48xWIS`) is a modified version of
[DB48X](https://github.com/c3d/db48x), based on release `v0.10.0`
(2026-10-12). It was modified by williwusel between 2026-10-31 and the date
of the latest commit on this branch. The complete list of changes is the
history of this branch: `git log v0.10.0..DB48xWIS`.

DB48X is Copyright (c) 2022-2026, the DB48X authors (see `AUTHORS`).
Modifications are Copyright (c) 2026 williwusel and are released under the
same license as DB48X.

## License

DB48X and this modified version are licensed under the GNU Lesser General
Public License, version 3 (`LICENSE.txt`). The LGPL is a set of additional
permissions on top of the GNU General Public License, version 3, whose text
is in `COPYING`. Components from other authors and their licenses are listed
in `THIRD-PARTY-NOTICES.md`.

This program is distributed in the hope that it will be useful, but WITHOUT
ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
FOR A PARTICULAR PURPOSE.

## Main changes compared to DB48X v0.10.0

- `doc-de/`: German translation of the documentation and built-in help,
  `tools/build-help-de.sh` and related scripts to build it.
- `pwa/`: offline web app (PWA) of the DB50X WebAssembly build, with
  persistent state and a colour display.
- `src/dmcp/main.cc`, `src/dmcp/sysmenu.*`, `src/wasm/emcc.h`,
  `src/command.cc`: state saving and a build tag in the WebAssembly build
  (code behind `#if WASM` / `WASM_BUILD_TAG`).
- `sim/dmcp.cpp`, `sim/sim-window.cpp`, `sim/help/img.qrc`: simulator and web
  app messages for DMCP menu entries that only exist on the calculator.
- `doc/commands/settings.md`, `help/`: documentation of the date display
  settings, regenerated help files.
- `tools/calc-backup.sh`, `tools/calc-install.sh`,
  `tools/swissmicros-firmware.sh`: helper scripts for SwissMicros calculators.

The firmware built from this branch for the calculator does not differ from
DB48X v0.10.0 except for the help files.

## Source code of the web app

Every published build of the web app shows the exact commit it was built from
on its page "Lizenz & Quellcode" (`about.html`), with a link to that commit in
this repository. To rebuild it:

    git clone --recursive https://github.com/williwusel/db48x.git
    cd db48x
    git checkout <commit>
    git submodule update --init --recursive
    pwa/build.sh

---

# Hinweis: Veränderte Fassung von DB48X

Dieses Repository (Branch `DB48xWIS`) ist eine veränderte Fassung von
[DB48X](https://github.com/c3d/db48x) auf Basis des Release `v0.10.0`
(12.10.2026), verändert von williwusel seit dem 31.10.2026. Alle Änderungen
zeigt `git log v0.10.0..DB48xWIS`; eine Übersicht steht oben.

Lizenz: GNU LGPL Version 3 (`LICENSE.txt`), die auf der GNU GPL Version 3
(`COPYING`) aufbaut. Fremdkomponenten: `THIRD-PARTY-NOTICES.md`. Es gibt
keinerlei Gewährleistung.

Jeder veröffentlichte Build der Web-App nennt auf der Seite „Lizenz &
Quellcode“ den Commit, aus dem er gebaut wurde, mit Link auf den Quellcode.
