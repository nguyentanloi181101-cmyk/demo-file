(() => {
  'use strict';

  const jadeSparks = Array.from({ length: 34 }, (_, i) => ({
    angle: (i / 34) * Math.PI * 2,
    dist: 24 + Math.random() * 88,
    speed: 0.45 + Math.random() * 0.7,
    size: 1.2 + Math.random() * 2.2,
    yOff: (Math.random() - 0.5) * 160
  }));

  const goldEmbers = Array.from({ length: 48 }, (_, i) => ({
    xNorm: Math.random(),
    yNorm: Math.random(),
    vy: 0.14 + Math.random() * 0.25,
    sway: Math.random() * Math.PI * 2,
    size: 1.3 + Math.random() * 2.6,
    isCrimson: i % 3 === 0
  }));

  /**
   * Draws the Primary Card ('Thẻ Chiêu Mộ Sơ Cấp') Jade & Wind Spirit Core
   */
  function renderPrimaryCore(ctx, w, h, t, pulse) {
    const cx = w * 0.5;
    const cy = h * 0.41;

    // Soft emerald spiritual nebula
    const glowR = (96 + pulse * 28);
    const rad = ctx.createRadialGradient(cx, cy, 6, cx, cy, glowR);
    rad.addColorStop(0, "rgba(209, 250, 229, 0.55)");
    rad.addColorStop(0.38, "rgba(52, 211, 153, 0.28)");
    rad.addColorStop(0.75, "rgba(6, 95, 70, 0.12)");
    rad.addColorStop(1, "rgba(4, 18, 22, 0)");
    ctx.fillStyle = rad;
    ctx.fillRect(0, 0, w, h);

    // Rotating outer spirit rune ring
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(t * 0.35);
    ctx.strokeStyle = "rgba(110, 231, 183, 0.35)";
    ctx.lineWidth = 1.2;
    ctx.setLineDash([8, 6, 2, 6]);
    ctx.beginPath();
    ctx.arc(0, 0, 74 + pulse * 6, 0, Math.PI * 2);
    ctx.stroke();
    ctx.setLineDash([]);

    // 8 Wind-Jade talisman nodes along the ring
    for (let i = 0; i < 8; i++) {
      const a = (i * Math.PI) / 4;
      const rx = Math.cos(a) * (74 + pulse * 6);
      const ry = Math.sin(a) * (74 + pulse * 6);
      ctx.fillStyle = i % 2 === 0 ? "#a7f3d0" : "#34d399";
      ctx.beginPath();
      ctx.arc(rx, ry, 2.3, 0, Math.PI * 2);
      ctx.fill();
    }
    ctx.restore();

    // Counter-rotating inner octagon talisman geometry
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(-t * 0.55);
    ctx.strokeStyle = "rgba(167, 243, 208, 0.48)";
    ctx.lineWidth = 1.3;
    const octR = 48 + pulse * 4;
    ctx.beginPath();
    for (let i = 0; i <= 8; i++) {
      const a = (i * Math.PI) / 4;
      const px = Math.cos(a) * octR;
      const py = Math.sin(a) * octR;
      if (i === 0) ctx.moveTo(px, py);
      else ctx.lineTo(px, py);
    }
    ctx.stroke();
    ctx.restore();

    // Central Levitating Spirit Jade Pendant (Bi-Disc / Teardrop Jade)
    const bobY = Math.sin(t * 2.2) * 5;
    ctx.save();
    ctx.translate(cx, cy + bobY);

    // Jade outer aura
    const jadeHalo = ctx.createRadialGradient(0, 0, 4, 0, 0, 38 + pulse * 10);
    jadeHalo.addColorStop(0, "rgba(236, 253, 245, 0.92)");
    jadeHalo.addColorStop(0.5, "rgba(52, 211, 153, 0.55)");
    jadeHalo.addColorStop(1, "rgba(16, 185, 129, 0)");
    ctx.fillStyle = jadeHalo;
    ctx.beginPath();
    ctx.arc(0, 0, 38 + pulse * 10, 0, Math.PI * 2);
    ctx.fill();

    // Carved Diamond-Jade Stone
    ctx.beginPath();
    ctx.moveTo(0, -28);
    ctx.lineTo(20, 0);
    ctx.lineTo(0, 28);
    ctx.lineTo(-20, 0);
    ctx.closePath();

    const stoneGrad = ctx.createLinearGradient(-18, -26, 18, 26);
    stoneGrad.addColorStop(0, "#ecfdf5");
    stoneGrad.addColorStop(0.45, "#34d399");
    stoneGrad.addColorStop(1, "#047857");
    ctx.fillStyle = stoneGrad;
    ctx.fill();
    ctx.lineWidth = 1.6;
    ctx.strokeStyle = "#d1fae5";
    ctx.stroke();

    // Inner carved jade core slit
    ctx.beginPath();
    ctx.moveTo(0, -13);
    ctx.lineTo(8, 0);
    ctx.lineTo(0, 13);
    ctx.lineTo(-8, 0);
    ctx.closePath();
    ctx.fillStyle = "rgba(255, 255, 255, 0.72)";
    ctx.fill();
    ctx.restore();

    // Orbiting & rising jade spirit sparks
    for (let i = 0; i < jadeSparks.length; i++) {
      const sp = jadeSparks[i];
      const curA = sp.angle + t * sp.speed;
      const sx = cx + Math.cos(curA) * sp.dist;
      const sy = cy + Math.sin(curA) * (sp.dist * 0.65) + Math.sin(t * 1.8 + i) * 14;
      const alpha = 0.35 + 0.55 * Math.sin(t * 3 + i);
      ctx.fillStyle = `rgba(167, 243, 208, ${alpha.toFixed(2)})`;
      ctx.beginPath();
      ctx.arc(sx, sy, sp.size, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  /**
   * Draws the Advanced Card ('Thẻ Chiêu Mộ Cao Cấp') Celestial Gold & Crimson Dragon-Pearl Core
   */
  function renderAdvancedCore(ctx, w, h, t, pulse) {
    const cx = w * 0.5;
    const cy = h * 0.40;

    // Molten imperial gold & crimson radiant aura
    const glowR = 114 + pulse * 36;
    const rad = ctx.createRadialGradient(cx, cy, 6, cx, cy, glowR);
    rad.addColorStop(0, "rgba(254, 249, 195, 0.78)");
    rad.addColorStop(0.32, "rgba(251, 191, 36, 0.38)");
    rad.addColorStop(0.68, "rgba(225, 29, 72, 0.18)");
    rad.addColorStop(1, "rgba(20, 6, 12, 0)");
    ctx.fillStyle = rad;
    ctx.fillRect(0, 0, w, h);

    // Rotating Celestial Sunburst Light Rays
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(t * 0.22);
    const rayCount = 16;
    for (let i = 0; i < rayCount; i++) {
      const a = (i * Math.PI * 2) / rayCount;
      ctx.save();
      ctx.rotate(a);
      const rayGrad = ctx.createLinearGradient(0, 12, 0, 96 + pulse * 18);
      rayGrad.addColorStop(0, "rgba(253, 224, 71, 0.34)");
      rayGrad.addColorStop(1, "rgba(251, 191, 36, 0)");
      ctx.fillStyle = rayGrad;
      ctx.beginPath();
      ctx.moveTo(-3, 14);
      ctx.lineTo(3, 14);
      ctx.lineTo(11, 96 + pulse * 18);
      ctx.lineTo(-11, 96 + pulse * 18);
      ctx.closePath();
      ctx.fill();
      ctx.restore();
    }
    ctx.restore();

    // Outer Celestial Astrolabe Ring (12 Zodiac/Heavenly Stems ticks)
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(t * 0.42);
    const outerR = 82 + pulse * 7;
    ctx.strokeStyle = "rgba(253, 224, 71, 0.58)";
    ctx.lineWidth = 1.5;
    ctx.beginPath();
    ctx.arc(0, 0, outerR, 0, Math.PI * 2);
    ctx.stroke();

    ctx.strokeStyle = "rgba(251, 113, 133, 0.42)";
    ctx.lineWidth = 1;
    ctx.beginPath();
    ctx.arc(0, 0, outerR - 7, 0, Math.PI * 2);
    ctx.stroke();

    for (let i = 0; i < 12; i++) {
      const a = (i * Math.PI) / 6;
      const x1 = Math.cos(a) * (outerR - 7);
      const y1 = Math.sin(a) * (outerR - 7);
      const x2 = Math.cos(a) * (outerR + 4);
      const y2 = Math.sin(a) * (outerR + 4);
      ctx.strokeStyle = i % 3 === 0 ? "#fef08a" : "#fbbf24";
      ctx.lineWidth = i % 3 === 0 ? 2 : 1.1;
      ctx.beginPath();
      ctx.moveTo(x1, y1);
      ctx.lineTo(x2, y2);
      ctx.stroke();
    }
    ctx.restore();

    // Interlocking Golden Hexagram / Bagua Star Ring
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(-t * 0.62);
    const starR = 54 + pulse * 5;
    ctx.strokeStyle = "rgba(254, 240, 138, 0.62)";
    ctx.lineWidth = 1.4;
    for (let tri = 0; tri < 2; tri++) {
      ctx.beginPath();
      for (let k = 0; k <= 3; k++) {
        const a = (k * Math.PI * 2) / 3 + (tri * Math.PI) / 3;
        const px = Math.cos(a) * starR;
        const py = Math.sin(a) * starR;
        if (k === 0) ctx.moveTo(px, py);
        else ctx.lineTo(px, py);
      }
      ctx.stroke();
    }
    ctx.restore();

    // Twin Orbiting Spirit Flames (Dragon & Phoenix Essence)
    for (let f = 0; f < 2; f++) {
      const orbitA = t * 2.1 + f * Math.PI;
      const ox = cx + Math.cos(orbitA) * (42 + pulse * 5);
      const oy = cy + Math.sin(orbitA) * (24 + pulse * 3);
      const orbGrad = ctx.createRadialGradient(ox, oy, 1, ox, oy, 14);
      orbGrad.addColorStop(0, "#ffffff");
      orbGrad.addColorStop(0.4, f === 0 ? "#fde047" : "#fb7185");
      orbGrad.addColorStop(1, "rgba(245, 158, 11, 0)");
      ctx.fillStyle = orbGrad;
      ctx.beginPath();
      ctx.arc(ox, oy, 14, 0, Math.PI * 2);
      ctx.fill();
    }

    // Central Levitating Celestial Dragon Pearl
    const bobY = Math.sin(t * 2.5) * 4.5;
    ctx.save();
    ctx.translate(cx, cy + bobY);

    const pearlAura = ctx.createRadialGradient(0, 0, 3, 0, 0, 36 + pulse * 12);
    pearlAura.addColorStop(0, "#ffffff");
    pearlAura.addColorStop(0.35, "rgba(253, 224, 71, 0.85)");
    pearlAura.addColorStop(0.75, "rgba(244, 63, 94, 0.35)");
    pearlAura.addColorStop(1, "rgba(245, 158, 11, 0)");
    ctx.fillStyle = pearlAura;
    ctx.beginPath();
    ctx.arc(0, 0, 36 + pulse * 12, 0, Math.PI * 2);
    ctx.fill();

    const pearlCore = ctx.createRadialGradient(-5, -6, 2, 0, 0, 20);
    pearlCore.addColorStop(0, "#ffffff");
    pearlCore.addColorStop(0.5, "#fde047");
    pearlCore.addColorStop(0.88, "#ea580c");
    pearlCore.addColorStop(1, "#be123c");
    ctx.fillStyle = pearlCore;
    ctx.beginPath();
    ctx.arc(0, 0, 20, 0, Math.PI * 2);
    ctx.fill();

    ctx.lineWidth = 1.6;
    ctx.strokeStyle = "#fef9c3";
    ctx.stroke();
    ctx.restore();

    // Rising Golden & Crimson Embers
    for (let i = 0; i < goldEmbers.length; i++) {
      const em = goldEmbers[i];
      const py = ((em.yNorm - t * em.vy) % 1 + 1) % 1;
      const ex = em.xNorm * w + Math.sin(t * 2.4 + em.sway) * 12;
      const ey = py * h;
      const fade = Math.sin(py * Math.PI);
      ctx.fillStyle = em.isCrimson
        ? `rgba(251, 113, 133, ${(fade * 0.85).toFixed(2)})`
        : `rgba(253, 224, 71, ${(fade * 0.92).toFixed(2)})`;
      ctx.beginPath();
      ctx.arc(ex, ey, em.size, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  function drawRecruitCard(ctx, time, advanced) {
    const width = 254;
    const height = 360;
    ctx.scale(.7, .7);
    ctx.translate(-width / 2, -height / 2);
    ctx.beginPath();
    ctx.roundRect(2, 2, width - 4, height - 4, 18);
    ctx.clip();

    const background = ctx.createLinearGradient(0, 0, width, height);
    background.addColorStop(0, advanced ? '#30101c' : '#082728');
    background.addColorStop(.62, advanced ? '#18080f' : '#041015');
    background.addColorStop(1, advanced ? '#381b0b' : '#0b3031');
    ctx.fillStyle = background;
    ctx.fillRect(0, 0, width, height);

    const drawCore = advanced ? renderAdvancedCore : renderPrimaryCore;
    drawCore(ctx, width, height, time, 0);

    const trim = ctx.createLinearGradient(0, 0, width, height);
    trim.addColorStop(0, advanced ? '#fff2b0' : '#d1fae5');
    trim.addColorStop(.53, advanced ? '#ad641c' : '#168d73');
    trim.addColorStop(1, advanced ? '#fde047' : '#a7f3d0');
    ctx.strokeStyle = trim;
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.roundRect(2, 2, width - 4, height - 4, 18);
    ctx.stroke();
    ctx.beginPath();
    ctx.roundRect(9, 9, width - 18, height - 18, 12);
    ctx.lineWidth = 1.8;
    ctx.stroke();

    ctx.fillStyle = advanced ? '#fde68a' : '#a7f3d0';
    ctx.font = 'bold 23px system-ui, sans-serif';
    ctx.textAlign = 'center';
    ctx.fillText(advanced ? 'CAO CẤP' : 'SƠ CẤP', width / 2, height * .86);
  }

  const drawers = {
    recruitPrimary: (ctx, time) => drawRecruitCard(ctx, time, false),
    recruitAdvanced: (ctx, time) => drawRecruitCard(ctx, time, true)
  };

  window.GameIconArt = {
    has: type => Object.hasOwn(drawers, type),
    draw: (type, ctx, time) => drawers[type](ctx, time)
  };
})();
