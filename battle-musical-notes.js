/* Lục Quang Âm Phù và Thất Sắc Âm Phù từ hai bản demo Canvas. */
const BattleMusicalNotes = (() => {
  function green(g) {
    const W = 900, H = 720, CX = W / 2, CY = H / 2, T = Math.PI * 2;
    const colors=['#20f05b','#52ff19','#8aff48','#35ff83','#13cc53','#b5ff70','#6effa5'];
    const hues=[137,105,99,146,141,91,145];
    const R=n=>{let x=Math.sin(n*127.1+311.7)*43758.5453123;return x-Math.floor(x)};
    const clamp=x=>Math.max(0,Math.min(1,x)), smooth=x=>{x=clamp(x);return x*x*(3-2*x)};
    // Normalized hand-drawn musical notes, no fonts or images required.
    const note=new Path2D('M 1 -48 L 9 -48 C 12 -35 35 -35 37 -14 C 38 -6 34 3 29 8 C 33 -8 23 -17 10 -20 L 10 23 C 10 36 -4 46 -19 44 C -34 42 -37 29 -26 19 C -18 12 -7 11 1 14 Z');
    const double=new Path2D('M -11 -42 L 31 -53 L 31 24 C 31 35 19 43 6 41 C -5 39 -7 29 3 21 C 10 16 19 15 23 17 L 23 -25 L -3 -18 L -3 33 C -3 44 -17 52 -29 49 C -42 46 -41 35 -31 28 C -24 23 -17 22 -11 24 Z M -3 -33 L -3 -26 L 23 -33 L 23 -40 Z');
    const particles=Array.from({length:630},(_,i)=>({i,phase:(i%210)/210,angle:(i*2.3999632297)+(R(i+9)-.5)*.48, speed:.82+R(i+21)*.28,size:7+R(i+4)*14,spin:(R(i+83)-.5)*3,col:i%7,type:i%4===0,depth:.55+R(i+100)*.65}));
    const dust=Array.from({length:850},(_,i)=>({a:R(i*3+78)*T,phase:R(i*5+6),r:70+R(i*7+1)*285,col:i%7,s:.65+R(i*11+3)*2}));
    function glow(x,y,r,col,alpha){g.globalAlpha=alpha;const q=g.createRadialGradient(x,y,0,x,y,r);q.addColorStop(0,col);q.addColorStop(1,'transparent');g.fillStyle=q;g.fillRect(x-r,y-r,r*2,r*2);g.globalAlpha=1;}
    function sparkle(x,y,r,col,a){g.save();g.translate(x,y);g.globalAlpha=a;g.fillStyle=col;g.beginPath();g.moveTo(0,-r);g.quadraticCurveTo(r*.12,-r*.13,r*.75,0);g.quadraticCurveTo(r*.12,r*.13,0,r);g.quadraticCurveTo(-r*.12,r*.13,-r*.75,0);g.quadraticCurveTo(-r*.12,-r*.13,0,-r);g.fill();g.restore()}
    function smallNote(p,t){const u=(t/(.46+p.depth*.22)+p.phase)%1;const a=p.angle+.08*Math.sin(u*3+p.i);const r=12+Math.pow(u,.85)*365*p.speed;const x=CX+Math.cos(a)*r*1.17,y=CY+Math.sin(a)*r*.92;const opacity=smooth(u/.035)*(1-smooth((u-.70)/.30));if(opacity<.005)return;const col=colors[p.col],sz=p.size*(.65+.65*u)*p.depth;g.save();g.globalAlpha=opacity*.74;g.strokeStyle=col;g.lineCap='round';g.lineWidth=1.1+sz*.035;let trail=24+u*65;const gr=g.createLinearGradient(x-Math.cos(a)*trail,y-Math.sin(a)*trail,x,y);gr.addColorStop(0,'transparent');gr.addColorStop(1,col);g.strokeStyle=gr;g.beginPath();g.moveTo(x-Math.cos(a)*trail,y-Math.sin(a)*trail);g.quadraticCurveTo(x-Math.cos(a)*trail*.45-Math.sin(a)*4,y-Math.sin(a)*trail*.45+Math.cos(a)*4,x,y);g.stroke();g.translate(x,y);g.rotate(p.spin*u+Math.sin(t*2+p.i)*.24);g.scale(sz/100,sz/100);g.globalAlpha=opacity;g.shadowColor=col;g.shadowBlur=7;g.fillStyle=col;const path=p.type?double:note;g.fill(path);g.shadowBlur=0;g.strokeStyle=`hsl(${hues[p.col]},100%,88%)`;g.lineWidth=4;g.stroke(path);g.restore()}
    function center(t){const pulse=1+.045*Math.sin(t*3.6);g.save();g.translate(CX,CY);g.rotate(-.12+.055*Math.sin(t*1.7));g.scale(2.55*pulse,2.55*pulse);const gr=g.createLinearGradient(-40,-45,38,47);gr.addColorStop(0,'#e3ffae');gr.addColorStop(.24,'#85ff37');gr.addColorStop(.5,'#20eb43');gr.addColorStop(.78,'#079e3d');gr.addColorStop(1,'#6dff80');g.shadowBlur=34;g.shadowColor='#51ff63';g.strokeStyle='#a5ff82';g.lineWidth=4;g.stroke(note);g.shadowBlur=12;g.fillStyle=gr;g.fill(note);g.shadowBlur=0;g.save();g.clip(note);const sheen=g.createLinearGradient(-40,0,35,0);sheen.addColorStop(0,'rgba(255,255,255,.7)');sheen.addColorStop(.32,'rgba(255,255,255,.06)');sheen.addColorStop(.68,'rgba(3,45,13,.28)');sheen.addColorStop(1,'rgba(255,255,255,.8)');g.fillStyle=sheen;g.fillRect(-45,-55,90,110);let v=((t*.75)%1)*150-80;g.rotate(-.65);const flash=g.createLinearGradient(v-10,0,v+10,0);flash.addColorStop(0,'transparent');flash.addColorStop(.5,'rgba(255,255,255,.85)');flash.addColorStop(1,'transparent');g.fillStyle=flash;g.fillRect(v-10,-100,20,200);g.restore();g.strokeStyle='rgba(255,255,255,.85)';g.lineWidth=1.1;g.stroke(note);g.restore()}
    function render(t){g.clearRect(0,0,W,H);g.globalCompositeOperation='lighter';for(let i=0;i<7;i++){let a=i*T/7+t*.4;glow(CX+Math.cos(a)*45,CY+Math.sin(a)*45,125,colors[i],.07)}
    for(let i=0;i<7;i++){const u=(t*1.8+i/7)%1;g.globalAlpha=.14*(1-u);g.lineWidth=1.5;g.strokeStyle=colors[i];g.beginPath();g.ellipse(CX,CY,25+u*160,16+u*110, t*.3+i*.4,0,T);g.stroke()}g.globalAlpha=1;
    for(const d of dust){const u=(t*2.3+d.phase)%1,a=d.a+u*.35,r=d.r*u;const x=CX+Math.cos(a)*r*1.14,y=CY+Math.sin(a)*r*.93;g.globalAlpha=Math.sin(u*Math.PI)*(.28+.4*R(d.r));g.fillStyle=colors[d.col];g.beginPath();g.arc(x,y,d.s,0,T);g.fill()}g.globalAlpha=1;g.globalCompositeOperation='source-over';
    for(const p of particles)smallNote(p,t);g.globalCompositeOperation='lighter';for(let i=0;i<28;i++){let a=i*T/28+t*.45,r=52+R(i+78)*170;let x=CX+Math.cos(a)*r*1.2,y=CY+Math.sin(a)*r;let v=Math.pow(.5+.5*Math.sin(t*4+i*1.7),5);sparkle(x,y,3+v*10,colors[i%7],v*.8)}g.globalCompositeOperation='source-over';center(t);sparkle(CX+43,CY-100,14+9*Math.sin(t*3),'#fff',.8);sparkle(CX-46,CY+71,11,'#fff',.65);}
    return render;
  }

  function rainbow(g) {
    const W = 900, H = 720, CX = W / 2, CY = H / 2, T = Math.PI * 2;
    const colors=['#ff385f','#ff9a32','#ffe64b','#45ff8e','#33e6ff','#627dff','#d755ff'];
    const hues=[345,30,54,145,187,226,282];
    const R=n=>{let x=Math.sin(n*127.1+311.7)*43758.5453123;return x-Math.floor(x)};
    const clamp=x=>Math.max(0,Math.min(1,x)), smooth=x=>{x=clamp(x);return x*x*(3-2*x)};
    // Normalized hand-drawn musical notes, no fonts or images required.
    const note=new Path2D('M 1 -48 L 9 -48 C 12 -35 35 -35 37 -14 C 38 -6 34 3 29 8 C 33 -8 23 -17 10 -20 L 10 23 C 10 36 -4 46 -19 44 C -34 42 -37 29 -26 19 C -18 12 -7 11 1 14 Z');
    const double=new Path2D('M -11 -42 L 31 -53 L 31 24 C 31 35 19 43 6 41 C -5 39 -7 29 3 21 C 10 16 19 15 23 17 L 23 -25 L -3 -18 L -3 33 C -3 44 -17 52 -29 49 C -42 46 -41 35 -31 28 C -24 23 -17 22 -11 24 Z M -3 -33 L -3 -26 L 23 -33 L 23 -40 Z');
    const particles=Array.from({length:420},(_,i)=>({i,phase:(i%140)/140,angle:(i*2.3999632297)+(R(i+9)-.5)*.48, speed:.68+R(i+21)*.32,size:8+R(i+4)*15,spin:(R(i+83)-.5)*3,col:i%7,type:i%4===0,depth:.55+R(i+100)*.65}));
    const dust=Array.from({length:560},(_,i)=>({a:R(i*3+78)*T,phase:R(i*5+6),r:70+R(i*7+1)*285,col:i%7,s:.65+R(i*11+3)*2}));
    function glow(x,y,r,col,alpha){g.globalAlpha=alpha;const q=g.createRadialGradient(x,y,0,x,y,r);q.addColorStop(0,col);q.addColorStop(1,'transparent');g.fillStyle=q;g.fillRect(x-r,y-r,r*2,r*2);g.globalAlpha=1;}
    function sparkle(x,y,r,col,a){g.save();g.translate(x,y);g.globalAlpha=a;g.fillStyle=col;g.beginPath();g.moveTo(0,-r);g.quadraticCurveTo(r*.12,-r*.13,r*.75,0);g.quadraticCurveTo(r*.12,r*.13,0,r);g.quadraticCurveTo(-r*.12,r*.13,-r*.75,0);g.quadraticCurveTo(-r*.12,-r*.13,0,-r);g.fill();g.restore()}
    function smallNote(p,t){const u=(t/2.8+p.phase)%1;const a=p.angle+.30*Math.sin(u*2.8+p.i);const r=18+u*325*p.speed;const x=CX+Math.cos(a)*r*1.17,y=CY+Math.sin(a)*r*.92;const opacity=smooth(u/.07)*(1-smooth((u-.75)/.25));if(opacity<.005)return;const col=colors[p.col],sz=p.size*(.65+.65*u)*p.depth;g.save();g.globalAlpha=opacity*.74;g.strokeStyle=col;g.lineCap='round';g.lineWidth=1.1+sz*.035;let trail=12+u*31;const gr=g.createLinearGradient(x-Math.cos(a)*trail,y-Math.sin(a)*trail,x,y);gr.addColorStop(0,'transparent');gr.addColorStop(1,col);g.strokeStyle=gr;g.beginPath();g.moveTo(x-Math.cos(a)*trail,y-Math.sin(a)*trail);g.quadraticCurveTo(x-Math.cos(a)*trail*.45-Math.sin(a)*4,y-Math.sin(a)*trail*.45+Math.cos(a)*4,x,y);g.stroke();g.translate(x,y);g.rotate(p.spin*u+Math.sin(t*2+p.i)*.24);g.scale(sz/100,sz/100);g.globalAlpha=opacity;g.shadowColor=col;g.shadowBlur=8;g.fillStyle=col;const path=p.type?double:note;g.fill(path);g.shadowBlur=0;g.strokeStyle=`hsl(${hues[p.col]},100%,88%)`;g.lineWidth=4;g.stroke(path);g.restore()}
    function center(t){const pulse=1+.045*Math.sin(t*3.6);g.save();g.translate(CX,CY);g.rotate(-.12+.055*Math.sin(t*1.7));g.scale(2.55*pulse,2.55*pulse);const gr=g.createLinearGradient(-40,-45,38,47);for(let i=0;i<7;i++)gr.addColorStop(i/6,colors[(i+Math.floor(t*.7))%7]);g.shadowBlur=34;g.shadowColor='#c881ff';g.strokeStyle='#a47aff';g.lineWidth=4;g.stroke(note);g.shadowBlur=12;g.fillStyle=gr;g.fill(note);g.shadowBlur=0;g.save();g.clip(note);const sheen=g.createLinearGradient(-40,0,35,0);sheen.addColorStop(0,'rgba(255,255,255,.7)');sheen.addColorStop(.32,'rgba(255,255,255,.06)');sheen.addColorStop(.68,'rgba(28,8,60,.28)');sheen.addColorStop(1,'rgba(255,255,255,.8)');g.fillStyle=sheen;g.fillRect(-45,-55,90,110);let v=((t*.75)%1)*150-80;g.rotate(-.65);const flash=g.createLinearGradient(v-10,0,v+10,0);flash.addColorStop(0,'transparent');flash.addColorStop(.5,'rgba(255,255,255,.85)');flash.addColorStop(1,'transparent');g.fillStyle=flash;g.fillRect(v-10,-100,20,200);g.restore();g.strokeStyle='rgba(255,255,255,.85)';g.lineWidth=1.1;g.stroke(note);g.restore()}
    function render(t){g.clearRect(0,0,W,H);g.globalCompositeOperation='lighter';for(let i=0;i<7;i++){let a=i*T/7+t*.4;glow(CX+Math.cos(a)*45,CY+Math.sin(a)*45,125,colors[i],.07)}
    for(let i=0;i<7;i++){const u=(t*.65+i/7)%1;g.globalAlpha=.14*(1-u);g.lineWidth=1.5;g.strokeStyle=colors[i];g.beginPath();g.ellipse(CX,CY,25+u*160,16+u*110, t*.3+i*.4,0,T);g.stroke()}g.globalAlpha=1;
    for(const d of dust){const u=(t*.56+d.phase)%1,a=d.a+u*.35,r=d.r*u;const x=CX+Math.cos(a)*r*1.14,y=CY+Math.sin(a)*r*.93;g.globalAlpha=Math.sin(u*Math.PI)*(.28+.4*R(d.r));g.fillStyle=colors[d.col];g.beginPath();g.arc(x,y,d.s,0,T);g.fill()}g.globalAlpha=1;g.globalCompositeOperation='source-over';
    for(const p of particles)smallNote(p,t);g.globalCompositeOperation='lighter';for(let i=0;i<28;i++){let a=i*T/28+t*.45,r=52+R(i+78)*170;let x=CX+Math.cos(a)*r*1.2,y=CY+Math.sin(a)*r;let v=Math.pow(.5+.5*Math.sin(t*4+i*1.7),5);sparkle(x,y,3+v*10,colors[i%7],v*.8)}g.globalCompositeOperation='source-over';center(t);sparkle(CX+43,CY-100,14+9*Math.sin(t*3),'#fff',.8);sparkle(CX-46,CY+71,11,'#fff',.65);}
    return render;
  }

  function play(g, bounds, duration, active, palette) {
    const canvas = document.createElement('canvas');
    const ctx = canvas.getContext('2d');
    if (!ctx || typeof Path2D === 'undefined') return;
    canvas.width = 900;
    canvas.height = 720;
    canvas.className = 'bf-seq-fx';
    const spanX = (bounds.maxX - bounds.minX) * g.W / 100;
    const spanY = (bounds.maxY - bounds.minY) * g.H / 100;
    const width = Math.max(g.W * .65, spanX + 110, (spanY + 100) * 1.25);
    canvas.style.cssText = 'left:' + bounds.cx + '%;top:' + bounds.cy + '%;width:' + width + 'px;height:' + (width * .8) + 'px;z-index:105;pointer-events:none';
    const render = (palette === 'green' ? green : rainbow)(ctx);
    g.box.appendChild(canvas);
    g.made.push(canvas);
    const start = performance.now();
    function frame(now) {
      const progress = (now - start) / duration;
      if (progress >= 1 || !canvas.isConnected || !active()) {
        canvas.remove();
        return;
      }
      canvas.style.opacity = Math.min(1, progress * 10, (1 - progress) * 4);
      render(progress * (palette === 'green' ? 2.6 : 2.1));
      requestAnimationFrame(frame);
    }
    frame(start);
  }

  return { play };
})();
