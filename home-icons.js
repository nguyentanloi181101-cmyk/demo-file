class WuxiaFullIconRenderer {constructor() {
    this.meta = {
      // Hàng 1: Tính năng nhanh (5)
      quest:     { label: 'Nhiệm Vụ',  group: 'quick',   desc: 'Cuộn giấy da cổ & Bút lông vũ vàng' },
      mail:      { label: 'Hộp Thư',   group: 'quick',   desc: 'Phong thư cổ & Triện sáp đỏ' },
      event:     { label: 'Sự Kiện',   group: 'quick',   desc: 'Đèn lồng cung đình chữ Phúc (福)' },
      chat:      { label: 'Chat',      group: 'quick',   desc: 'Bong bóng thoại viền rồng vàng phát sáng' },
      bag:       { label: 'Túi Đồ',    group: 'quick',   desc: 'Túi Càn Khôn gấm đỏ buộc dây vàng' },

      // Hàng 2: Đặc biệt (3)
      demo:      { label: 'DEMO',      group: 'special', desc: 'Huy hiệu lửa vàng rực cháy' },
      pet:       { label: 'Linh Thú',  group: 'special', desc: 'Rồng xanh uốn lượn vờn ngọc' },
      giftcode:  { label: 'Gift Code', group: 'special', desc: 'Hộp quà đỏ thắt nơ vàng lấp lánh' },

      // Hàng 3: Đại chế độ (3)
      pve:       { label: 'PVE',       group: 'modes',   desc: 'Song kiếm bạc khắc rãnh phát quang cam vàng trên nền xanh thẫm rực lửa chiến trận.' },
      jianghu:   { label: 'Giang Hồ',  group: 'modes',   desc: 'Hiệp khách đội nón lá áo choàng bay trên mỏm đá dưới trăng tròn vàng rực, tán phong đỏ và đình cổ.' },
      pvp:       { label: 'PVP',       group: 'modes',   desc: 'Hai rồng vàng uốn lượn đối đầu quanh cặp song kiếm lôi điện xanh ngọc rực sáng.' },

      // Hàng 4: Bồi dưỡng (5)
      team:      { label: 'Đội Ngũ',   group: 'growth',  desc: 'Ba bóng hiệp khách hào hiệp đứng dưới ánh tinh vân tím xanh lấp lánh sao trời.' },
      upgrade:   { label: 'Tăng Cấp',  group: 'growth',  desc: 'Mũi tên 3D mạ vàng vút chéo bứt phá sau bóng hiệp khách giơ kiếm dưới hào quang nắng.' },
      equip:     { label: 'Trang Bị',  group: 'growth',  desc: 'Chiến giáp hộ tâm lam ngọc viền vàng chạm khắc với hai cầu vai nhọn và bảo ngọc trung tâm.' },
      treasure:  { label: 'Bảo Vật',   group: 'growth',  desc: 'Quả cầu linh châu tím hồng phát sáng cùng vòng quỹ đạo xoáy và hạt linh khí bay quanh.' },
      refine:    { label: 'Luyện Hóa', group: 'growth',  desc: 'Đỉnh lò luyện đan đồng cổ nạm Thái Cực Âm Dương xoay nhẹ dưới ngọn lửa vàng rực.' },

      // Hàng 5: Thanh điều hướng (6)
      home:      { label: 'Trang Chủ', group: 'nav',     desc: 'Cung điện cổ trang ba tầng mái ngói lưu ly cong vút rực ánh đèn vàng ấm áp.' },
      heroes:    { label: 'Võ Hiệp',   group: 'nav',     desc: 'Bí kíp cổ trang chữ Hán Võ Học mở trang đặt cạnh thanh bảo kiếm chuôi vàng sáng bóng.' },
      recruit:   { label: 'Chiêu Mộ',  group: 'nav',     desc: 'Trục thư pháp chữ Chiêu kèm ấn triện đỏ son và huy hiệu thông báo đỏ số 2.', badge: 2 },
      adventure: { label: 'Kỳ Ngộ',    group: 'nav',     desc: 'Kiếm khách đứng trước cánh cổng xoáy không gian tím hồng huyền bí hút linh khí.' },
      shop:      { label: 'Cửa Tiệm',  group: 'nav',     desc: 'Thương điếm gỗ đỏ mái hiên vàng trưng bày bảo vật và treo hai đèn lồng đỏ sáng rực.' },
      guild:     { label: 'Bang Hội',  group: 'nav',     desc: 'Chiến kỳ đỏ viền vàng chữ Bang tung bay mạnh mẽ phía trước cặp song đao bắt chéo.' }
    };
  }

  /**
   * Vẽ bất kỳ icon nào trong trọn bộ 22 icon lên Canvas 2D
   * @param {CanvasRenderingContext2D} ctx
   * @param {string} id - Mã icon (vd: 'quest', 'event', 'chat', 'jianghu', ...)
   * @param {number} size - Kích thước canvas vuông (mặc định 512)
   * @param {number} time - Thời gian (giây) để tạo chuyển động
   * @param {object} opts - Tùy chọn thêm (vd: { badge: 2 })
   */
  draw(ctx, id, size = 512, time = 0, opts = {}) {
    const info = this.meta[id];
    if (!info) return;

    ctx.save();
    ctx.clearRect(0, 0, size, size);
    const s = size / 512;
    ctx.scale(s, s);
    if (info.group !== 'modes') {
      ctx.translate(256, 256);
      ctx.scale(1.16, 1.16);
      ctx.translate(-256, -256);
    }

    // Hai icon đặc thù không dùng khung tròn chuẩn (Chat & DEMO)
    if (id === 'chat') {
      this.drawChatCustomIcon(ctx, 256, 256, time);
      ctx.restore();
      return;
    }
    if (id === 'demo') {
      this.drawDemoCustomIcon(ctx, 256, 256, time);
      ctx.restore();
      return;
    }

    const isBigMode = info.group === 'modes';
    const isHeroCenter = id === 'jianghu';
    const cx = 256;
    const cy = isHeroCenter ? 228 : 234;
    const radius = isHeroCenter ? 156 : (isBigMode ? 146 : 136);

    // 1. Hào quang linh khí nền sau
    this.drawAmbientGlow(ctx, cx, cy, radius, id, time);

    // 2. Trang trí vành ngoài (dải lụa, cánh sen, sừng rồng)
    this.drawOuterFrameAccents(ctx, cx, cy, radius, id, time);

    // 3. Đĩa nền bên trong khung tròn
    this.drawMedallionDisc(ctx, cx, cy, radius, id);

    // 4. Vật phẩm / Cảnh vật trung tâm
    ctx.save();
    this.drawCentralSubject(ctx, cx, cy, radius, id, time);
    ctx.restore();

    // 5. Khung viền vàng chạm trổ 3D & Đinh ngọc
    this.drawMetallicBezel(ctx, cx, cy, radius, id, time);

    // 6. Hạt bụi tiên lấp lánh
    this.drawSpiritGlints(ctx, cx, cy, radius, time);

    // 7. Bảng tên ruy-băng ở đáy
    const labelY = isHeroCenter ? 428 : 434;
    const labelW = isHeroCenter ? 364 : (isBigMode ? 328 : 306);
    const labelH = isHeroCenter ? 74 : (isBigMode ? 68 : 62);
    this.drawRibbonLabel(ctx, 256, labelY, labelW, labelH, info.label, isBigMode);

    // 8. Badge thông báo đỏ (nếu có)
    const badgeVal = opts.badge !== undefined ? opts.badge : info.badge;
    if (badgeVal) {
      this.drawRedBadge(ctx, cx + radius * 0.77, cy - radius * 0.77, badgeVal);
    }

    ctx.restore();
  }

  // =========================================================================
  // 1. HÀO QUANG, VÀNH NGOÀI & ĐĨA NỀN
  // =========================================================================
  drawAmbientGlow(ctx, cx, cy, r, id, time) {
    const pulse = 1 + Math.sin(time * 2.4) * 0.04;
    let inner = 'rgba(251, 191, 36, 0.38)';
    let mid = 'rgba(217, 119, 6, 0.14)';

    if (['event', 'treasure', 'adventure', 'team'].includes(id)) {
      inner = 'rgba(192, 132, 252, 0.45)';
      mid = 'rgba(109, 40, 217, 0.16)';
    } else if (['pvp', 'pet', 'mail', 'equip'].includes(id)) {
      inner = 'rgba(56, 189, 248, 0.45)';
      mid = 'rgba(37, 99, 235, 0.16)';
    } else if (['pve', 'refine', 'bag', 'guild', 'giftcode'].includes(id)) {
      inner = 'rgba(251, 146, 60, 0.48)';
      mid = 'rgba(220, 38, 38, 0.16)';
    }

    const grad = ctx.createRadialGradient(cx, cy, r * 0.25, cx, cy, r * 1.48 * pulse);
    grad.addColorStop(0, inner);
    grad.addColorStop(0.58, mid);
    grad.addColorStop(1, 'rgba(0, 0, 0, 0)');

    ctx.fillStyle = grad;
    ctx.beginPath();
    ctx.arc(cx, cy, r * 1.5, 0, Math.PI * 2);
    ctx.fill();
  }

  drawOuterFrameAccents(ctx, cx, cy, r, id, time) {
    ctx.save();
    ctx.translate(cx, cy);
    const sway = Math.sin(time * 2.2) * 5;

    const coolSilk = ['pvp', 'pet', 'mail', 'equip', 'treasure', 'adventure', 'team'].includes(id);
    const silkGrad = ctx.createLinearGradient(-r * 1.35, -35, r * 1.35, 70);
    if (coolSilk) {
      silkGrad.addColorStop(0, '#1e3a8a');
      silkGrad.addColorStop(0.5, '#38bdf8');
      silkGrad.addColorStop(1, '#312e81');
    } else {
      silkGrad.addColorStop(0, '#7f1d1d');
      silkGrad.addColorStop(0.5, '#ef4444');
      silkGrad.addColorStop(1, '#450a0a');
    }

    ctx.fillStyle = silkGrad;
    ctx.strokeStyle = '#fcd34d';
    ctx.lineWidth = 2.8;

    // Dải lụa trái
    ctx.beginPath();
    ctx.moveTo(-r * 0.88, -32);
    ctx.bezierCurveTo(-r * 1.4, -68 + sway, -r * 1.48, 22 - sway, -r * 1.12, 72);
    ctx.bezierCurveTo(-r * 1.28, 28 - sway, -r * 1.15, -16 + sway, -r * 0.88, 12);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    // Dải lụa phải
    ctx.beginPath();
    ctx.moveTo(r * 0.88, -32);
    ctx.bezierCurveTo(r * 1.4, -68 - sway, r * 1.48, 22 + sway, r * 1.12, 72);
    ctx.bezierCurveTo(r * 1.28, 28 + sway, r * 1.15, -16 - sway, r * 0.88, 12);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    // Cánh hoa sen / gai vàng bao quanh khung
    const count = id === 'jianghu' ? 12 : 8;
    for (let i = 0; i < count; i++) {
      const ang = (i * Math.PI * 2) / count + Math.PI / count;
      ctx.save();
      ctx.rotate(ang);
      const crestGrad = ctx.createLinearGradient(0, -r, 0, -r - 34);
      crestGrad.addColorStop(0, '#92400e');
      crestGrad.addColorStop(0.55, '#f59e0b');
      crestGrad.addColorStop(1, '#fef08a');
      ctx.fillStyle = crestGrad;
      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2.2;
      ctx.beginPath();
      ctx.moveTo(-17, -r - 2);
      ctx.quadraticCurveTo(0, -r - 38, 17, -r - 2);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
      ctx.restore();
    }

    // Cặp sừng rồng & vuốt vàng trên các đại chế độ
    if (['pve', 'jianghu', 'pvp'].includes(id)) {
      [-1, 1].forEach((dir) => {
        ctx.save();
        ctx.scale(dir, 1);

        const hornGrad = ctx.createLinearGradient(28, -r + 10, 138, -r - 58);
        if (id === 'pvp') {
          hornGrad.addColorStop(0, '#38bdf8');
          hornGrad.addColorStop(0.55, '#facc15');
          hornGrad.addColorStop(1, '#fef9c3');
        } else {
          hornGrad.addColorStop(0, '#dc2626');
          hornGrad.addColorStop(0.55, '#f59e0b');
          hornGrad.addColorStop(1, '#fef08a');
        }

        ctx.fillStyle = hornGrad;
        ctx.strokeStyle = '#451a03';
        ctx.lineWidth = 3;
        ctx.beginPath();
        ctx.moveTo(26, -r + 6);
        ctx.bezierCurveTo(68, -r - 66, 140, -r - 42, 128, -r + 22);
        ctx.bezierCurveTo(104, -r - 6, 74, -r - 14, 60, -r + 14);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        ctx.fillStyle = '#f59e0b';
        ctx.beginPath();
        ctx.moveTo(r - 8, 52);
        ctx.bezierCurveTo(r + 44, 42, r + 50, 84, r - 2, 94);
        ctx.closePath();
        ctx.fill();
        ctx.stroke();

        ctx.restore();
      });
    }

    ctx.restore();
  }

  drawMedallionDisc(ctx, cx, cy, r, id) {
    const grad = ctx.createRadialGradient(cx, cy - r * 0.2, 10, cx, cy, r);
    if (['event', 'treasure', 'adventure'].includes(id)) {
      grad.addColorStop(0, '#7e22ce');
      grad.addColorStop(0.65, '#3b0764');
      grad.addColorStop(1, '#18022b');
    } else if (id === 'pve') {
      grad.addColorStop(0, '#0f3d3e');
      grad.addColorStop(0.55, '#072227');
      grad.addColorStop(1, '#030e12');
    } else if (['pvp', 'pet', 'mail', 'equip', 'team'].includes(id)) {
      grad.addColorStop(0, '#1d4ed8');
      grad.addColorStop(0.65, '#172554');
      grad.addColorStop(1, '#070d24');
    } else if (id === 'jianghu') {
      grad.addColorStop(0, '#fef9c3');
      grad.addColorStop(0.45, '#fde68a');
      grad.addColorStop(0.82, '#92400e');
      grad.addColorStop(1, '#290e02');
    } else {
      grad.addColorStop(0, '#991b1b');
      grad.addColorStop(0.65, '#450a0a');
      grad.addColorStop(1, '#1c0303');
    }

    ctx.fillStyle = grad;
    ctx.beginPath();
    ctx.arc(cx, cy, r, 0, Math.PI * 2);
    ctx.fill();
  }

  // =========================================================================
  // 2. ĐIỀU PHỐI VẬT PHẨM TRUNG TÂM CHO TẤT CẢ 22 ICONS
  // =========================================================================
  drawCentralSubject(ctx, cx, cy, r, id, time) {
    const clipScenes = ['jianghu', 'team', 'upgrade', 'adventure', 'home', 'shop'];
    if (clipScenes.includes(id)) {
      ctx.beginPath();
      ctx.arc(cx, cy, r - 4, 0, Math.PI * 2);
      ctx.clip();
    }

    switch (id) {
      // Hàng 1
      case 'quest':     this.sceneQuest(ctx, cx, cy, time); break;
      case 'mail':      this.sceneMail(ctx, cx, cy, time); break;
      case 'event':     this.sceneEvent(ctx, cx, cy, time); break;
      case 'bag':       this.sceneBag(ctx, cx, cy, time); break;
      // Hàng 2
      case 'pet':       this.scenePet(ctx, cx, cy, time); break;
      case 'giftcode':  this.sceneGiftCode(ctx, cx, cy, time); break;
      // Hàng 3
      case 'pve':       this.scenePVE(ctx, cx, cy, time); break;
      case 'jianghu':   this.sceneJiangHu(ctx, cx, cy, r, time); break;
      case 'pvp':       this.scenePVP(ctx, cx, cy, time); break;
      // Hàng 4
      case 'team':      this.sceneTeam(ctx, cx, cy, r, time); break;
      case 'upgrade':   this.sceneUpgrade(ctx, cx, cy, r, time); break;
      case 'equip':     this.sceneEquip(ctx, cx, cy); break;
      case 'treasure':  this.sceneTreasure(ctx, cx, cy, time); break;
      case 'refine':    this.sceneRefine(ctx, cx, cy, time); break;
      // Hàng 5
      case 'home':      this.sceneHome(ctx, cx, cy); break;
      case 'heroes':    this.sceneHeroes(ctx, cx, cy, time); break;
      case 'recruit':   this.sceneRecruit(ctx, cx, cy, time); break;
      case 'adventure': this.sceneAdventure(ctx, cx, cy, r, time); break;
      case 'shop':      this.sceneShop(ctx, cx, cy, time); break;
      case 'guild':     this.sceneGuild(ctx, cx, cy, time); break;
    }
  }

  // --- HÀNG 1: NHIỆM VỤ ---
  sceneQuest(ctx, cx, cy, time) {
    const floatY = Math.sin(time * 2.2) * 3;
    ctx.save();
    ctx.translate(cx - 8, cy + floatY);
    ctx.rotate(-0.16);

    const paperGrad = ctx.createLinearGradient(-68, -60, 68, 65);
    paperGrad.addColorStop(0, '#fffbeb');
    paperGrad.addColorStop(0.5, '#fde68a');
    paperGrad.addColorStop(1, '#d97706');
    ctx.fillStyle = paperGrad;
    ctx.strokeStyle = '#78350f';
    ctx.lineWidth = 3;
    this.roundRectPath(ctx, -64, -58, 128, 120, 8);
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#92400e';
    ctx.lineWidth = 4;
    ctx.lineCap = 'round';
    [-30, -10, 10, 30].forEach((y, i) => {
      ctx.beginPath();
      ctx.moveTo(-40, y);
      ctx.lineTo(i === 3 ? 8 : 38, y);
      ctx.stroke();
    });

    [-62, 62].forEach((ry) => {
      ctx.fillStyle = '#b45309';
      ctx.strokeStyle = '#290e02';
      ctx.lineWidth = 2.5;
      this.roundRectPath(ctx, -80, ry - 10, 160, 20, 9);
      ctx.fill();
      ctx.stroke();
      [-84, 84].forEach((kx) => {
        ctx.fillStyle = '#fde047';
        ctx.beginPath();
        ctx.arc(kx, ry, 8, 0, Math.PI * 2);
        ctx.fill();
        ctx.stroke();
      });
    });
    ctx.restore();

    // Bút lông vũ vàng
    ctx.save();
    ctx.translate(cx + 42, cy - 10 + Math.cos(time * 2.5) * 4);
    ctx.rotate(0.52);
    ctx.shadowColor = 'rgba(253, 224, 71, 0.85)';
    ctx.shadowBlur = 14;
    const fGrad = ctx.createLinearGradient(0, -82, 0, 75);
    fGrad.addColorStop(0, '#ffffff');
    fGrad.addColorStop(0.4, '#fef08a');
    fGrad.addColorStop(1, '#d97706');
    ctx.fillStyle = fGrad;
    ctx.strokeStyle = '#78350f';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.moveTo(0, -85);
    ctx.bezierCurveTo(30, -50, 25, 15, 4, 48);
    ctx.lineTo(0, 78);
    ctx.lineTo(-4, 48);
    ctx.bezierCurveTo(-25, 15, -30, -50, 0, -85);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();
    ctx.restore();
  }

  // --- HÀNG 1: HỘP THƯ ---
  sceneMail(ctx, cx, cy, time) {
    const hoverY = Math.sin(time * 2.3) * 3.5;
    ctx.save();
    ctx.translate(cx, cy + hoverY);

    const envGrad = ctx.createLinearGradient(-82, -52, 82, 60);
    envGrad.addColorStop(0, '#fffbeb');
    envGrad.addColorStop(0.6, '#fde68a');
    envGrad.addColorStop(1, '#d97706');
    ctx.fillStyle = envGrad;
    ctx.strokeStyle = '#78350f';
    ctx.lineWidth = 3.5;
    this.roundRectPath(ctx, -82, -52, 164, 108, 12);
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#b45309';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-78, 52); ctx.lineTo(-16, 4);
    ctx.moveTo(78, 52); ctx.lineTo(16, 4);
    ctx.stroke();

    ctx.fillStyle = '#fcd34d';
    ctx.beginPath();
    ctx.moveTo(-80, -50); ctx.lineTo(0, 16); ctx.lineTo(80, -50);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#dc2626';
    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.arc(0, 10, 24, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#fef08a';
    ctx.font = 'bold 20px serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('書', 0, 11);
    ctx.restore();
  }

  // --- HÀNG 1: SỰ KIỆN ---
  sceneEvent(ctx, cx, cy, time) {
    const sway = Math.sin(time * 2.4) * 0.06;
    ctx.save();
    ctx.translate(cx, cy - 84);
    ctx.rotate(sway);

    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3.5;
    for (let i = -2; i <= 2; i++) {
      ctx.beginPath();
      ctx.moveTo(i * 7, 146);
      ctx.quadraticCurveTo(i * 10 + Math.sin(time * 3 + i) * 4, 168, i * 8, 188);
      ctx.stroke();
    }

    const lGrad = ctx.createRadialGradient(0, 80, 10, 0, 80, 72);
    lGrad.addColorStop(0, '#ff6b6b');
    lGrad.addColorStop(0.55, '#dc2626');
    lGrad.addColorStop(1, '#7f1d1d');
    ctx.fillStyle = lGrad;
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 3.5;
    ctx.beginPath();
    ctx.ellipse(0, 80, 70, 58, 0, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = 'rgba(253, 224, 71, 0.6)';
    ctx.lineWidth = 2;
    [22, 44].forEach((rx) => {
      ctx.beginPath();
      ctx.ellipse(0, 80, rx, 57, 0, 0, Math.PI * 2);
      ctx.stroke();
    });

    ctx.save();
    ctx.translate(0, 80);
    ctx.rotate(Math.PI / 4);
    ctx.fillStyle = '#fef08a';
    ctx.strokeStyle = '#92400e';
    ctx.lineWidth = 2.5;
    this.roundRectPath(ctx, -24, -24, 48, 48, 5);
    ctx.fill();
    ctx.stroke();
    ctx.restore();

    ctx.fillStyle = '#b91c1c';
    ctx.font = '900 34px "Be Vietnam Pro", serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('福', 0, 82);
    ctx.restore();
  }

  // --- HÀNG 1: CHAT ---
  drawChatCustomIcon(ctx, cx, cy, time) {
    const pulse = 1 + Math.sin(time * 2.5) * 0.03;
    ctx.save();
    ctx.translate(cx, cy);
    ctx.scale(pulse, pulse);

    const aura = ctx.createRadialGradient(0, 0, 30, 0, 0, 210);
    aura.addColorStop(0, 'rgba(168, 85, 247, 0.6)');
    aura.addColorStop(0.6, 'rgba(59, 130, 246, 0.25)');
    aura.addColorStop(1, 'rgba(0,0,0,0)');
    ctx.fillStyle = aura;
    ctx.beginPath();
    ctx.arc(0, 0, 210, 0, Math.PI * 2);
    ctx.fill();

    const bubbleGrad = ctx.createLinearGradient(-150, -80, 150, 80);
    bubbleGrad.addColorStop(0, '#4f46e5');
    bubbleGrad.addColorStop(0.5, '#7e22ce');
    bubbleGrad.addColorStop(1, '#312e81');

    ctx.fillStyle = bubbleGrad;
    ctx.strokeStyle = '#fcd34d';
    ctx.lineWidth = 10;
    ctx.shadowColor = 'rgba(0, 0, 0, 0.7)';
    ctx.shadowBlur = 16;

    ctx.beginPath();
    ctx.moveTo(-120, -65);
    ctx.quadraticCurveTo(0, -95, 120, -65);
    ctx.quadraticCurveTo(175, -35, 165, 25);
    ctx.quadraticCurveTo(155, 75, 80, 72);
    ctx.lineTo(-40, 72);
    ctx.lineTo(-105, 110);
    ctx.lineTo(-85, 65);
    ctx.quadraticCurveTo(-165, 55, -165, 0);
    ctx.quadraticCurveTo(-165, -45, -120, -65);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.shadowColor = 'transparent';
    ctx.strokeStyle = '#38bdf8';
    ctx.lineWidth = 3;
    ctx.stroke();

    ctx.save();
    ctx.rotate(-0.06);
    ctx.font = 'italic 900 94px "Be Vietnam Pro", sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.lineJoin = 'round';
    ctx.strokeStyle = '#1e1b4b';
    ctx.lineWidth = 16;
    ctx.strokeText('Chat', 0, 4);

    const tGrad = ctx.createLinearGradient(0, -45, 0, 45);
    tGrad.addColorStop(0, '#ffffff');
    tGrad.addColorStop(0.45, '#fef08a');
    tGrad.addColorStop(1, '#f59e0b');
    ctx.fillStyle = tGrad;
    ctx.fillText('Chat', 0, 4);
    ctx.restore();

    this.drawSpiritGlints(ctx, 0, 0, 140, time);
    ctx.restore();
  }

  // --- HÀNG 1: TÚI ĐỒ ---
  sceneBag(ctx, cx, cy, time) {
    const bounce = Math.sin(time * 2.4) * 3;
    ctx.save();
    ctx.translate(cx, cy + 6 + bounce);

    ctx.fillStyle = '#b91c1c';
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-25, -36);
    ctx.bezierCurveTo(-46, -65, -20, -80, 0, -68);
    ctx.bezierCurveTo(20, -80, 46, -65, 25, -36);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    const bGrad = ctx.createRadialGradient(-18, -5, 12, 0, 14, 82);
    bGrad.addColorStop(0, '#f87171');
    bGrad.addColorStop(0.5, '#dc2626');
    bGrad.addColorStop(1, '#450a0a');
    ctx.fillStyle = bGrad;
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3.5;
    ctx.beginPath();
    ctx.moveTo(-25, -36);
    ctx.bezierCurveTo(-84, -14, -88, 64, 0, 68);
    ctx.bezierCurveTo(88, 64, 84, -14, 25, -36);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = 'rgba(253, 224, 71, 0.8)';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.arc(0, 16, 28, 0, Math.PI * 2);
    ctx.stroke();
    ctx.fillStyle = '#fde047';
    ctx.font = '900 30px serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('寶', 0, 18);

    ctx.fillStyle = '#f59e0b';
    this.roundRectPath(ctx, -30, -41, 60, 12, 6);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#10b981';
    ctx.beginPath();
    ctx.arc(0, -35, 8.5, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();
    ctx.restore();
  }

  // --- HÀNG 2: DEMO ---
  drawDemoCustomIcon(ctx, cx, cy, time) {
    const scale = 1 + Math.sin(time * 3) * 0.03;
    ctx.save();
    ctx.translate(cx, cy);
    ctx.scale(scale, scale);

    const aura = ctx.createRadialGradient(0, 0, 20, 0, 0, 195);
    aura.addColorStop(0, 'rgba(249, 115, 22, 0.65)');
    aura.addColorStop(0.6, 'rgba(220, 38, 38, 0.25)');
    aura.addColorStop(1, 'rgba(0,0,0,0)');
    ctx.fillStyle = aura;
    ctx.beginPath();
    ctx.arc(0, 0, 195, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#7f1d1d';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 8;
    ctx.beginPath();
    ctx.moveTo(-165, 0);
    ctx.lineTo(-125, -52);
    ctx.lineTo(125, -52);
    ctx.lineTo(165, 0);
    ctx.lineTo(125, 52);
    ctx.lineTo(-125, 52);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.font = 'italic 900 84px "Be Vietnam Pro", sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.lineJoin = 'round';
    ctx.strokeStyle = '#290802';
    ctx.lineWidth = 16;
    ctx.strokeText('DEMO', 0, 4);

    const tGrad = ctx.createLinearGradient(0, -40, 0, 40);
    tGrad.addColorStop(0, '#ffffff');
    tGrad.addColorStop(0.45, '#fde047');
    tGrad.addColorStop(1, '#ea580c');
    ctx.fillStyle = tGrad;
    ctx.fillText('DEMO', 0, 4);

    this.drawSpiritGlints(ctx, 0, 0, 130, time);
    ctx.restore();
  }

  // --- HÀNG 2: LINH THÚ ---
  scenePet(ctx, cx, cy, time) {
    const floatY = Math.sin(time * 2.5) * 4;
    ctx.save();
    ctx.translate(cx, cy + floatY);

    const dragonGrad = ctx.createLinearGradient(-70, -70, 70, 70);
    dragonGrad.addColorStop(0, '#67e8f9');
    dragonGrad.addColorStop(0.5, '#0284c7');
    dragonGrad.addColorStop(1, '#1e3a8a');

    ctx.strokeStyle = dragonGrad;
    ctx.lineWidth = 24;
    ctx.lineCap = 'round';
    ctx.beginPath();
    ctx.moveTo(-45, 55);
    ctx.bezierCurveTo(-80, 10, 65, 15, 45, -35);
    ctx.bezierCurveTo(35, -65, -25, -65, -15, -30);
    ctx.stroke();

    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 5;
    ctx.setLineDash([6, 10]);
    ctx.stroke();
    ctx.setLineDash([]);

    ctx.fillStyle = '#38bdf8';
    ctx.strokeStyle = '#fef08a';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.ellipse(-12, -32, 26, 20, -0.3, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#facc15';
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.moveTo(-5, -48); ctx.lineTo(22, -75);
    ctx.moveTo(-20, -48); ctx.lineTo(2, -78);
    ctx.stroke();

    ctx.fillStyle = '#fef08a';
    ctx.beginPath();
    ctx.arc(-20, -34, 4.5, 0, Math.PI * 2);
    ctx.fill();

    const orbGrad = ctx.createRadialGradient(12, 18, 2, 12, 18, 22);
    orbGrad.addColorStop(0, '#ffffff');
    orbGrad.addColorStop(0.4, '#fde047');
    orbGrad.addColorStop(1, 'rgba(245, 158, 11, 0)');
    ctx.fillStyle = orbGrad;
    ctx.beginPath();
    ctx.arc(12, 18, 22, 0, Math.PI * 2);
    ctx.fill();
    ctx.restore();
  }

  // --- HÀNG 2: GIFT CODE ---
  sceneGiftCode(ctx, cx, cy, time) {
    const bounce = Math.sin(time * 2.8) * 3.5;
    ctx.save();
    ctx.translate(cx, cy + 6 + bounce);

    const boxGrad = ctx.createLinearGradient(-65, -35, 65, 65);
    boxGrad.addColorStop(0, '#ef4444');
    boxGrad.addColorStop(1, '#7f1d1d');
    ctx.fillStyle = boxGrad;
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 3.5;
    this.roundRectPath(ctx, -64, -30, 128, 92, 10);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#dc2626';
    this.roundRectPath(ctx, -72, -48, 144, 24, 6);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#fde047';
    ctx.fillRect(-12, -48, 24, 110);
    ctx.fillRect(-64, 6, 128, 20);

    ctx.strokeStyle = '#78350f';
    ctx.lineWidth = 2.5;
    [-1, 1].forEach((dir) => {
      ctx.save();
      ctx.scale(dir, 1);
      ctx.fillStyle = '#facc15';
      ctx.beginPath();
      ctx.moveTo(0, -48);
      ctx.bezierCurveTo(25, -85, 65, -70, 45, -45);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
      ctx.restore();
    });
    ctx.restore();
  }

  // --- HÀNG 3: PVE ---
  scenePVE(ctx, cx, cy, time) {
    const pulse = 1 + Math.sin(time * 3.2) * 0.05;
    ctx.save();
    ctx.translate(cx, cy);

    const emberRing = ctx.createRadialGradient(0, 0, 66, 0, 0, 146);
    emberRing.addColorStop(0, 'rgba(15, 61, 62, 0)');
    emberRing.addColorStop(0.55, 'rgba(234, 88, 12, 0.58)');
    emberRing.addColorStop(0.86, 'rgba(220, 38, 38, 0.94)');
    emberRing.addColorStop(1, 'rgba(127, 29, 29, 1)');
    ctx.fillStyle = emberRing;
    ctx.beginPath();
    ctx.arc(0, 0, 146, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = 'rgba(249, 115, 22, 0.78)';
    for (let i = 0; i < 12; i++) {
      const a = (i * Math.PI * 2) / 12 + Math.sin(time * 2 + i) * 0.08;
      ctx.save();
      ctx.rotate(a);
      ctx.beginPath();
      ctx.moveTo(-14, -108);
      ctx.quadraticCurveTo(0, -138 * pulse, 14, -108);
      ctx.closePath();
      ctx.fill();
      ctx.restore();
    }

    ctx.strokeStyle = '#ef4444';
    ctx.lineWidth = 10;
    ctx.lineCap = 'round';
    ctx.beginPath();
    ctx.moveTo(-98, 28);
    ctx.bezierCurveTo(-45, 68, 45, -25, 98, 22);
    ctx.stroke();

    [-0.68, 0.68].forEach((ang) => {
      this.drawRunedSword(ctx, 0, 4, ang, 124, '#f8fafc', '#fbbf24', '#f97316', time);
    });
    ctx.restore();
  }

  // --- HÀNG 3: GIANG HỒ ---
  sceneJiangHu(ctx, cx, cy, r, time) {
    ctx.save();
    ctx.translate(cx, cy);

    const sky = ctx.createLinearGradient(0, -r, 0, r);
    sky.addColorStop(0, '#1e1b4b');
    sky.addColorStop(0.45, '#4338ca');
    sky.addColorStop(0.78, '#fde68a');
    sky.addColorStop(1, '#78350f');
    ctx.fillStyle = sky;
    ctx.fillRect(-r, -r, r * 2, r * 2);

    const moon = ctx.createRadialGradient(8, -28, 12, 8, -28, 96);
    moon.addColorStop(0, '#ffffff');
    moon.addColorStop(0.55, '#fef9c3');
    moon.addColorStop(0.85, 'rgba(253, 224, 71, 0.45)');
    moon.addColorStop(1, 'rgba(253, 224, 71, 0)');
    ctx.fillStyle = moon;
    ctx.beginPath();
    ctx.arc(8, -28, 96, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#312e81';
    ctx.beginPath();
    ctx.moveTo(-r, 75);
    ctx.lineTo(-95, -8);
    ctx.lineTo(-35, 38);
    ctx.lineTo(35, -18);
    ctx.lineTo(105, 32);
    ctx.lineTo(r, 75);
    ctx.closePath();
    ctx.fill();

    ctx.fillStyle = '#1e1b4b';
    ctx.beginPath();
    ctx.moveTo(48, 16);
    ctx.quadraticCurveTo(86, 2, 124, 16);
    ctx.lineTo(112, 24);
    ctx.lineTo(60, 24);
    ctx.closePath();
    ctx.fill();
    ctx.fillRect(68, 24, 36, 36);

    const cliff = ctx.createLinearGradient(0, 42, 0, r);
    cliff.addColorStop(0, '#1e293b');
    cliff.addColorStop(1, '#090d16');
    ctx.fillStyle = cliff;
    ctx.beginPath();
    ctx.moveTo(-r, r);
    ctx.lineTo(-r, 86);
    ctx.lineTo(-35, 62);
    ctx.lineTo(32, 65);
    ctx.lineTo(85, 92);
    ctx.lineTo(r, r);
    ctx.closePath();
    ctx.fill();

    ctx.strokeStyle = '#1c0a00';
    ctx.lineWidth = 7;
    ctx.beginPath();
    ctx.moveTo(-115, 72);
    ctx.quadraticCurveTo(-92, 12, -55, -24);
    ctx.stroke();

    [
      [-95, -45, 36, '#dc2626'],
      [-62, -58, 30, '#ef4444'],
      [-112, -18, 28, '#b91c1c'],
      [-45, -32, 24, '#f97316']
    ].forEach(([lx, ly, lr, col]) => {
      ctx.fillStyle = col;
      ctx.beginPath();
      ctx.arc(lx, ly, lr, 0, Math.PI * 2);
      ctx.fill();
    });

    ctx.fillStyle = '#ef4444';
    for (let i = 0; i < 6; i++) {
      const fx = -40 + i * 26 + Math.sin(time * 2 + i) * 8;
      const fy = -20 + ((time * 22 + i * 25) % 85);
      ctx.beginPath();
      ctx.ellipse(fx, fy, 4, 2.5, time + i, 0, Math.PI * 2);
      ctx.fill();
    }

    const cloakWave = Math.sin(time * 3.2) * 8;
    ctx.fillStyle = '#060911';
    ctx.beginPath();
    ctx.moveTo(-8, 4);
    ctx.bezierCurveTo(-52, 14 + cloakWave, -88, 38 - cloakWave, -108, 56);
    ctx.lineTo(-82, 68);
    ctx.bezierCurveTo(-54, 52 - cloakWave * 0.5, -28, 48, -14, 65);
    ctx.closePath();
    ctx.fill();

    ctx.beginPath();
    ctx.moveTo(-16, 66);
    ctx.lineTo(-9, 2);
    ctx.lineTo(9, 2);
    ctx.lineTo(18, 66);
    ctx.closePath();
    ctx.fill();

    ctx.beginPath();
    ctx.moveTo(-34, -2);
    ctx.quadraticCurveTo(0, -18, 34, -2);
    ctx.quadraticCurveTo(0, 3, -34, -2);
    ctx.closePath();
    ctx.fill();

    ctx.strokeStyle = '#f8fafc';
    ctx.lineWidth = 3.5;
    ctx.beginPath();
    ctx.moveTo(8, 22);
    ctx.lineTo(68, 62);
    ctx.stroke();

    ctx.restore();
  }

  // --- HÀNG 3: PVP ---
  scenePVP(ctx, cx, cy, time) {
    ctx.save();
    ctx.translate(cx, cy);

    const bolt = ctx.createRadialGradient(0, 0, 12, 0, 0, 128);
    bolt.addColorStop(0, '#ffffff');
    bolt.addColorStop(0.35, '#38bdf8');
    bolt.addColorStop(0.75, '#4f46e5');
    bolt.addColorStop(1, 'rgba(0, 0, 0, 0)');
    ctx.fillStyle = bolt;
    ctx.beginPath();
    ctx.arc(0, 0, 128, 0, Math.PI * 2);
    ctx.fill();

    ctx.strokeStyle = '#bae6fd';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-88, -32);
    ctx.lineTo(-42, -8);
    ctx.lineTo(-62, 16);
    ctx.lineTo(-15, 42);
    ctx.moveTo(88, -32);
    ctx.lineTo(42, -8);
    ctx.lineTo(62, 16);
    ctx.lineTo(15, 42);
    ctx.stroke();

    [-0.68, 0.68].forEach((ang) => {
      this.drawRunedSword(ctx, 0, 6, ang, 124, '#e0f2fe', '#facc15', '#38bdf8', time);
    });

    [-1, 1].forEach((dir) => {
      ctx.save();
      ctx.scale(dir, 1);

      const dGrad = ctx.createLinearGradient(25, -75, 95, 55);
      dGrad.addColorStop(0, '#fef08a');
      dGrad.addColorStop(0.5, '#f59e0b');
      dGrad.addColorStop(1, '#92400e');

      ctx.strokeStyle = dGrad;
      ctx.lineWidth = 14;
      ctx.lineCap = 'round';
      ctx.beginPath();
      ctx.moveTo(82, 56);
      ctx.bezierCurveTo(116, 12, 108, -46, 54, -64);
      ctx.stroke();

      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2;
      ctx.setLineDash([4, 6]);
      ctx.stroke();
      ctx.setLineDash([]);

      ctx.fillStyle = '#facc15';
      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2.5;
      ctx.beginPath();
      ctx.moveTo(58, -68);
      ctx.lineTo(24, -76);
      ctx.lineTo(34, -56);
      ctx.lineTo(22, -48);
      ctx.lineTo(54, -46);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      ctx.beginPath();
      ctx.moveTo(54, -68);
      ctx.lineTo(78, -94);
      ctx.stroke();

      ctx.fillStyle = '#ef4444';
      ctx.beginPath();
      ctx.arc(40, -64, 3.5, 0, Math.PI * 2);
      ctx.fill();

      ctx.restore();
    });

    ctx.restore();
  }

  // --- HÀNG 4: ĐỘI NGŨ ---
  sceneTeam(ctx, cx, cy, r, time) {
    ctx.save();
    ctx.translate(cx, cy);

    const nebula = ctx.createRadialGradient(0, -15, 10, 0, 0, r);
    nebula.addColorStop(0, '#6366f1');
    nebula.addColorStop(0.5, '#312e81');
    nebula.addColorStop(1, '#090d24');
    ctx.fillStyle = nebula;
    ctx.fillRect(-r, -r, r * 2, r * 2);

    const halo = ctx.createRadialGradient(0, -16, 12, 0, -16, 86);
    halo.addColorStop(0, 'rgba(199, 210, 254, 0.85)');
    halo.addColorStop(0.6, 'rgba(129, 140, 248, 0.35)');
    halo.addColorStop(1, 'rgba(0, 0, 0, 0)');
    ctx.fillStyle = halo;
    ctx.beginPath();
    ctx.arc(0, -16, 86, 0, Math.PI * 2);
    ctx.fill();

    const stars = [[-72, -55], [75, -48], [-55, -82], [52, -78], [-85, -10], [86, -12], [0, -92]];
    stars.forEach(([sx, sy], i) => {
      const alpha = 0.4 + 0.6 * Math.abs(Math.sin(time * 3 + i));
      ctx.fillStyle = `rgba(255, 255, 255, ${alpha})`;
      ctx.beginPath();
      ctx.arc(sx, sy, 2.5, 0, Math.PI * 2);
      ctx.fill();
    });

    const members = [
      { x: -56, y: 18, scale: 0.86, weapon: 'spear' },
      { x: 56,  y: 18, scale: 0.86, weapon: 'none' },
      { x: 0,   y: 4,  scale: 1.06, weapon: 'sword' }
    ];

    members.forEach((m) => {
      ctx.save();
      ctx.translate(m.x, m.y);
      ctx.scale(m.scale, m.scale);

      ctx.shadowColor = '#60a5fa';
      ctx.shadowBlur = 10;
      ctx.fillStyle = '#0f172a';
      ctx.strokeStyle = '#93c5fd';
      ctx.lineWidth = 2;

      ctx.beginPath();
      ctx.moveTo(-34, 98);
      ctx.lineTo(-26, 12);
      ctx.lineTo(-38, 4);
      ctx.lineTo(-16, -6);
      ctx.lineTo(16, -6);
      ctx.lineTo(38, 4);
      ctx.lineTo(26, 12);
      ctx.lineTo(34, 98);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      ctx.beginPath();
      ctx.arc(0, -24, 15, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();

      ctx.beginPath();
      ctx.arc(0, -40, 7, 0, Math.PI * 2);
      ctx.fill();

      if (m.weapon === 'sword') {
        ctx.strokeStyle = '#e0f2fe';
        ctx.lineWidth = 3;
        ctx.beginPath();
        ctx.moveTo(18, 22);
        ctx.lineTo(44, -45);
        ctx.stroke();
      } else if (m.weapon === 'spear') {
        ctx.strokeStyle = '#93c5fd';
        ctx.lineWidth = 3;
        ctx.beginPath();
        ctx.moveTo(-24, 80);
        ctx.lineTo(-24, -65);
        ctx.stroke();
      }
      ctx.restore();
    });

    ctx.restore();
  }

  // --- HÀNG 4: TĂNG CẤP ---
  sceneUpgrade(ctx, cx, cy, r, time) {
    const lift = Math.sin(time * 3.2) * 5;
    ctx.save();
    ctx.translate(cx, cy);

    const sun = ctx.createRadialGradient(0, 10, 10, 0, 10, r);
    sun.addColorStop(0, '#fef9c3');
    sun.addColorStop(0.45, '#f59e0b');
    sun.addColorStop(0.85, '#92400e');
    sun.addColorStop(1, '#290e02');
    ctx.fillStyle = sun;
    ctx.fillRect(-r, -r, r * 2, r * 2);

    ctx.fillStyle = 'rgba(254, 240, 138, 0.25)';
    for (let i = -2; i <= 2; i++) {
      ctx.beginPath();
      ctx.moveTo(i * 25, r);
      ctx.lineTo(i * 45 + 35, -r);
      ctx.lineTo(i * 45 + 65, -r);
      ctx.lineTo(i * 25 + 20, r);
      ctx.closePath();
      ctx.fill();
    }

    ctx.save();
    ctx.translate(16 + lift * 0.6, -8 - lift);
    ctx.rotate(0.46);

    ctx.fillStyle = '#92400e';
    ctx.beginPath();
    ctx.moveTo(6, -98);
    ctx.lineTo(66, -22);
    ctx.lineTo(32, -22);
    ctx.lineTo(32, 92);
    ctx.lineTo(-22, 92);
    ctx.lineTo(-22, -22);
    ctx.lineTo(-56, -22);
    ctx.closePath();
    ctx.fill();

    const arrowGrad = ctx.createLinearGradient(-40, -95, 40, 85);
    arrowGrad.addColorStop(0, '#ffffff');
    arrowGrad.addColorStop(0.3, '#fef08a');
    arrowGrad.addColorStop(0.7, '#f59e0b');
    arrowGrad.addColorStop(1, '#b45309');

    ctx.fillStyle = arrowGrad;
    ctx.strokeStyle = '#451a03';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(0, -102);
    ctx.lineTo(58, -26);
    ctx.lineTo(24, -26);
    ctx.lineTo(24, 88);
    ctx.lineTo(-24, 88);
    ctx.lineTo(-24, -26);
    ctx.lineTo(-58, -26);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();
    ctx.restore();

    ctx.save();
    ctx.translate(-34, 24);
    ctx.fillStyle = '#1c0a00';
    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 2;

    ctx.beginPath();
    ctx.moveTo(-28, 85);
    ctx.lineTo(-16, 12);
    ctx.lineTo(14, 12);
    ctx.lineTo(26, 85);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.beginPath();
    ctx.arc(-2, -4, 14, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#fef08a';
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.moveTo(10, 12);
    ctx.lineTo(42, -48);
    ctx.stroke();
    ctx.restore();

    ctx.restore();
  }

  // --- HÀNG 4: TRANG BỊ ---
  sceneEquip(ctx, cx, cy) {
    ctx.save();
    ctx.translate(cx, cy + 6);

    [-1, 1].forEach((dir) => {
      ctx.save();
      ctx.scale(dir, 1);

      const pauldron = ctx.createLinearGradient(25, -65, 96, 10);
      pauldron.addColorStop(0, '#3b82f6');
      pauldron.addColorStop(0.5, '#1e3a8a');
      pauldron.addColorStop(1, '#0f172a');

      ctx.fillStyle = pauldron;
      ctx.strokeStyle = '#fbbf24';
      ctx.lineWidth = 3.5;

      ctx.beginPath();
      ctx.moveTo(26, -54);
      ctx.lineTo(68, -68);
      ctx.lineTo(96, -42);
      ctx.lineTo(84, -14);
      ctx.lineTo(94, 4);
      ctx.lineTo(44, 6);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();

      ctx.strokeStyle = '#fef08a';
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.moveTo(36, -40);
      ctx.lineTo(76, -36);
      ctx.stroke();

      ctx.restore();
    });

    ctx.fillStyle = '#1e3a8a';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-32, -52);
    ctx.lineTo(-22, -72);
    ctx.lineTo(0, -56);
    ctx.lineTo(22, -72);
    ctx.lineTo(32, -52);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    const chest = ctx.createLinearGradient(-48, -55, 48, 76);
    chest.addColorStop(0, '#60a5fa');
    chest.addColorStop(0.45, '#1d4ed8');
    chest.addColorStop(0.85, '#1e3a8a');
    chest.addColorStop(1, '#0f172a');

    ctx.fillStyle = chest;
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.moveTo(-34, -54);
    ctx.lineTo(0, -36);
    ctx.lineTo(34, -54);
    ctx.lineTo(52, 8);
    ctx.lineTo(36, 56);
    ctx.lineTo(0, 78);
    ctx.lineTo(-36, 56);
    ctx.lineTo(-52, 8);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.moveTo(-32, -16);
    ctx.lineTo(0, 12);
    ctx.lineTo(32, -16);
    ctx.moveTo(-26, 26);
    ctx.lineTo(0, 52);
    ctx.lineTo(26, 26);
    ctx.stroke();

    ctx.fillStyle = '#f59e0b';
    ctx.beginPath();
    ctx.arc(0, 2, 18, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    const gem = ctx.createRadialGradient(-4, -2, 2, 0, 2, 12);
    gem.addColorStop(0, '#ffffff');
    gem.addColorStop(0.4, '#38bdf8');
    gem.addColorStop(1, '#0284c7');
    ctx.fillStyle = gem;
    ctx.beginPath();
    ctx.arc(0, 2, 11, 0, Math.PI * 2);
    ctx.fill();

    ctx.restore();
  }

  // --- HÀNG 4: BẢO VẬT ---
  sceneTreasure(ctx, cx, cy, time) {
    ctx.save();
    ctx.translate(cx, cy);

    const outerGlow = ctx.createRadialGradient(0, 0, 20, 0, 0, 102);
    outerGlow.addColorStop(0, 'rgba(244, 114, 182, 0.85)');
    outerGlow.addColorStop(0.55, 'rgba(168, 85, 247, 0.45)');
    outerGlow.addColorStop(1, 'rgba(0, 0, 0, 0)');
    ctx.fillStyle = outerGlow;
    ctx.beginPath();
    ctx.arc(0, 0, 102, 0, Math.PI * 2);
    ctx.fill();

    const orb = ctx.createRadialGradient(-16, -20, 6, 0, 0, 72);
    orb.addColorStop(0, '#ffffff');
    orb.addColorStop(0.22, '#f472b6');
    orb.addColorStop(0.58, '#9333ea');
    orb.addColorStop(1, '#2e1065');

    ctx.fillStyle = orb;
    ctx.strokeStyle = '#fcd34d';
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.arc(0, 0, 70, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.save();
    ctx.rotate(time * 1.8);
    for (let i = 0; i < 3; i++) {
      ctx.rotate((Math.PI * 2) / 3);
      ctx.strokeStyle = i === 0 ? 'rgba(255, 255, 255, 0.85)' : 'rgba(244, 114, 182, 0.8)';
      ctx.lineWidth = 4;
      ctx.beginPath();
      ctx.ellipse(0, 0, 94, 26, 0.35, 0, Math.PI * 1.4);
      ctx.stroke();
    }
    ctx.restore();

    for (let i = 0; i < 8; i++) {
      const a = time * 2.2 + (i * Math.PI) / 4;
      const rad = 52 + Math.sin(time * 3 + i) * 28;
      ctx.fillStyle = i % 2 === 0 ? '#fbcfe8' : '#fef08a';
      ctx.beginPath();
      ctx.arc(Math.cos(a) * rad, Math.sin(a) * rad, 3.5, 0, Math.PI * 2);
      ctx.fill();
    }

    ctx.restore();
  }

  // --- HÀNG 4: LUYỆN HÓA ---
  sceneRefine(ctx, cx, cy, time) {
    const flamePulse = 1 + Math.sin(time * 4) * 0.08;
    ctx.save();
    ctx.translate(cx, cy + 12);

    const fire = ctx.createRadialGradient(0, -45, 8, 0, -45, 78 * flamePulse);
    fire.addColorStop(0, '#ffffff');
    fire.addColorStop(0.35, '#fef08a');
    fire.addColorStop(0.7, '#f97316');
    fire.addColorStop(1, 'rgba(220, 38, 38, 0)');
    ctx.fillStyle = fire;
    ctx.beginPath();
    ctx.arc(0, -45, 80, 0, Math.PI * 2);
    ctx.fill();

    [-22, 0, 22].forEach((fx, idx) => {
      const sway = Math.sin(time * 4.5 + idx) * 6;
      ctx.fillStyle = idx === 1 ? '#fef08a' : '#f59e0b';
      ctx.beginPath();
      ctx.moveTo(fx - 12, -52);
      ctx.quadraticCurveTo(fx + sway, -98 - (idx === 1 ? 16 : 0), fx + 12, -52);
      ctx.closePath();
      ctx.fill();
    });

    [-1, 1].forEach((dir) => {
      ctx.save();
      ctx.scale(dir, 1);
      ctx.strokeStyle = '#f59e0b';
      ctx.lineWidth = 8;
      ctx.beginPath();
      ctx.arc(54, -14, 20, -Math.PI * 0.6, Math.PI * 0.6);
      ctx.stroke();
      ctx.restore();
    });

    ctx.fillStyle = '#78350f';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3;
    [-40, 0, 40].forEach((lx) => {
      this.roundRectPath(ctx, lx - 9, 34, 18, 38, 6);
      ctx.fill();
      ctx.stroke();
    });

    const pot = ctx.createRadialGradient(-18, -12, 10, 0, 4, 64);
    pot.addColorStop(0, '#fbbf24');
    pot.addColorStop(0.55, '#92400e');
    pot.addColorStop(1, '#451a03');
    ctx.fillStyle = pot;
    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 3.5;
    ctx.beginPath();
    ctx.arc(0, 4, 58, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.save();
    ctx.translate(0, 4);
    ctx.rotate(time * 1.1);
    const tr = 28;
    ctx.fillStyle = '#fef08a';
    ctx.beginPath();
    ctx.arc(0, 0, tr, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#290e02';
    ctx.beginPath();
    ctx.arc(0, 0, tr, -Math.PI / 2, Math.PI / 2);
    ctx.fill();
    ctx.beginPath();
    ctx.arc(0, -tr / 2, tr / 2, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#fef08a';
    ctx.beginPath();
    ctx.arc(0, tr / 2, tr / 2, 0, Math.PI * 2);
    ctx.fill();
    ctx.beginPath();
    ctx.arc(0, -tr / 2, 4.5, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#290e02';
    ctx.beginPath();
    ctx.arc(0, tr / 2, 4.5, 0, Math.PI * 2);
    ctx.fill();

    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.arc(0, 0, tr, 0, Math.PI * 2);
    ctx.stroke();
    ctx.restore();

    ctx.fillStyle = '#b45309';
    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 3;
    this.roundRectPath(ctx, -46, -56, 92, 16, 6);
    ctx.fill();
    ctx.stroke();

    ctx.restore();
  }

  // --- HÀNG 5: TRANG CHỦ ---
  sceneHome(ctx, cx, cy) {
    ctx.save();
    ctx.translate(cx, cy + 16);

    const warmGlow = ctx.createRadialGradient(0, -10, 10, 0, -10, 110);
    warmGlow.addColorStop(0, 'rgba(254, 240, 138, 0.75)');
    warmGlow.addColorStop(0.6, 'rgba(245, 158, 11, 0.25)');
    warmGlow.addColorStop(1, 'rgba(0, 0, 0, 0)');
    ctx.fillStyle = warmGlow;
    ctx.beginPath();
    ctx.arc(0, -10, 110, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#92400e';
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 2.5;
    ctx.fillRect(-92, 50, 184, 24);
    ctx.strokeRect(-92, 50, 184, 24);

    ctx.fillStyle = '#7f1d1d';
    ctx.fillRect(-72, -8, 144, 58);
    ctx.strokeRect(-72, -8, 144, 58);

    [-38, 0, 38].forEach((wx) => {
      const win = ctx.createLinearGradient(0, 4, 0, 46);
      win.addColorStop(0, '#fef08a');
      win.addColorStop(1, '#f59e0b');
      ctx.fillStyle = win;
      ctx.fillRect(wx - 12, 6, 24, 40);
      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2;
      ctx.strokeRect(wx - 12, 6, 24, 40);
    });

    ctx.fillStyle = '#991b1b';
    ctx.fillRect(-48, -38, 96, 30);
    ctx.fillStyle = '#fde047';
    ctx.fillRect(-16, -32, 32, 20);

    [
      { y: -6,  w: 112, h: 32 },
      { y: -36, w: 84,  h: 28 },
      { y: -62, w: 54,  h: 24 }
    ].forEach((rf) => {
      const rGrad = ctx.createLinearGradient(0, rf.y - rf.h, 0, rf.y + 8);
      rGrad.addColorStop(0, '#fef08a');
      rGrad.addColorStop(0.5, '#f59e0b');
      rGrad.addColorStop(1, '#92400e');
      ctx.fillStyle = rGrad;
      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2.5;

      ctx.beginPath();
      ctx.moveTo(-rf.w, rf.y - 6);
      ctx.quadraticCurveTo(-rf.w * 0.45, rf.y + 4, 0, rf.y - rf.h);
      ctx.quadraticCurveTo(rf.w * 0.45, rf.y + 4, rf.w, rf.y - 6);
      ctx.lineTo(rf.w - 16, rf.y + 10);
      ctx.lineTo(-rf.w + 16, rf.y + 10);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
    });

    ctx.fillStyle = '#fef08a';
    ctx.beginPath();
    ctx.arc(0, -88, 6, 0, Math.PI * 2);
    ctx.fill();

    ctx.restore();
  }

  // --- HÀNG 5: VÕ HIỆP ---
  sceneHeroes(ctx, cx, cy, time) {
    ctx.save();
    ctx.translate(cx, cy + 4);

    ctx.save();
    ctx.translate(-14, 6);
    ctx.rotate(-0.14);

    ctx.fillStyle = '#7f1d1d';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3;
    this.roundRectPath(ctx, -74, -52, 148, 104, 8);
    ctx.fill();
    ctx.stroke();

    const pageGrad = ctx.createLinearGradient(-68, 0, 68, 0);
    pageGrad.addColorStop(0, '#fde68a');
    pageGrad.addColorStop(0.48, '#fffbeb');
    pageGrad.addColorStop(0.5, '#d97706');
    pageGrad.addColorStop(0.52, '#fffbeb');
    pageGrad.addColorStop(1, '#fde68a');

    ctx.fillStyle = pageGrad;
    ctx.strokeStyle = '#78350f';
    ctx.lineWidth = 2;
    this.roundRectPath(ctx, -68, -46, 136, 92, 5);
    ctx.fill();
    ctx.stroke();

    ctx.beginPath();
    ctx.moveTo(0, -46);
    ctx.lineTo(0, 46);
    ctx.stroke();

    ctx.fillStyle = '#7f1d1d';
    ctx.font = '900 30px serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('武', -34, -14);
    ctx.fillText('學', -34, 20);

    ctx.strokeStyle = '#92400e';
    ctx.lineWidth = 3;
    [18, 34, 50].forEach((lx) => {
      ctx.beginPath();
      ctx.moveTo(lx, -30);
      ctx.lineTo(lx, 30);
      ctx.stroke();
    });
    ctx.restore();

    this.drawRunedSword(ctx, 36, 2, 0.56, 114, '#f8fafc', '#facc15', '#38bdf8', time);
    ctx.restore();
  }

  // --- HÀNG 5: CHIÊU MỘ ---
  sceneRecruit(ctx, cx, cy, time) {
    const sway = Math.sin(time * 2.2) * 0.03;
    ctx.save();
    ctx.translate(cx, cy + 2);
    ctx.rotate(sway);

    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-36, -68);
    ctx.lineTo(0, -92);
    ctx.lineTo(36, -68);
    ctx.stroke();

    ctx.fillStyle = '#991b1b';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3;
    ctx.fillRect(-56, -66, 112, 134);
    ctx.strokeRect(-56, -66, 112, 134);

    const scrollGrad = ctx.createLinearGradient(0, -56, 0, 58);
    scrollGrad.addColorStop(0, '#fffbeb');
    scrollGrad.addColorStop(1, '#fde68a');
    ctx.fillStyle = scrollGrad;
    ctx.fillRect(-42, -56, 84, 114);

    ctx.fillStyle = '#1c0a00';
    ctx.font = '900 54px serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('招', -4, -4);

    ctx.fillStyle = '#dc2626';
    ctx.fillRect(14, 24, 20, 20);
    ctx.strokeStyle = '#fef08a';
    ctx.lineWidth = 1.5;
    ctx.strokeRect(14, 24, 20, 20);

    [-68, 68].forEach((ry) => {
      ctx.fillStyle = '#451a03';
      ctx.strokeStyle = '#fbbf24';
      ctx.lineWidth = 2.5;
      this.roundRectPath(ctx, -68, ry - 8, 136, 16, 6);
      ctx.fill();
      ctx.stroke();

      [-72, 72].forEach((kx) => {
        ctx.fillStyle = '#fde047';
        ctx.beginPath();
        ctx.arc(kx, ry, 7, 0, Math.PI * 2);
        ctx.fill();
        ctx.stroke();
      });
    });

    ctx.restore();
  }

  // --- HÀNG 5: KỲ NGỘ ---
  sceneAdventure(ctx, cx, cy, r, time) {
    ctx.save();
    ctx.translate(cx, cy);

    const bg = ctx.createRadialGradient(0, 0, 10, 0, 0, r);
    bg.addColorStop(0, '#e879f9');
    bg.addColorStop(0.45, '#6b21a8');
    bg.addColorStop(1, '#18022b');
    ctx.fillStyle = bg;
    ctx.fillRect(-r, -r, r * 2, r * 2);

    ctx.save();
    ctx.rotate(time * 2.0);
    for (let i = 5; i >= 1; i--) {
      ctx.strokeStyle = i % 2 === 0 ? '#f0abfc' : '#a855f7';
      ctx.lineWidth = 6 - i * 0.5;
      ctx.setLineDash([32, 16]);
      ctx.beginPath();
      ctx.arc(0, -6, i * 21, 0, Math.PI * 2);
      ctx.stroke();
    }
    ctx.restore();

    const core = ctx.createRadialGradient(0, -6, 2, 0, -6, 36);
    core.addColorStop(0, '#ffffff');
    core.addColorStop(0.5, '#f472b6');
    core.addColorStop(1, 'rgba(168, 85, 247, 0)');
    ctx.fillStyle = core;
    ctx.beginPath();
    ctx.arc(0, -6, 36, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#070912';
    ctx.strokeStyle = '#f5d0fe';
    ctx.lineWidth = 1.5;

    ctx.beginPath();
    ctx.moveTo(-24, 92);
    ctx.lineTo(-14, 18);
    ctx.lineTo(14, 18);
    ctx.lineTo(24, 92);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.beginPath();
    ctx.moveTo(-28, 14);
    ctx.quadraticCurveTo(0, 0, 28, 14);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#f5d0fe';
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(-18, 45);
    ctx.lineTo(24, -4);
    ctx.stroke();

    ctx.restore();
  }

  // --- HÀNG 5: CỬA TIỆM ---
  sceneShop(ctx, cx, cy, time) {
    ctx.save();
    ctx.translate(cx, cy + 12);

    ctx.fillStyle = '#7f1d1d';
    ctx.strokeStyle = '#f59e0b';
    ctx.lineWidth = 3;
    ctx.fillRect(-76, -12, 152, 74);
    ctx.strokeRect(-76, -12, 152, 74);

    ctx.fillStyle = '#451a03';
    ctx.fillRect(-62, 22, 124, 38);
    ctx.fillStyle = '#fde047';
    [-32, 0, 32].forEach((gx) => {
      ctx.beginPath();
      ctx.ellipse(gx, 18, 12, 6, 0, 0, Math.PI * 2);
      ctx.fill();
    });

    const awning = ctx.createLinearGradient(0, -44, 0, 4);
    awning.addColorStop(0, '#dc2626');
    awning.addColorStop(1, '#991b1b');
    ctx.fillStyle = awning;
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 3;

    ctx.beginPath();
    ctx.moveTo(-92, -38);
    ctx.lineTo(92, -38);
    ctx.lineTo(102, 2);
    ctx.lineTo(-102, 2);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 2.5;
    [-60, -20, 20, 60].forEach((sx) => {
      ctx.beginPath();
      ctx.moveTo(sx * 0.9, -38);
      ctx.lineTo(sx, 2);
      ctx.stroke();
    });

    ctx.fillStyle = '#451a03';
    this.roundRectPath(ctx, -28, -58, 56, 22, 4);
    ctx.fill();
    ctx.stroke();
    ctx.fillStyle = '#fef08a';
    ctx.font = 'bold 14px serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('商 店', 0, -47);

    const sway = Math.sin(time * 2.6) * 3;
    [-74, 74].forEach((lx) => {
      const lGlow = ctx.createRadialGradient(lx + sway, 22, 2, lx + sway, 22, 26);
      lGlow.addColorStop(0, 'rgba(254, 240, 138, 0.9)');
      lGlow.addColorStop(0.5, 'rgba(239, 68, 68, 0.5)');
      lGlow.addColorStop(1, 'rgba(0, 0, 0, 0)');
      ctx.fillStyle = lGlow;
      ctx.beginPath();
      ctx.arc(lx + sway, 22, 26, 0, Math.PI * 2);
      ctx.fill();

      ctx.fillStyle = '#ef4444';
      ctx.strokeStyle = '#fde047';
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.ellipse(lx + sway, 22, 12, 15, 0, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();
    });

    ctx.restore();
  }

  // --- HÀNG 5: BANG HỘI ---
  sceneGuild(ctx, cx, cy, time) {
    const wave = Math.sin(time * 2.8) * 5;
    ctx.save();
    ctx.translate(cx, cy + 2);

    [-0.62, 0.62].forEach((ang) => {
      this.drawBroadSaber(ctx, 0, 0, ang, 114);
    });

    ctx.strokeStyle = '#fde047';
    ctx.lineWidth = 6;
    ctx.beginPath();
    ctx.moveTo(-48, -82);
    ctx.lineTo(-48, 82);
    ctx.stroke();

    ctx.fillStyle = '#f8fafc';
    ctx.beginPath();
    ctx.moveTo(-48, -96);
    ctx.lineTo(-41, -78);
    ctx.lineTo(-55, -78);
    ctx.closePath();
    ctx.fill();

    const flagGrad = ctx.createLinearGradient(-46, -68, 62, 54);
    flagGrad.addColorStop(0, '#ef4444');
    flagGrad.addColorStop(0.55, '#b91c1c');
    flagGrad.addColorStop(1, '#7f1d1d');

    ctx.fillStyle = flagGrad;
    ctx.strokeStyle = '#fbbf24';
    ctx.lineWidth = 4;

    ctx.beginPath();
    ctx.moveTo(-46, -68);
    ctx.quadraticCurveTo(8, -76 + wave, 62, -62);
    ctx.lineTo(54, 34);
    ctx.lineTo(4, 62 + wave);
    ctx.lineTo(-46, 34);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#290802';
    ctx.font = '900 32px "Be Vietnam Pro", sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('Bang', 6, -12);

    ctx.fillStyle = '#fef08a';
    ctx.fillText('Bang', 4, -14);

    ctx.restore();
  }

  // =========================================================================
  // 3. CÁC THÀNH PHẦN DÙNG CHUNG (KIẾM, ĐAO, KHUNG VÀNG, HẠT SÁNG, BẢNG TÊN)
  // =========================================================================
  drawRunedSword(ctx, x, y, angle, length, bladeTint, hiltTint, runeGlow, time) {
    ctx.save();
    ctx.translate(x, y);
    ctx.rotate(angle);

    const blade = ctx.createLinearGradient(-12, 0, 12, 0);
    blade.addColorStop(0, '#94a3b8');
    blade.addColorStop(0.48, '#ffffff');
    blade.addColorStop(0.52, bladeTint);
    blade.addColorStop(1, '#64748b');

    ctx.fillStyle = blade;
    ctx.strokeStyle = '#0f172a';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.moveTo(0, -length);
    ctx.lineTo(13, -length + 26);
    ctx.lineTo(10, 26);
    ctx.lineTo(-10, 26);
    ctx.lineTo(-13, -length + 26);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.save();
    ctx.shadowColor = runeGlow;
    ctx.shadowBlur = 10;
    ctx.strokeStyle = runeGlow;
    ctx.globalAlpha = 0.65 + 0.35 * Math.sin(time * 4);
    ctx.lineWidth = 3;
    ctx.beginPath();
    ctx.moveTo(0, -length + 22);
    ctx.lineTo(0, 22);
    ctx.stroke();
    ctx.restore();

    ctx.fillStyle = hiltTint;
    ctx.strokeStyle = '#451a03';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.moveTo(-30, 22);
    ctx.lineTo(0, 30);
    ctx.lineTo(30, 22);
    ctx.lineTo(24, 34);
    ctx.lineTo(0, 38);
    ctx.lineTo(-24, 34);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#7f1d1d';
    ctx.fillRect(-6, 36, 12, 28);
    ctx.strokeRect(-6, 36, 12, 28);

    ctx.fillStyle = hiltTint;
    ctx.beginPath();
    ctx.arc(0, 68, 9, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.restore();
  }

  drawBroadSaber(ctx, x, y, angle, length) {
    ctx.save();
    ctx.translate(x, y);
    ctx.rotate(angle);

    const saber = ctx.createLinearGradient(-14, 0, 14, 0);
    saber.addColorStop(0, '#cbd5e1');
    saber.addColorStop(0.5, '#ffffff');
    saber.addColorStop(1, '#64748b');

    ctx.fillStyle = saber;
    ctx.strokeStyle = '#1e293b';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.moveTo(-6, 26);
    ctx.lineTo(-8, -length + 25);
    ctx.quadraticCurveTo(0, -length - 5, 16, -length + 20);
    ctx.quadraticCurveTo(14, -20, 8, 26);
    ctx.closePath();
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#f59e0b';
    ctx.strokeStyle = '#451a03';
    this.roundRectPath(ctx, -20, 24, 40, 10, 4);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#7f1d1d';
    ctx.fillRect(-5, 34, 10, 26);
    ctx.strokeRect(-5, 34, 10, 26);

    ctx.restore();
  }

  drawMetallicBezel(ctx, cx, cy, r, id, time) {
    ctx.save();
    ctx.shadowColor = 'rgba(0, 0, 0, 0.72)';
    ctx.shadowBlur = 12;

    const bezelGrad = ctx.createLinearGradient(cx - r, cy - r, cx + r, cy + r);
    bezelGrad.addColorStop(0, '#fef08a');
    bezelGrad.addColorStop(0.25, '#f59e0b');
    bezelGrad.addColorStop(0.5, '#fffbeb');
    bezelGrad.addColorStop(0.75, '#d97706');
    bezelGrad.addColorStop(1, '#78350f');

    ctx.strokeStyle = bezelGrad;
    ctx.lineWidth = 15;
    ctx.beginPath();
    ctx.arc(cx, cy, r, 0, Math.PI * 2);
    ctx.stroke();

    ctx.shadowColor = 'transparent';

    ctx.strokeStyle = '#451a03';
    ctx.lineWidth = 2.5;
    ctx.beginPath();
    ctx.arc(cx, cy, r + 7.5, 0, Math.PI * 2);
    ctx.stroke();
    ctx.beginPath();
    ctx.arc(cx, cy, r - 7.5, 0, Math.PI * 2);
    ctx.stroke();

    const sweep = (time * 1.4) % (Math.PI * 2);
    ctx.strokeStyle = 'rgba(255, 255, 255, 0.78)';
    ctx.lineWidth = 5;
    ctx.lineCap = 'round';
    ctx.beginPath();
    ctx.arc(cx, cy, r, sweep, sweep + 0.55);
    ctx.stroke();

    const isCrimson = ['event', 'bag', 'pve', 'jianghu', 'refine', 'guild', 'giftcode'].includes(id);
    const jewelBase = isCrimson ? '#ef4444' : '#10b981';
    const jewelHi = isCrimson ? '#fca5a5' : '#6ee7b7';

    for (let i = 0; i < 4; i++) {
      const ang = (i * Math.PI) / 2;
      const gx = cx + Math.cos(ang) * r;
      const gy = cy + Math.sin(ang) * r;

      ctx.fillStyle = '#f59e0b';
      ctx.strokeStyle = '#451a03';
      ctx.lineWidth = 2.5;
      ctx.beginPath();
      ctx.arc(gx, gy, 12, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();

      const jGrad = ctx.createRadialGradient(gx - 3, gy - 3, 1, gx, gy, 8);
      jGrad.addColorStop(0, '#ffffff');
      jGrad.addColorStop(0.35, jewelHi);
      jGrad.addColorStop(1, jewelBase);
      ctx.fillStyle = jGrad;
      ctx.beginPath();
      ctx.arc(gx, gy, 8, 0, Math.PI * 2);
      ctx.fill();
    }

    ctx.restore();
  }

  drawSpiritGlints(ctx, cx, cy, r, time) {
    const glints = [
      { angle: 0.4, dist: r + 15, speed: 1.8, size: 5 },
      { angle: 1.4, dist: r + 20, speed: 2.3, size: 4 },
      { angle: 2.5, dist: r + 12, speed: 1.5, size: 6 },
      { angle: 3.7, dist: r + 22, speed: 2.1, size: 4.5 },
      { angle: 4.9, dist: r + 14, speed: 1.9, size: 5.5 },
      { angle: 5.8, dist: r + 18, speed: 2.5, size: 3.5 }
    ];

    ctx.save();
    glints.forEach((g, i) => {
      const ang = g.angle + Math.sin(time * g.speed + i) * 0.12;
      const dist = g.dist + Math.cos(time * 2 + i) * 5;
      const x = cx + Math.cos(ang) * dist;
      const y = cy + Math.sin(ang) * dist;
      const alpha = 0.45 + 0.55 * Math.abs(Math.sin(time * 2.5 + i * 1.3));

      ctx.fillStyle = `rgba(254, 240, 138, ${alpha})`;
      ctx.shadowColor = '#facc15';
      ctx.shadowBlur = 10;

      ctx.beginPath();
      ctx.moveTo(x, y - g.size * 1.6);
      ctx.quadraticCurveTo(x, y, x + g.size * 1.6, y);
      ctx.quadraticCurveTo(x, y, x, y + g.size * 1.6);
      ctx.quadraticCurveTo(x, y, x - g.size * 1.6, y);
      ctx.quadraticCurveTo(x, y, x, y - g.size * 1.6);
      ctx.fill();
    });
    ctx.restore();
  }

  drawRibbonLabel(ctx, cx, cy, w, h, text, isBigMode = false) {
    ctx.save();
    ctx.translate(cx, cy);

    ctx.shadowColor = 'rgba(0, 0, 0, 0.85)';
    ctx.shadowBlur = 12;
    ctx.shadowOffsetY = 6;

    const ribbonPath = () => {
      ctx.beginPath();
      ctx.moveTo(-w / 2, 0);
      ctx.lineTo(-w / 2 + 28, -h / 2);
      ctx.quadraticCurveTo(0, -h / 2 - 6, w / 2 - 28, -h / 2);
      ctx.lineTo(w / 2, 0);
      ctx.lineTo(w / 2 - 28, h / 2);
      ctx.quadraticCurveTo(0, h / 2 + 6, -w / 2 + 28, h / 2);
      ctx.closePath();
    };

    const fillGrad = ctx.createLinearGradient(0, -h / 2, 0, h / 2);
    fillGrad.addColorStop(0, '#991b1b');
    fillGrad.addColorStop(0.5, '#630d0d');
    fillGrad.addColorStop(1, '#3b0505');

    ribbonPath();
    ctx.fillStyle = fillGrad;
    ctx.fill();

    ctx.shadowColor = 'transparent';

    const strokeGrad = ctx.createLinearGradient(-w / 2, -h / 2, w / 2, h / 2);
    strokeGrad.addColorStop(0, '#fde047');
    strokeGrad.addColorStop(0.5, '#f59e0b');
    strokeGrad.addColorStop(1, '#b45309');

    ribbonPath();
    ctx.strokeStyle = strokeGrad;
    ctx.lineWidth = 5;
    ctx.stroke();

    const fontSize = isBigMode ? 44 : 34;
    ctx.font = `900 ${fontSize}px "Be Vietnam Pro", sans-serif`;
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.lineJoin = 'round';

    ctx.strokeStyle = '#240702';
    ctx.lineWidth = isBigMode ? 10 : 8;
    ctx.strokeText(text, 0, 2);

    const textGrad = ctx.createLinearGradient(0, -20, 0, 22);
    textGrad.addColorStop(0, '#ffffff');
    textGrad.addColorStop(0.45, '#fef08a');
    textGrad.addColorStop(1, '#f59e0b');

    ctx.fillStyle = textGrad;
    ctx.fillText(text, 0, 2);

    ctx.restore();
  }

  drawRedBadge(ctx, x, y, value) {
    ctx.save();
    ctx.translate(x, y);
    ctx.fillStyle = '#ef4444';
    ctx.strokeStyle = '#ffffff';
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.arc(0, 0, 24, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    ctx.fillStyle = '#ffffff';
    ctx.font = '900 26px "Be Vietnam Pro", sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(String(value), 0, 2);
    ctx.restore();
  }

  roundRectPath(ctx, x, y, w, h, r) {
    ctx.beginPath();
    ctx.moveTo(x + r, y);
    ctx.lineTo(x + w - r, y);
    ctx.quadraticCurveTo(x + w, y, x + w, y + r);
    ctx.lineTo(x + w, y + h - r);
    ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h);
    ctx.lineTo(x + r, y + h);
    ctx.quadraticCurveTo(x, y + h, x, y + h - r);
    ctx.lineTo(x, y + r);
    ctx.quadraticCurveTo(x, y, x + r, y);
    ctx.closePath();
  }
}

(function () {
  const BY_FILE = {
    'pve': 'pve', 'giang-ho': 'jianghu', 'pvp': 'pvp',
    'doi-ngu': 'team', 'tang-cap': 'upgrade', 'trang-bi': 'equip', 'bao-vat': 'treasure', 'luyen-hoa': 'refine',
    'trang-chu': 'home', 'vo-hiep': 'heroes', 'chieu-mo': 'recruit', 'ky-ngo': 'adventure', 'cua-tiem': 'shop', 'bang-hoi': 'guild',
    'nhiem-vu': 'quest', 'hop-thu': 'mail', 'su-kien': 'event', 'the-thang': 'chat', 'tui-do': 'bag', 'de-mo': 'demo', 'linh-thu': 'pet', 'gift-code': 'giftcode'
  };
  const renderer = new WuxiaFullIconRenderer();
  const pixelRatio = Math.min(2, window.devicePixelRatio || 1);
  const live = new Set();

  function paint(cv, id, time) { renderer.draw(cv.getContext('2d'), id, cv.width, time, { badge: 0 }); }   // chấm đỏ do .badge / .badge-nav của game vẽ

  function mountOne(img) {
    if (img.dataset.wxDone) return;
    const m = /icon-home\/([\w-]+)\.\w+/.exec(img.getAttribute('src') || '');
    const id = m && BY_FILE[m[1]]; if (!id) return;
    const cv = document.createElement('canvas');
    if (!cv.getContext('2d')) return;
    const size = renderer.meta[id].group === 'modes' ? 160 : 96;
    cv.className = 'hi wx-ico'; cv.width = cv.height = Math.round(size * pixelRatio); cv.dataset.wxDone = '1'; cv.dataset.wxIcon = id;
    cv.setAttribute('role', 'img'); cv.setAttribute('aria-label', img.alt || id);
    cv.style.cssText = 'display:block;width:100%;max-width:100%;height:auto;aspect-ratio:1/1;margin:0 auto;pointer-events:none;-webkit-user-drag:none';
    paint(cv, id, .65); img.replaceWith(cv); live.add(cv);
  }
  function mountAll() { document.querySelectorAll('#screen-home img.hi, #app-nav img.hi').forEach(mountOne); }
  let pend = false;
  const schedule = () => { if (pend) return; pend = true; requestAnimationFrame(() => { pend = false; mountAll(); }); };

  // Nút điều hướng đang chọn chuyển động nhẹ (~12 khung/giây); icon khác đứng yên cho nhẹ máy
  let last = 0;
  function tick(now) {
    if (now - last > 80) {
      last = now;
      live.forEach(cv => {
        if (!cv.isConnected) { live.delete(cv); return; }
        const btn = cv.closest('.nav-btn');
        if (btn && btn.classList.contains('active')) paint(cv, cv.dataset.wxIcon, now / 1000);
      });
    }
    requestAnimationFrame(tick);
  }
  const start = () => { mountAll(); new MutationObserver(schedule).observe(document.body, { childList: true, subtree: true }); requestAnimationFrame(tick); };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start); else start();
})();
