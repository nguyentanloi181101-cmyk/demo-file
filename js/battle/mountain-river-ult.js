/* Hiệu ứng Canvas đá tảng và sóng thần dùng trong trận. */
const MountainRiverUlt = (() => {
  const clamp=(x,a=0,b=1)=>Math.max(a,Math.min(b,x));
  const mix=(a,b,t)=>a+(b-a)*t;
  function rng(seed){return ()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296;};}
  function mesh(seed){
   const r=rng(seed), n=10, outline=[], ridge=[];
   for(let i=0;i<n;i++){
    const a=i*Math.PI*2/n, k=.82+r()*.23;
    outline.push([Math.cos(a)*k,Math.sin(a)*k*.82]);
    const j=.36+r()*.27;
    ridge.push([Math.cos(a+.12)*j-.13,Math.sin(a+.12)*j*.8-.19]);
   }
   const center=[-.19,-.22], faces=[];
   for(let i=0;i<n;i++){
    const j=(i+1)%n;
    faces.push([outline[i],outline[j],ridge[j]], [outline[i],ridge[j],ridge[i]], [ridge[i],ridge[j],center]);
   }
   return {outline,faces:faces.map((p,i)=>({p,noise:r(),i})), cracks:Array.from({length:18},()=>[r(),r(),r()])};
  }
  const shapes=Array.from({length:19},(_,i)=>mesh(731+i*139));
  function poly(c,pts){c.beginPath();pts.forEach(([x,y],i)=>i?c.lineTo(x,y):c.moveTo(x,y));c.closePath();}
  function drawStone(c,x,y,size,angle,index,alpha=1){
   const m=shapes[index%shapes.length];
   c.save();c.translate(x,y);c.rotate(angle);c.scale(size,size);c.globalAlpha*=alpha;
   poly(c,m.outline);c.fillStyle='#3d3833';c.fill();
   for(const f of m.faces){
    let px=f.p.reduce((a,p)=>a+p[0],0)/3,py=f.p.reduce((a,p)=>a+p[1],0)/3;
    const lx=px*Math.cos(angle)-py*Math.sin(angle),ly=px*Math.sin(angle)+py*Math.cos(angle);
    const v=clamp(100-lx*28-ly*42+f.noise*24+(f.i%3===2?17:0),46,181);
    const g=c.createLinearGradient(-.75,-.85,.8,.8);g.addColorStop(0,`rgb(${v+13},${v+8},${v})`);g.addColorStop(1,`rgb(${v-14},${v-18},${v-22})`);
    poly(c,f.p);c.fillStyle=g;c.fill();c.lineWidth=.008;c.strokeStyle=g;c.stroke();
   }
   c.save();poly(c,m.outline);c.clip();
   // Những đường rạn và vết xước nhỏ trên bề mặt đá.
   for(const [a,b,d] of m.cracks){
    const px=(a-.5)*1.8,py=(b-.5)*1.45,len=.06+d*.21;
    c.beginPath();c.moveTo(px,py);c.lineTo(px+len*.45,py-len*.25);c.lineTo(px+len*.7,py+len*.08);c.lineTo(px+len,py-len*.4);
    c.strokeStyle='rgba(25,23,21,.26)';c.lineWidth=.015;c.stroke();
    c.translate(.007,-.008);c.strokeStyle='rgba(230,214,185,.13)';c.lineWidth=.009;c.stroke();c.translate(-.007,.008);
   }
   c.restore();poly(c,m.outline);c.lineWidth=.016;c.strokeStyle='rgba(32,29,25,.78)';c.stroke();c.restore();
  }
  const r=rng(87531), R=(a,b)=>mix(a,b,r());
  const falling=Array.from({length:62},(_,i)=>({start:R(-.55,.30),duration:R(.49,.95),dx:R(-210,210),drift:R(-55,55),size:R(3,16)*(i%9===0?1.65:1),angle:R(0,6.28),spin:R(-5,5),shape:1+i%18,ground:R(-14,27)}));
  const debris=Array.from({length:85},(_,i)=>({vx:R(-290,290),vy:R(45,225),size:R(2,11),spin:R(-9,9),angle:R(0,6.28),ground:R(-6,33),shape:1+i%18,delay:R(0,.12)}));
  const dust=Array.from({length:52},()=>({vx:R(-230,230),vy:R(10,95),size:R(11,35),delay:R(0,.23),life:R(.55,1.35),opacity:R(.08,.23)}));
  function ellipse(c,x,y,rx,ry,color){c.beginPath();c.ellipse(x,y,Math.max(.1,rx),Math.max(.1,ry),0,0,Math.PI*2);c.fillStyle=color;c.fill();}
  function shadow(c,x,y,rx,alpha){c.save();c.translate(x,y);c.scale(1,.27);const g=c.createRadialGradient(0,0,0,0,0,rx);g.addColorStop(0,`rgba(9,8,7,${alpha})`);g.addColorStop(1,'rgba(9,8,7,0)');ellipse(c,0,0,rx,rx,g);c.restore();}
  function drawRockFall(c,t,x,y,scale=1){
   if(t<0||t>2.5)return;
   c.save();c.translate(x,y);c.scale(scale,scale);
   const hit=.82, q=clamp(t/hit), a=t-hit;
   // Bóng to dần khi đá tiến sát mặt đất.
   shadow(c,0,5,mix(35,120,q),mix(.12,.56,q)*(1-clamp((a-1.1)/.6)));
   if(a>=0){
    // Vòng bụi xung kích trải theo mặt đất 2.5D.
    const p=clamp(a/.57);if(p<1){c.save();c.globalAlpha=(1-p)*.39;c.beginPath();c.ellipse(0,7,14+p*200,5+p*43,0,0,6.283);c.lineWidth=2+6*(1-p);c.strokeStyle='#b1a08a';c.stroke();c.restore();}
    for(const d of dust){const u=a-d.delay;if(u<0||u>d.life)continue;const f=u/d.life,px=d.vx*u*(1-.26*f),py=4-d.vy*u+22*u*u,rad=d.size*(.45+f*1.9);const g=c.createRadialGradient(px,py,0,px,py,rad);g.addColorStop(0,`rgba(164,147,124,${d.opacity*Math.sin(Math.PI*f)**.5})`);g.addColorStop(1,'rgba(164,147,124,0)');ellipse(c,px,py,rad,rad,g);}
   }
   // Các viên đá nhỏ rơi lệch nhau, xoay và tăng tốc theo trọng lực.
   for(const p of falling){
    const u=(t-p.start)/p.duration;if(u<0||u>1.43)continue;
    let py,px=p.dx+p.drift*clamp(u),alpha=1;
    if(u<1){py=mix(-510,p.ground-p.size*.7,u*u);shadow(c,px,p.ground,p.size*(.8+u),.18*u);}
    else{const b=(u-1)/.43;py=p.ground-p.size*.7-40*4*b*(1-b);px+=p.drift*b;alpha=1-b;}
    drawStone(c,px,py,p.size,p.angle+p.spin*(t-p.start),p.shape,alpha);
   }
   // Tảng đá chính: rơi mạnh, nảy nhẹ, rồi lún xuống lớp bụi.
   const bigY=a<0?mix(-560,-66,q*q):(-66-13*Math.sin(Math.PI*clamp(a/.20)) + 5*clamp(a/.35));
   const bigX=a<0?30*(1-q):0;
   const fade=1-clamp((a-1.02)/.57);
   if(fade>0)drawStone(c,bigX,bigY,91,a<0?-.62+q*.82:.2+Math.min(a,.23)*.4,0,fade);
   // Đá văng ra từ điểm va chạm rồi rơi trở lại.
   if(a>=0){for(const p of debris){const u=a-p.delay;if(u<0)continue;const flight=2*p.vy/490, air=Math.min(u,flight), rest=Math.max(0,u-flight), px=p.vx*(air+.13*(1-Math.exp(-rest*9))),py=p.ground-p.size*.65-p.vy*air+245*air*air;const f=1-clamp((rest-.11)/.5);if(f<=0)continue;shadow(c,px,p.ground,p.size*1.4,.22*f);drawStone(c,px,py,p.size,p.angle+p.spin*air,p.shape,f);}}
   c.restore();
  }

  function createWave(g) {
    const T = Math.PI * 2;
    const cl=x=>Math.max(0,Math.min(1,x)),lerp=(a,b,t)=>a+(b-a)*t,sm=x=>{x=cl(x);return x*x*(3-2*x)},R=n=>{let x=Math.sin(n*127.1+73.7)*43758.5453;return x-Math.floor(x)};
    // Smooth value noise; all water textures are generated from mathematics.
    function hash(x,y){let n=Math.imul(x,374761393)+Math.imul(y,668265263);n=Math.imul(n^(n>>>13),1274126177);return ((n^(n>>>16))>>>0)/4294967295}
    function noise(x,y){let a=Math.floor(x),b=Math.floor(y),u=sm(x-a),v=sm(y-b);return lerp(lerp(hash(a,b),hash(a+1,b),u),lerp(hash(a,b+1),hash(a+1,b+1),u),v)}
    function fb(x,y){return noise(x,y)*.57+noise(x*2.17+13,y*2.17+5)*.28+noise(x*5.13-8,y*5.13+17)*.15}
    const tex=document.createElement('canvas');tex.width=320;tex.height=160;const tg=tex.getContext('2d');
    // A moving, uneven breaking crest. Coordinates are in the wave's own frame.
    const bez=(a,b,c,d,t)=>{let s=1-t;return s*s*s*a+3*s*s*t*b+3*s*t*t*c+t*t*t*d};
    function phase(t){let rise=sm((t-.03)/.90),roll=sm((t-.76)/.86),fall=sm((t-1.42)/.58),collapse=sm((t-2.03)/.78);return {rise,roll,fall,collapse,h:(.04+.96*rise)*(1-.93*collapse)}}
    function outer(u,t,z){let {h,roll,fall,collapse}=phase(t),x,y;let crestY=-330*h,tipX=lerp(3,149,roll)+fall*41,tipY=lerp(-322,-166,roll)*h+fall*166*h;
     if(u<.59){let v=u/.59;x=bez(-285,lerp(-130,-210,roll),lerp(-77,-145,roll),-35,v);y=bez(-9*h,-35*h,-314*h,crestY,v)}else{let v=(u-.59)/.41;x=bez(-35,lerp(-22,62,roll),tipX+roll*39,tipX,v);y=bez(crestY,-345*h,-250*h+fall*110*h,tipY,v)}
     let n=fb(u*8+z*2,t*1.5+z*4)-.5;return [x+6*n*h,y+(12*n+2.5*Math.sin(u*37+t*7+z*7))*h]}
    function lip(u,t,z){let p=outer(u,t,z);return [p[0]+3,p[1]+4]}
    function outline(t,z){let {h,fall,roll,collapse}=phase(t),p=new Path2D(),tip=outer(1,t,z);p.moveTo(-620,8);p.bezierCurveTo(-450,-4,-365,-8,-285,-9*h);for(let i=0;i<=120;i++)p.lineTo(...outer(i/120,t,z));
     // A compact near-vertical crest opens into a hollow barrel, then descends.
     p.bezierCurveTo(tip[0]-2,tip[1]+13*h,tip[0]-12,tip[1]+17*h,tip[0]-20,tip[1]+16*h);
     p.bezierCurveTo(lerp(-21,110,roll),lerp(-285,-220,roll)*h+fall*64*h,lerp(-38,32,roll),lerp(-285,-267,roll)*h,-26,-259*h);
     p.bezierCurveTo(lerp(-60,-102,roll),-242*h,lerp(-40,-111,roll),-130*h,-30,-69*h);
     p.bezierCurveTo(5,-22*h,lerp(24,100,roll),-10*h,tip[0]+lerp(18,80,roll)*fall,5);
     let end=tip[0]+lerp(18,80,roll)*fall;for(let j=0;j<=90;j++){let x=end-j*(end+620)/90;p.lineTo(x,8+3*Math.sin(x*.034+t*7)+3*(fb(x*.035,t*2+z)-.5))}p.closePath();return p}
    let lastTexture=-999;
    function makeTexture(t){if(Math.abs(t-lastTexture)<.075)return;lastTexture=t;const im=tg.createImageData(320,160),d=im.data;
    for(let j=0;j<160;j++)for(let i=0;i<320;i++){
     let x=i/0.4-620,y=j/0.4-355, h=cl(-y/310), bend=Math.atan2((y+163)*1.05,(x+30));
     let nx=x*.016+Math.sin(y*.029)*1.3+t*.8,ny=y*.037+Math.sin(x*.017+t)*.7;
     let n=fb(nx,ny),f=fb(nx*2.8+2,ny*2.1-4),fine=hash(i,j);
     let curl=fb(bend*6+t*.75,Math.hypot(x+20,y+170)*.027+n*.9);
     let v=.42*n+.36*curl+.22*f, ridge=Math.pow(cl(1-Math.abs(v-.51)*7.7),7);
     let sheen=Math.pow(cl((v-.49)*3.6),2),depth=cl(1-Math.hypot((x+15)*.92,(y+155)*1.05)/150);
     let light=cl(.22+h*.49+(v-.5)*.76+ridge*.2+sheen*.25-depth*.28);
     let k=(j*320+i)*4;d[k]=Math.min(255,6+light*61+ridge*39+sheen*54+fine*5);d[k+1]=Math.min(255,35+light*156+ridge*31+sheen*36);d[k+2]=Math.min(255,51+light*168+ridge*28+sheen*26);d[k+3]=225+light*30;
    }tg.putImageData(im,0,0)}
    function ellipse(x,y,rx,ry,col){g.beginPath();g.ellipse(x,y,rx,ry,0,0,T);g.fillStyle=col;g.fill()}
    // Cached soft foam stamp, no image resources.
    const foam=document.createElement('canvas');foam.width=foam.height=64;let fg=foam.getContext('2d'),gr=fg.createRadialGradient(29,24,2,32,32,31);gr.addColorStop(0,'rgba(250,255,252,.96)');gr.addColorStop(.25,'rgba(224,248,246,.82)');gr.addColorStop(.58,'rgba(165,215,220,.38)');gr.addColorStop(1,'rgba(180,223,225,0)');fg.fillStyle=gr;fg.fillRect(0,0,64,64);
    function cloud(x,y,r,a,wide=1){g.globalAlpha=a;g.drawImage(foam,x-r*wide,y-r,r*2*wide,r*2)}
    function water(x,y,s,t,z,opacity){g.save();g.translate(x,y);g.scale(s,s);g.globalAlpha=opacity;let path=outline(t,z);g.save();g.clip(path);
    // Foundation plus procedural, turbulent water surface.
    let base=g.createLinearGradient(0,-330,0,35);base.addColorStop(0,'#64c2c6');base.addColorStop(.45,'#147687');base.addColorStop(1,'#103d52');g.fillStyle=base;g.fillRect(-630,-355,900,410);g.drawImage(tex,-620,-355,850,400);
    let shadow=g.createRadialGradient(14,-148,2,14,-148,180);shadow.addColorStop(0,'rgba(0,19,31,.92)');shadow.addColorStop(.5,'rgba(0,25,40,.55)');shadow.addColorStop(1,'rgba(0,30,45,0)');g.fillStyle=shadow;g.fillRect(-250,-340,500,350);
    // Narrow surface glints, broken and stretched by the flow.
    for(let i=0;i<400;i++){let a=R(i*17+z*100),b=R(i*11+5),xx=-600+((a+t*.10)%1)*810,yy=-325+b*340;let l=3+R(i*7)*24;g.strokeStyle=`rgba(195,249,242,${.025+R(i*3)*.17})`;g.lineWidth=.35+R(i*9)*1.15;g.beginPath();g.moveTo(xx,yy);g.quadraticCurveTo(xx+l*.55,yy+Math.sin(xx*.02+yy*.03)*l*.45,xx+l,yy+Math.sin(xx*.024+yy*.025)*l*.65);g.stroke()}
    g.restore();
    // Dense, ragged foam cap: clustered bubbles and diffuse spray, not a smooth white outline.
    for(let i=0;i<850;i++){let u=R(i*31+z*55),v=R(i*19+2),[xx,yy]=lip(u,t,z);let density=fb(u*15+t*.55,z*2+v*4);if(v>density+.31)continue;let r=1.2+Math.pow(R(i*13+4),2)*9;xx+=(R(i*3+5)-.5)*r*3+v*10;yy+=(R(i*7+8)-.5)*r*2+v*(10+25*u);cloud(xx,yy,r,opacity*(.18+.62*R(i*23+1)),1.15)}
    // Plunging sheet of white water; individual streaks fall at different speeds.
    for(let i=0;i<330;i++){let q=(R(i*29+z*31)+t*(.42+R(i*7)*.55))%1,u=.88+R(i*13)*.12,[xx,yy]=outer(u,t,z);let drift=R(i*17+3), ph=phase(t);xx+=q*(18+drift*80)-q*q*19;yy+=q*q*Math.max(12,-yy+18)+q*12;let a=opacity*(1-q)*(.12+.58*R(i*9))*(.035+.965*phase(t).fall)*sm(q/.09);g.globalAlpha=a;g.strokeStyle=i%3?'#daf6f2':'#8ad4d7';g.lineWidth=.5+R(i*5)*2.3;g.beginPath();g.moveTo(xx,yy);g.lineTo(xx-2-q*8,yy-3-q*25);g.stroke();if(i%2===0)cloud(xx,yy,2+R(i*19)*6,a*.62)}
    // Ballistic droplets torn off the crest.
    for(let i=0;i<480;i++){let q=(R(i*11+z*41)+t*(.5+R(i*3)*.5))%1,u=.32+R(i*23)*.68,[xx,yy]=outer(u,t,z);let speed=R(i*7+7);xx+=q*(45+speed*155);yy-=q*(45+speed*165);yy+=q*q*(100+R(i*5)*280);let r=.35+Math.pow(R(i*17),2.4)*3.2;g.globalAlpha=opacity*(1-q)*sm(q/.09)*(.22+.75*R(i*19));ellipse(xx,yy,r*(1+q),r*.63,i%4?'#dcf8f5':'#8ecdd8')}
    g.restore()}
    function wash(x,y,t,a){g.save();g.translate(x,y);let p=new Path2D();p.moveTo(-720,0);for(let i=0;i<=100;i++){let u=i/100,xx=-720+u*1010;p.lineTo(xx,-10-9*Math.sin(u*18+t*5)-6*noise(u*24,t*2))}for(let i=100;i>=0;i--){let u=i/100,xx=-720+u*1010;p.lineTo(xx,18+35*Math.sin(Math.PI*u)+10*Math.sin(u*19-t*5))}p.closePath();let f=g.createLinearGradient(-720,0,290,0);f.addColorStop(0,'rgba(29,101,118,0)');f.addColorStop(.26,'rgba(20,90,109,.65)');f.addColorStop(.83,'rgba(58,140,150,.8)');f.addColorStop(1,'rgba(107,174,181,0)');g.globalAlpha=a;g.fillStyle=f;g.fill(p);
    g.save();g.clip(p);for(let i=0;i<1000;i++){let q=R(i*19),k=R(i*7),xx=-710+((q+t*.27)%1)*1000,yy=-6+k*68;let n=fb(xx*.019+t*1.7,yy*.12);if(n<.47)continue;let al=a*sm((xx+720)/240)*sm((290-xx)/70)*(.13+n*.55);g.globalAlpha=al;ellipse(xx,yy,1+R(i*3)*13,.4+R(i*11)*2.5,i%4?'#c6eeea':'#5ba3af')}g.restore();
    // Rolling surface splash where the breaker hits the ground.
    for(let i=0;i<360;i++){let q=(R(i*21)+t*(.48+R(i*9)*.55))%1,v=R(i*3+1),xx=85+q*(65+v*170)+R(i*11)*45,yy=4-q*(40+v*130)+q*q*110;cloud(xx,yy,2+Math.pow(R(i*7),2)*12,a*(1-q)*(.2+.5*v),1.4)}g.restore()}
    function impact(x,y,t,a){let q=t-1.94;if(q<0||q>1.25)return;let v=cl(q/1.25),fade=(1-v)*a;g.save();g.translate(x,y);
     // Thousands of droplets burst away from the collision and fall back under gravity.
     for(let i=0;i<1750;i++){let delay=R(i*37)*.18,k=(q-delay)/(.36+R(i*17)*.65);if(k<0||k>1)continue;let vx=55+R(i*11)*295,vy=60+R(i*7)*330,side=R(i*13)<.19?-1:1,xx=side*vx*k+R(i*31)*32,yy=-vy*k+vy*k*k;let alpha=fade*(1-k)*(.35+.65*R(i*9));let r=.5+Math.pow(R(i*27),2)*5;g.globalAlpha=alpha;g.strokeStyle=i%5?'#e3fffa':'#70cfdb';g.lineWidth=r*.6;g.beginPath();g.moveTo(xx,yy);g.lineTo(xx-side*vx*.035,yy+vy*(1-2*k)*.035);g.stroke();if(i%3===0)cloud(xx,yy,r*1.6,alpha*.8,1.3)}
     for(let i=0;i<340;i++){let d=R(i*7),xx=(R(i*19)-.23)*(180+v*430),yy=-R(i*31)*(22+80*Math.sin(Math.PI*v))+6;cloud(xx,yy,3+R(i*9)*12,fade*(.13+d*.40),1.6)}g.restore()}
    function render(t){if(t<0||t>3.85)return;makeTexture(t);
     let k=Math.max(0,t-2),x=t<=2?28+272*Math.pow(t/2,1.55):300+211*k+270*k*k;
     let a=sm(t/.28)*(1-sm((t-3.05)/.80)),p=phase(t),front=t<2?Math.min(500,x+Math.max(0,outer(1,t,0)[0])*1.06+22):500+430*sm((t-2)/1.18);
     // Keep all early water at the leading edge, then let the ground wash run out.
     wash(front-310,431,t,a*.70*sm((t-.2)/.8));
     let bodyAlpha=a*(1-sm((t-2.47)/.77));water(x+22,422,.96,t+.035,.8,bodyAlpha*.22);water(x,447,1.06,t,0,bodyAlpha);
     wash(front-290,448,t+.12,a*.83*sm((t-.82)/.85));
     impact(500,447,t,a);
    }
    return render;
  }

  function play(battle, duration, active, draw) {
    const width = battle.box.clientWidth, height = battle.box.clientHeight;
    if (!width || !height || duration <= 0) return;
    const canvas = document.createElement('canvas'), ctx = canvas.getContext('2d');
    if (!ctx) return;
    const dpr = Math.min(1.5, window.devicePixelRatio || 1);
    canvas.width = Math.ceil(width * dpr);
    canvas.height = Math.ceil(height * dpr);
    canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;pointer-events:none;z-index:106';
    canvas.setAttribute('aria-hidden', 'true');
    battle.box.appendChild(canvas);
    battle.made.push(canvas);
    const start = performance.now();
    function frame(now) {
      const elapsed = now - start;
      if (!active() || !canvas.isConnected || elapsed >= duration) {
        canvas.remove();
        return;
      }
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      ctx.clearRect(0, 0, width, height);
      draw(ctx, elapsed, width, height);
      requestAnimationFrame(frame);
    }
    frame(start);
  }

  function rock(battle, target, impact, duration, active) {
    play(battle, duration, active, (ctx, elapsed, width, height) => {
      const t = elapsed <= impact ? .82 * elapsed / impact
        : .82 + 1.68 * (elapsed - impact) / (duration - impact);
      const scale = Math.max(1.12, Math.min(1.7, width / 345));
      drawRockFall(ctx, t, target.x * width / 100, Math.min(.96, target.y / 100 + .055) * height, scale);
    });
  }

  function wave(battle, bounds, direction, impact, duration, active) {
    if (typeof Path2D === 'undefined') return;
    let render;
    play(battle, duration, active, (ctx, elapsed, width, height) => {
      render ??= createWave(ctx);
      const t = elapsed <= impact ? 1.94 * elapsed / impact
        : 1.94 + 1.91 * (elapsed - impact) / (duration - impact);
      const groundY = Math.min(.96, bounds.maxY / 100 + .05) * height;
      const enemyTop = Math.max(0, bounds.minY / 100 * height - Math.min(85, height * .14));
      const scaleY = Math.max(height / 460, (groundY - enemyTop) / 285);
      const scaleX = Math.max(width / 660, ((bounds.maxX - bounds.minX) / 100 * width + 48) / 235);
      const farEdge = direction > 0 ? bounds.maxX : bounds.minX;
      const impactX = Math.max(0, Math.min(width, farEdge / 100 * width + direction * 14));
      ctx.save();
      ctx.translate(impactX, groundY);
      ctx.scale(direction * scaleX, scaleY);
      ctx.translate(-500, -447);
      render(t);
      ctx.restore();
    });
  }

  return { rock, wave };
})();
