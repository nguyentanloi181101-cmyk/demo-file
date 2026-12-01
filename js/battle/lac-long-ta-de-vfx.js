/* Holy Pillar: original procedural Canvas effect. No images or dependencies.
   x,y = ground center; scale = visual size; dt in seconds. */
function createHolyPillar3D({x=0,y=0,scale=1,groundMarks=null,sunHeight=217,duration=3.5,seed=3}={}) {
  const TAU=Math.PI*2, clamp=v=>Math.max(0,Math.min(1,v));
  const smooth=(a,b,v)=>{const k=clamp((v-a)/(b-a));return k*k*(3-2*k);};
  const mix=(a,b,t)=>a+(b-a)*t;
  let t=0,rng=seed>>>0;
  const random=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng/4294967296;};
  const dust=Array.from({length:180},()=>({i:Math.floor(random()*5),u:random(),v:.18+random()*.5,j:random()*2-1,s:.35+random()*1.1,p:random()*TAU}));
  const sparks=Array.from({length:90},()=>({a:random()*TAU,r:30+random()*100,v:35+random()*110,d:random()*.45,s:.4+random()*1.3}));
  const sy=-sunHeight, top=sy-49;
  function draw(ctx){
    const q=t/duration*3.5;if(q<=0||q>=3.5)return;
    const open=smooth(.12,.48,q), fold=smooth(2.04,2.45,q), lift=smooth(2.48,2.78,q), fade=1-smooth(2.55,2.83,q);
    const power=smooth(.25,.46,q)*fade, ground=smooth(.66,.92,q)*(1-smooth(2.55,3.48,q));
    const hit=Math.exp(-Math.pow((q-.72)/.12,2)), close=Math.exp(-Math.pow((q-2.45)/.09,2));
    const sunlight=smooth(.02,.36,q)*(1-smooth(2.45,2.88,q));
    ctx.save();ctx.translate(x,y);ctx.scale(scale,scale);ctx.globalCompositeOperation='lighter';
    function glow(px,py,r,color,a,flat=1){if(a<=.001||r<=0)return;ctx.save();ctx.translate(px,py);ctx.scale(1,flat);const g=ctx.createRadialGradient(0,0,0,0,0,r);g.addColorStop(0,color);g.addColorStop(.19,'rgba(255,192,76,.45)');g.addColorStop(.54,'rgba(232,112,15,.12)');g.addColorStop(1,'rgba(223,95,8,0)');ctx.globalAlpha=clamp(a);ctx.fillStyle=g;ctx.fillRect(-r,-r,r*2,r*2);ctx.restore();}
    function path(points,color,w,a){if(a<=.001)return;ctx.globalAlpha=clamp(a);ctx.strokeStyle=color;ctx.lineWidth=w;ctx.lineCap='round';ctx.lineJoin='round';ctx.beginPath();points.forEach((p,i)=>i?ctx.lineTo(...p):ctx.moveTo(...p));ctx.stroke();}
    function ring(r,angle,width,alpha,color,start=0,end=TAU){const points=[];for(let j=0;j<=100;j++){let a=start+(end-start)*j/100+angle;points.push([Math.cos(a)*r,Math.sin(a)*r*.29]);}path(points,color,width,alpha);}
    function dot(px,py,r,a,color='#fff0ae'){if(a<=.002)return;ctx.globalAlpha=clamp(a);ctx.fillStyle=color;ctx.beginPath();ctx.arc(px,py,r,0,TAU);ctx.fill();}
    // Five separate volumetric shafts, broad in the sky and narrow at the common focal point.
    const reach=smooth(.31,.72,q), spread=open*(1-fold);
    const rayX=i=>(i-2)*47*spread;
    const centerAt=(i,u)=>rayX(i)*(1-u);
    function shaft(i){const edge=Math.abs(i-2)/2, px=rayX(i), front=clamp(reach-edge*.04*(1-reach)), end=Math.min(front,1-lift);if(end<=.001)return;
      const wide=(15-edge*2)*(1-.74*fold), narrow=1.1;
      const width=u=>mix(wide,narrow,u);
      const alpha=power*(.86-.18*edge)*(.92+.08*Math.sin(q*8-i*.9));
      // Gaussian-like cross section painted as nested ribbons, not hard polygons.
      ctx.save();const grad=ctx.createLinearGradient(0,top,0,0);grad.addColorStop(0,'rgba(255,192,62,0)');grad.addColorStop(.12,'rgba(255,204,93,.26)');grad.addColorStop(.48,'rgba(255,218,127,.56)');grad.addColorStop(.83,'rgba(255,219,133,.76)');grad.addColorStop(1,'rgba(255,241,185,.94)');
      for(let j=0;j<20;j++){const f=1-j/20, w0=width(0)*f,w1=width(end)*f;ctx.globalAlpha=alpha*(j<5?.025:j<14?.058:.12);ctx.fillStyle=grad;ctx.beginPath();ctx.moveTo(px-w0,top);ctx.lineTo(centerAt(i,end)-w1,top*(1-end));ctx.lineTo(centerAt(i,end)+w1,top*(1-end));ctx.lineTo(px+w0,top);ctx.closePath();ctx.fill();}
      // Thin bright filament plus traveling light pulses.
      const core=ctx.createLinearGradient(0,top,0,0);core.addColorStop(0,'rgba(255,241,183,0)');core.addColorStop(.2,'rgba(255,227,152,.35)');core.addColorStop(.7,'rgba(255,241,200,.8)');core.addColorStop(1,'#fff9df');
      path([[px,top],[centerAt(i,end),top*(1-end)]],core,1.05,alpha*.85);
      for(let j=0;j<2;j++){const u=((q*1.7+i*.135+j*.5)%1+1)%1;if(u>end||u<.08)continue;const xx=centerAt(i,u), yy=top*(1-u), h=.09;let g=ctx.createLinearGradient(0,yy+top*h,0,yy-top*h);g.addColorStop(0,'rgba(255,220,120,0)');g.addColorStop(.5,'rgba(255,244,193,.88)');g.addColorStop(1,'rgba(255,220,120,0)');path([[centerAt(i,Math.max(0,u-h)),yy+top*h],[centerAt(i,Math.min(end,u+h)),yy-top*h]],g,2.1,alpha*.55);}
      ctx.restore();
    }
    // Ground geometry is projected from a circular plane to an ellipse.
    function groundRing() {
      glow(0,0,101,'rgba(255,223,127,.6)',ground*.48,.29);const radii=[30,44,63,78,84];for(let j=0;j<radii.length;j++){ring(radii[j],0,5,ground*.07,'#ffad37');ring(radii[j],0,j===4?1.4:.8,ground*(j===1?.65:.85),'#ffd675');}
      for(let j=0;j<12;j++){let a=j*TAU/12+q*.34;const p=(r,k=0)=>[Math.cos(a+k)*r,Math.sin(a+k)*r*.29];path([p(66,-.055),p(75,0),p(66,.055),p(66,-.055)],'#ffde86',.9,ground*.85);ring(81,-q*.35,.9,ground*.65,'#ffedb0',j*TAU/12,j*TAU/12+.32);}
      for(let j=0;j<6;j++){let a=j*TAU/6-q*.31;const p=(r,k=0)=>[Math.cos(a+k)*r,Math.sin(a+k)*r*.29];path([p(41),p(60,.37),p(41,TAU/6)],'#ffc65b',.9,ground*.68);}
      for(let j=0;j<2;j++){let pts=[];for(let k=0;k<=3;k++){let a=k*TAU/3+j*Math.PI/3+q*.25;pts.push([Math.cos(a)*29,Math.sin(a)*29*.29]);}path(pts,'#ffdf85',1,ground*.9);}
    }
    if (ground > 0) {
      if (!groundMarks) groundRing();
      else for (const mark of groundMarks) {
        if (!mark.unit.alive) continue;
        ctx.save();
        ctx.translate((mark.x - x) / scale, (mark.y - y) / scale);
        const ratio = mark.radius / (84 * scale);
        ctx.scale(ratio, ratio);
        groundRing();
        ctx.restore();
      }
    }
    for(let i=0;i<5;i++)shaft(i);
    // Motes descend within the five shafts.
    for(const m of dust){let u=(m.u+q*m.v)%1;if(u>reach||u>1-lift||u<.06)continue;let xx=centerAt(m.i,u)+m.j*mix(10,1,u)*(1-fold*.75), yy=top*(1-u);let a=power*(.35+.65*Math.pow(Math.sin(q*4+m.p),2))*smooth(.04,.22,u);dot(xx,yy,m.s,a);if(m.s>1.15)glow(xx,yy,m.s*3,'rgba(255,240,166,.8)',a*.23);}
    // Single sun, hot luminous sphere with rotating crown, distinct from the five rays.
    if(sunlight>.001){let R=21*sunlight, spin=q*.48;glow(0,sy,63,'rgba(255,226,122,.88)',sunlight*.78);ctx.globalAlpha=sunlight;let disk=ctx.createRadialGradient(-R*.22,sy-R*.25,0,0,sy,R);disk.addColorStop(0,'#fffce8');disk.addColorStop(.42,'#fff0ad');disk.addColorStop(.77,'#ffcc55');disk.addColorStop(.94,'#e88a19');disk.addColorStop(1,'rgba(255,154,36,0)');ctx.fillStyle=disk;ctx.beginPath();ctx.arc(0,sy,R,0,TAU);ctx.fill();
      for(let j=0;j<16;j++){let a=spin+j*TAU/16, l=(j%2?9:16)*( .83+.17*Math.sin(q*3+j));let p=(r,k=0)=>[Math.cos(a+k)*r,sy+Math.sin(a+k)*r];let a0=p(R+4), a1=p(R+4+l);let g=ctx.createLinearGradient(...a0,...a1);g.addColorStop(0,'#ffe69a');g.addColorStop(1,'rgba(255,169,38,0)');path([a0,a1],g,j%2?.85:1.5,sunlight*.85);}
      for(let j=0;j<2;j++){ctx.globalAlpha=sunlight*(j?.45:.8);ctx.strokeStyle=j?'#ffb53a':'#ffe5a1';ctx.lineWidth=j?.65:1.1;ctx.beginPath();ctx.arc(0,sy,R+3+j*4,spin*(j?-1:1),spin*(j?-1:1)+TAU-.2);ctx.stroke();}
    }
    // Impact and final convergence: controlled, localized light with no opaque wash.
    if(ground>0){glow(0,-1,37,'rgba(255,252,209,.98)',ground*.55+hit*.44+close*.35,.75);dot(0,-2,2.1+hit*2,ground*.92,'#fff8d8');}
    for(const m of sparks){let d=q-.66-m.d;if(d<0||d>1.1)continue;let h=Math.max(0,m.v*d-95*d*d),r=6+m.r*d;let a=(1-d/1.1)*ground;dot(Math.cos(m.a)*r,Math.sin(m.a)*r*.29-h,m.s,a);}
    for(const event of [.66,2.44]){let d=q-event;if(d>0&&d<.55){let r=8+d*160;ring(r,0,1.4,(1-d/.55)*.65,'#ffe4a1');}}
    ctx.restore();
  }
  return {draw,update(dt){t=Math.min(duration,t+Math.max(0,dt));},reset(){t=0;},setPosition(nx,ny){x=nx;y=ny;},get done(){return t>=duration;},get time(){return t;}};
}

