/* Hiện chân dung và tên tuyệt kỹ trên sân trước khi bắt đầu chiêu. */
const SkillCutIn = (() => {
  const images = new Map();
  let portraits = new WeakMap();
  const clamp = x => Math.max(0, Math.min(1, x));
  const smooth = x => { x = clamp(x); return x * x * (3 - 2 * x); };
  const random = seed => {
    const n = Math.sin(seed * 91.77 + 17.4) * 43758.5453;
    return n - Math.floor(n);
  };

  function getImage(url) {
    if (!url) return null;
    if (!images.has(url)) {
      const image = new Image();
      image.decoding = 'async';
      image.addEventListener('error', () => {
        if (images.get(url) === image) images.delete(url);
      }, { once: true });
      if (images.size >= 4) images.delete(images.keys().next().value);
      images.set(url, image);
      image.src = url;
    }
    return images.get(url);
  }

  function sheetPortrait(sheet, image) {
    if (portraits.has(sheet)) return portraits.get(sheet);
    if (!image?.naturalWidth || !(sheet.cw > 0 && sheet.ch > 0)) return null;
    const { cw, ch } = sheet;
    const cols = sheet.grid ? sheet.cols : sheet.n;
    const canvas = document.createElement('canvas');
    canvas.width = Math.ceil(cw);
    canvas.height = Math.ceil(ch);
    const ctx = canvas.getContext('2d', { willReadFrequently: true });
    let portrait = null;
    if (ctx && cols > 0) {
      try {
        for (let i = 0; i < sheet.n; i++) {
          const x = (i % cols) * cw, y = Math.floor(i / cols) * ch;
          if (x + cw > image.naturalWidth + .01 || y + ch > image.naturalHeight + .01) break;
          ctx.clearRect(0, 0, canvas.width, canvas.height);
          ctx.drawImage(image, x, y, cw, ch, 0, 0, canvas.width, canvas.height);
          const pixels = ctx.getImageData(0, 0, canvas.width, canvas.height).data;
          if (pixels.some((value, index) => index % 4 === 3 && value > 32)) {
            portrait = canvas;
            break;
          }
        }
      } catch (_) { /* Dùng ảnh thân nếu trình duyệt không đọc được sprite. */ }
    }
    portraits.set(sheet, portrait);
    return portrait;
  }

  function startSound(ctx, duration) {
    const start = ctx.currentTime;
    const length = duration / 1000;
    const master = ctx.createGain();
    const tone = ctx.createBiquadFilter();
    tone.type = 'lowpass';
    tone.frequency.value = 2900;
    master.gain.value = .38;
    tone.connect(master);
    master.connect(ctx.destination);
    const voices = [];
    let stopped = false;

    const stop = () => {
      if (stopped) return;
      stopped = true;
      master.disconnect();
      for (const voice of voices) {
        try { voice.stop(); } catch (_) {}
        voice.disconnect();
      }
      tone.disconnect();
    };

    try {
      const add = (type, pitch, endPitch, at, until, volume) => {
        const voice = ctx.createOscillator();
        const gain = ctx.createGain();
        const on = start + at * length;
        const off = start + until * length;
        voice.type = type;
        voice.frequency.setValueAtTime(pitch, on);
        if (pitch !== endPitch) voice.frequency.exponentialRampToValueAtTime(endPitch, off);
        gain.gain.setValueAtTime(.0001, on);
        gain.gain.exponentialRampToValueAtTime(volume, on + (off - on) * .16);
        gain.gain.exponentialRampToValueAtTime(.0001, off);
        voice.connect(gain);
        gain.connect(tone);
        voices.push(voice);
        voice.onended = () => { voice.disconnect(); gain.disconnect(); };
        voice.start(on);
        voice.stop(off);
      };

      // Trống trầm mở cảnh, dây nâng theo tên chiêu, nhấn chiêng ở nhịp lóe sáng.
      add('sine', 124, 43, 0, .35, .51);
      add('triangle', 146.83, 146.83, .07, .73, .24);
      add('triangle', 220, 220, .17, .84, .19);
      add('sawtooth', 293.66, 293.66, .19, .52, .075);
      add('sawtooth', 440, 440, .39, .75, .075);
      for (const pitch of [146.83, 220, 369.99, 587.33]) {
        add('triangle', pitch, pitch, .55, .96, .16);
      }
      add('sine', 108, 42, .83, .99, .42);
      add('sine', 932, 900, .86, .99, .10);
      add('sine', 1483, 1430, .86, .97, .047);
    } catch (_) {
      stop();
    }
    return stop;
  }

  function draw(ctx, width, height, progress, title, portrait, flip, icon, reduced) {
    const p = clamp(progress);
    const fade = smooth(p / .20) * (1 - smooth((p - .82) / .18));
    const band = height * .73;
    ctx.save();
    ctx.globalAlpha = fade;
    ctx.fillStyle = 'rgba(4,6,15,.86)';
    ctx.fillRect(0, 0, width, height);

    const aura = ctx.createRadialGradient(width * .5, height * .45, 4, width * .5, height * .45, width * .65);
    aura.addColorStop(0, 'rgba(221,160,75,.40)');
    aura.addColorStop(.47, 'rgba(99,48,112,.33)');
    aura.addColorStop(1, 'rgba(10,8,22,0)');
    ctx.fillStyle = aura;
    ctx.fillRect(0, 0, width, height);

    if (!reduced) {
      for (let i = 0; i < 23; i++) {
        const x = ((p * (1.1 + random(i + 41)) + random(i + 83)) % 1) * (width + 145) - 145;
        const y = height * (.14 + random(i + 155) * .72);
        const length = 30 + random(i + 372) * 130;
        const line = ctx.createLinearGradient(x, y, x + length, y);
        line.addColorStop(0, 'rgba(230,221,255,0)');
        line.addColorStop(1, 'rgba(255,247,223,.64)');
        ctx.fillStyle = line;
        ctx.fillRect(x, y, length, i % 6 === 0 ? 2 : 1);
      }
    }

    ctx.globalAlpha = smooth(p / .21) * (1 - smooth((p - .81) / .19));
    ctx.shadowColor = '#db9b4e'; ctx.shadowBlur = 17;
    if (portrait) {
      const sw = portrait.naturalWidth || portrait.width;
      const sh = portrait.naturalHeight || portrait.height;
      const zoom = reduced ? 1 : .75 + .35 * smooth(p / .31) - .1 * smooth((p - .44) / .31);
      const scale = Math.min(width * .86 / sw, height * .65 / sh) * zoom;
      const dy = height * .69 - sh * scale;
      ctx.save();
      ctx.translate(width / 2, 0);
      if (flip) ctx.scale(-1, 1);
      ctx.drawImage(portrait, -sw * scale / 2, dy, sw * scale, sh * scale);
      ctx.restore();
    } else if (icon) {
      ctx.font = Math.round(Math.min(width, height) * .23) + 'px sans-serif';
      ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
      ctx.fillText(icon, width / 2, height * .44);
    }
    ctx.shadowBlur = 0;

    for (let i = 0; i < 7; i++) {
      const drift = reduced ? 0 : (p - .5) * (i % 2 ? 64 : -64);
      const x = width * (.08 + i * .14) + drift;
      const y = height * (.60 + random(i + 25) * .14) - (reduced ? 0 : p * 14);
      const r = width * (.10 + random(i + 69) * .12);
      const smoke = ctx.createRadialGradient(x, y, 0, x, y, r);
      smoke.addColorStop(0, 'rgba(255,244,229,.38)');
      smoke.addColorStop(.58, 'rgba(228,216,238,.18)');
      smoke.addColorStop(1, 'rgba(225,211,239,0)');
      ctx.globalAlpha = fade;
      ctx.fillStyle = smoke;
      ctx.fillRect(x - r, y - r, r * 2, r * 2);
    }

    const reveal = reduced ? 1 : smooth((p - .14) / .25);
    const bandHeight = Math.max(46, Math.min(82, height * .14));
    ctx.save();
    ctx.beginPath(); ctx.rect(0, 0, width * reveal, height); ctx.clip();
    for (let i = 0; i < 22; i++) {
      const x = -44 + random(i + 217) * width * .20;
      const y = band + (i - 11) * bandHeight / 26;
      ctx.fillStyle = i % 6 ? 'rgba(9,6,14,.87)' : 'rgba(38,16,31,.9)';
      ctx.beginPath();
      ctx.moveTo(x, y);
      ctx.lineTo(width * (1 - random(i + 117) * .13), y - 6);
      ctx.lineTo(width * (1.02 - random(i + 114) * .11), y + 5);
      ctx.lineTo(x + 22, y + 11);
      ctx.closePath();
      ctx.fill();
    }
    ctx.strokeStyle = 'rgba(239,176,80,.7)';
    ctx.beginPath(); ctx.moveTo(width * .15, band + bandHeight * .43);
    ctx.lineTo(width * .86, band + bandHeight * .43); ctx.stroke();
    ctx.restore();

    const textFade = smooth((p - .23) / .20) * (1 - smooth((p - .81) / .19));
    ctx.globalAlpha = textFade;
    ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    let size = Math.min(43, width * .106, bandHeight * .55);
    ctx.font = 'bold ' + size + 'px Georgia, serif';
    const measured = ctx.measureText(title).width;
    if (measured > width * .83) {
      size *= width * .83 / measured;
      ctx.font = 'bold ' + size + 'px Georgia, serif';
    }
    ctx.strokeStyle = '#48251a'; ctx.lineWidth = 4;
    ctx.strokeText(title, width / 2, band + 1);
    ctx.fillStyle = '#fff0be'; ctx.fillText(title, width / 2, band + 1);

    const flash = reduced ? 0 : Math.max(0, 1 - Math.abs(p - .91) / .04) * .46;
    if (flash) {
      ctx.globalAlpha = flash; ctx.fillStyle = '#fff1cc';
      ctx.fillRect(0, 0, width, height);
    }
    ctx.restore();
  }

  function play(arena, { title, sheet, flip, body, icon, duration, active, getAudio, soundEnabled }) {
    if (!arena?.clientWidth || !arena.clientHeight || !title || !(duration > 0)) return Promise.resolve();
    const canvas = document.createElement('canvas');
    const ctx = canvas.getContext('2d');
    if (!ctx) return Promise.resolve();
    const width = arena.clientWidth, height = arena.clientHeight;
    const dpr = Math.min(window.devicePixelRatio || 1, 2);
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const sheetImage = portraits.has(sheet) ? null : getImage(sheet?.src);
    const still = getImage(body);
    canvas.width = Math.ceil(width * dpr); canvas.height = Math.ceil(height * dpr);
    canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;z-index:180;pointer-events:none';
    canvas.className = 'bf-skill-cut-in';
    canvas.setAttribute('aria-hidden', 'true');
    arena.appendChild(canvas);
    const started = performance.now();
    let stopSound;
    try {
      const audio = getAudio?.();
      if (audio) stopSound = startSound(audio, duration);
    } catch (_) {}

    return new Promise(resolve => {
      let frame;
      const fallback = setTimeout(end, duration + 40);
      function end() {
        clearTimeout(fallback);
        cancelAnimationFrame(frame);
        stopSound?.();
        canvas.remove();
        resolve();
      }
      function tick(now) {
        const progress = (now - started) / duration;
        if (progress >= 1 || !active() || !canvas.isConnected) { end(); return; }
        if (stopSound && soundEnabled && !soundEnabled()) {
          stopSound();
          stopSound = null;
        }
        try {
          ctx.setTransform(canvas.width / width, 0, 0, canvas.height / height, 0, 0);
          ctx.clearRect(0, 0, width, height);
          const framePortrait = sheetPortrait(sheet, sheetImage);
          const portrait = framePortrait || (still?.naturalWidth ? still : null);
          draw(ctx, width, height, progress, title, portrait, !!framePortrait && flip, icon, reduced);
        } catch (_) {
          end();
          return;
        }
        frame = requestAnimationFrame(tick);
      }
      frame = requestAnimationFrame(tick);
    });
  }

  function release() {
    images.clear();
    portraits = new WeakMap();
  }

  return { play, release };
})();
