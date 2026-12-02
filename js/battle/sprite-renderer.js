/* Experimental battle sprite renderer. Keep each canvas in its original CSS stacking context. */
window.HBNCanvas = (() => {
  const mode = (new URLSearchParams(location.search).get('cv') || '').trim().toLowerCase();
  const all = ['1', 'all', 'on'].includes(mode);
  const picks = new Set(mode.split(','));
  const requested = !!mode && !['0', 'off', 'css'].includes(mode);
  let enabled = requested && typeof Worker === 'function' && typeof OffscreenCanvas === 'function' && typeof createImageBitmap === 'function';
  let warned = false;
  function warn(reason) {
    if (!warned) console.warn('[Frame bank] CSS fallback:', reason);
    warned = true;
  }
  if (requested && !enabled) warn('Worker/OffscreenCanvas/ImageBitmap unavailable');
  const limits = { high: 48, medium: 32, low: 16 };
  const banks = new Map();
  const entities = new Map();
  const candidates = new WeakMap();
  let seq, arena, overlay, raf = null, last = -Infinity, bytes = 0;
  let rosterKey, roster = [], idleInfo, warmed = false;
  const observedSizes = new Map();
  const measurements = { draw: [], render: [], bake: [], receive: [], renderSpans: [] };
  const workerUrl = new URL('./sprite-bake-worker.js?v=2', document.currentScript.src);
  const workerLimit = Math.min(2, Math.max(1, (navigator.hardwareConcurrency || 2) - 1));
  const pending = new Set();
  const running = new Set();
  let idleCallback = false;
  const quality = () => window.BattleQuality?.getQuality() || 'high';
  const record = (key, value) => {
    const samples = measurements[key];
    samples.push(value);
    if (samples.length > 600) samples.shift();
  };
  const columns = s => s.grid ? s.cols || 4 : s.n;
  const rows = s => s.grid ? s.rows || 4 : 1;
  const quantize = value => Math.max(4, Math.round(value / 4) * 4);
  const shown = () => overlay && getComputedStyle(overlay).display !== 'none';
  const supported = s => s?.src && s.n > 1 && !s.staticFallback;
  function eligible(el) {
    if (all) return true;
    const unit = el.closest('.bf-unit');
    if (!unit) return picks.has('fx');
    const id = el.dataset.hid || unit.dataset.hid;
    const slug = window.HERO_META?.find(hero => String(hero.id) === id)?.slug;
    return picks.has(id) || picks.has(slug);
  }

  function stopWorker(bank) {
    bank.worker?.terminate();
    bank.worker = null;
    running.delete(bank);
  }

  function close(bank) {
    if (bank.closed) return;
    bank.closed = true;
    banks.delete(bank.key);
    pending.delete(bank);
    stopWorker(bank);
    bytes -= bank.bytes;
    for (const frame of bank.frames) frame.close();
    bank.frames.length = 0;
  }

  function bake(bank) {
    pending.delete(bank);
    const start = performance.now();
    const finish = ({ frames, ms, failed, unsupported }) => {
      const received = performance.now();
      stopWorker(bank);
      if (bank.closed) { frames?.forEach(frame => frame.close()); return; }
      if (unsupported) { disable(failed); return; }
      if (failed) {
        bank.failed = true;
        warn(failed);
        bytes -= bank.bytes;
        bank.bytes = 0;
      } else {
        bank.frames = frames;
        bank.ready = true;
        window.BattlePerfDiag?.event('bank baked ' + bank.s.src + ' ' + frames.length + ' frame');
        record('bake', { src: bank.s.src, w: bank.w, h: bank.h,
          ms: performance.now() - start, finishedAt: performance.now(), workerMs: ms, bytes: bank.bytes });
      }
      record('receive', { start: received, duration: performance.now() - received });
      pump();
    };
    try {
      const worker = new Worker(workerUrl);
      bank.worker = worker;
      running.add(bank);
      worker.onmessage = ({ data }) => finish(data);
      worker.onerror = worker.onmessageerror = () => disable('Worker load/message error');
      worker.postMessage({ src: new URL(bank.s.src, document.baseURI).href,
        w: bank.w, h: bank.h, cols: columns(bank.s), rows: rows(bank.s) });
    } catch {
      disable('Worker constructor or dispatch failed');
    }
  }

  function disable(reason) {
    warn(reason);
    enabled = false;
    release();
  }

  function pump() {
    if (!enabled) return;
    while (running.size < workerLimit) {
      const bank = [...pending].find(job => job.priority === 0);
      if (!bank) break;
      bake(bank);
    }
    if (idleCallback || running.size || (!pending.size && (warmed || !roster.length))) return;
    idleCallback = true;
    const whenIdle = window.requestIdleCallback || (fn => setTimeout(fn, 32));
    whenIdle(() => {
      idleCallback = false;
      // Cast and FX work starts only after the idle queue drains.
      if (!enabled || !shown() || running.size) return;
      if (!warmed && roster.length) warmSkills();
      const next = [...pending].sort((a, b) => a.priority - b.priority)[0];
      if (next) bake(next);
    }, { timeout: 250 });
  }

  function bankFor(s, w, h, priority) {
    const key = JSON.stringify([s.src, columns(s), rows(s), w, h]);
    const existing = banks.get(key);
    if (existing) {
      existing.priority = Math.min(existing.priority, priority);
      return existing;
    }
    const required = columns(s) * rows(s) * w * h * 4;
    const available = () => limits[quality()] * 1048576 - bytes;
    if (priority < 2 && required > available()) {
      for (const bank of banks.values()) {
        if (bank.prewarm && !bank.refs) close(bank);
        if (required <= available()) break;
      }
    }
    if (required > available()) return null;
    const bank = { key, s, w, h, priority, frames: [], bytes: required, refs: 0 };
    bytes += required;
    banks.set(key, bank);
    pending.add(bank);
    return bank;
  }

  function fallback(e) {
    e.canvas?.remove();
    e.canvas = null;
    e.ctx = null;
    e.frame = -1;
    e.warm = 0;
    e.warmClock = undefined;
    e.active = false;
    const clock = e.clock;
    e.clock = null;
    e.el.classList.remove('hbn-frame-bank');
    if (clock) {
      const animation = spriteAnimation(e.el);
      if (animation) animation.currentTime = elapsed(e, clock, performance.now());
    }
  }

  function dropBank(e) {
    if (e.bank && --e.bank.refs === 0 && !e.bank.prewarm) close(e.bank);
    e.bank = null;
  }

  function remove(e) {
    fallback(e);
    dropBank(e);
    entities.delete(e.el);
  }

  function add(el) {
    const s = candidates.get(el)?.sheet || seq[el.dataset.cvk];
    if (!el.closest('.bf-unit.dead') && supported(s) && eligible(el) && !entities.has(el)) entities.set(el, { el, s, frame: -1 });
  }

  function scan(node) {
    if (!enabled || node.nodeType !== 1) return;
    if (node.matches('.hero-seq')) add(node);
    node.querySelectorAll('.hero-seq').forEach(add);
  }

  function spriteAnimation(el) {
    return el.getAnimations().find(animation => /^seq(?:Run|Grid)/.test(animation.animationName));
  }

  function readClock(el, now) {
    const animation = spriteAnimation(el);
    if (!animation) return null;
    const timing = animation.effect.getTiming();
    return { start: now, time: animation.currentTime || 0, duration: timing.duration,
      delay: timing.delay, infinite: timing.iterations === Infinity,
      rate: animation.playbackRate, paused: animation.playState === 'paused' };
  }

  function elapsed(e, clock, now) {
    const paused = e.el.style.animationPlayState === 'paused';
    if (paused !== clock.paused) {
      if (!clock.paused) clock.time += (now - clock.start) * clock.rate;
      clock.paused = paused;
      clock.start = now;
    }
    return clock.time + (clock.paused ? 0 : (now - clock.start) * clock.rate);
  }

  function frameAt(e, now, clock) {
    const { s } = e;
    if (!clock || !(clock.duration > 0)) return candidates.get(e.el)?.frame || 0;
    const count = columns(s) * rows(s);
    const cycles = Math.max(0, elapsed(e, clock, now) - clock.delay) / clock.duration;
    const frame = clock.infinite ? (cycles % 1) * count : Math.min(1, cycles) * (count - 1);
    return Math.min(count - 1, Math.floor(frame));
  }

  function requestBank(e, rect) {
    const dpr = Math.min(devicePixelRatio || 1, 2);
    const w = quantize(rect.width * dpr), h = quantize(rect.height * dpr);
    if (e.bank && Math.abs(w / e.bank.w - 1) <= .1 && Math.abs(h / e.bank.h - 1) <= .1) return;
    fallback(e);
    dropBank(e);
    if (!e.el.dataset.cvk) observedSizes.set(e.s.src, [w, h]);
    const prewarmed = [...banks.values()].find(bank => bank.ready && bank.prewarm &&
      bank.s.src === e.s.src && columns(bank.s) === columns(e.s) && rows(bank.s) === rows(e.s) &&
      Math.abs(w / bank.w - 1) <= .1 && Math.abs(h / bank.h - 1) <= .1);
    e.bank = prewarmed || bankFor(e.s, w, h, e.el.dataset.cvk ? 0 : 1);
    if (e.bank) e.bank.refs++;
  }

  function render(e, style) {
    const { bank, el } = e;
    if (!bank?.ready) return;
    const shadow = quality() === 'high' && el.parentElement.matches('.bf-sprite');
    if (e.canvas && e.shadow !== shadow) fallback(e);
    const now = performance.now();
    if (!e.active && e.warmClock === undefined) e.warmClock = readClock(el, now);
    const clock = e.active ? e.clock : e.warmClock;
    const i = frameAt(e, now, clock);
    const bitmap = bank.frames[i];
    if (!bitmap || (i === e.frame && e.active)) return;
    const pad = shadow ? 24 : 0;
    if (!e.ctx) {
      const canvas = document.createElement('canvas');
      canvas.width = bank.w + 2 * pad;
      canvas.height = bank.h + 2 * pad;
      canvas.setAttribute('aria-hidden', 'true');
      canvas.hidden = true;
      canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;pointer-events:none';
      if (pad) {
        canvas.style.inset = 'auto';
        canvas.style.left = (-pad / bank.w * 100) + '%';
        canvas.style.top = (-pad / bank.h * 100) + '%';
        canvas.style.width = (canvas.width / bank.w * 100) + '%';
        canvas.style.height = (canvas.height / bank.h * 100) + '%';
      }
      const ctx = canvas.getContext('2d');
      if (!ctx) return;
      e.canvas = canvas;
      e.ctx = ctx;
    }
    const start = performance.now();
    if (shadow) {
      const scale = bank.h / parseFloat(style.height);
      e.ctx.shadowColor = 'rgba(0,0,0,.7)';
      e.ctx.shadowBlur = 6 * scale;
      e.ctx.shadowOffsetY = 4 * scale;
      e.ctx.clearRect(0, 0, e.canvas.width, e.canvas.height);
    } else e.ctx.globalCompositeOperation = 'copy';
    e.ctx.drawImage(bitmap, pad, pad);
    e.shadow = shadow;
    record('draw', performance.now() - start);
    if (!e.canvas.isConnected) el.appendChild(e.canvas);
    if (!e.active && (e.warm = (e.warm || 0) + 1) >= 2) {
      e.clock = clock;
      e.active = true;
      e.canvas.hidden = false;
      el.classList.add('hbn-frame-bank');
    }
    e.frame = i;
  }

  function kick() {
    if (enabled && raf === null && entities.size && !document.hidden) raf = requestAnimationFrame(tick);
  }

  function tick(t) {
    raf = null;
    if (!shown()) return;
    if (t - last < 1000 / 60 - .5) { kick(); return; }
    last = t;
    const start = performance.now();
    const visible = [];
    for (const e of entities.values()) {
      if (!arena.contains(e.el) || e.el.closest('.bf-unit.dead')) { remove(e); continue; }
      const style = getComputedStyle(e.el);
      if (e.clock) elapsed(e, e.clock, performance.now());
      if (style.display === 'none') continue;
      const rect = e.el.getBoundingClientRect();
      if (rect.width > 1 && rect.height > 1) visible.push({ e, style, rect });
    }
    for (const { e, style, rect } of visible) {
      requestBank(e, rect);
      if (style.visibility !== 'hidden' || (!e.active && e.el.classList.contains('seq-over'))) render(e, style);
      else if (!e.active && e.canvas) fallback(e);
    }
    pump();
    const duration = performance.now() - start;
    record('render', duration);
    record('renderSpans', { start, duration });
    kick();
  }

  function attachEl(el, s) {
    if (!enabled || !supported(s)) return;
    const candidate = { sheet: s, frame: 0 };
    candidates.set(el, candidate);
    const show = el.show, loop = el.loop;
    el.show = i => {
      show(i);
      candidate.frame = Math.max(0, Math.min(s.n - 1, Math.floor(Number(i) || 0)));
      const e = entities.get(el);
      if (e) { e.clock = null; e.warmClock = undefined; }
    };
    el.loop = ms => {
      loop(ms);
      const e = entities.get(el);
      if (e && !e.active) e.warmClock = undefined;
      if (e?.active) e.clock = { start: performance.now(), time: 0, duration: Math.max(1, Number(ms) || 1),
        delay: 0, infinite: true, rate: 1, paused: false };
    };
  }

  function warmSkills() {
    warmed = true;
    const dpr = Math.min(devicePixelRatio || 1, 2);
    for (const unit of [...roster].sort((a, b) => (b.rage || 0) - (a.rage || 0))) {
      if (!unit.el?.isConnected || unit.alive === false || unit.isSoldier || !eligible(unit.el)) continue;
      const meta = window.HERO_META?.find(hero => hero.id === unit.id);
      const idle = idleInfo?.[unit.id];
      if (!idle || !meta) continue;
      const scale = Number(unit.el.style.getPropertyValue('--dep')) || 1;
      for (const key of Object.keys(meta.sprites || {})) {
        const sheet = seq[key];
        if (key === idle.sheet || !supported(sheet)) continue;
        const width = Math.round(idle.h * sheet.cw / sheet.ch);
        const height = Math.round(width * sheet.ch / sheet.cw);
        const [w, h] = observedSizes.get(sheet.src) ||
          [quantize(width * scale * dpr), quantize(height * scale * dpr)];
        const bank = bankFor(sheet, w, h, 2);
        if (bank) bank.prewarm = true;
      }
    }
  }

  function warmRoster(key, units = []) {
    if (!enabled || !arena || !shown()) return;
    if (rosterKey !== key) {
      rosterKey = key;
      roster = units;
      warmed = false;
      for (const bank of banks.values()) {
        bank.prewarm = false;
        if (!bank.refs) close(bank);
      }
      for (const e of entities.values()) if (!arena.contains(e.el)) remove(e);
    }
    scan(arena);
    for (const e of entities.values()) {
      const rect = e.el.getBoundingClientRect();
      if (rect.width > 1 && rect.height > 1) requestBank(e, rect);
    }
    pump();
    kick();
  }

  function release() {
    if (raf !== null) cancelAnimationFrame(raf);
    raf = null;
    last = -Infinity;
    rosterKey = undefined;
    roster = [];
    warmed = false;
    for (const e of entities.values()) remove(e);
    for (const bank of banks.values()) close(bank);
  }

  function init({ seq: sheets, idle }) {
    if (!enabled) return;
    seq = sheets;
    idleInfo = idle;
    arena = document.getElementById('battle-arena');
    overlay = document.getElementById('battle-overlay');
    if (!arena || !overlay) return;
    new MutationObserver(records => {
      for (const record of records) record.addedNodes.forEach(scan);
      kick();
    }).observe(arena, { childList: true, subtree: true });
    new MutationObserver(() => {
      if (shown()) { scan(arena); kick(); }
      else release();
    }).observe(overlay, { attributes: true, attributeFilter: ['style', 'class', 'hidden'] });
    document.addEventListener('visibilitychange', kick);
    window.addEventListener('pagehide', release);
    window.addEventListener('battle-quality-change', () => {
      if (bytes > limits[quality()] * 1048576) {
        release();
        if (shown()) { scan(arena); kick(); }
      }
    });
  }

  function diagnostics(since) {
    const live = [...banks.values()];
    return {
      ready: live.filter(bank => bank.ready).length,
      waiting: live.filter(bank => !bank.ready && !bank.failed).length,
      failed: live.filter(bank => bank.failed).length,
      frames: live.reduce((count, bank) => count + bank.frames.length, 0),
      durations: measurements.renderSpans.filter(span => span.start >= since).map(span => span.duration)
    };
  }

  return { init, attachEl, warmRoster, release, diagnostics, active: () => enabled,
    stats: () => ({ bytes, bitmapBytes: [...banks.values()].reduce((n, b) => n + b.frames.length * b.w * b.h * 4, 0),
      bake: measurements.bake.slice(), draw: measurements.draw.slice(), render: measurements.render.slice(), receive: measurements.receive.slice(), renderSpans: measurements.renderSpans.slice(), workerLimit }) };
})();
