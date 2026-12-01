/* Hỏa Vũ Liên Châu — cầu lửa ngang từ mẫu Canvas của Hỏa Đế. */
const HoaVuLienChau = (() => {
const W = 1000, H = 500, T = Math.PI * 2;
const density = 110;
const clamp=x=>Math.max(0,Math.min(1,x));
const R=n=>{let x=Math.sin(n*127.1+74.7)*43758.5453123;return x-Math.floor(x)};
// Procedural sprites: no external images. Each variant has a volumetric core,
// curved flame ribbons and hot, irregular surface filaments.
function sprite(seed){
 const a=document.createElement('canvas');a.width=360;a.height=116;const p=a.getContext('2d');const x=292,y=58,r=25;
 function glow(x,y,r,stops){const q=p.createRadialGradient(x,y,0,x,y,r);stops.forEach(([k,v])=>q.addColorStop(k,v));p.fillStyle=q;p.fillRect(x-r,y-r,2*r,2*r)}
 p.globalCompositeOperation='lighter';
 for(let j=0;j<44;j++){
  const k=seed*301+j*13,dy=(R(k)-.5)*45,len=65+R(k+1)*210,bend=(R(k+2)-.5)*45,w=2+R(k+3)*10;
  const q=p.createLinearGradient(x-len,y,x+12,y);q.addColorStop(0,'rgba(255,25,0,0)');q.addColorStop(.35,'rgba(255,48,0,.07)');q.addColorStop(.76,'rgba(255,100,5,.22)');q.addColorStop(1,'rgba(255,210,70,.48)');p.fillStyle=q;
  p.beginPath();p.moveTo(x-len,y+dy+bend);p.bezierCurveTo(x-len*.65,y+dy-bend*.45,x-40,y+dy+w,x+8,y+dy*.37);p.quadraticCurveTo(x-40,y+dy-w,x-len,y+dy+bend);p.fill();
 }
 glow(x,y,53,[[0,'rgba(255,130,10,.42)'],[.4,'rgba(255,70,0,.32)'],[1,'rgba(255,30,0,0)']]);
 p.globalCompositeOperation='source-over';
 const ball=p.createRadialGradient(x+9,y-8,1,x,y,r);ball.addColorStop(0,'#ffffed');ball.addColorStop(.25,'#fff5ad');ball.addColorStop(.48,'#ffcd38');ball.addColorStop(.72,'#ff6b08');ball.addColorStop(.91,'#b52005');ball.addColorStop(1,'rgba(255,65,0,0)');p.fillStyle=ball;p.beginPath();p.arc(x,y,r,0,T);p.fill();
 p.globalCompositeOperation='lighter';
 for(let j=0;j<120;j++){
  const k=seed*501+j*17,ang=R(k)*T,rr=Math.sqrt(R(k+1))*r*.91,px=x+Math.cos(ang)*rr,py=y+Math.sin(ang)*rr;let ll=2+R(k+2)*12;
  p.strokeStyle=`rgba(255,${95+Math.floor(R(k+3)*150)},35,${.09+R(k+4)*.35})`;p.lineWidth=.5+R(k+5)*1.8;p.beginPath();p.moveTo(px,py);p.quadraticCurveTo(px-ll*.5,py+Math.sin(ang)*5,px-ll,py-2);p.stroke();
 }
 glow(x+8,y-4,25,[[0,'rgba(255,255,220,.9)'],[.26,'rgba(255,205,70,.42)'],[1,'rgba(255,90,0,0)']]);
 return a;
}
let sprites;
const balls=Array.from({length:150},(_,i)=>{let k=i*31+8;return {delay:R(k)*1.65,y:250+(R(k+1)-.5)*260,scale:.40+R(k+2)*.83,speed:760+R(k+3)*670,phase:R(k+4)*T,seed:k,depth:R(k+5)}}).sort((a,b)=>a.depth-b.depth);
const embers=Array.from({length:1400},(_,i)=>({phase:R(i*11+1),y:R(i*11+2),speed:800+R(i*11+3)*900,size:.5+R(i*11+4)*2.3,seed:i*11+5}));
function render(g, time, spriteAspect) {
 const env = clamp(time / .15) * clamp((3.1 - time) / .38);
 g.globalCompositeOperation = 'lighter';
 // Thousands of fine sparks travel along the same horizontal axis.
 for(let i=0;i<Math.floor(density*9);i++){let e=embers[i],age=time-e.phase*1.9;if(age<0)continue;let x=-100+age*e.speed,y=250+(e.y-.5)*285+Math.sin(e.seed)*6;if(x<0||x>W+80)continue;let al=env*(.16+.6*R(e.seed));g.strokeStyle=`rgba(255,${80+Math.floor(R(e.seed+3)*150)},25,${al})`;g.lineWidth=e.size;g.beginPath();g.moveTo(x,y);g.lineTo(x-10-e.size*14,y);g.stroke();}
 // Draw the volumetric fireballs from distant/small to near/large.
 for (let i = 0; i < density; i++) {
   const ball = balls[i], age = time - ball.delay * .85;
   if (age < 0) continue;
   const x = -40 + age * ball.speed * .78;
   if (x > W + 330) continue;
   const y = ball.y + Math.sin(time * 13 + ball.phase) * 1.8;
   const sx = ball.scale * 1.3, sy = sx * spriteAspect;
   const variant = Math.floor(time * 35 + ball.phase * 2) % sprites.length;
   g.globalAlpha = env * (.62 + ball.depth * .38);
   g.drawImage(sprites[variant], x - 292 * sx, y - 58 * sy, 360 * sx, 116 * sy);
 }
 g.globalAlpha=1;g.globalCompositeOperation='source-over';}

function play(battle, enemies, direction, duration, active) {
  const width = battle.box.clientWidth, height = battle.box.clientHeight;
  if (!width || !height) return;
  const canvas = document.createElement('canvas'), g = canvas.getContext('2d');
  if (!g) return;
  sprites ??= Array.from({ length: 12 }, (_, i) => sprite(i + 1));
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  canvas.width = Math.ceil(width * dpr);
  canvas.height = Math.ceil(height * dpr);
  canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;pointer-events:none;z-index:106';
  canvas.setAttribute('aria-hidden', 'true');
  battle.box.appendChild(canvas);
  battle.made.push(canvas);
  const bounds = battle.box0(enemies);
  const centerY = height * bounds.cy / 100;
  const spread = Math.max(height * .55, height * (bounds.maxY - bounds.minY) / 100 + 60);
  // Giữ đầu cầu lửa tròn khi kéo giãn các làn theo chiều cao đội hình.
  const spriteAspect = (canvas.width / W) / (spread * dpr / 260);
  const start = performance.now();
  function frame(now) {
    if (!active() || !canvas.isConnected || now - start >= duration) {
      canvas.remove();
      return;
    }
    g.setTransform(1, 0, 0, 1, 0, 0);
    g.clearRect(0, 0, canvas.width, canvas.height);
    g.setTransform(direction * canvas.width / W, 0, 0, spread * dpr / 260,
      direction > 0 ? 0 : canvas.width, (centerY - spread * 250 / 260) * dpr);
    render(g, (now - start) / duration * 3.2, spriteAspect);
    requestAnimationFrame(frame);
  }
  frame(start);
}

return { play };
})();
