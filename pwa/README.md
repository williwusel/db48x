# DB50X als Offline-Web-App für iPhone/iPad

Baut den aktuellen Stand als WebAssembly, liefert ihn einmal per HTTPS
vom Mac aus und speichert ihn auf iPhone/iPad, sodass er danach ohne
Netz vom Home-Bildschirm läuft. Kein Apple-Developer-Account nötig.

## Einmalig einrichten (Mac)

    brew install node mkcert
    pwa/build.sh certs

Die WebAssembly-Werkzeuge (emsdk) installiert `make wasm` beim ersten
Lauf selbst (dauert einige Minuten, ca. 1 GB).

## Einmalig einrichten (iPhone/iPad)

1. `rootCA.pem` (Pfad zeigt `pwa/build.sh certs` an) per AirDrop schicken.
2. Einstellungen → „Profil geladen“ → Installieren.
3. Einstellungen → Allgemein → Info → Zertifikatsvertrauenseinstellungen
   → das mkcert-Zertifikat aktivieren.

## Bauen und ausliefern

    pwa/build.sh serve

In Safari die angezeigte Adresse `https://<mac>.local:8443/` öffnen,
dann Teilen → „Zum Home-Bildschirm“. Ab jetzt läuft die App offline.

## Update auf neuen Stand

    git pull && git submodule update --init --recursive
    pwa/build.sh serve

App auf dem Gerät öffnen (im selben WLAN), schließen, erneut öffnen.

## Dateien

- `index.html`  eigenständige Seite (Touch, Halten von Tasten, externe Tastatur)
- `about.html.in` Seite „Lizenz & Quellcode“ (LGPL), von `build.sh` ausgefüllt
- `sw.js.in`    Service Worker: Offline-Cache + COOP/COEP-Header
- `serve.mjs`   HTTPS-Server ohne npm-Abhängigkeiten
- `build.sh`    baut `make wasm NAME=db50x` und füllt `pwa/dist/`;
  `publish`/`push` veröffentlichen, siehe `IPHONE.md`
