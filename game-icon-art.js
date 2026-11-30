(() => {
  'use strict';

  class WuxiaEquipment25DRenderer {
    constructor() {
      this.themes = {
        pham: {
          name: "Phàm Phẩm",
          primary: "#e2e8f0",
          secondary: "#ffffff",
          glow: "rgba(226, 232, 240, 0.42)",
          border: "rgba(203, 213, 225, 0.55)",
          gemCore: "#ffffff",
          gemLight: "#bae6fd",
          gemMid: "#38bdf8",
          gemDark: "#0c4a6e",
          metalTrimLight: "#ffffff",
          metalTrimBright: "#e2e8f0",
          metalTrimMid: "#94a3b8",
          metalTrimDark: "#334155",
          metalShadow: "#0f172a",
          particleRgb: "226, 232, 240",
          rayRgb: "186, 230, 253"
        },
        linh: {
          name: "Linh Phẩm",
          primary: "#10b981",
          secondary: "#a7f3d0",
          glow: "rgba(16, 185, 129, 0.50)",
          border: "rgba(52, 211, 153, 0.65)",
          gemCore: "#ffffff",
          gemLight: "#6ee7b7",
          gemMid: "#059669",
          gemDark: "#022c22",
          metalTrimLight: "#fef9c3",
          metalTrimBright: "#fde047",
          metalTrimMid: "#ca8a04",
          metalTrimDark: "#713f12",
          metalShadow: "#271404",
          particleRgb: "52, 211, 153",
          rayRgb: "110, 231, 183"
        },
        tien: {
          name: "Tiên Phẩm",
          primary: "#d946ef",
          secondary: "#f5d0fe",
          glow: "rgba(217, 70, 239, 0.55)",
          border: "rgba(232, 121, 249, 0.70)",
          gemCore: "#ffffff",
          gemLight: "#f0abfc",
          gemMid: "#a21caf",
          gemDark: "#3b0764",
          metalTrimLight: "#fffbeb",
          metalTrimBright: "#fde047",
          metalTrimMid: "#d97706",
          metalTrimDark: "#78350f",
          metalShadow: "#290d03",
          particleRgb: "232, 121, 249",
          rayRgb: "240, 171, 252"
        },
        than: {
          name: "Thần Phẩm",
          primary: "#f59e0b",
          secondary: "#fef08a",
          glow: "rgba(245, 158, 11, 0.65)",
          border: "rgba(253, 224, 71, 0.82)",
          gemCore: "#ffffff",
          gemLight: "#fda4af",
          gemMid: "#e11d48",
          gemDark: "#4c0519",
          metalTrimLight: "#ffffff",
          metalTrimBright: "#fde047",
          metalTrimMid: "#ea580c",
          metalTrimDark: "#7c2d12",
          metalShadow: "#2b0903",
          particleRgb: "253, 224, 71",
          rayRgb: "251, 191, 36"
        }
      };
    }

    getTheme(rarityKey) {
      return this.themes[rarityKey] || this.themes.linh;
    }

    /**
     * Creates a true multi-stop metallic gradient with sharp specular reflection bands
     * so metal looks forged and razor-sharp rather than flat plastic.
     */
    createForgedGoldGradient(ctx, x0, y0, x1, y1, theme) {
      const g = ctx.createLinearGradient(x0, y0, x1, y1);
      g.addColorStop(0.0, theme.metalTrimDark);
      g.addColorStop(0.18, theme.metalTrimBright);
      g.addColorStop(0.32, theme.metalTrimLight);
      g.addColorStop(0.48, theme.metalTrimMid);
      g.addColorStop(0.66, theme.metalShadow);
      g.addColorStop(0.84, theme.metalTrimBright);
      g.addColorStop(1.0, theme.metalTrimDark);
      return g;
    }

    /**
     * Creates a high-contrast dark Damascus / Obsidian steel gradient with razor edge glint.
     */
    createObsidianSteelGradient(ctx, x0, y0, x1, y1) {
      const g = ctx.createLinearGradient(x0, y0, x1, y1);
      g.addColorStop(0.0, "#090d16");
      g.addColorStop(0.24, "#334155");
      g.addColorStop(0.36, "#64748b");
      g.addColorStop(0.52, "#1e293b");
      g.addColorStop(0.76, "#060911");
      g.addColorStop(0.92, "#334155");
      g.addColorStop(1.0, "#04060b");
      return g;
    }

    /**
     * Draws radiant volumetric starburst rays, crisp 2.5D rune circle, and intense sparks.
     */
    drawBackdropAura(ctx, cx, cy, size, time, theme, pulse = 0) {
      const r = size * 0.44;
      const centerY = cy - size * 0.04;

      // 1. Intense Core Bloom
      const glowR = r * (1.12 + pulse * 0.38);
      const rad = ctx.createRadialGradient(cx, centerY, 2, cx, centerY, glowR);
      rad.addColorStop(0, `rgba(255, 255, 255, ${0.28 + pulse * 0.35})`);
      rad.addColorStop(0.24, `rgba(${theme.particleRgb}, ${0.46 + pulse * 0.32})`);
      rad.addColorStop(0.62, `rgba(${theme.rayRgb}, 0.14)`);
      rad.addColorStop(1, "rgba(0, 0, 0, 0)");
      ctx.fillStyle = rad;
      ctx.beginPath();
      ctx.arc(cx, centerY, glowR, 0, Math.PI * 2);
      ctx.fill();

      // 2. Rotating Volumetric Light Rays (God-rays)
      ctx.save();
      ctx.translate(cx, centerY);
      ctx.rotate(time * 0.25);
      const rayCount = 12;
      for (let i = 0; i < rayCount; i++) {
        const a = (i * Math.PI * 2) / rayCount;
        ctx.save();
        ctx.rotate(a);
        const rayLen = r * (0.85 + (i % 2) * 0.22 + pulse * 0.25);
        const rayGrad = ctx.createLinearGradient(0, 6, 0, rayLen);
        rayGrad.addColorStop(0, `rgba(${theme.particleRgb}, ${0.28 + pulse * 0.25})`);
        rayGrad.addColorStop(1, `rgba(${theme.particleRgb}, 0)`);
        ctx.fillStyle = rayGrad;
        ctx.beginPath();
        ctx.moveTo(-2, 8);
        ctx.lineTo(2, 8);
        ctx.lineTo(10, rayLen);
        ctx.lineTo(-10, rayLen);
        ctx.closePath();
        ctx.fill();
        ctx.restore();
      }
      ctx.restore();

      // 3. 2.5D Perspective Ground Shadow & Double Engraved Spirit Array
      const groundY = cy + size * 0.35;
      ctx.save();
      ctx.translate(cx, groundY);
      ctx.scale(1, 0.32);

      const shGrad = ctx.createRadialGradient(0, 0, 4, 0, 0, r * 0.88);
      shGrad.addColorStop(0, "rgba(0, 0, 0, 0.88)");
      shGrad.addColorStop(0.65, "rgba(0, 0, 0, 0.45)");
      shGrad.addColorStop(1, "rgba(0, 0, 0, 0)");
      ctx.fillStyle = shGrad;
      ctx.beginPath();
      ctx.arc(0, 0, r * 0.88, 0, Math.PI * 2);
      ctx.fill();

      // Outer crisp rune ring
      ctx.rotate(time * 0.65);
      ctx.strokeStyle = `rgba(${theme.particleRgb}, ${0.65 + pulse * 0.3})`;
      ctx.lineWidth = 2.4;
      ctx.setLineDash([12, 5, 2, 5]);
      ctx.beginPath();
      ctx.arc(0, 0, r * (0.80 + pulse * 0.14), 0, Math.PI * 2);
      ctx.stroke();
      ctx.setLineDash([]);

      // Inner counter-rotating ring
      ctx.rotate(-time * 1.3);
      ctx.strokeStyle = `rgba(255, 255, 255, ${0.42 + pulse * 0.35})`;
      ctx.lineWidth = 1.4;
      ctx.beginPath();
      ctx.arc(0, 0, r * 0.56, 0, Math.PI * 2);
      ctx.stroke();
      ctx.restore();

      // 4. Razor-sharp Cross-Star Glints & Rising Spirit Sparks
      for (let i = 0; i < 12; i++) {
        const phase = i * 1.15 + time * (1.4 + (i % 3) * 0.35);
        const orbitR = size * (0.22 + (i % 4) * 0.05);
        const mx = cx + Math.cos(phase) * orbitR;
        const my = cy + Math.sin(phase * 1.25) * (size * 0.24) - ((time * 22 + i * 19) % (size * 0.24));
        const twinkle = Math.max(0, Math.sin(time * 4.5 + i * 1.7));

        ctx.save();
        ctx.translate(mx, my);
        ctx.fillStyle = `rgba(255, 255, 255, ${(0.35 + twinkle * 0.65).toFixed(2)})`;
        const sp = (1.5 + twinkle * 2.8) * (size / 200);
        ctx.beginPath();
        ctx.moveTo(0, -sp * 1.6);
        ctx.lineTo(sp * 0.45, -sp * 0.45);
        ctx.lineTo(sp * 1.6, 0);
        ctx.lineTo(sp * 0.45, sp * 0.45);
        ctx.lineTo(0, sp * 1.6);
        ctx.lineTo(-sp * 0.45, sp * 0.45);
        ctx.lineTo(-sp * 1.6, 0);
        ctx.lineTo(-sp * 0.45, -sp * 0.45);
        ctx.closePath();
        ctx.fill();
        ctx.restore();
      }
    }

    /**
     * High-refraction multi-facet crystal gem with inner fire, dark bezel, and star glint.
     */
    drawFacetedGem(ctx, x, y, rx, ry, theme) {
      ctx.save();
      ctx.translate(x, y);

      // Dark metallic bezel socket
      ctx.fillStyle = "#05070c";
      ctx.beginPath();
      ctx.moveTo(0, -ry * 1.18);
      ctx.lineTo(rx * 1.18, 0);
      ctx.lineTo(0, ry * 1.18);
      ctx.lineTo(-rx * 1.18, 0);
      ctx.closePath();
      ctx.fill();

      // Outer gem facets
      const grad = ctx.createLinearGradient(-rx, -ry, rx, ry);
      grad.addColorStop(0, theme.gemLight);
      grad.addColorStop(0.42, theme.gemMid);
      grad.addColorStop(1, theme.gemDark);

      ctx.beginPath();
      ctx.moveTo(0, -ry);
      ctx.lineTo(rx, 0);
      ctx.lineTo(0, ry);
      ctx.lineTo(-rx, 0);
      ctx.closePath();
      ctx.fillStyle = grad;
      ctx.fill();

      // Crisp facet cut lines
      ctx.strokeStyle = "rgba(255, 255, 255, 0.45)";
      ctx.lineWidth = 0.9;
      ctx.beginPath();
      ctx.moveTo(0, -ry);
      ctx.lineTo(0, ry);
      ctx.moveTo(-rx, 0);
      ctx.lineTo(rx, 0);
      ctx.stroke();

      // Inner luminous core table
      ctx.beginPath();
      ctx.moveTo(0, -ry * 0.48);
      ctx.lineTo(rx * 0.48, 0);
      ctx.lineTo(0, ry * 0.48);
      ctx.lineTo(-rx * 0.48, 0);
      ctx.closePath();
      ctx.fillStyle = theme.gemCore;
      ctx.globalAlpha = 0.72;
      ctx.fill();
      ctx.globalAlpha = 1;

      // Razor gold rim
      ctx.lineWidth = 1.4;
      ctx.strokeStyle = theme.metalTrimLight;
      ctx.stroke();

      ctx.restore();
    }

    /**
     * 1. MŨ (Mũ Huyền Thiết Đỉnh) — Forged Damascus Steel & Radiant Gold Imperial Helmet
     */
    drawHelmet(ctx, cx, cy, size, time = 0, theme = this.themes.linh, pulse = 0) {
      this.drawBackdropAura(ctx, cx, cy, size, time, theme, pulse);
      const s = size / 200;
      const bob = Math.sin(time * 2.2) * 3.5 * s;

      ctx.save();
      ctx.translate(cx, cy - 4 * s + bob);
      ctx.lineJoin = "round";
      ctx.lineCap = "round";

      const goldGrad = this.createForgedGoldGradient(ctx, -44 * s, -48 * s, 44 * s, 42 * s, theme);
      const steelGrad = this.createObsidianSteelGradient(ctx, -42 * s, -52 * s, 42 * s, 38 * s);

      // Flowing Crimson Silk Plume at Apex
      const sway = Math.sin(time * 3.5) * 6 * s;
      const plumeGrad = ctx.createLinearGradient(0, -78 * s, 32 * s, -32 * s);
      plumeGrad.addColorStop(0, "#ffe4e6");
      plumeGrad.addColorStop(0.35, "#f43f5e");
      plumeGrad.addColorStop(0.8, "#9f1239");
      plumeGrad.addColorStop(1, "#4c0519");

      ctx.fillStyle = plumeGrad;
      ctx.strokeStyle = "#1f050d";
      ctx.lineWidth = 1.4 * s;
      ctx.beginPath();
      ctx.moveTo(0, -64 * s);
      ctx.bezierCurveTo(20 * s + sway, -84 * s, 46 * s + sway, -68 * s, 50 * s + sway * 1.2, -38 * s);
      ctx.bezierCurveTo(32 * s + sway * 0.7, -48 * s, 16 * s, -48 * s, 0, -56 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Forged Golden Apex Spire
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#090d16";
      ctx.lineWidth = 1.5 * s;
      ctx.beginPath();
      ctx.moveTo(0, -72 * s);
      ctx.lineTo(8 * s, -51 * s);
      ctx.lineTo(-8 * s, -51 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Deep Dark Interior Shadow Cavity
      ctx.fillStyle = "#03050a";
      ctx.beginPath();
      ctx.ellipse(0, 22 * s, 43 * s, 16 * s, 0, 0, Math.PI * 2);
      ctx.fill();

      // Layered 2.5D Cheek Plates & Wing Fins
      [-1, 1].forEach((dir) => {
        ctx.save();
        ctx.scale(dir, 1);

        // Golden Wing Ornament behind cheek
        ctx.fillStyle = goldGrad;
        ctx.strokeStyle = "#090d16";
        ctx.lineWidth = 1.4 * s;
        ctx.beginPath();
        ctx.moveTo(32 * s, -12 * s);
        ctx.lineTo(56 * s, -32 * s);
        ctx.lineTo(48 * s, -10 * s);
        ctx.lineTo(54 * s, -2 * s);
        ctx.lineTo(36 * s, 2 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Layered Steel Cheek Guard
        ctx.fillStyle = steelGrad;
        ctx.strokeStyle = "#05070e";
        ctx.lineWidth = 1.8 * s;
        ctx.beginPath();
        ctx.moveTo(27 * s, -6 * s);
        ctx.lineTo(49 * s, 6 * s);
        ctx.lineTo(44 * s, 36 * s);
        ctx.lineTo(23 * s, 27 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Crisp gold border inlay & rivets on cheek plate
        ctx.strokeStyle = theme.metalTrimBright;
        ctx.lineWidth = 1.1 * s;
        ctx.beginPath();
        ctx.moveTo(45 * s, 8 * s);
        ctx.lineTo(41 * s, 32 * s);
        ctx.lineTo(25 * s, 24 * s);
        ctx.stroke();

        ctx.fillStyle = theme.metalTrimLight;
        ctx.beginPath();
        ctx.arc(41 * s, 13 * s, 1.8 * s, 0, Math.PI * 2);
        ctx.arc(38 * s, 26 * s, 1.8 * s, 0, Math.PI * 2);
        ctx.fill();

        ctx.restore();
      });

      // Main 2.5D Domed Obsidian Crown Shell
      ctx.fillStyle = steelGrad;
      ctx.strokeStyle = "#04060b";
      ctx.lineWidth = 2.2 * s;
      ctx.beginPath();
      ctx.moveTo(-39 * s, 4 * s);
      ctx.bezierCurveTo(-41 * s, -37 * s, -19 * s, -54 * s, 0, -54 * s);
      ctx.bezierCurveTo(19 * s, -54 * s, 41 * s, -37 * s, 39 * s, 4 * s);
      ctx.quadraticCurveTo(0, 14 * s, -39 * s, 4 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Engraved Rib Fluting Lines on Helmet Dome
      ctx.strokeStyle = "rgba(148, 163, 184, 0.36)";
      ctx.lineWidth = 1.2 * s;
      [-18, 18].forEach((rx) => {
        ctx.beginPath();
        ctx.moveTo(rx * 0.45 * s, -48 * s);
        ctx.quadraticCurveTo(rx * 1.45 * s, -22 * s, rx * 1.35 * s, 4 * s);
        ctx.stroke();
      });

      // Razor White Rim-Light Glint on Top Left Dome
      ctx.strokeStyle = "rgba(255, 255, 255, 0.68)";
      ctx.lineWidth = 2.0 * s;
      ctx.beginPath();
      ctx.arc(-5 * s, -22 * s, 25 * s, Math.PI * 1.14, Math.PI * 1.56);
      ctx.stroke();

      // Central Forged Gold Ridge Crest
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#090d16";
      ctx.lineWidth = 1.4 * s;
      ctx.beginPath();
      ctx.moveTo(0, -55 * s);
      ctx.lineTo(6.5 * s, -10 * s);
      ctx.lineTo(0, -3 * s);
      ctx.lineTo(-6.5 * s, -10 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // 2.5D Sculpted Golden Brow Visor Guard
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.8 * s;
      ctx.beginPath();
      ctx.moveTo(-43 * s, 1 * s);
      ctx.quadraticCurveTo(0, 16 * s, 43 * s, 1 * s);
      ctx.lineTo(39 * s, 12 * s);
      ctx.quadraticCurveTo(0, 26 * s, -39 * s, 12 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Bright top bevel highlight on brow visor
      ctx.strokeStyle = theme.metalTrimLight;
      ctx.lineWidth = 1.2 * s;
      ctx.beginPath();
      ctx.moveTo(-40 * s, 3 * s);
      ctx.quadraticCurveTo(0, 17 * s, 40 * s, 3 * s);
      ctx.stroke();

      // Centerpiece High-Refraction Spiritual Gem
      this.drawFacetedGem(ctx, 0, 6 * s, 9 * s, 11.5 * s, theme);

      ctx.restore();
    }

    /**
     * 2. KIẾM (Thanh Long Kiếm) — Razor-Edged Two-Tone Damascus Blade & Forged Dragon Guard
     */
    drawSword(ctx, cx, cy, size, time = 0, theme = this.themes.linh, pulse = 0) {
      this.drawBackdropAura(ctx, cx, cy, size, time, theme, pulse);
      const s = size / 200;
      const bob = Math.sin(time * 2.4 + 0.8) * 3.5 * s;

      ctx.save();
      ctx.translate(cx, cy - 3 * s + bob);
      ctx.rotate(-0.74);
      ctx.lineJoin = "round";

      const goldGrad = this.createForgedGoldGradient(ctx, -28 * s, 16 * s, 28 * s, 68 * s, theme);

      // Razor-Sharp Spiritual Sword Qi Ribbon (double layered glow + crisp white core)
      ctx.save();
      ctx.strokeStyle = `rgba(${theme.particleRgb}, ${0.55 + pulse * 0.35})`;
      ctx.lineWidth = 4.2 * s;
      ctx.beginPath();
      for (let y = -72; y <= 22; y += 3) {
        const waveX = Math.sin(y * 0.095 + time * 4.8) * (14 + (y + 72) * 0.05) * s;
        if (y === -72) ctx.moveTo(waveX, y * s);
        else ctx.lineTo(waveX, y * s);
      }
      ctx.stroke();

      ctx.strokeStyle = "rgba(255, 255, 255, 0.85)";
      ctx.lineWidth = 1.2 * s;
      ctx.stroke();
      ctx.restore();

      // Blade Outer Ink Outline for Crisp Silhouette Separation
      ctx.strokeStyle = "#04060b";
      ctx.lineWidth = 2.6 * s;
      ctx.beginPath();
      ctx.moveTo(0, -82 * s);
      ctx.lineTo(10.5 * s, -54 * s);
      ctx.lineTo(8.8 * s, 24 * s);
      ctx.lineTo(-8.8 * s, 24 * s);
      ctx.lineTo(-10.5 * s, -54 * s);
      ctx.closePath();
      ctx.stroke();

      // Left Blade Bevel (Mirror-Polished Silver-White)
      const leftBladeGrad = ctx.createLinearGradient(-10 * s, -80 * s, 0, 24 * s);
      leftBladeGrad.addColorStop(0.0, "#ffffff");
      leftBladeGrad.addColorStop(0.35, "#f8fafc");
      leftBladeGrad.addColorStop(0.68, "#cbd5e1");
      leftBladeGrad.addColorStop(1.0, "#64748b");

      ctx.fillStyle = leftBladeGrad;
      ctx.beginPath();
      ctx.moveTo(0, -82 * s);
      ctx.lineTo(-10.5 * s, -54 * s);
      ctx.lineTo(-8.8 * s, 24 * s);
      ctx.lineTo(0, 24 * s);
      ctx.closePath();
      ctx.fill();

      // Right Blade Bevel (Deep Tempered Steel + Elemental Reflection for 3D Ridge)
      const rightBladeGrad = ctx.createLinearGradient(0, -80 * s, 10 * s, 24 * s);
      rightBladeGrad.addColorStop(0.0, theme.secondary);
      rightBladeGrad.addColorStop(0.32, "#475569");
      rightBladeGrad.addColorStop(0.72, "#1e293b");
      rightBladeGrad.addColorStop(1.0, "#0f172a");

      ctx.fillStyle = rightBladeGrad;
      ctx.beginPath();
      ctx.moveTo(0, -82 * s);
      ctx.lineTo(10.5 * s, -54 * s);
      ctx.lineTo(8.8 * s, 24 * s);
      ctx.lineTo(0, 24 * s);
      ctx.closePath();
      ctx.fill();

      // Razor-Bright Center Ridge Spine & Glowing Fuller Groove
      ctx.strokeStyle = "#ffffff";
      ctx.lineWidth = 1.5 * s;
      ctx.beginPath();
      ctx.moveTo(0, -80 * s);
      ctx.lineTo(0, 22 * s);
      ctx.stroke();

      ctx.strokeStyle = theme.primary;
      ctx.lineWidth = 2.2 * s;
      ctx.beginPath();
      ctx.moveTo(0, -56 * s);
      ctx.lineTo(0, 18 * s);
      ctx.stroke();

      // Animated Metallic Glint Sweeping Down Blade
      const glintY = ((-68 + ((time * 55) % 88)) * s);
      ctx.fillStyle = "rgba(255, 255, 255, 0.85)";
      ctx.beginPath();
      ctx.moveTo(-8 * s, glintY);
      ctx.lineTo(0, glintY - 5 * s);
      ctx.lineTo(8 * s, glintY + 2 * s);
      ctx.lineTo(0, glintY + 5 * s);
      ctx.closePath();
      ctx.fill();

      // Forged Dragon-Wing Crossguard (Hộ Thủ)
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.8 * s;
      ctx.beginPath();
      ctx.moveTo(-29 * s, 15 * s);
      ctx.lineTo(-16 * s, 21 * s);
      ctx.lineTo(0, 18 * s);
      ctx.lineTo(16 * s, 21 * s);
      ctx.lineTo(29 * s, 15 * s);
      ctx.lineTo(21 * s, 32 * s);
      ctx.quadraticCurveTo(0, 38 * s, -21 * s, 32 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Highlight rim on top edge of crossguard
      ctx.strokeStyle = theme.metalTrimLight;
      ctx.lineWidth = 1.2 * s;
      ctx.beginPath();
      ctx.moveTo(-26 * s, 17 * s);
      ctx.lineTo(0, 20 * s);
      ctx.lineTo(26 * s, 17 * s);
      ctx.stroke();

      // Center Gem in Crossguard
      this.drawFacetedGem(ctx, 0, 27 * s, 7 * s, 7 * s, theme);

      // Wrapped Obsidian Hilt Grip with Gold Diamond Bindings
      ctx.fillStyle = "#090d16";
      ctx.strokeStyle = "#04060b";
      ctx.lineWidth = 1.6 * s;
      ctx.fillRect(-4.8 * s, 34 * s, 9.6 * s, 29 * s);
      ctx.strokeRect(-4.8 * s, 34 * s, 9.6 * s, 29 * s);

      ctx.strokeStyle = theme.metalTrimBright;
      ctx.lineWidth = 1.5 * s;
      for (let gy = 37; gy <= 58; gy += 5.5) {
        ctx.beginPath();
        ctx.moveTo(-4.8 * s, gy * s);
        ctx.lineTo(4.8 * s, (gy + 3.5) * s);
        ctx.moveTo(4.8 * s, gy * s);
        ctx.lineTo(-4.8 * s, (gy + 3.5) * s);
        ctx.stroke();
      }

      // Forged Golden Pommel & Crimson Tassel
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.6 * s;
      ctx.beginPath();
      ctx.arc(0, 67 * s, 7.5 * s, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();

      const tasselSway = Math.sin(time * 3.8) * 6 * s;
      ctx.strokeStyle = "#f43f5e";
      ctx.lineWidth = 2.8 * s;
      ctx.beginPath();
      ctx.moveTo(0, 74 * s);
      ctx.quadraticCurveTo(tasselSway, 84 * s, tasselSway * 1.4, 94 * s);
      ctx.stroke();

      ctx.restore();
    }

    /**
     * 3. ÁO (Huyền Giáp Chiến Bào) — Layered Forged Armor Plates, Gold Filigree & Dragon Mirror
     */
    drawArmor(ctx, cx, cy, size, time = 0, theme = this.themes.linh, pulse = 0) {
      this.drawBackdropAura(ctx, cx, cy, size, time, theme, pulse);
      const s = size / 200;
      const bob = Math.sin(time * 2.1 + 1.5) * 3.2 * s;

      ctx.save();
      ctx.translate(cx, cy - 2 * s + bob);
      ctx.lineJoin = "round";

      const goldGrad = this.createForgedGoldGradient(ctx, -48 * s, -42 * s, 48 * s, 52 * s, theme);
      const steelGrad = this.createObsidianSteelGradient(ctx, -32 * s, -36 * s, 32 * s, 36 * s);

      // Rich Crimson Imperial Silk Under-Robe with Deep Folds
      const robeGrad = ctx.createLinearGradient(0, -36 * s, 0, 58 * s);
      robeGrad.addColorStop(0.0, "#be123c");
      robeGrad.addColorStop(0.45, "#881337");
      robeGrad.addColorStop(0.85, "#4c0519");
      robeGrad.addColorStop(1.0, "#1f050d");

      ctx.fillStyle = robeGrad;
      ctx.strokeStyle = "#090408";
      ctx.lineWidth = 1.8 * s;
      ctx.beginPath();
      ctx.moveTo(-24 * s, -36 * s);
      ctx.lineTo(-54 * s, 17 * s);
      ctx.lineTo(-34 * s, 25 * s);
      ctx.lineTo(-39 * s, 56 * s);
      ctx.lineTo(0, 62 * s);
      ctx.lineTo(39 * s, 56 * s);
      ctx.lineTo(34 * s, 25 * s);
      ctx.lineTo(54 * s, 17 * s);
      ctx.lineTo(24 * s, -36 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Gold embroidered border along robe hem & sleeves
      ctx.strokeStyle = theme.metalTrimBright;
      ctx.lineWidth = 2.2 * s;
      ctx.beginPath();
      ctx.moveTo(-38 * s, 52 * s);
      ctx.lineTo(0, 58 * s);
      ctx.lineTo(38 * s, 52 * s);
      ctx.stroke();

      // Sculpted Obsidian Cuirass Torso Plate
      ctx.fillStyle = steelGrad;
      ctx.strokeStyle = "#04060b";
      ctx.lineWidth = 2.0 * s;
      ctx.beginPath();
      ctx.moveTo(-23 * s, -34 * s);
      ctx.lineTo(23 * s, -34 * s);
      ctx.lineTo(28 * s, 6 * s);
      ctx.lineTo(18 * s, 31 * s);
      ctx.lineTo(0, 38 * s);
      ctx.lineTo(-18 * s, 31 * s);
      ctx.lineTo(-28 * s, 6 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Gold filigree V-trim & scale-armor ribs on cuirass
      ctx.strokeStyle = theme.metalTrimMid;
      ctx.lineWidth = 1.3 * s;
      ctx.beginPath();
      ctx.moveTo(-20 * s, -28 * s);
      ctx.lineTo(0, 14 * s);
      ctx.lineTo(20 * s, -28 * s);
      ctx.stroke();

      // Forged High Collar
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.6 * s;
      ctx.beginPath();
      ctx.moveTo(-17 * s, -34 * s);
      ctx.lineTo(0, -21 * s);
      ctx.lineTo(17 * s, -34 * s);
      ctx.lineTo(12 * s, -43 * s);
      ctx.lineTo(0, -32 * s);
      ctx.lineTo(-12 * s, -43 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Multi-Layered 2.5D Shoulder Pauldrons (Hộ Kiên)
      [-1, 1].forEach((dir) => {
        ctx.save();
        ctx.scale(dir, 1);

        // Lower Gold Pauldron Tier
        ctx.fillStyle = goldGrad;
        ctx.strokeStyle = "#05070e";
        ctx.lineWidth = 1.6 * s;
        ctx.beginPath();
        ctx.moveTo(22 * s, -15 * s);
        ctx.quadraticCurveTo(44 * s, -13 * s, 48 * s, -1 * s);
        ctx.quadraticCurveTo(32 * s, 3 * s, 21 * s, -6 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Upper Obsidian-Steel Pauldron Shell
        ctx.fillStyle = steelGrad;
        ctx.strokeStyle = "#04060b";
        ctx.lineWidth = 1.8 * s;
        ctx.beginPath();
        ctx.moveTo(18 * s, -36 * s);
        ctx.quadraticCurveTo(47 * s, -37 * s, 52 * s, -11 * s);
        ctx.quadraticCurveTo(34 * s, -7 * s, 20 * s, -16 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Sharp gold rim & specular glint on pauldron
        ctx.strokeStyle = theme.metalTrimLight;
        ctx.lineWidth = 1.4 * s;
        ctx.beginPath();
        ctx.moveTo(20 * s, -34 * s);
        ctx.quadraticCurveTo(45 * s, -34 * s, 49 * s, -12 * s);
        ctx.stroke();

        ctx.restore();
      });

      // Forged Waist Belt Clasp & Front Tasset
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.5 * s;
      ctx.fillRect(-20 * s, 20 * s, 40 * s, 7.5 * s);
      ctx.strokeRect(-20 * s, 20 * s, 40 * s, 7.5 * s);

      // Ornate Heart-Guard Mirror (Hộ Tâm Kính)
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.8 * s;
      ctx.beginPath();
      ctx.arc(0, -4 * s, 13.5 * s, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();

      this.drawFacetedGem(ctx, 0, -4 * s, 9 * s, 9 * s, theme);

      ctx.restore();
    }

    /**
     * 4. GIÀY (Đạp Vân Ngoa) — Sharp-Edged Martial Greaves, Gold Wings & Cloud Whirlwinds
     */
    drawBoots(ctx, cx, cy, size, time = 0, theme = this.themes.linh, pulse = 0) {
      this.drawBackdropAura(ctx, cx, cy, size, time, theme, pulse);
      const s = size / 200;
      const bob = Math.sin(time * 2.5 + 2.2) * 3.8 * s;

      ctx.save();
      ctx.translate(cx, cy - 2 * s + bob);
      ctx.lineJoin = "round";

      const goldGrad = this.createForgedGoldGradient(ctx, -38 * s, -35 * s, 38 * s, 35 * s, theme);
      const leatherGrad = this.createObsidianSteelGradient(ctx, -28 * s, -34 * s, 34 * s, 24 * s);

      const bootsConfig = [
        { ox: -16 * s, oy: -8 * s, scale: 0.90, dim: true },
        { ox: 12 * s, oy: 6 * s, scale: 1.0, dim: false }
      ];

      bootsConfig.forEach((b) => {
        ctx.save();
        ctx.translate(b.ox, b.oy);
        ctx.scale(b.scale, b.scale);
        if (b.dim) ctx.globalAlpha = 0.85;

        // Boot Silhouette with Dark Ink Outline
        ctx.fillStyle = leatherGrad;
        ctx.strokeStyle = "#04060b";
        ctx.lineWidth = 2.0 * s;
        ctx.beginPath();
        ctx.moveTo(-16 * s, -34 * s);
        ctx.lineTo(10 * s, -34 * s);
        ctx.lineTo(12 * s, 7 * s);
        ctx.quadraticCurveTo(33 * s, 9 * s, 40 * s, -2 * s);
        ctx.quadraticCurveTo(43 * s, 16 * s, 26 * s, 22 * s);
        ctx.lineTo(-18 * s, 22 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Specular highlight along boot instep
        ctx.strokeStyle = "rgba(255, 255, 255, 0.35)";
        ctx.lineWidth = 1.4 * s;
        ctx.beginPath();
        ctx.moveTo(8 * s, -22 * s);
        ctx.lineTo(10 * s, 8 * s);
        ctx.quadraticCurveTo(28 * s, 10 * s, 37 * s, 1 * s);
        ctx.stroke();

        // Forged Gold Top Cuff & Shin Guard Plate
        ctx.fillStyle = goldGrad;
        ctx.strokeStyle = "#05070e";
        ctx.lineWidth = 1.5 * s;
        ctx.fillRect(-17 * s, -35 * s, 28 * s, 8.5 * s);
        ctx.strokeRect(-17 * s, -35 * s, 28 * s, 8.5 * s);

        // Razor-Sharp Golden Wing-Blade on Ankle
        ctx.fillStyle = goldGrad;
        ctx.strokeStyle = "#05070e";
        ctx.lineWidth = 1.5 * s;
        ctx.beginPath();
        ctx.moveTo(-9 * s, -6 * s);
        ctx.lineTo(-35 * s, -22 * s);
        ctx.lineTo(-24 * s, -7 * s);
        ctx.lineTo(-32 * s, 2 * s);
        ctx.lineTo(-9 * s, 5 * s);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        // Luminous Jade/Gold Cloud Sole Trim
        ctx.strokeStyle = theme.metalTrimLight;
        ctx.lineWidth = 2.6 * s;
        ctx.beginPath();
        ctx.moveTo(-18 * s, 22 * s);
        ctx.lineTo(26 * s, 22 * s);
        ctx.quadraticCurveTo(39 * s, 18 * s, 40 * s, 2 * s);
        ctx.stroke();

        this.drawFacetedGem(ctx, -2 * s, -14 * s, 5.5 * s, 7.5 * s, theme);

        ctx.restore();
      });

      // Crisp Dual Wind-Cloud Streaks beneath soles
      const cloudShift = Math.sin(time * 3.2) * 5 * s;
      ctx.strokeStyle = `rgba(${theme.particleRgb}, 0.85)`;
      ctx.lineWidth = 2.2 * s;
      ctx.beginPath();
      ctx.moveTo(-44 * s + cloudShift, 32 * s);
      ctx.bezierCurveTo(-18 * s, 23 * s, 16 * s, 41 * s, 46 * s + cloudShift, 30 * s);
      ctx.stroke();

      ctx.strokeStyle = "rgba(255, 255, 255, 0.72)";
      ctx.lineWidth = 1.1 * s;
      ctx.stroke();

      ctx.restore();
    }

    /**
     * 5. ĐAI LƯNG (Bàn Long Ngọc Đới) — Forged Dragon Buckle, Scaled Steel Band & Silk Sash
     */
    drawBelt(ctx, cx, cy, size, time = 0, theme = this.themes.linh, pulse = 0) {
      this.drawBackdropAura(ctx, cx, cy, size, time, theme, pulse);
      const s = size / 200;
      const bob = Math.sin(time * 2.3 + 3.0) * 3.2 * s;

      ctx.save();
      ctx.translate(cx, cy - 4 * s + bob);
      ctx.lineJoin = "round";

      const goldGrad = this.createForgedGoldGradient(ctx, -46 * s, -22 * s, 46 * s, 26 * s, theme);
      const bandGrad = this.createObsidianSteelGradient(ctx, -48 * s, -8 * s, 48 * s, 20 * s);

      // Back Interior Loop of 2.5D Belt
      ctx.fillStyle = "#04060b";
      ctx.strokeStyle = theme.metalTrimDark;
      ctx.lineWidth = 2.0 * s;
      ctx.beginPath();
      ctx.ellipse(0, -8 * s, 44 * s, 16 * s, 0, Math.PI, Math.PI * 2);
      ctx.lineTo(44 * s, 4 * s);
      ctx.ellipse(0, 4 * s, 44 * s, 16 * s, 0, 0, Math.PI, true);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Hanging Crimson Silk Waist Tassel with Gold Trim
      const sway = Math.sin(time * 3.3) * 5 * s;
      const silkGrad = ctx.createLinearGradient(0, 12 * s, 0, 56 * s);
      silkGrad.addColorStop(0, "#f43f5e");
      silkGrad.addColorStop(0.55, "#9f1239");
      silkGrad.addColorStop(1, "#4c0519");

      ctx.fillStyle = silkGrad;
      ctx.strokeStyle = "#090408";
      ctx.lineWidth = 1.6 * s;
      ctx.beginPath();
      ctx.moveTo(-11 * s, 14 * s);
      ctx.lineTo(11 * s, 14 * s);
      ctx.lineTo(17 * s + sway, 55 * s);
      ctx.lineTo(0 + sway, 46 * s);
      ctx.lineTo(-17 * s + sway, 55 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Front 2.5D Curved Obsidian Steel Belt Band
      ctx.fillStyle = bandGrad;
      ctx.strokeStyle = "#04060b";
      ctx.lineWidth = 2.0 * s;
      ctx.beginPath();
      ctx.moveTo(-47 * s, -8 * s);
      ctx.quadraticCurveTo(0, 8 * s, 47 * s, -8 * s);
      ctx.lineTo(47 * s, 11 * s);
      ctx.quadraticCurveTo(0, 27 * s, -47 * s, 11 * s);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      // Razor-bright upper and lower gold trim rails on belt band
      ctx.strokeStyle = theme.metalTrimLight;
      ctx.lineWidth = 1.5 * s;
      ctx.beginPath();
      ctx.moveTo(-45 * s, -7 * s);
      ctx.quadraticCurveTo(0, 9 * s, 45 * s, -7 * s);
      ctx.moveTo(-45 * s, 10 * s);
      ctx.quadraticCurveTo(0, 26 * s, 45 * s, 10 * s);
      ctx.stroke();

      // Forged Gold Stud Plates along the Belt
      [-30, -20, 20, 30].forEach((bx) => {
        const by = 6 * s - Math.abs(bx) * 0.14 * s;
        ctx.fillStyle = goldGrad;
        ctx.strokeStyle = "#05070e";
        ctx.lineWidth = 1.2 * s;
        ctx.beginPath();
        ctx.arc(bx * s, by, 3.6 * s, 0, Math.PI * 2);
        ctx.fill();
        ctx.stroke();
      });

      // Ornate Forged Dragon-Clasp Buckle
      ctx.fillStyle = goldGrad;
      ctx.strokeStyle = "#05070e";
      ctx.lineWidth = 1.8 * s;
      ctx.beginPath();
      ctx.roundRect(-16 * s, -4 * s, 32 * s, 26 * s, 7 * s);
      ctx.fill();
      ctx.stroke();

      // Inner specular gold rim on buckle
      ctx.strokeStyle = theme.metalTrimLight;
      ctx.lineWidth = 1.1 * s;
      ctx.beginPath();
      ctx.roundRect(-13.5 * s, -1.5 * s, 27 * s, 21 * s, 5 * s);
      ctx.stroke();

      // High-Refraction Jade Dragon Gem Core
      this.drawFacetedGem(ctx, 0, 9 * s, 10 * s, 9 * s, theme);

      ctx.restore();
    }
  }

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

  class HeavyStun25D {
      /**
       * Tính toán tọa độ 2.5D cho từng vật thể xoay quanh đầu
       * @param {number} angle - Góc xoay hiện tại (radian)
       * @param {number} radiusX - Bán kính ngang
       * @param {number} radiusZ - Độ sâu 3D
       * @param {number} tilt - Góc nghiêng mặt phẳng quỹ đạo (radian)
       */
      projectOrbit(angle, radiusX, radiusZ, tilt) {
        const x3d = Math.cos(angle) * radiusX;
        const z3d = Math.sin(angle) * radiusZ;

        // Xoay nghiêng mặt phẳng 2.5D để tạo quỹ đạo đan chéo chữ X
        const screenX = x3d * Math.cos(tilt) - z3d * 0.25 * Math.sin(tilt);
        const screenY = x3d * Math.sin(tilt) + z3d * 0.35 * Math.cos(tilt);

        // Hệ số phối cảnh: gần camera (z > 0) phóng to, xa camera (z < 0) thu nhỏ
        const depthNorm = z3d / radiusZ; // [-1, 1]
        const scale = 1 + depthNorm * 0.38;

        return { x: screenX, y: screenY, z: z3d, depthNorm, scale };
      }

      // Tạo danh sách hạt từ 2 vòng quỹ đạo đan chéo
      getParticles() {
        const items = [];
        const speed = 5.2;

        // 1. Vòng 5 ngôi sao vàng nghiêng -16 độ
        for (let i = 0; i < 5; i++) {
          const angle = this.time * speed + (i * Math.PI * 2) / 5;
          const p = this.projectOrbit(angle, 48, 34, -0.28);
          items.push({ ...p, type: 'star', rot: this.time * 4 + i });
        }

        // 2. Vòng 4 cầu năng lượng tím xoay ngược chiều, nghiêng +16 độ
        for (let i = 0; i < 4; i++) {
          const angle = -this.time * (speed * 1.25) + (i * Math.PI * 2) / 4;
          const p = this.projectOrbit(angle, 42, 30, 0.28);
          items.push({ ...p, type: 'orb', rot: 0 });
        }

        // Sắp xếp từ xa tới gần (Painter's Algorithm)
        return items.sort((a, b) => a.z - b.z);
      }

      drawParticle(ctx, px, py, p) {
        ctx.save();
        ctx.translate(px, py);
        ctx.scale(p.scale, p.scale);
        // Làm tối nhẹ hạt ở phía sau để tăng chiều sâu 2.5D
        ctx.globalAlpha = p.z < 0 ? 0.65 : 1.0;

        if (p.type === 'star') {
          ctx.rotate(p.rot);
          ctx.fillStyle = '#fde047';
          ctx.strokeStyle = '#ca8a04';
          ctx.lineWidth = 1.5;
          ctx.beginPath();
          for (let i = 0; i < 10; i++) {
            const r = i % 2 === 0 ? 9 : 4;
            const a = (i * Math.PI) / 5;
            i === 0 ? ctx.moveTo(Math.cos(a) * r, Math.sin(a) * r) : ctx.lineTo(Math.cos(a) * r, Math.sin(a) * r);
          }
          ctx.closePath();
          ctx.fill();
          ctx.stroke();
        } else {
          // Quả cầu năng lượng tím choáng nặng
          ctx.fillStyle = '#c084fc';
          ctx.beginPath();
          ctx.arc(0, 0, 5.5, 0, Math.PI * 2);
          ctx.fill();
          ctx.fillStyle = '#ffffff';
          ctx.beginPath();
          ctx.arc(-1.5, -1.5, 2, 0, Math.PI * 2);
          ctx.fill();
        }
        ctx.restore();
      }
  }

  const equipment = new WuxiaEquipment25DRenderer();
  const equipmentArt = {
    equipHat: ['drawHelmet', 292, 8],
    equipArmor: ['drawArmor', 310, -4],
    equipSword: ['drawSword', 274, -3],
    equipBoots: ['drawBoots', 337, -5],
    equipBelt: ['drawBelt', 365, 0]
  };
  const stun = new HeavyStun25D();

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

  const statusPaths = {
    arrow: new Path2D('M0 -6 L5 0 H2 V6 H-2 V0 H-5 Z'),
    bolt: new Path2D('M-4 -10 H4 L-1 -1 H5 L-5 11 L-1 2 H-7 Z'),
    heart: new Path2D('M-2 9 C-15 0 -15 -11 -6 -11 C-2 -11 -2 -7 -2 -6 C-2 -7 -2 -11 2 -11 C11 -11 11 0 -2 9 Z'),
    shield: new Path2D('M0 -11 L10 -7 L8 3 L0 11 L-8 3 L-10 -7 Z'),
    shieldShine: new Path2D('M-4 -5 L0 -7 V6'),
    blade: new Path2D('M14 0 L-4 -5 L-2 0 L-4 5 Z'),
    impact: new Path2D('M9 -8 L15 -4 L10 0 L16 4 L8 7 Z')
  };

  function drawStatusShape(ctx, path, color) {
    ctx.fillStyle = color;
    ctx.strokeStyle = '#0f172a';
    ctx.lineWidth = 1.8;
    ctx.fill(path);
    ctx.stroke(path);
  }

  function drawStatusArrow(ctx, x, y, color) {
    ctx.save();
    ctx.translate(x, y);
    drawStatusShape(ctx, statusPaths.arrow, color);
    ctx.restore();
  }

  function drawStatusBolt(ctx, fill, arrow, tilt) {
    ctx.rotate(tilt);
    drawStatusShape(ctx, statusPaths.bolt, fill);
    drawStatusArrow(ctx, 11, -1, arrow);
  }

  const statusSigns = {
    statusSpeed: ctx => drawStatusBolt(ctx, '#22c55e', '#facc15', 0),
    statusDodge: ctx => drawStatusBolt(ctx, '#38bdf8', '#e2e8f0', .25),
    statusHp(ctx) {
      drawStatusShape(ctx, statusPaths.heart, '#ef4444');
      ctx.fillStyle = '#4ade80';
      ctx.fillRect(8, -5, 8, 3);
      ctx.fillRect(10.5, -7.5, 3, 8);
    },
    statusDef(ctx) {
      drawStatusShape(ctx, statusPaths.shield, '#38bdf8');
      ctx.strokeStyle = '#e0f2fe';
      ctx.lineWidth = 2;
      ctx.stroke(statusPaths.shieldShine);
      drawStatusArrow(ctx, 13, 0, '#7dd3fc');
    },
    statusAtk(ctx) {
      ctx.rotate(-.45);
      drawStatusShape(ctx, statusPaths.blade, '#fb923c');
      ctx.fillStyle = '#facc15';
      ctx.fillRect(-10, -2, 6, 4);
    },
    statusBlock(ctx) {
      ctx.save();
      ctx.translate(-2, 0);
      drawStatusShape(ctx, statusPaths.shield, '#facc15');
      ctx.restore();
      ctx.fillStyle = '#fef08a';
      ctx.fill(statusPaths.impact);
    }
  };

  const drawers = {
    recruitPrimary: (ctx, time) => drawRecruitCard(ctx, time, false),
    recruitAdvanced: (ctx, time) => drawRecruitCard(ctx, time, true),
    heavyStun(ctx, time) {
      stun.time = time;
      ctx.scale(2.08, 2.08);
      const wobbleX = Math.sin(time * 11) * 6.9;
      const wobbleY = Math.abs(Math.cos(time * 11)) * 3;
      for (const p of stun.getParticles()) {
        stun.drawParticle(ctx, p.x + wobbleX, p.y + wobbleY, p);
      }
    }
  };

  for (const [type, [method, size, offsetY]] of Object.entries(equipmentArt)) {
    drawers[type] = (ctx, time) => equipment[method](ctx, 0, offsetY, size, time);
  }
  for (const [type, draw] of Object.entries(statusSigns)) {
    drawers[type] = (ctx, time) => {
      ctx.scale(8.2, 8.2);
      ctx.translate(type === 'statusAtk' ? 0 : -2, Math.sin(time * 6) * 3.5);
      draw(ctx);
    };
  }
  window.GameIconArt = {
    has: type => Object.hasOwn(drawers, type),
    draw: (type, ctx, time) => drawers[type](ctx, time)
  };
})();
