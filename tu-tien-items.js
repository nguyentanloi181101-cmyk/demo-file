(() => {
  const types = new Map(Object.entries({
    'Linh Phách':'linh', 'Thần Phách':'than', 'Tiên Phách':'tien', 'Vô Tự Thiên Thư':'thienthu',
    'Hỏa Thạch':'hoathach', 'Đá Nữ Oa':'danuoa', 'Thú Linh':'thulinh', 'Thú Hồn':'thuhon', 'Dị Linh':'dilinh',
    'Búa':'bua', 'Bảo Đan':'baodan', 'Huyền Đan':'huyendan', 'Kim Đan':'kimdan', 'Đế Đan':'dedan',
    'Đá Xanh Lá':'daxanhla', 'Đá Xanh Dương':'daxanhduong', 'Đá Vàng':'davang', 'Đá Cam':'dacam',
    'Đá Trắng':'datrang', 'Đá Đen':'daden', 'Đá Tím':'datim',
    'Thú Châu':'beastPearl', 'Công Pháp Hoàng Giai':'cpHoang', 'Công Pháp Huyền Giai':'cpHuyen',
    'Công Pháp Địa Giai':'cpDia', 'Công Pháp Thiên Giai':'cpThien',
    'Mũ':'equipHat', 'Áo':'equipArmor', 'Kiếm':'equipSword', 'Giày':'equipBoots', 'Đai Lưng':'equipBelt',
    'Thẻ Chiêu Mộ Sơ Cấp':'recruitPrimary', 'Thẻ Chiêu Mộ Cao Cấp':'recruitAdvanced', 'Choáng':'heavyStun',
    'Tăng Tốc':'statusSpeed', 'Tăng Né':'statusDodge', 'Tăng Máu':'statusHp',
    'Tăng Thủ':'statusDef', 'Tăng Công':'statusAtk', 'Tăng Đỡ Đòn':'statusBlock'
  }));
  const crystals = {
    linh: ['#10b981','#a7f3d0','#064e3b','#34d399',34,58],
    daxanhla: ['#16a34a','#86efac','#052e16','#4ade80'],
    daxanhduong: ['#0284c7','#7dd3fc','#082f49','#38bdf8'],
    davang: ['#eab308','#fef08a','#422006','#facc15'],
    dacam: ['#ea580c','#fed7aa','#431407','#fb923c'],
    datrang: ['#cbd5e1','#ffffff','#334155','#f8fafc'],
    daden: ['#1e1b4b','#a78bfa','#030712','#c084fc'],
    datim: ['#9333ea','#f3e8ff','#2e1065','#d8b4fe']
  };
  const spheres = {
    thulinh: [28,'#ffffff','#99f6e4','#0d9488','#134e4a'],
    thuhon: [28,'#ffe4e6','#fb7185','#be123c','#3b0764'],
    baodan: [25,'#ffffff','#a7f3d0','#10b981','#064e3b'],
    huyendan: [26,'#ffffff','#bae6fd','#3b82f6','#312e81'],
    kimdan: [27,'#ffffff','#fef08a','#eab308','#713f12'],
    dedan: [29,'#ffffff','#fde047','#e11d48','#4c0519']
  };
  const colors = {
    linh: ['#10b981','#6ee7b7','rgba(16,185,129,.35)'],
    than: ['#fbbf24','#fb7185','rgba(251,191,36,.35)'],
    tien: ['#c084fc','#38bdf8','rgba(192,132,252,.35)'],
    thienthu: ['#facc15','#7dd3fc','rgba(250,204,21,.3)'],
    thulinh: ['#2dd4bf','#a7f3d0','rgba(45,212,191,.32)'],
    thuhon: ['#e11d48','#c084fc','rgba(225,29,72,.35)'],
    bua: ['#f59e0b','#94a3b8','rgba(245,158,11,.3)'],
    baodan: ['#34d399','#a7f3d0','rgba(52,211,153,.32)'],
    huyendan: ['#60a5fa','#c084fc','rgba(96,165,250,.35)'],
    kimdan: ['#facc15','#fef08a','rgba(250,204,21,.38)'],
    dedan: ['#f43f5e','#fde047','rgba(244,63,94,.42)']
  };
  const books = {
    cpHoang: { name:'Hoàng Công Pháp', subtitle:'Viêm Hoàng Chí Tôn', glyph:'黄',
      cover:['#852626','#471010','#290707'], metal:['#ffe699','#dfa028','#7d4c09'],
      ribbon:'#e04838', aura:'rgba(255,145,55,.34)', particles:'255,185,85' },
    cpHuyen: { name:'Huyền Công Pháp', subtitle:'U Huyền Dẫn Đạo', glyph:'玄',
      cover:['#3f2766','#1d1033','#10081f'], metal:['#ead4ff','#9c6ade','#4e2b85'],
      ribbon:'#9a5ce6', aura:'rgba(168,115,255,.34)', particles:'195,155,255' },
    cpDia: { name:'Địa Công Pháp', subtitle:'Hậu Thổ Trấn Nhạc', glyph:'地',
      cover:['#6e472b','#3b2313','#241409'], metal:['#f7d794','#b87a3d','#633c16'],
      ribbon:'#c77d38', aura:'rgba(224,154,78,.32)', particles:'240,182,112' },
    cpThien: { name:'Thiên Công Pháp', subtitle:'Cửu Thiên Ngự Khí', glyph:'天',
      cover:['#274978','#12243d','#0b1626'], metal:['#fff0b8','#d8a846','#7a5314'],
      ribbon:'#3a89d6', aura:'rgba(110,190,255,.34)', particles:'155,215,255' }
  };
  const relics = {
    hoathach: { draw:'fireStone', glow:'rgba(255,130,35,.36)', mid:'rgba(255,65,15,.14)', phase:0, fit:1.46, offset:20 },
    danuoa: { draw:'nuwaStone', glow:'rgba(255,225,160,.34)', mid:'rgba(130,210,255,.14)', phase:1.1, fit:1.95, offset:0 },
    beastPearl: { draw:'beastPearl', glow:'rgba(64,210,255,.34)', mid:'rgba(60,110,240,.14)', phase:2.2, fit:1.95, offset:0 },
    dilinh: { draw:'spiritSkull', glow:'rgba(175,45,225,.38)', mid:'rgba(120,15,75,.16)', phase:3.1, fit:1.65, offset:14 }
  };
  const typeFor = name => types.get(name) || (typeof name === 'string' && name.startsWith('Châu ') ? 'beastPearl' : '');
  const isType = type => GameIconArt.has(type) || Object.hasOwn(colors,type) || Object.hasOwn(crystals,type) || Object.hasOwn(books,type) || Object.hasOwn(relics,type);
  const tau = Math.PI * 2;
  function circle(ctx, x, y, r, color, width = 0) {
    ctx.beginPath();
    ctx.arc(x, y, r, 0, tau);
    if (width) {
      ctx.lineWidth = width;
      ctx.strokeStyle = color;
      ctx.stroke();
    } else {
      ctx.fillStyle = color;
      ctx.fill();
    }
  }
  function gradient(g, stops) {
    for (const [offset, color] of stops) g.addColorStop(offset, color);
    return g;
  }
  function polygon(ctx, points, fill, stroke, width = .8) {
    ctx.beginPath();
    points.forEach(([x, y], i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y));
    ctx.closePath();
    ctx.fillStyle = fill;
    ctx.fill();
    if (stroke) {
      ctx.strokeStyle = stroke;
      ctx.lineWidth = width;
      ctx.stroke();
    }
  }

  class TuTienItemSprite {
    constructor(type, { x = 0, y = 0, scale = 1, fov = 420, yawOffset = 0, pitchOffset = .22 } = {}) {
      if (!isType(type)) throw new RangeError('Loại vật phẩm không hợp lệ');
      Object.assign(this, { type, x, y, scale, fov, yawOffset, pitchOffset, time: Math.random() * 12, surge: 0, tribulation: 0 });
      this.particles = Array.from({ length: GameIconArt.has(type) ? 0 : 36 }, () => this.particle(true));
      this.runes = type === 'thienthu' ? Array.from({ length: 14 }, () => this.rune(true)) : [];
    }
    particle(initial) {
      return {
        x: Math.cos(Math.random() * tau) * (15 + Math.random() * 90),
        y: initial ? (Math.random() - .5) * 160 : 50 + Math.random() * 30,
        vx: (Math.random() - .5) * 14, vy: -18 - Math.random() * 32,
        size: 1.2 + Math.random() * 2.5, alpha: .3 + Math.random() * .7, phase: Math.random() * tau
      };
    }
    rune(initial) {
      return {
        x: (Math.random() < .5 ? -1 : 1) * (16 + Math.random() * 44),
        y: -8 + Math.random() * 24, progress: initial ? Math.random() : 0,
        speed: .25 + Math.random() * .22, size: 6 + Math.random() * 4,
        seed: Math.floor(Math.random() * 1000)
      };
    }
    triggerSurge() {
      this.surge = 1;
      this.particles.length = 36;
      for (let i = 0; i < 18; i++) {
        const angle = Math.random() * tau, speed = 60 + Math.random() * 110;
        this.particles.push({ ...this.particle(false), x: 0, y: 0, vx: Math.cos(angle) * speed,
          vy: Math.sin(angle) * speed, size: 2 + Math.random() * 2.5 });
      }
    }
    triggerTribulation() {
      this.tribulation = 1;
      this.triggerSurge();
    }
    update(dt) {
      this.time += dt;
      this.surge = Math.max(0, this.surge - dt * 1.35);
      this.tribulation = Math.max(0, this.tribulation - dt * 1.15);
      for (let i = this.particles.length - 1; i >= 0; i--) {
        const p = this.particles[i];
        p.x += (p.vx + Math.sin(this.time * 2.5 + p.phase) * 8) * dt;
        p.y += p.vy * dt;
        p.alpha -= dt * .32;
        if (p.alpha <= 0 || p.y < -125) {
          if (this.particles.length > 36) this.particles.splice(i, 1);
          else this.particles[i] = this.particle(false);
        }
      }
      for (const r of this.runes) {
        r.progress += r.speed * dt;
        if (r.progress >= 1) Object.assign(r, this.rune(false));
      }
    }
    render(ctx, fitted = false) {
      if (GameIconArt.has(this.type)) {
        ctx.save();
        ctx.translate(this.x, this.y);
        ctx.scale(this.scale, this.scale);
        GameIconArt.draw(this.type, ctx, this.time);
        ctx.restore();
        return;
      }
      if (Object.hasOwn(relics,this.type)) {
        ctx.save();
        ctx.translate(this.x,this.y);
        const relic = relics[this.type];
        if (fitted) ctx.translate(0,relic.offset);
        const scale = this.scale * (fitted ? relic.fit : 1.1);
        ctx.scale(scale,scale);
        this.drawRelic(ctx,this.time);
        ctx.restore();
        return;
      }
      const book = books[this.type];
      if (book) {
        ctx.save();
        ctx.translate(this.x,this.y);
        const scale = this.scale * (fitted ? .96 : .8);
        ctx.scale(scale,scale);
        this.drawBook(ctx,this.time,book);
        ctx.restore();
        return;
      }
      const crystal = crystals[this.type];
      const [main, sub, glow] = colors[this.type] || [crystal[3],crystal[1],'rgba(148,163,184,.28)'];
      const t = this.time, pulse = 1 + Math.sin(t * 3.5) * .04 + this.surge * .25;
      ctx.save();
      ctx.translate(this.x, this.y);
      ctx.scale(this.scale, this.scale);
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      const radius = 115 * pulse;
      circle(ctx, 0, 0, radius, gradient(ctx.createRadialGradient(0, 0, 5, 0, 0, radius),
        [[0, glow], [.55, glow.replace('.35', '.1').replace('.3)', '.08)')], [1, 'transparent']]));
      ctx.restore();
      ctx.save();
      ctx.translate(0, Math.sin(t * 2.2) * 7);
      const sphere = spheres[this.type];
      if (fitted) {
        const extents = { than:132, tien:86, thienthu:152, bua:86 };
        const extent = crystal ? (crystal[5] || 46) * 2 : sphere ? sphere[0] * 2 : extents[this.type];
        const zoom = 238 / extent;
        ctx.scale(zoom, zoom);
        if (this.type === 'tien' || this.type === 'bua' || this.type === 'thienthu') ctx.translate(0, -12);
      }
      if (crystal) {
        this.bicone(ctx, t, pulse, crystal);
        if (this.type === 'linh') this.sphere(ctx, 0, 0, 14*pulse, ['#fff','#6ee7b7','#10b981','#065f46'], t);
      } else if (sphere) this.sphere(ctx, 0, 0, sphere[0]*pulse, sphere.slice(1), t);
      else this[this.type](ctx, t, pulse);
      ctx.restore();
      ctx.globalCompositeOperation = 'lighter';
      for (const p of this.particles) {
        ctx.globalAlpha = Math.max(0, Math.min(1, p.alpha));
        circle(ctx, p.x, p.y, p.size, p.phase > Math.PI ? main : sub);
      }
      if (this.surge > .01) {
        ctx.globalAlpha = this.surge * .85;
        circle(ctx, 0, 0, (1 - this.surge) * 145 + 25, main, 3 * this.surge);
      }
      if (this.tribulation > .01) {
        ctx.globalAlpha = this.tribulation;
        ctx.strokeStyle = '#e0f2fe';
        ctx.shadowColor = '#38bdf8';
        ctx.shadowBlur = 18;
        ctx.lineWidth = 3.2 * this.tribulation;
        ctx.beginPath();
        let x = (Math.random() - .5) * 20;
        ctx.moveTo(x,-170);
        for (let i = 1; i <= 7; i++) {
          x += (Math.random() - .5) * 34;
          ctx.lineTo(x,-170 + i * 25);
        }
        ctx.stroke();
      }
      ctx.restore();
    }
    drawRelic(ctx, t) {
      const { draw, glow, mid, phase } = relics[this.type];
      ctx.translate(0, Math.sin(t * 2.5 + phase) * 4);
      const radius = 128 * (.88 + Math.sin(t * 3.5) * .12);
      circle(ctx, 0, 0, radius, gradient(ctx.createRadialGradient(0,0,8,0,0,radius),
        [[0,glow],[.55,mid],[1,'transparent']]));
      this[draw](ctx, t);
    }
    fireStone(ctx, t) {
      for (const [layer, [count,height,width,color,speed,base]] of [
        [7,76,26,'#ff3800',7.5,-10],[6,58,20,'#ff7b00',9.5,-6],[5,40,14,'#ffd23f',11.5,-2]
      ].entries()) {
        for (let i=0;i<count;i++) {
          const norm=i/(count-1)*2-1;
          const sway=Math.sin(t*speed+i*1.4+layer)*(9+Math.abs(norm)*6);
          const x=norm*32, h=height*(1-Math.abs(norm)*.28)*(.9+.16*Math.sin(t*10+i));
          const w=width*(.85+.2*Math.cos(t*8+i));
          ctx.fillStyle=gradient(ctx.createLinearGradient(x,base+6,x+sway,base-h),
            [[0,'rgba(255,240,150,.95)'],[.35,color],[1,'rgba(255,45,0,0)']]);
          ctx.beginPath();
          ctx.moveTo(x-w*.55,base+4);
          ctx.bezierCurveTo(x-w*.75+sway*.35,base-h*.45,x-w*.25+sway*.75,base-h*.82,x+sway,base-h);
          ctx.bezierCurveTo(x+w*.25+sway*.75,base-h*.82,x+w*.75+sway*.35,base-h*.45,x+w*.55,base+4);
          ctx.closePath();
          ctx.fill();
        }
      }
      const stone=[[-.92,-.22],[-.56,-.82],[.12,-.94],[.78,-.64],[.96,.08],[.64,.76],[-.08,.92],[-.78,.62]]
        .map(([x,y])=>[x*44,14+y*36]);
      polygon(ctx,stone,gradient(ctx.createLinearGradient(-44,-44,44,53),
        [[0,'#6c2719'],[.45,'#36120c'],[1,'#140605']]),'rgba(255,130,50,.55)',1.6);
      polygon(ctx,[...stone.slice(0,3),[-4,10]],'rgba(255,155,65,.14)');
      ctx.save();
      ctx.lineCap=ctx.lineJoin='round';
      ctx.lineWidth=2.8;
      ctx.strokeStyle=gradient(ctx.createLinearGradient(-24,0,22,34),[[0,'#fff29c'],[.5,'#ff6a00'],[1,'#ff1e00']]);
      ctx.shadowColor='#ff6a00';
      ctx.shadowBlur=12;
      ctx.stroke(new Path2D('M-24 4 L-7 13 4 6 20 18 M-7 13 L-12 30 6 38'));
      ctx.restore();
      for (let i=0;i<24;i++) {
        const progress=(i*.19+t*(.24+i%5*.084))%1;
        const x=((i*37)%100/100-.5)*88+Math.sin(t*5+i*.85)*10;
        circle(ctx,x,18-progress*115,(1.5+i%3*1.1)*(1-progress*.4),`rgba(255,195,75,${(1-progress)*.9})`);
      }
    }
    nuwaStone(ctx, t) {
      const tones=['#ff3b5c','#ff8c24','#ffe047','#2ee584','#29c7ff','#686bff','#c85bff'];
      const x=Math.sin(t*.9)*3, y=Math.cos(t*.7)*3;
      const vertices=Array.from({length:12},(_,i)=>{
        const a=i*tau/12-Math.PI/2, r=46*(i%2?.78:1);
        return [x+Math.cos(a)*r,y+Math.sin(a)*r*1.06];
      });
      for(let i=0;i<12;i++){
        const a=vertices[i], b=vertices[(i+1)%12], wave=.5+.5*Math.sin(t*5+i*1.75);
        polygon(ctx,[[x*2,y*2],a,b],gradient(ctx.createLinearGradient(x*2,y*2,(a[0]+b[0])/2,(a[1]+b[1])/2),
          [[0,`rgba(255,255,255,${.25+wave*.55})`],[.55,tones[(i+Math.floor(t*3))%7]],[1,'rgba(25,28,46,.85)']]),
          `rgba(255,255,255,${.25+wave*.6})`,1.15);
      }
      polygon(ctx,vertices,'transparent','#fff6d6',1.8);
      const [gx,gy]=vertices[Math.floor(t*4)%12], arm=Math.max(0,Math.sin(t*6))*12;
      ctx.strokeStyle='#fff';
      ctx.lineWidth=1.6;
      ctx.stroke(new Path2D(`M${gx-arm} ${gy} H${gx+arm} M${gx} ${gy-arm} V${gy+arm}`));
    }
    beastPearl(ctx, t) {
      const lightX=-16+Math.sin(t)*5, lightY=-16+Math.cos(t*.8)*5;
      circle(ctx,0,0,46,gradient(ctx.createRadialGradient(lightX,lightY,3.7,0,0,48.3),
        [[0,'#7ce8ff'],[.45,'#1967b5'],[.85,'#0b2754'],[1,'#051229']]));
      ctx.save();
      ctx.beginPath();
      ctx.arc(0,0,42.3,0,tau);
      ctx.clip();
      ctx.save();
      ctx.rotate(t*1.4);
      ctx.setLineDash([8,6]);
      circle(ctx,0,0,31,'rgba(145,240,255,.35)',1.6);
      ctx.restore();
      const dragon=Array.from({length:16},(_,i)=>{
        const p=i/15, a=p*Math.PI*2.55-Math.PI*.6+t*1.8;
        const r=25.76*(.35+.65*Math.sin(p*Math.PI*.85+.25));
        return [Math.cos(a)*r,Math.sin(a)*r,(1-p*.68)*8.5];
      });
      for(let i=2;i<14;i+=2){
        const [x,y]=dragon[i];
        ctx.strokeStyle='#ffe58f';
        ctx.lineWidth=1.5;
        ctx.stroke(new Path2D(`M${x} ${y} L${x*1.24} ${y*1.24}`));
      }
      ctx.lineCap='round';
      for(let i=15;i>0;i--){
        const [x,y]=dragon[i], [nx,ny,w]=dragon[i-1];
        ctx.strokeStyle=i%2?'#f59e0b':'#ffd15c';
        ctx.lineWidth=Math.max(2,w);
        ctx.stroke(new Path2D(`M${x} ${y} L${nx} ${ny}`));
      }
      const [[x,y],[nx,ny]]=dragon;
      ctx.translate(x,y);
      ctx.rotate(Math.atan2(y-ny,x-nx));
      ctx.strokeStyle='#fff3c4';
      ctx.lineWidth=1.8;
      ctx.stroke(new Path2D('M-2 -3 -10 -9 M-2 3 -10 9'));
      ctx.strokeStyle='#ffe082';
      ctx.lineWidth=1.2;
      ctx.stroke(new Path2D('M4 -3 Q11 -10 16 -6 M4 3 Q11 10 16 6'));
      ctx.beginPath();
      ctx.ellipse(1,0,7.5,5.2,0,0,tau);
      ctx.fillStyle='#ffca3a';
      ctx.fill();
      circle(ctx,3,-2,1.6,'#ff2a55');
      circle(ctx,3,2,1.6,'#ff2a55');
      ctx.restore();
      circle(ctx,0,0,46,'rgba(180,240,255,.65)',1.6);
      circle(ctx,lightX-3,lightY-3,16.5,gradient(ctx.createRadialGradient(lightX-3,lightY-3,1,lightX-3,lightY-3,16.5),
        [[0,'rgba(255,255,255,.85)'],[1,'transparent']]));
    }
    spiritSkull(ctx, t) {
      for(let i=0;i<18;i++){
        const a=i*tau/18 + t*(i%2?-1:1)*(.54+i%3*.18);
        const dist=24+i%4*14, r=(10+i%4*5.5)*(.85+.25*Math.cos(t*5+i*.65));
        const x=Math.cos(a)*(dist+Math.sin(t*4+i*.65)*7), y=Math.sin(a)*dist*.92-4;
        const shades=i%3===0?['rgba(220,35,95,.58)','rgba(110,14,58,.26)']:['rgba(168,52,235,.62)','rgba(76,18,128,.28)'];
        circle(ctx,x,y,r,gradient(ctx.createRadialGradient(x,y,1,x,y,r),[[0,shades[0]],[.6,shades[1]],[1,'transparent']]));
      }
      ctx.fillStyle=gradient(ctx.createLinearGradient(-42,-46,42,-12),[[0,'#1c0a26'],[.55,'#4a154b'],[1,'#9e2a5b']]);
      ctx.fill(new Path2D('M-22 -22 Q-46 -34 -44 -58 Q-32 -40 -14 -30Z M22 -22 Q46 -34 44 -58 Q32 -40 14 -30Z'));
      ctx.fillStyle=gradient(ctx.createRadialGradient(-10+Math.sin(t)*4,-18,4,0,0,44),
        [[0,'#cfc2db'],[.5,'#877599'],[.88,'#3e2e4f'],[1,'#1b1126']]);
      ctx.beginPath();
      ctx.arc(0,-8,28,Math.PI*.92,Math.PI*2.08);
      ctx.lineTo(22,13);
      ctx.lineTo(-22,13);
      ctx.closePath();
      ctx.fill();
      ctx.strokeStyle='rgba(220,140,255,.45)';
      ctx.lineWidth=1.3;
      ctx.stroke();
      polygon(ctx,[[-17,13],[17,13],[12,29],[4,24],[0,32],[-4,24],[-12,29]],'#6e5c82');
      ctx.strokeStyle='#ff2e63';
      ctx.lineWidth=1.6;
      ctx.stroke(new Path2D('M0 -34 -3 -23 4 -17'));
      const pulse=.78+.22*Math.sin(t*8);
      for(const side of [-1,1]){
        ctx.save();
        ctx.translate(side*10,-3);
        ctx.rotate(side*.22);
        ctx.beginPath();
        ctx.ellipse(0,0,7.5,8.8,0,0,tau);
        ctx.fillStyle='#09040e';
        ctx.fill();
        ctx.shadowColor='#ff1e56';
        ctx.shadowBlur=10*pulse;
        circle(ctx,0,.5,3.3*pulse,'#ff2a5f');
        ctx.restore();
      }
      polygon(ctx,[[0,3],[-4.2,10.5],[4.2,10.5]],'#09040e');
      for (const [i,x] of [-12,-7,-2,3,8,13].entries())
        polygon(ctx,[[x-2,13],[x+2,13],[x,i===1||i===4?20.5:17.5]],'#e6daf2');
    }
    drawBook(ctx, time, book) {
      const [coverTop,coverBottom,spine] = book.cover;
      const [metalLight,metalMid,metalDark] = book.metal;
      const tiltX = Math.sin(time * .9) * .45;
      const tiltY = Math.cos(time * .7) * .35;
      const floating = Math.sin(time * 2.2) * 3.5;
      const x = -76 + tiltX * 5, y = -114 + floating + tiltY * 3;
      const w = 152, h = 216, bottom = y + h;
      const rounded = (left,top,width,height,radius,fill) => {
        ctx.beginPath();
        ctx.roundRect(left,top,width,height,radius);
        if (fill) { ctx.fillStyle = fill; ctx.fill(); }
      };
      const ellipse = (px,py,rx,ry,fill) => {
        ctx.beginPath();
        ctx.ellipse(px,py,rx,ry,0,0,tau);
        ctx.fillStyle = fill;
        ctx.fill();
      };

      const auraRadius = 150 * (.85 + Math.sin(time * 3) * .15);
      ellipse(0,floating,130,155,gradient(ctx.createRadialGradient(0,floating,12,0,floating,auraRadius),
        [[0,book.aura],[1,'transparent']]));
      ellipse(8,bottom+23,98,16,gradient(ctx.createRadialGradient(8,bottom+23,6,8,bottom+23,105),
        [[0,'rgba(0,0,0,.65)'],[1,'transparent']]));

      rounded(x-14,y+3,22,h-2,6,gradient(ctx.createLinearGradient(x-14,y,x,y),
        [[0,spine],[.55,coverBottom],[1,coverTop]]));
      ctx.strokeStyle = 'rgba(255,224,150,.25)';
      ctx.lineWidth = 1.2;
      for (let i=1;i<=3;i++) {
        ctx.beginPath();
        ctx.moveTo(x-12,y+h*i/4);
        ctx.lineTo(x+2,y+h*i/4);
        ctx.stroke();
      }

      rounded(x+4,bottom-2,w-4,13,4,gradient(ctx.createLinearGradient(x,bottom-9,x,bottom+9),
        [[0,'#d8c7a3'],[.5,'#f5ebd2'],[1,'#b59f74']]));
      ctx.strokeStyle = 'rgba(110,84,42,.35)';
      ctx.lineWidth = .8;
      for (let i=1;i<=4;i++) {
        ctx.beginPath();
        ctx.moveTo(x+8,bottom+9*i/5);
        ctx.lineTo(x+w-4,bottom+9*i/5);
        ctx.stroke();
      }

      const ribbon = x+w*.68;
      polygon(ctx,[[ribbon,bottom+2],[ribbon+12,bottom+2],[ribbon+12,bottom+23],[ribbon+6,bottom+17],[ribbon,bottom+23]],
        gradient(ctx.createLinearGradient(0,bottom,0,bottom+24),[[0,book.ribbon],[1,'#2a190d']]));

      rounded(x,y,w,h,8,gradient(ctx.createLinearGradient(x+tiltX*22,y+tiltY*22,x+w-tiltX*18,bottom-tiltY*18),
        [[0,coverTop],[.65,coverBottom],[1,spine]]));
      rounded(x,y,w,h,8,gradient(ctx.createRadialGradient(x+w*(.5+tiltX*.35),y+h*(.4+tiltY*.35),6,x+w*.5,y+h*.5,w*.85),
        [[0,'rgba(255,246,214,.11)'],[1,'transparent']]));

      const metal = gradient(ctx.createLinearGradient(x,y,x+w,bottom),[[0,metalLight],[.5,metalMid],[1,metalDark]]);
      rounded(x+6,y+6,w-12,h-12,5);
      ctx.strokeStyle = metal;
      ctx.lineWidth = 1.6;
      ctx.stroke();

      const midX = x+w*.52, midY = y+h*.48;
      circle(ctx,midX,midY,36,metal,1.3);
      ctx.save();
      ctx.translate(midX,midY);
      ctx.rotate(time * .55);
      ctx.setLineDash([5,4]);
      circle(ctx,0,0,31,metal,1.3);
      ctx.restore();

      ctx.font = 'bold 38px KaiTi, STKaiti, "Songti SC", serif';
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';
      ctx.fillStyle = gradient(ctx.createLinearGradient(midX,midY-22,midX,midY+22),[[0,metalLight],[1,metalMid]]);
      ctx.shadowColor = 'rgba(0,0,0,.65)';
      ctx.shadowBlur = 8;
      ctx.fillText(book.glyph,midX,midY+1);
      ctx.shadowBlur = 0;
      ctx.font = '700 13.5px "Segoe UI", sans-serif';
      ctx.fillStyle = metalLight;
      ctx.fillText(book.name.toUpperCase(),midX,bottom-30,w-18);
      ctx.font = '10.5px "Segoe UI", sans-serif';
      ctx.fillStyle = 'rgba(245,234,204,.78)';
      ctx.fillText(book.subtitle,midX,bottom-15,w-18);

      for (const [cx,cy,sx,sy] of [[x,y,1,1],[x+w,y,-1,1],[x,bottom,1,-1],[x+w,bottom,-1,-1]]) {
        ctx.fillStyle = gradient(ctx.createLinearGradient(cx-14*sx+tiltX*10,cy-14*sy,cx+14*sx+tiltX*10,cy+14*sy),
          [[0,metalLight],[.5,metalMid],[1,metalDark]]);
        ctx.beginPath();
        ctx.moveTo(cx,cy);
        ctx.lineTo(cx+22*sx,cy);
        ctx.quadraticCurveTo(cx+18*sx,cy+8*sy,cx+14*sx,cy+14*sy);
        ctx.quadraticCurveTo(cx+8*sx,cy+18*sy,cx,cy+22*sy);
        ctx.closePath();
        ctx.fill();
        ctx.strokeStyle = 'rgba(255,248,220,.55)';
        ctx.lineWidth = 1.2;
        ctx.stroke();
        circle(ctx,cx+7.5*sx,cy+7.5*sy,1.8,metalLight);
      }

      for (let i=0;i<10;i++) {
        const angle = i*tau/10 + time*(.48+i%3*.18);
        const alpha = .25+.55*(.5+.5*Math.sin(time*4+i*.7));
        circle(ctx,midX+Math.cos(angle)*(46+i%3*14),midY+Math.sin(angle)*(66+i%4*12),
          1.5+i%2*1.2,`rgba(${book.particles},${alpha})`);
      }
    }
    setOrbit(yaw, pitch) {
      this.yawOffset = yaw;
      this.pitchOffset = pitch;
    }
    bicone(ctx, t, pulse, [base, light, dark, rim, width = 32, height = 46]) {
      const yaw = t*.7 + this.yawOffset;
      const angle = this.type === 'dilinh' ? -yaw : this.type === 'danuoa' ? yaw*.8 : yaw;
      const roll = this.type === 'hoathach' ? .25 : this.type === 'dilinh' ? .15 : 0;
      const rx=this.pitchOffset, w=width*pulse, h=height*pulse;
      const vertices=[[0,-h,0],[w,0,0],[0,0,w],[-w,0,0],[0,0,-w],[0,h,0]].map(([x,y,z])=>{
        const py=y*Math.cos(rx)-z*Math.sin(rx);
        const pz=y*Math.sin(rx)+z*Math.cos(rx);
        const qx=x*Math.cos(angle)+pz*Math.sin(angle);
        const qz=-x*Math.sin(angle)+pz*Math.cos(angle);
        return [qx*Math.cos(roll)-py*Math.sin(roll),qx*Math.sin(roll)+py*Math.cos(roll),qz];
      });
      const projected=vertices.map(([x,y,z])=>{
        const scale=this.fov/Math.max(80,this.fov+z);
        return [x*scale,y*scale];
      });
      const faces=[
        [0,1,2,light],[0,2,3,base],[0,3,4,rim],[0,4,1,base],
        [5,2,1,base],[5,3,2,dark],[5,4,3,dark],[5,1,4,base]
      ];
      const depth=([a,b,c])=>vertices[a][2]+vertices[b][2]+vertices[c][2];
      faces.sort((a,b)=>depth(b)-depth(a));
      for(const [a,b,c,tint] of faces){
        const [x,y,z]=vertices[a];
        const [ux,uy,uz]=vertices[b].map((v,i)=>v-[x,y,z][i]);
        const [vx,vy,vz]=vertices[c].map((v,i)=>v-[x,y,z][i]);
        const nx=uy*vz-uz*vy, ny=uz*vx-ux*vz, nz=ux*vy-uy*vx;
        const illumination=Math.max(.25,(-.45*nx-.65*ny-.6*nz)/(Math.hypot(nx,ny,nz)||1));
        polygon(ctx,[projected[a],projected[b],projected[c]],tint);
        ctx.fillStyle=illumination>.45 ? `rgba(255,255,255,${(illumination-.45)*.36})` : `rgba(0,0,0,${(.45-illumination)*.42})`;
        ctx.fill();
        ctx.strokeStyle='rgba(255,255,255,.22)';
        ctx.lineWidth=.9;
        ctx.stroke();
      }
    }
    sphere(ctx,x,y,r,palette,t) {
      ctx.save();
      ctx.translate(x,y);
      circle(ctx,0,0,r,gradient(ctx.createRadialGradient(-r*.32,-r*.35,r*.08,0,0,r),
        palette.map((color,i)=>[[0,.32,.75,1][i],color])));
      ctx.fillStyle='rgba(255,255,255,.65)';
      ctx.beginPath();
      ctx.ellipse(-r*.34,-r*.36,r*.22,r*.11,-.6,0,tau);
      ctx.fill();
      ctx.rotate(t*.8);
      ctx.strokeStyle='rgba(255,255,255,.28)';
      ctx.lineWidth=1.2;
      ctx.beginPath();
      ctx.arc(0,0,r*.68,.2,Math.PI*1.15);
      ctx.stroke();
      ctx.restore();
    }
    than(ctx,t,pulse) {
      ctx.save();
      ctx.rotate(t*.55+this.yawOffset);
      for(let i=0;i<12;i++){
        polygon(ctx,[[46,-3],[66,0],[46,3]],i%2?'#fb7185':'#fde047');
        ctx.rotate(tau/12);
      }
      ctx.restore();
      this.sphere(ctx,0,0,28*pulse,['#fff','#fde047','#f59e0b','#be123c'],t);
    }
    tien(ctx,t,pulse) {
      for(let i=-3;i<=3;i++){
        ctx.save();
        ctx.translate(i*9,24);
        ctx.rotate(i*.22);
        ctx.fillStyle=gradient(ctx.createLinearGradient(0,-22,0,10),[[0,'#e0f2fe'],[.55,'#c084fc'],[1,'#581c87']]);
        ctx.fill(new Path2D('M0 -22 Q12 -5 0 10 Q-12 -5 0 -22Z'));
        ctx.restore();
      }
      this.sphere(ctx,0,-12,21*pulse,['#fff','#bae6fd','#a855f7','#312e81'],t);
    }
    bua(ctx,t) {
      ctx.save();
      ctx.rotate(-.35+Math.sin(t*1.8)*.06);
      ctx.fillStyle='#78350f';
      ctx.fillRect(-5,-10,10,68);
      ctx.fillStyle=gradient(ctx.createLinearGradient(-34,-28,34,6),[[0,'#cbd5e1'],[.5,'#f59e0b'],[1,'#334155']]);
      ctx.strokeStyle='#fde047';
      ctx.lineWidth=1.5;
      ctx.beginPath();
      ctx.roundRect(-34,-26,68,26,5);
      ctx.fill();
      ctx.stroke();
      ctx.restore();
    }
    thienthu(ctx,t) {
      const flap=Math.sin(t*2.4)*4;
      ctx.save();
      ctx.translate(0,18);
      const cover=new Path2D(`M0 16 Q-45 ${22+flap} -84 ${6+flap} L-76 ${-24+flap} Q-38 -10 0 -14 Q38 -10 76 ${-24+flap} L84 ${6+flap} Q45 ${22+flap} 0 16Z`);
      ctx.fillStyle='#92400e';
      ctx.strokeStyle='#fbbf24';
      ctx.lineWidth=2.5;
      ctx.fill(cover);
      ctx.stroke(cover);
      ctx.save();
      ctx.globalCompositeOperation='lighter';
      for (const { x,y,progress:p,size:s,seed } of this.runes) {
        ctx.save();
        ctx.translate(x*(1-p*.45)+Math.sin(p*tau+seed)*10,y-p*105);
        ctx.globalAlpha=Math.sin(p*Math.PI);
        ctx.strokeStyle=seed%2?'#7dd3fc':'#fde047';
        ctx.lineWidth=1.4;
        ctx.strokeRect(-s*.4,-s*.4,s*.8,s*.8);
        ctx.restore();
      }
      ctx.restore();
      ctx.restore();
    }
  }

  // Use one animated canvas per type and copy its frame to the visible icons.
  const frames = new Map();
  const visible = new Set();
  const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)');
  let animation = 0, previous = 0;
  function paint(time) {
    animation = 0;
    const dt = previous ? Math.min((time - previous) / 1000, .05) : 0;
    previous = time;
    const rendered = new Set();
    for (const icon of visible) {
      const { frameKey, ctx, fitted } = icon;
      const frame = frames.get(frameKey);
      if (!rendered.has(frameKey)) {
        rendered.add(frameKey);
        frame.ctx.clearRect(0,0,240,240);
        if (!reducedMotion.matches) frame.sprite.update(dt);
        frame.sprite.render(frame.ctx, fitted);
      }
      ctx.clearRect(0,0,240,240);
      ctx.drawImage(frame.canvas,0,0);
    }
    if (visible.size && !reducedMotion.matches) animation = requestAnimationFrame(paint);
    else previous = 0;
  }
  function schedule() {
    if (!animation && visible.size) animation = requestAnimationFrame(paint);
  }
  const observer = new IntersectionObserver(entries => {
    for (const {target,isIntersecting} of entries) {
      if (isIntersecting && target.isConnected) visible.add(target);
      else visible.delete(target);
    }
    schedule();
  });
  reducedMotion.addEventListener('change', schedule);
  customElements.define('tu-tien-icon', class extends HTMLElement {
    connectedCallback() {
      if (this.ctx) return observer.observe(this);
      this.type = this.dataset.type;
      if (!isType(this.type)) return;
      this.fitted = !!this.closest('.item-slot');
      this.frameKey = this.fitted ? this.type + ':slot' : this.type;
      const canvas = document.createElement('canvas');
      canvas.width = canvas.height = 240;
      canvas.style.cssText = 'display:block;width:100%;height:100%;object-fit:contain';
      const shadow = this.attachShadow({ mode:'open' });
      const style = document.createElement('style');
      style.textContent = ':host{display:inline-block;aspect-ratio:1;vertical-align:middle}';
      shadow.append(style, canvas);
      this.ctx = canvas.getContext('2d');
      if (!frames.has(this.frameKey)) {
        const buffer = document.createElement('canvas');
        buffer.width = buffer.height = 240;
        frames.set(this.frameKey, { canvas:buffer, ctx:buffer.getContext('2d'),
          sprite:new TuTienItemSprite(this.type,{x:120,y:120,scale:.86}) });
      }
      observer.observe(this);
    }
    disconnectedCallback() {
      observer.unobserve(this);
      visible.delete(this);
    }
  });
  window.TuTienItems = {
    TuTienItemSprite,
    has: name => !!typeFor(name),
    html(name, cls = 'gi', size = '') {
      const type = typeFor(name);
      const label = types.has(name) ? name : 'Thú Châu';
      return type ? `<tu-tien-icon class="${cls}" data-type="${type}" ${size ? `style="width:${size};height:${size}"` : ''} role="img" aria-label="${label}"></tu-tien-icon>` : '';
    }
  };
})();
