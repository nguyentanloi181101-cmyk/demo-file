/* Local, opt-in battle diagnostics. No telemetry leaves the browser. */
(() => {
  if (new URLSearchParams(location.search).get('perf') !== '1') return;
  const arena = document.getElementById('battle-arena');
  const overlay = document.getElementById('battle-overlay');
  if (!arena || !overlay) return;
  const lines = [], frames = [], tasks = [], effects = new Map();
  const callbacks = new Map();
  const request = window.requestAnimationFrame.bind(window);
  const cancel = window.cancelAnimationFrame.bind(window);
  // Count pending callback identities, including game loops outside the frame-bank module.
  window.requestAnimationFrame = callback => {
    const id = request(time => { callbacks.delete(id); callback.call(window, time); });
    callbacks.set(id, callback);
    return id;
  };
  window.cancelAnimationFrame = id => { callbacks.delete(id); cancel(id); };
  const supportsTasks = window.PerformanceObserver?.supportedEntryTypes?.includes('longtask');
  if (supportsTasks) new PerformanceObserver(list => {
    for (const entry of list.getEntries()) if (entry.duration > 50) tasks.push(entry.duration);
  }).observe({ entryTypes: ['longtask'] });

  const panel = document.createElement('aside');
  panel.style.cssText = 'position:fixed;z-index:2147483647;top:env(safe-area-inset-top,0px);right:0;max-width:100vw;background:#000d;color:#fff;padding:4px 6px;font:10px/1.3 monospace;pointer-events:none';
  const output = document.createElement('div');
  output.style.whiteSpace = 'pre-line';
  const save = document.createElement('button');
  save.type = 'button';
  save.textContent = 'Lưu log';
  save.style.cssText = 'pointer-events:auto;font:inherit;margin-top:2px';
  panel.append(output, save);
  document.body.append(panel);

  const log = line => {
    lines.push(performance.now().toFixed(1) + ' ms | ' + line);
    if (lines.length > 7200) lines.shift();
  };
  save.onclick = () => {
    const url = URL.createObjectURL(new Blob([lines.join('\n')], { type: 'text/plain;charset=utf-8' }));
    const link = document.createElement('a');
    link.href = url;
    link.download = 'battle-perf.txt';
    link.click();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  };

  window.BattlePerfDiag = {
    event: log,
    fx(canvas, label, particles) {
      const entry = effects.get(canvas);
      if (entry) { entry.particles = particles; entry.time = performance.now(); }
      else effects.set(canvas, { label, particles, time: performance.now() });
    }
  };

  let previous, start = performance.now();
  function tick(time) {
    if (previous !== undefined) frames.push(time - previous);
    previous = time;
    request(tick);
  }
  request(tick);
  const summary = values => {
    const sorted = [...values].sort((a, b) => a - b);
    return sorted.length ? (sorted.reduce((a, b) => a + b, 0) / sorted.length).toFixed(1) +
      '/' + sorted[Math.ceil(sorted.length * .95) - 1].toFixed(1) : '—';
  };
  setInterval(() => {
    const now = performance.now();
    const elapsed = now - start;
    const deltas = frames.splice(0);
    const long = tasks.splice(0);
    const render = window.HBNCanvas?.diagnostics?.(start);
    start = now;
    if (getComputedStyle(overlay).display === 'none') {
      output.textContent = 'Perf · đang chờ trận';
      return;
    }
    const animations = (arena.getAnimations?.({ subtree: true }) || []).filter(a => a.playState === 'running');
    const cssAnimations = animations.filter(a => typeof a.animationName === 'string');
    const targets = new Set(animations.map(a => a.effect?.target).filter(Boolean));
    const cssSprites = [...arena.querySelectorAll('.hero-seq:not(.hbn-frame-bank),.pd-idle-box,.pd-fx')]
      .filter(sprite => {
        const style = getComputedStyle(sprite);
        return style.visibility === 'visible' && style.display !== 'none' && sprite.getClientRects().length &&
          (sprite.matches('.pd-idle-box') || style.backgroundImage !== 'none');
      }).length;
    const activeFx = [];
    for (const [canvas, effect] of effects) {
      if (!canvas.isConnected || now - effect.time > 500) effects.delete(canvas);
      else activeFx.push(effect.label + ' ' + (effect.particles ?? '?'));
    }
    const heap = performance.memory?.usedJSHeapSize;
    const sample = [
      'FPS ' + (deltas.length * 1000 / elapsed).toFixed(1) + ' · frame TB/P95 ' + summary(deltas) +
        ' ms · >25 ms ' + deltas.filter(n => n > 25).length,
      'Long >50 ms ' + (supportsTasks ? long.length + ' / ' + long.reduce((a, b) => a + b, 0).toFixed(1) + ' ms' : 'N/A'),
      'CSS anim ' + cssAnimations.length + ' · element ' + targets.size +
        ' · canvas ' + arena.querySelectorAll('canvas').length + ' · sprite CSS ' + cssSprites,
      'Bank xong/chờ/lỗi ' + (render ? [render.ready, render.waiting, render.failed].join('/') : '0/0/0') +
        ' · frame bitmap ' + (render?.frames || 0),
      'Render TB/P95 ' + summary(render?.durations || []) + ' ms · RAF chờ ' + new Set(callbacks.values()).size +
        ' · heap ' + (heap === undefined ? 'N/A' : (heap / 1048576).toFixed(1) + ' MiB'),
      'FX (hạt) ' + (activeFx.join(', ') || '—')
    ].join('\n');
    output.textContent = sample;
    log(sample.replaceAll('\n', ' | '));
  }, 1000);
})();
