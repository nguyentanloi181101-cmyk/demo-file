'use strict';

const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');

const root = fs.realpathSync(__dirname);
const folders = new Set(['png', 'ui', 'data', 'data-json', 'audio', 'particles', 'skillvoice', 'engine']);
const mime = Object.freeze({
  '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8', '.xml': 'application/xml; charset=utf-8',
  '.json': 'application/json; charset=utf-8', '.png': 'image/png', '.mp3': 'audio/mpeg',
  '.wav': 'audio/wav', '.ogg': 'audio/ogg', '.woff2': 'font/woff2'
});

const server = http.createServer((request, response) => {
  function reject(code) {
    response.writeHead(code).end();
  }

  if (!['GET', 'HEAD'].includes(request.method)) return reject(405);
  if (!['127.0.0.1:8080', 'localhost:8080'].includes(request.headers.host)) return reject(403);
  let relative;
  try {
    relative = decodeURIComponent(new URL(request.url, 'http://127.0.0.1').pathname).slice(1) || 'game-offline-dev.html';
  } catch {
    return reject(400);
  }
  const parts = relative.split('/');
  if (parts.some(part => !part || part.startsWith('.') || /[\\:]/.test(part) || part.includes('\0'))) return reject(404);
  const allowed = parts.length === 1
    ? /^(game-offline-dev\.html|firebase-client-config\.js|offline-[a-z0-9-]+\.(js|css))$/.test(relative)
    : folders.has(parts[0]) || (parts.length === 2 && (
      (parts[0] === 'js' && /^offline-[a-z0-9_-]+\.js$/i.test(parts[1])) ||
      (parts[0] === 'css' && /^offline-[a-z0-9_-]+\.css$/i.test(parts[1])) ||
      (parts[0] === 'firebase' && parts[1] === 'firebase-client-config.js')
    ));
  if (!allowed) return reject(404);

  fs.realpath(path.join(root, relative), (error, absolute) => {
    if (error || !absolute.startsWith(root + path.sep)) return reject(404);
    fs.stat(absolute, (statError, stat) => {
      if (statError || !stat.isFile()) return reject(404);
      response.writeHead(200, {
        'Content-Type': mime[path.extname(absolute).toLowerCase()] || 'application/octet-stream',
        'Content-Length': stat.size,
        'Cache-Control': 'no-cache',
        'X-MDH-Localhost': 'v20-recovery-2',
        'X-Content-Type-Options': 'nosniff'
      });
      if (request.method === 'HEAD') return response.end();
      const input = fs.createReadStream(absolute);
      input.on('error', () => response.destroy());
      response.on('close', () => input.destroy());
      input.pipe(response);
    });
  });
});

server.listen(8080, '127.0.0.1', () => {
  console.log('Mộng Đại Hiệp: http://127.0.0.1:8080/game-offline-dev.html');
});
