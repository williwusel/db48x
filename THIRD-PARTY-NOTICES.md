# Third-party components

DB48X itself is licensed under the GNU LGPL v3 (`LICENSE.txt`, which builds on
the GNU GPL v3 in `COPYING`). The following components by other authors are
part of the source tree or of the programs built from it.

| Component | Where | Used in | License |
| --------- | ----- | ------- | ------- |
| Recorder (Christophe de Dinechin) | `recorder/` (submodule) | all builds | GNU LGPL v3, `recorder/COPYING` |
| DMCP / DMCP5 SDK (SwissMicros) | `dmcp/`, `dmcp5/` (submodules) | calculator firmware | BSD 3-Clause, `dmcp/LICENSE`, `dmcp5/LICENSE` |
| Fog Sans, derived from Intel Clear Sans | `fonts/FogSans*.{sfd,ttf}`, generated `fonts/*Font.cc` | all builds | Apache License 2.0, `licenses/Apache-2.0.txt` |
| Emscripten runtime and system libraries | `emsdk/` (submodule, tools downloaded by `make wasm`) | web app (WebAssembly) | MIT / University of Illinois NCSA, musl libc: MIT, LLVM libc++, libc++abi, compiler-rt: Apache 2.0 with LLVM Exceptions |

Fog Sans: Font software Copyright (c) 2012 Intel Corporation. Licensed under
the Apache License, Version 2.0. The DB48X fonts in `fonts/*Font.cc` are
bitmap renderings of it, made by `tools/ttf2font`.

The web app build (`pwa/build.sh`) copies the license texts of the Emscripten
version actually used into the published web app, next to `LICENSE.txt`,
`COPYING`, `AUTHORS` and this file.

Other files in `fonts/` (C43, HP48, Pixel Operator) come unchanged from
DB48X and are not compiled into any build.
