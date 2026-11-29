(() => {
  const types = new Map(Object.entries({
    'Linh Phách':'linh', 'Thần Phách':'than', 'Tiên Phách':'tien', 'Vô Tự Thiên Thư':'thienthu',
    'Hỏa Thạch':'hoathach', 'Đá Nữ Oa':'danuoa', 'Thú Linh':'thulinh', 'Thú Hồn':'thuhon', 'Dị Linh':'dilinh',
    'Búa':'bua', 'Bảo Đan':'baodan', 'Huyền Đan':'huyendan', 'Kim Đan':'kimdan', 'Đế Đan':'dedan',
    'Đá Xanh Lá':'daxanhla', 'Đá Xanh Dương':'daxanhduong', 'Đá Vàng':'davang', 'Đá Cam':'dacam',
    'Đá Trắng':'datrang', 'Đá Đen':'daden', 'Đá Tím':'datim'
  }));
  const crystals = {
    linh: ['#10b981','#a7f3d0','#064e3b','#34d399',34,58],
    hoathach: ['#ea580c','#fef08a','#450a0a','#fb923c',36,42],
    danuoa: ['#38bdf8','#ffffff','#1e1b4b','#f0abfc',32,48],
    dilinh: ['#9333ea','#a5f3fc','#1e1b4b','#e879f9',30,46],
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
    hoathach: ['#f97316','#fde047','rgba(249,115,22,.38)'],
    danuoa: ['#38bdf8','#f5d0fe','rgba(56,189,248,.35)'],
    thulinh: ['#2dd4bf','#a7f3d0','rgba(45,212,191,.32)'],
    thuhon: ['#e11d48','#c084fc','rgba(225,29,72,.35)'],
    dilinh: ['#a855f7','#22d3ee','rgba(168,85,247,.36)'],
    bua: ['#f59e0b','#94a3b8','rgba(245,158,11,.3)'],
    baodan: ['#34d399','#a7f3d0','rgba(52,211,153,.32)'],
    huyendan: ['#60a5fa','#c084fc','rgba(96,165,250,.35)'],
    kimdan: ['#facc15','#fef08a','rgba(250,204,21,.38)'],
    dedan: ['#f43f5e','#fde047','rgba(244,63,94,.42)']
  };
  const isType = type => Object.hasOwn(colors,type) || Object.hasOwn(crystals,type);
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
      this.particles = Array.from({ length: 36 }, () => this.particle(true));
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
    has: name => types.has(name),
    html(name, cls = 'gi', size = '') {
      const type = types.get(name);
      return type ? `<tu-tien-icon class="${cls}" data-type="${type}" ${size ? `style="width:${size};height:${size}"` : ''} role="img" aria-label="${name}"></tu-tien-icon>` : '';
    }
  };
})();