/* Tử Kiếm Hoa Vũ V3 — Canvas 2D, transparent, no image assets.
   PurpleCrossSlashes.draw(ctx, x, y, elapsedSeconds, scale=1) */
(() => {
  const TAU = Math.PI * 2;
  const duration = 1.65;
  const clamp = x => Math.max(0, Math.min(1, x));
  const smooth = x => {x=clamp(x);return x*x*(3-2*x);};
  const rand = s => {const n=Math.sin(s*127.1+311.7)*43758.5453123;return n-Math.floor(n);};
  const cuts = Array.from({length:52},(_,i)=>{
    const s=43+i*19, angle=i*2.399963+(rand(s)-.5)*.52;
    return {angle, start:i*.019, len:650+rand(s+1)*410,
      bend:(rand(s+2)-.5)*65, width:2.8+rand(s+3)*3.2,
      x:(rand(s+4)-.5)*54,y:(rand(s+5)-.5)*46};
  });
  function path(ctx,lo,hi,point,offset=0){
    ctx.beginPath();
    for(let k=0;k<=40;k++){
      const u=lo+(hi-lo)*k/40,[x,y]=point(u);
      const yy=y+offset*Math.sin(Math.PI*u);
      if(k===0)ctx.moveTo(x,yy);else ctx.lineTo(x,yy);
    }
  }
  function cut(ctx,c,t,i){
    const a=t-c.start;if(a<0||a>=.55)return;
    const hi=1-Math.pow(1-clamp(a/.074),2.2);
    const lo=.95*smooth((a-.24)/.31);
    if(hi-lo<.001)return;
    const opacity=(1-smooth((a-.19)/.36))*Math.min(1,a/.016);
    const point=u=>[(u-.5)*c.len, c.bend*(Math.sin(Math.PI*u)-1)];
    ctx.save();ctx.translate(c.x,c.y);ctx.rotate(c.angle);
    ctx.globalCompositeOperation='lighter';ctx.globalAlpha=opacity;
    ctx.lineCap='round';ctx.lineJoin='round';
    path(ctx,lo,hi,point);ctx.lineWidth=c.width*2.4;
    ctx.strokeStyle='rgba(153,42,255,.38)';ctx.shadowColor='#ab42ff';ctx.shadowBlur=17;ctx.stroke();ctx.shadowBlur=0;
    path(ctx,lo,hi,point);ctx.lineWidth=c.width;
    const sheen=ctx.createLinearGradient(-c.len/2,0,c.len/2,0);
    const shift=.12*Math.sin(a*28+i);
    sheen.addColorStop(0,'rgba(127,34,255,.12)');
    sheen.addColorStop(.18,'#9c32ff');
    sheen.addColorStop(.43+shift,'#ebc0ff');
    sheen.addColorStop(.68+shift,'#a343ff');
    sheen.addColorStop(.87,'#d77aff');
    sheen.addColorStop(1,'rgba(153,48,255,.15)');
    ctx.strokeStyle=sheen;ctx.stroke();
    // A tapered, reflective edge, brightest around the center.
    ctx.beginPath();
    for(let k=0;k<=36;k++){
      const f=k/36,u=lo+(hi-lo)*f,[x,y]=point(u);
      const w=c.width*.26*Math.pow(Math.sin(Math.PI*f),.65);
      if(!k)ctx.moveTo(x,y-w);else ctx.lineTo(x,y-w);
    }
    for(let k=36;k>=0;k--){const f=k/36,u=lo+(hi-lo)*f,[x,y]=point(u);ctx.lineTo(x,y+c.width*.26*Math.pow(Math.sin(Math.PI*f),.65));}
    ctx.closePath();ctx.fillStyle=sheen;ctx.fill();
    // Hair-thin companion trails, offset from the main cut.
    for(let j=0;j<2;j++){
      const l=Math.max(lo,.08+j*.12),h=Math.min(hi,.85+j*.09);
      if(h<=l)continue;
      path(ctx,l,h,point,(j===0?1:-1)*(5+rand(i*7+j)*6));
      ctx.lineWidth=.9;ctx.strokeStyle='rgba(195,109,255,.68)';ctx.stroke();
    }
    // Traveling violet reflections, twinkling independently on the fine edges.
    for(let j=0;j<5;j++){
      const u=(rand(i*37+j*9+71)+a*(1.6+rand(i+j)*1.8))%1;
      if(u<lo+.015||u>hi-.015)continue;
      const [px,py]=point(u);
      const tw=.18+.82*Math.pow(.5+.5*Math.sin(a*55+j*4.1+i*1.7),3);
      ctx.globalAlpha=opacity*tw;
      star(ctx,px,py,2.5+rand(i*11+j)*5.5,0);
    }
    ctx.restore();
  }
  // Four-point crystalline light with a soft violet halo, no bitmap.
  function star(ctx,x,y,r,angle){
    ctx.save();ctx.translate(x,y);ctx.rotate(angle);
    const g=ctx.createRadialGradient(0,0,0,0,0,r*2.7);
    g.addColorStop(0,'rgba(218,144,255,.92)');
    g.addColorStop(.26,'rgba(177,66,255,.48)');
    g.addColorStop(1,'rgba(113,19,255,0)');
    ctx.fillStyle=g;ctx.fillRect(-r*2.7,-r*2.7,r*5.4,r*5.4);
    ctx.beginPath();ctx.moveTo(-r*1.7,0);ctx.quadraticCurveTo(-r*.13,-r*.13,0,-r);
    ctx.quadraticCurveTo(r*.13,-r*.13,r*1.7,0);ctx.quadraticCurveTo(r*.13,r*.13,0,r);
    ctx.quadraticCurveTo(-r*.13,r*.13,-r*1.7,0);ctx.closePath();
    ctx.fillStyle='#e7aaff';ctx.fill();
    ctx.beginPath();ctx.arc(0,0,Math.max(.65,r*.13),0,TAU);ctx.fillStyle='#fff0ff';ctx.fill();ctx.restore();
  }
  const motes=Array.from({length:112},(_,i)=>{
    const s=6500+i*31;
    return {birth:.025+rand(s)*.62,life:.19+rand(s+1)*.31,
      angle:rand(s+2)*TAU,speed:170+rand(s+3)*620,
      size:1.1+rand(s+4)*4.2,phase:rand(s+5)*TAU,offset:rand(s+6)*28};
  });
  function glitter(ctx,t){
    ctx.save();ctx.globalCompositeOperation='lighter';
    for(const p of motes){
      const a=t-p.birth;if(a<0||a>=p.life)continue;
      const f=a/p.life,d=p.offset+p.speed*a*(1-.34*f);
      const x=Math.cos(p.angle)*d,y=Math.sin(p.angle)*d;
      const flicker=.17+.83*Math.pow(.5+.5*Math.sin(a*40+p.phase),2.5);
      ctx.globalAlpha=smooth(a/.045)*(1-smooth((f-.52)/.48))*flicker;
      star(ctx,x,y,p.size,p.phase+a*1.7);
    }
    ctx.restore();
  }
  const petals=Array.from({length:46},(_,i)=>{
    const s=900+i*17;
    return {birth:.10+(i%3)*.15+rand(s)*.055, angle:i*2.399963+rand(s+1)*.45,
      speed:110+rand(s+2)*250, life:.40+rand(s+3)*.31,
      size:5+rand(s+4)*9, spin:(rand(s+5)-.5)*14,
      phase:rand(s+6)*TAU, hue:265+rand(s+7)*39};
  });
  function flower(ctx,t){
    for(const p of petals){
      const a=t-p.birth;if(a<0||a>=p.life)continue;
      const f=a/p.life, distance=p.speed*(a-.30*a*a);
      const x=Math.cos(p.angle)*distance+Math.sin(a*10+p.phase)*10*f;
      const y=Math.sin(p.angle)*distance*.88+53*a*a;
      const alpha=Math.min(1,a/.035)*(1-smooth((f-.55)/.45));
      ctx.save();ctx.translate(x,y);ctx.rotate(p.angle+p.phase+p.spin*a);
      ctx.scale(p.size*(.65+.35*smooth(a/.08)),p.size*(.24+.60*Math.abs(Math.cos(p.phase+a*9))));
      ctx.globalAlpha=alpha;ctx.globalCompositeOperation='source-over';
      // Curled, pointed petals with a subtle notch and a silk-like highlight.
      const g=ctx.createLinearGradient(-1,-.6,1,.7);
      g.addColorStop(0,`hsl(${p.hue},90%,78%)`);
      g.addColorStop(.39,`hsl(${p.hue},84%,57%)`);
      g.addColorStop(1,`hsl(${p.hue},82%,28%)`);
      ctx.beginPath();ctx.moveTo(-1,0);
      ctx.bezierCurveTo(-.7,-.82,.47,-.94,.99,-.25);
      ctx.quadraticCurveTo(.66,-.08,.94,.13);
      ctx.bezierCurveTo(.42,.81,-.54,.67,-1,0);ctx.closePath();
      ctx.fillStyle=g;ctx.shadowColor='#a34aff';ctx.shadowBlur=4;ctx.fill();ctx.shadowBlur=0;
      ctx.beginPath();ctx.moveTo(-.82,0);ctx.quadraticCurveTo(-.04,-.29,.63,-.14);
      ctx.strokeStyle='rgba(247,197,255,.72)';ctx.lineWidth=.045;ctx.stroke();
      ctx.restore();
    }
  }
  function sparks(ctx,t){
    ctx.save();ctx.globalCompositeOperation='lighter';ctx.lineCap='round';
    for(let i=0;i<100;i++){
      const s=2000+i*13, birth=.05+rand(s)*.54, a=t-birth, life=.13+rand(s+1)*.25;
      if(a<0||a>=life)continue;
      const angle=rand(s+2)*TAU,speed=110+rand(s+3)*340;
      const x=Math.cos(angle)*speed*a,y=Math.sin(angle)*speed*a;
      const trail=3+rand(s+4)*9;
      ctx.globalAlpha=(1-a/life)*.77;
      ctx.beginPath();ctx.moveTo(x-Math.cos(angle)*trail,y-Math.sin(angle)*trail);ctx.lineTo(x,y);
      ctx.strokeStyle=i%4===0?'#f1d1ff':'#b553ff';ctx.lineWidth=.6+rand(s+5)*.8;ctx.stroke();
    }
    ctx.restore();
  }
  function glow(ctx,t){
    ctx.save();ctx.globalCompositeOperation='lighter';
    for(const b of [.10,.25,.40,.57]){
      const a=t-b;if(a<0||a>.16)continue;
      const r=14+a*145;ctx.globalAlpha=(1-a/.16)*.57;
      const g=ctx.createRadialGradient(0,0,0,0,0,r);
      g.addColorStop(0,'rgba(242,205,255,.8)');g.addColorStop(.18,'rgba(176,65,255,.52)');g.addColorStop(1,'rgba(111,0,255,0)');
      ctx.fillStyle=g;ctx.fillRect(-r,-r,2*r,2*r);
    }
    ctx.restore();
  }
  function draw(ctx,x,y,t,scale=1){
    if(t<0||t>=duration||scale<=0)return;
    ctx.save();ctx.translate(x,y);ctx.scale(scale,scale);
    glow(ctx,t);cuts.forEach((c,i)=>cut(ctx,c,t,i));sparks(ctx,t);flower(ctx,t);glitter(ctx,t);ctx.restore();
  }
  window.PurpleCrossSlashes={draw,duration};
})();
