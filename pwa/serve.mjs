#!/usr/bin/env node
// Minimal HTTPS server for the DB50X PWA (no npm dependencies).
// Serves pwa/dist with the COOP/COEP headers the threaded WASM build needs.
//
//   node pwa/serve.mjs            # https://<mac>.local:8443/
//   PORT=9443 node pwa/serve.mjs
//
// Certificates are read from pwa/certs/cert.pem and pwa/certs/key.pem
// (created by `pwa/build.sh certs` with mkcert).

import https from 'node:https';
import http from 'node:http';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.join(here, 'dist');
const certDir = path.join(here, 'certs');
const port = Number(process.env.PORT || 8443);

const types = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.mjs': 'text/javascript; charset=utf-8',
  '.wasm': 'application/wasm',
  '.json': 'application/json',
  '.webmanifest': 'application/manifest+json',
  '.png': 'image/png',
  '.data': 'application/octet-stream',
};

function handler(req, res) {
  let urlPath = decodeURIComponent(new URL(req.url, 'http://x').pathname);
  if (urlPath.endsWith('/')) urlPath += 'index.html';
  const file = path.normalize(path.join(root, urlPath));
  if (!file.startsWith(root)) { res.writeHead(403).end(); return; }
  fs.stat(file, (err, st) => {
    if (err || !st.isFile()) { res.writeHead(404).end('Not found'); return; }
    res.writeHead(200, {
      'Content-Type': types[path.extname(file)] || 'application/octet-stream',
      'Content-Length': st.size,
      'Cross-Origin-Embedder-Policy': 'require-corp',
      'Cross-Origin-Opener-Policy': 'same-origin',
      'Cache-Control': 'no-cache',
    });
    fs.createReadStream(file).pipe(res);
    console.log(new Date().toISOString(), req.socket.remoteAddress, urlPath);
  });
}

if (!fs.existsSync(path.join(root, 'index.html'))) {
  console.error('pwa/dist fehlt – zuerst pwa/build.sh ausführen.');
  process.exit(1);
}

const cert = path.join(certDir, 'cert.pem');
const key = path.join(certDir, 'key.pem');
let server, scheme;
if (fs.existsSync(cert) && fs.existsSync(key)) {
  server = https.createServer({ cert: fs.readFileSync(cert), key: fs.readFileSync(key) }, handler);
  scheme = 'https';
} else {
  console.warn('WARNUNG: keine Zertifikate in pwa/certs – starte nur HTTP.');
  console.warn('         iPhone/iPad brauchen HTTPS (pwa/build.sh certs).');
  server = http.createServer(handler);
  scheme = 'http';
}

server.listen(port, '0.0.0.0', () => {
  const host = os.hostname().replace(/\.local$/, '') + '.local';
  console.log(`DB50X PWA läuft:`);
  console.log(`  ${scheme}://${host}:${port}/`);
  for (const addrs of Object.values(os.networkInterfaces()))
    for (const a of addrs || [])
      if (a.family === 'IPv4' && !a.internal)
        console.log(`  ${scheme}://${a.address}:${port}/`);
  console.log('Beenden mit Ctrl-C');
});
