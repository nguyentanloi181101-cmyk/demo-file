/* Hình Linh Khí Các từ HTML do người dùng cung cấp. */
(() => {
const SW='<path d="M47 6h6l2 52H45z"/><rect x="35" y="58" width="30" height="6" rx="3"/><rect x="47" y="64" width="6" height="16"/><circle cx="50" cy="84" r="4"/>';
const D=[
{h:8,
 s:'<path d="M10 90h80v-6H10zM17 84h66v-6H17z"/><path d="M24 78V48h52v30z"/><path d="M5 50Q28 49 34 39h32q6 10 29 11l-6 5H11z"/><path d="M34 39V29h32v10z"/><path d="M19 31q22-2 26-13h10q4 11 26 13l-5 5H24z"/><path d="M47 18l3-11 3 11z"/>',
 d:(l,k)=>`<rect x="44" y="58" width="12" height="20" rx="6" fill="hsl(8 80% 16%)"/><path d="M30 60v18M70 60v18M36 42h28" stroke="${k}" stroke-width="2.5" opacity=".7"/><circle cx="50" cy="33" r="3" fill="#ffe9a0"/>`},
{h:185},
{h:28,
 s:'<circle cx="50" cy="22" r="11"/><path d="M18 52Q20 36 36 36H64Q80 36 82 52L74 64L68 90H32L26 64Z"/>',
 d:(l,k)=>`<path d="M50 38v34M36 50q14 8 28 0M38 62q12 6 24 0" stroke="${k}" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".75"/><circle cx="50" cy="72" r="6" fill="#fff6c8"/><circle cx="50" cy="72" r="10" fill="none" stroke="#fff6c8" stroke-width="1.5" opacity=".6"/>`},
{h:215,
 s:`<g transform="rotate(42 50 50)">${SW}</g><g transform="rotate(-42 50 50)">${SW}</g>`,
 d:(l,k)=>`<path d="M50 8v48" stroke="#fff" stroke-width="1.2" opacity=".75" transform="rotate(42 50 50)"/><path d="M50 8v48" stroke="#fff" stroke-width="1.2" opacity=".75" transform="rotate(-42 50 50)"/><circle cx="50" cy="50" r="6" fill="#ffe9a0" stroke="${k}" stroke-width="1.5"/>`},
{h:45,
 s:'<path d="M10 46h80q0 36-40 40Q10 82 10 46z"/><path d="M20 46Q26 18 50 22Q74 18 80 46z"/><path d="M34 88h32v4H34z"/>',
 d:(l,k)=>`<path d="M14 60Q50 72 86 60" stroke="${k}" stroke-width="2.5" fill="none" opacity=".6"/><circle cx="36" cy="34" r="7" fill="#ffe27a" stroke="#b8860b" stroke-width="1.5"/><circle cx="56" cy="30" r="8" fill="#ffd34d" stroke="#b8860b" stroke-width="1.5"/><rect x="53" y="27" width="6" height="6" fill="#b8860b"/><path d="M66 40l6-8 6 8-6 9z" fill="#6ff"/><path d="M22 42l5-6 5 6-5 6z" fill="#ff4d6d"/>`},
{h:275,
 s:'<rect x="17" y="30" width="11" height="54"/><rect x="72" y="30" width="11" height="54"/><path d="M6 30Q50 18 94 30V39Q50 29 6 39z"/><rect x="22" y="46" width="56" height="6"/>',
 d:(l,k)=>`<rect x="28" y="52" width="44" height="32" fill="hsl(275 70% 7%)"/><path d="M34 68q16-14 32 0q-16 14-32 0z" fill="#e6c6ff"/><circle cx="50" cy="68" r="5" fill="hsl(275 90% 45%)"/><circle cx="50" cy="68" r="2" fill="#000"/><rect x="44" y="34" width="12" height="22" rx="1" fill="#ffe9a0" stroke="#8a2a2a"/><path d="M47 39h6M47 44h6M47 49h6" stroke="#b22" stroke-width="1.6"/>`}
];

const spark=(x,y,s)=>`<path d="M${x} ${y-s}Q${x} ${y} ${x+s} ${y}Q${x} ${y} ${x} ${y+s}Q${x} ${y} ${x-s} ${y}Q${x} ${y} ${x} ${y-s}z" fill="#fff"/>`;
const gem=(x,y,c)=>`<g transform="translate(${x} ${y})"><path d="M-5-2L-2-6H2L5-2L0 6Z" fill="${c}" stroke="#fff" stroke-width=".7"/><path d="M-2-6L-1-2L0 6L1-2L2-6M-5-2H5" stroke="#fff" stroke-width=".5" opacity=".6" fill="none"/></g>`;
Object.assign(D[2],{bev:1,
 s:'<rect x="18" y="24" width="16" height="32" rx="8"/><rect x="33" y="20" width="16" height="36" rx="8"/><rect x="48" y="20" width="16" height="36" rx="8"/><rect x="63" y="24" width="16" height="32" rx="8"/><rect x="18" y="40" width="61" height="40" rx="13"/><rect x="10" y="54" width="46" height="17" rx="8.5"/><path d="M28 78H70L72 94H26z"/>',
 d:(l,k)=>`<path d="M34 34v16M49 30v18M64 30v18" stroke="${k}" stroke-width="1.8" opacity=".8" stroke-linecap="round"/><circle cx="26" cy="30" r="3" fill="#fff" opacity=".55"/><circle cx="41" cy="27" r="3" fill="#fff" opacity=".55"/><circle cx="56" cy="27" r="3" fill="#fff" opacity=".55"/><circle cx="71" cy="30" r="3" fill="#fff" opacity=".55"/><path d="M52 70l-6 8 7 4" stroke="#ffe27a" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M62 60l4-3 2 5z" fill="#ffe27a"/><rect x="28" y="82" width="42" height="7" rx="2" fill="hsl(28 85% 18%)" stroke="#ffd36b" stroke-width="1"/>${spark(80,24,4)}${spark(12,44,3)}`});
Object.assign(D[3],{bev:1,
 s:'<path d="M16 14Q50 4 84 14V50Q84 78 50 95Q16 78 16 50Z"/>',
 d:(l,k,i)=>`<defs><linearGradient id="guild-bl${i}" x1="0" x2="1"><stop offset="0" stop-color="#f2f8ff"/><stop offset=".5" stop-color="#8097b8"/><stop offset="1" stop-color="#e4edff"/></linearGradient><linearGradient id="guild-gd${i}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff0a8"/><stop offset="1" stop-color="#b8860b"/></linearGradient><g id="guild-sw${i}"><path d="M50 3l4 7V56H46V10z" fill="url(#guild-bl${i})" stroke="#4d6283" stroke-width=".6"/><path d="M50 8V56" stroke="#fff" stroke-width="1" opacity=".8"/><path d="M35 57q15-7 30 0l2 6H33z" fill="url(#guild-gd${i})" stroke="#7a5a08" stroke-width=".6"/><rect x="47" y="63" width="6" height="17" rx="2" fill="#7a1f2b"/><circle cx="50" cy="84" r="4.5" fill="url(#guild-gd${i})" stroke="#7a5a08" stroke-width=".6"/></g></defs><path d="M22 22Q50 14 78 22V50Q78 72 50 86Q22 72 22 50Z" fill="none" stroke="#fff" stroke-width="1.5" opacity=".4"/><path d="M50 26l5 11 12 1-9 8 3 12-11-7-11 7 3-12-9-8 12-1z" fill="#ffe27a" opacity=".4"/><use href="#guild-sw${i}" transform="rotate(40 50 50)"/><use href="#guild-sw${i}" transform="rotate(-40 50 50)"/><circle cx="50" cy="50" r="6" fill="url(#guild-gd${i})" stroke="#7a5a08" stroke-width="1"/>${spark(20,18,3)}`});
Object.assign(D[4],{bev:1,
 s:'<path d="M8 44H92Q90 80 50 85Q10 80 8 44Z"/><rect x="4" y="38" width="92" height="9" rx="4.5"/><path d="M22 78l-6 14h12l4-10zM78 78l6 14H72l-4-10zM42 84h16v8H42z"/>',
 d:(l,k,i)=>`<defs><linearGradient id="guild-gc${i}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff3a0"/><stop offset=".5" stop-color="#ffc928"/><stop offset="1" stop-color="#a86b00"/></linearGradient></defs><path d="M14 61Q50 73 86 61" stroke="${k}" stroke-width="2.5" fill="none" opacity=".6"/><path d="M12 42Q20 16 50 14Q80 16 88 42Q50 50 12 42Z" fill="url(#guild-gc${i})" stroke="#8a5a00" stroke-width=".8"/>${[[28,32],[42,24],[58,26],[72,33],[38,38],[56,38],[70,41]].map(([x,y])=>`<g transform="translate(${x} ${y})"><circle r="6.5" fill="url(#guild-gc${i})" stroke="#8a5a00" stroke-width=".8"/><circle r="4.5" fill="none" stroke="#c68a00" stroke-width=".6"/><rect x="-1.8" y="-1.8" width="3.6" height="3.6" fill="#8a5a00"/></g>`).join('')}<path d="M38 20Q50 4 62 20Q56 25 50 25Q44 25 38 20Z" fill="url(#guild-gc${i})" stroke="#8a5a00" stroke-width=".8"/>${gem(20,40,'#ff4d6d')}${gem(82,40,'#4dd8ff')}${gem(50,45,'#5dff9a')}${spark(50,8,4)}${spark(88,22,3)}${spark(12,24,3)}`});
Object.assign(D[5],{bev:1,
 s:'<path d="M6 94h88v-6H6z"/><path d="M11 88h78v-5H11z"/><path d="M16 83V36h14v47z"/><path d="M70 83V36h14v47z"/><path d="M12 36h22v-5H12zM66 36h22v-5H66z"/><path d="M4 30Q50 14 96 30v9Q50 24 4 39z"/><path d="M14 22Q50 8 86 22L82 27Q50 15 18 27z"/>',
 d:(l,k,i)=>`<defs><radialGradient id="guild-pv${i}" cx=".5" cy=".6" r=".7"><stop offset="0" stop-color="hsl(275 100% 72%)"/><stop offset=".45" stop-color="hsl(275 80% 30%)"/><stop offset="1" stop-color="#07020f"/></radialGradient></defs><path d="M30 83V49Q50 38 70 49V83Z" fill="url(#guild-pv${i})"/><path d="M50 74a13 13 0 1 1 9-11a8 8 0 1 0-9 6" stroke="#ecd2ff" fill="none" stroke-width="1.6" opacity=".85" stroke-linecap="round"/><path d="M30 56L70 72M70 56L30 72" stroke="#cdbbe8" stroke-width="2.4" stroke-dasharray="3 2"/><g transform="rotate(-8 50 60)"><rect x="43" y="48" width="14" height="24" rx="1" fill="#ffe9a0" stroke="#8a2a2a" stroke-width=".8"/><path d="M46 54h8M46 59h8M46 64h8M50 52v16" stroke="#b22" stroke-width="1.5"/></g><path d="M23 44v8M20 48h6M23 60l-3 5h6zM77 44v8M74 48h6M77 60l-3 5h6z" stroke="#e0b8ff" stroke-width="1.4" fill="none" stroke-linecap="round"/>${spark(50,58,4)}`});
Object.assign(D[2],{bev:1,
 s:'<circle cx="50" cy="12" r="9"/><path d="M43 18H57L60 28H40z"/><circle cx="20" cy="36" r="12"/><circle cx="80" cy="36" r="12"/><path d="M10 42Q6 60 14 76L26 72Q24 58 28 46z"/><path d="M90 42Q94 60 86 76L74 72Q76 58 72 46z"/><path d="M28 30Q50 22 72 30Q80 50 70 62L66 92H34L30 62Q20 50 28 30Z"/>',
 d:(l,k)=>`<path d="M50 33Q31 28 29 46Q40 57 50 51zM50 33Q69 28 71 46Q60 57 50 51z" fill="${l}" opacity=".45"/><path d="M30 47Q40 58 50 52Q60 58 70 47" stroke="${k}" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M50 34V90" stroke="${k}" stroke-width="1.6" opacity=".8"/>${[58,67,76].map(y=>`<rect x="38.5" y="${y}" width="10" height="7.5" rx="2.5" fill="${k}" opacity=".4"/><rect x="51.5" y="${y}" width="10" height="7.5" rx="2.5" fill="${k}" opacity=".4"/><rect x="39.5" y="${y-.5}" width="8" height="2" rx="1" fill="${l}" opacity=".5"/><rect x="52.5" y="${y-.5}" width="8" height="2" rx="1" fill="${l}" opacity=".5"/>`).join('')}<path d="M12 50Q9 62 15 72M88 50Q91 62 85 72M16 30Q20 36 26 38M84 30Q80 36 74 38" stroke="${k}" stroke-width="2" fill="none" opacity=".7" stroke-linecap="round"/><circle cx="50" cy="42" r="9" fill="#ffe9a0" opacity=".28"/><circle cx="50" cy="42" r="4.5" fill="#fff6c8"/>${spark(50,42,6)}${spark(86,18,3)}`});
const starP=(cx,cy,R,r,n)=>{let p='';for(let k=0;k<n*2;k++){const a=Math.PI*k/n-Math.PI/2,q=k%2?r:R;p+=(k?'L':'M')+(cx+q*Math.cos(a)).toFixed(1)+' '+(cy+q*Math.sin(a)).toFixed(1)}return p+'Z'};
const HEAD='M24 44Q20 26 35 23L43 29H57L65 23Q80 26 76 44Q80 68 50 85Q20 68 24 44Z';
Object.assign(D[1],{bev:1,
 s:`<path d="${starP(50,54,44,31,11)}"/><path d="M33 26Q20 16 20 2Q34 6 41 22z"/><path d="M67 26Q80 16 80 2Q66 6 59 22z"/>`,
 d:(l,k,i)=>`<defs><linearGradient id="guild-fc${i}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff4c9"/><stop offset=".55" stop-color="#e8b445"/><stop offset="1" stop-color="#8a5a14"/></linearGradient><radialGradient id="guild-ir${i}"><stop offset="0" stop-color="#fff"/><stop offset=".35" stop-color="#7ff"/><stop offset="1" stop-color="#08a"/></radialGradient></defs><path d="${HEAD}" transform="translate(0 3)" fill="#2a1804" opacity=".75"/><path d="${HEAD}" fill="url(#guild-fc${i})" stroke="#fff2b0" stroke-width=".8"/><ellipse cx="50" cy="34" rx="14" ry="6" fill="#fff" opacity=".28"/><path d="M27 54q-3 9 6 12M73 54q3 9-6 12" stroke="#8a5a14" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M27 42Q38 34 47 44L45 47Q38 40 29 46zM73 42Q62 34 53 44L55 47Q62 40 71 46z" fill="#5a3508"/><path d="M30 48Q39 40 47 49Q38 55 30 48zM70 48Q61 40 53 49Q62 55 70 48z" fill="#2a1804"/><circle cx="39" cy="48" r="4.4" fill="url(#guild-ir${i})"/><circle cx="61" cy="48" r="4.4" fill="url(#guild-ir${i})"/><ellipse cx="39" cy="48" rx="1.2" ry="3.4" fill="#012"/><ellipse cx="61" cy="48" rx="1.2" ry="3.4" fill="#012"/><circle cx="37.6" cy="46.6" r="1.1" fill="#fff"/><circle cx="59.6" cy="46.6" r="1.1" fill="#fff"/><circle cx="43" cy="72" r="6.5" fill="#fff6d2" opacity=".85"/><circle cx="57" cy="72" r="6.5" fill="#fff6d2" opacity=".85"/><path d="M42 60Q50 55 58 60Q56 67 50 68Q44 67 42 60z" fill="#4a2a06"/><path d="M45 59.5q5-2 10 0" stroke="#fff" opacity=".4" fill="none"/><path d="M50 68v6M50 74q-5 4-9 1M50 74q5 4 9 1" stroke="#4a2a06" stroke-width="1.8" fill="none" stroke-linecap="round"/><path d="M43 77l2 6 2.5-5.5zM57 77l-2 6-2.5-5.5z" fill="#fff" stroke="#b8a070" stroke-width=".5"/><path d="M44 29h12M50 29v10M45 34h10" stroke="#c0392b" stroke-width="2.4" stroke-linecap="round"/>${spark(12,30,3)}${spark(88,60,3)}`});
function svg(i,d){
  const h=d.h,l=`hsl(${h} 95% 72%)`,m=`hsl(${h} 80% 48%)`,k=`hsl(${h} 70% 20%)`;
  return `<svg class="guild-icon-art" aria-hidden="true" viewBox="0 0 100 100"><defs><linearGradient id="guild-a${i}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${l}"/><stop offset=".55" stop-color="${m}"/><stop offset="1" stop-color="${k}"/></linearGradient><g id="guild-s${i}">${d.s}</g><filter id="guild-f${i}" x="-10%" y="-10%" width="120%" height="120%"><feGaussianBlur in="SourceAlpha" stdDeviation="1.4" result="b"/><feSpecularLighting in="b" surfaceScale="4" specularConstant=".85" specularExponent="22" lighting-color="#fff" result="sp"><feDistantLight azimuth="235" elevation="48"/></feSpecularLighting><feComposite in="sp" in2="SourceAlpha" operator="in" result="s2"/><feComposite in="SourceGraphic" in2="s2" operator="arithmetic" k1="0" k2="1" k3=".9" k4="0"/></filter></defs>${d.bev?`<use href="#guild-s${i}" y="6.5" fill="hsl(${h} 70% 7%)"/><use href="#guild-s${i}" y="3.5" fill="hsl(${h} 65% 13%)"/>`:`<use href="#guild-s${i}" y="4.5" fill="hsl(${h} 70% 11%)"/>`}<use href="#guild-s${i}" fill="url(#guild-a${i})" stroke="hsl(${h} 100% 86%)" stroke-width=".8" stroke-linejoin="round"${d.bev?` filter="url(#guild-f${i})"`:''}/>${d.d(l,k,i)}</svg>`;
}

const screen = document.getElementById('screen-guild');
const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)').matches;
const tiles = [];
const resize = new ResizeObserver(entries => {
  for (const {target, contentRect} of entries) {
    const tile = tiles.find(tile => tile.c === target);
    if (!tile || !contentRect.width || !contentRect.height) continue;
    const ratio = Math.min(devicePixelRatio || 1, 2);
    tile.w = contentRect.width;
    tile.h = contentRect.height;
    tile.c.width = Math.round(tile.w * ratio);
    tile.c.height = Math.round(tile.h * ratio);
    tile.ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
    tile.ps = Array.from({ length: 18 }, (_, i) => mk(tile, i < 14 ? 0 : 1, true));
  }
});

for (const icon of screen.querySelectorAll('[data-guild-icon]')) {
  const i = Number(icon.dataset.guildIcon);
  const d = D[i];
  icon.style.setProperty('--h', d.h);
  icon.innerHTML = `<div class="guild-icon-tilt"><div class="guild-icon-float"><div class="guild-icon-aura"></div><div class="guild-icon-ring"></div>${svg(i, d)}<canvas width="1" height="1"></canvas></div></div>`;
  if (reducedMotion) continue;
  const c = icon.querySelector('canvas'), tl = icon.querySelector('.guild-icon-tilt');
  const ctx = c.getContext('2d');
  if (!ctx) continue;

  const sp = document.createElement('canvas');
  sp.width = sp.height = 48;
  const sx = sp.getContext('2d');
  const glow = sx.createRadialGradient(24, 24, 0, 24, 24, 24);
  glow.addColorStop(0, `hsla(${d.h},100%,93%,1)`);
  glow.addColorStop(.25, `hsla(${d.h},100%,66%,.85)`);
  glow.addColorStop(1, `hsla(${d.h},100%,50%,0)`);
  sx.fillStyle = glow;
  sx.fillRect(0, 0, 48, 48);
  const tile = {c, ctx, sp, w: 0, h: 0, ps: []};
  tiles.push(tile);
  resize.observe(c);

  icon.addEventListener('pointermove', event => {
    const r = icon.getBoundingClientRect();
    const x = (event.clientX - r.left) / r.width - .5;
    const y = (event.clientY - r.top) / r.height - .5;
    tl.style.transform = `rotateY(${x * 24}deg) rotateX(${-y * 24}deg)`;
  });
  const reset = () => { tl.style.transform = ''; };
  for (const event of ['pointerleave', 'pointerup', 'pointercancel']) icon.addEventListener(event, reset);
  icon.addEventListener('pointerdown', () => {
    tile.ps = tile.ps.filter(p => p.k !== 2);
    for (let i = 0; i < 14; i++) {
      const angle = Math.random() * 2 * Math.PI, speed = 1.2 + Math.random() * 2.4;
      tile.ps.push({k: 2, x: tile.w / 2, y: tile.h * .5, vx: Math.cos(angle) * speed,
        vy: Math.sin(angle) * speed - .8, life: 0, max: 50 + Math.random() * 30, r: 1.2 + Math.random() * 2.2});
    }
  });
}

function mk(T,k,init){
  const w=T.w,h=T.h,p={k,life:init?Math.random()*150|0:0,max:150+Math.random()*170,ph:Math.random()*6.283,r:1+Math.random()*2.2};
  if(k==0){p.x=w*(.22+.56*Math.random());p.y=h*(init?.2+Math.random()*.55:.74);p.vy=.3+Math.random()*.55;p.f=.6+Math.random()*1.4;p.am=6+Math.random()*14}
  else{p.rx=w*(.3+.1*Math.random());p.sp=(Math.random()<.5?-1:1)*(.012+Math.random()*.012);p.max=1e9}
  return p;
}

function step(T){
  const{ctx,w,h}=T;ctx.globalCompositeOperation='source-over';ctx.globalAlpha=1;ctx.clearRect(0,0,w,h);
  ctx.globalCompositeOperation='lighter';
  T.ps=T.ps.filter(p=>{
    let x,y,a,r=p.r;p.life++;
    if(p.k==0){
      if(p.life>=p.max){Object.assign(p,mk(T,0));}
      p.y-=p.vy;x=p.x+Math.sin(p.ph+p.life*.03*p.f)*p.am;y=p.y;a=Math.sin(Math.PI*Math.min(1,p.life/p.max))*.9;
    }else if(p.k==1){
      p.ph+=p.sp;const s=Math.sin(p.ph);x=w/2+Math.cos(p.ph)*p.rx;y=h*.64+s*p.rx*.28;a=.3+.5*(s+1)/2;r*=1+.5*s;
    }else{
      p.x+=p.vx;p.y+=p.vy;p.vx*=.97;p.vy*=.97;x=p.x;y=p.y;a=1-p.life/p.max;if(a<=0)return false;
    }
    ctx.globalAlpha=Math.max(0,a);ctx.drawImage(T.sp,x-r*4,y-r*4,r*8,r*8);
    return true;
  });
}
if (!tiles.length) return;
let frame = 0, last = 0;
function draw(now) {
  frame = 0;
  if (document.hidden || !screen.classList.contains('active')) return;
  if (now - last >= 32) {
    last = now;
    for (const tile of tiles) if (tile.w && tile.h) step(tile);
  }
  frame = requestAnimationFrame(draw);
}
function update() {
  if (!frame && !document.hidden && screen.classList.contains('active')) frame = requestAnimationFrame(draw);
}
new MutationObserver(update).observe(screen, {attributes: true, attributeFilter: ['class']});
document.addEventListener('visibilitychange', update);
update();
})();
