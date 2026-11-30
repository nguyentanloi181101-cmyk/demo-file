const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const { spawn } = require('node:child_process');

const args = process.argv.slice(2);
const portArg = args.indexOf('--port');
const rootArg = args.indexOf('--root');
const port = portArg < 0 ? 8765 : Number(args[portArg + 1]);
const root = path.resolve(rootArg < 0 ? path.join(__dirname, '..') : args[rootArg + 1]);
const host = '127.0.0.1';

function safePath(name) {
    const target = path.resolve(root, name);
    const relative = path.relative(root, target);
    if (relative === '..' || relative.startsWith('..' + path.sep) || path.isAbsolute(relative)) {
        throw new Error('Path outside game folder');
    }
    return target;
}

function readTable(file, name) {
    const prefix = 'const ' + name + ' = ';
    const line = fs.readFileSync(safePath(file), 'utf8')
        .replace(/^\uFEFF/, '').split(/\r?\n/).find(value => value.startsWith(prefix));
    if (!line) throw new Error('Missing ' + name + ' in ' + file);
    return JSON.parse(line.slice(prefix.length).trim().replace(/;$/, ''));
}

fs.accessSync(safePath('index.html'));
const assets = new Map(Object.entries(readTable('extra-assets-sw.js', 'EXTRA_ASSETS')));
for (const [slug, files] of Object.entries(readTable('hero-binary-sw.js', 'RANGES'))) {
    for (const [name, [offset, size, mime]] of Object.entries(files)) {
        assets.set(`heros/${slug}/${name}`, { pack: `heros/${slug}/${slug}.bin`, offset, size, mime });
    }
}

const mimeTypes = {
    '.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8',
    '.js': 'text/javascript; charset=utf-8', '.json': 'application/json',
    '.png': 'image/png', '.webp': 'image/webp', '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg', '.gif': 'image/gif', '.svg': 'image/svg+xml',
    '.mp3': 'audio/mpeg', '.ogg': 'audio/ogg', '.wav': 'audio/wav',
    '.webm': 'video/webm', '.mp4': 'video/mp4', '.woff2': 'font/woff2',
};

const server = http.createServer((req, res) => {
    res.setHeader('Cache-Control', 'no-store');
    if (req.method !== 'GET' && req.method !== 'HEAD') {
        res.writeHead(405, { Allow: 'GET, HEAD' }).end();
        return;
    }

    let name;
    let file;
    try {
        name = decodeURIComponent(req.url.split('?')[0]).replace(/^\/+/, '') || 'index.html';
        if (name.includes('\\') || name.includes(':') || name.split('/').includes('..')) {
            throw new Error('Invalid path');
        }
        file = safePath(assets.get(name)?.pack ?? name);
    } catch {
        res.writeHead(400).end();
        return;
    }

    const asset = assets.get(name);
    let size;
    const offset = asset?.offset ?? 0;
    try {
        const stat = fs.statSync(file);
        if (!stat.isFile()) throw new Error('Expected file');
        size = asset?.size ?? stat.size;
        if (asset && (!Number.isSafeInteger(offset) || !Number.isSafeInteger(size)
            || offset < 8 || size <= 0 || offset + size > stat.size)) {
            throw new Error('Invalid packed asset');
        }
    } catch {
        res.writeHead(asset ? 503 : 404).end();
        return;
    }

    let start = 0;
    let end = size - 1;
    const range = req.headers.range;
    if (range) {
        const match = /^bytes=(\d*)-(\d*)$/.exec(range);
        if (match && (match[1] || match[2])) {
            start = match[1] ? Number(match[1]) : Math.max(0, size - Number(match[2]));
            if (match[1] && match[2]) end = Math.min(end, Number(match[2]));
        } else {
            start = size;
        }
        if (start >= size || start > end) {
            res.writeHead(416, { 'Content-Range': `bytes */${size}` }).end();
            return;
        }
        res.setHeader('Content-Range', `bytes ${start}-${end}/${size}`);
    }

    res.setHeader('Accept-Ranges', 'bytes');
    res.setHeader('Content-Type', asset?.mime ?? mimeTypes[path.extname(file).toLowerCase()] ?? 'application/octet-stream');
    res.setHeader('Content-Length', end - start + 1);
    if (asset) res.setHeader('X-Hero-Binary', 'HBN1-local');
    res.writeHead(range ? 206 : 200);
    if (req.method === 'HEAD' || size === 0) {
        res.end();
        return;
    }
    const stream = fs.createReadStream(file, { start: offset + start, end: offset + end });
    stream.on('error', error => res.destroy(error));
    res.on('close', () => stream.destroy());
    stream.pipe(res);
});

server.on('error', error => {
    console.error(error.code === 'EADDRINUSE' ? `Cong ${port} dang duoc su dung.` : error.message);
    process.exitCode = 1;
});
server.listen(port, host, () => {
    const url = `http://${host}:${server.address().port}/index.html`;
    console.log(url);
    if (args.includes('--no-browser')) return;
    const browser = spawn('rundll32.exe', ['url.dll,FileProtocolHandler', url], { stdio: 'ignore' });
    browser.on('error', () => console.log('Mo dia chi tren bang trinh duyet.'));
});
