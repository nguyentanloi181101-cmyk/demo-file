/* Nhất Kiếm Tây Lai — hiệu ứng Canvas trên đường kiếm tới từng mục tiêu. */
const TâyMônSword = (() => {
  const TAU = Math.PI * 2;
const clamp=v=>Math.max(0,Math.min(1,v)),smooth=v=>{v=clamp(v);return v*v*(3-2*v)},mix=(a,b,t)=>a+(b-a)*t;
const rnd=n=>{const v=Math.sin(n*127.1+311.7)*43758.5453;return v-Math.floor(v)};
  const src={x:155,y:270},dst={x:700,y:270};const angle=Math.atan2(dst.y-src.y,dst.x-src.x),dist=Math.hypot(dst.x-src.x,dst.y-src.y),cs=Math.cos(angle),sn=Math.sin(angle);
  function world(x,y){return [src.x+x*cs-y*sn,src.y+x*sn+y*cs]}
  function line(g,x1,y1,x2,y2,color,w){g.strokeStyle=color;g.lineWidth=w;g.beginPath();g.moveTo(x1,y1);g.lineTo(x2,y2);g.stroke()}
  function poly(g,p,fill){g.beginPath();p.forEach(([x,y],i)=>i?g.lineTo(x,y):g.moveTo(x,y));g.closePath();g.fillStyle=fill;g.fill()}
  function glow(g,x,y,r,a,color='86,184,255'){if(r<=0||a<=0)return;const gr=g.createRadialGradient(x,y,0,x,y,r);gr.addColorStop(0,`rgba(${color},${clamp(a)})`);gr.addColorStop(.22,`rgba(${color},${clamp(a*.55)})`);gr.addColorStop(1,`rgba(${color},0)`);g.fillStyle=gr;g.fillRect(x-r,y-r,r*2,r*2)}
  function ellipse(g,x,y,rx,ry,a,color,w){if(rx<=0||ry<=0)return;g.save();g.globalAlpha=clamp(a);g.strokeStyle=color;g.lineWidth=w;g.beginPath();g.ellipse(x,y,rx,ry,0,0,TAU);g.stroke();g.restore()}
  function star(g,x,y,r,a){if(a<=0)return;g.save();g.translate(x,y);g.globalAlpha=clamp(a);glow(g,0,0,r*.6,.65,'125,219,255');poly(g,[[-r,0],[-3,-2],[0,-r*.36],[3,-2],[r,0],[3,2],[0,r*.36],[-3,2]],'#eaffff');g.restore()}
  // Dải kiếm khí thuôn: lõi trắng, rìa trong xanh và các dòng khí mảnh.
  function wake(g,x,y,len,width,a,t){g.save();g.translate(x,y);g.rotate(angle);g.globalAlpha=clamp(a);g.globalCompositeOperation='lighter';for(let j=0;j<4;j++){let w=width*(1-j*.23);let gr=g.createLinearGradient(-len,0,0,0);gr.addColorStop(0,'rgba(28,100,255,0)');gr.addColorStop(.38,`rgba(46,131,255,${.055+j*.035})`);gr.addColorStop(.78,`rgba(105,211,255,${.14+j*.06})`);gr.addColorStop(1,`rgba(227,253,255,${.18+j*.12})`);g.beginPath();g.moveTo(-len,0);g.bezierCurveTo(-len*.65,-w*.55,-len*.17,-w*.84,0,-w*.08);g.lineTo(0,w*.08);g.bezierCurveTo(-len*.17,w*.84,-len*.65,w*.55,-len,0);g.fillStyle=gr;g.fill()}
  for(let j=0;j<34;j++){let q=rnd(j+80),l=len*(.22+.78*rnd(j+140)),off=(rnd(j+260)-.5)*width*1.6;let gr=g.createLinearGradient(-l,0,0,0);gr.addColorStop(0,'transparent');gr.addColorStop(.7,`rgba(92,199,255,${.15+q*.48})`);gr.addColorStop(1,'rgba(239,255,255,.8)');g.strokeStyle=gr;g.lineWidth=.35+q*1.45;g.beginPath();g.moveTo(-l,off*.12);g.quadraticCurveTo(-l*.45,off+Math.sin(t*24+j)*3,-q*40,off*.12);g.stroke()}g.restore()}
  function sword(g,x,y,scale,a,t){g.save();g.translate(x,y);g.rotate(angle);g.scale(scale,scale);g.globalAlpha=clamp(a);g.globalCompositeOperation='lighter';glow(g,-116,0,83,.42,'67,164,255');glow(g,-22,0,48,.5,'114,214,255');g.shadowBlur=20;g.shadowColor='#5fbfff';poly(g,[[0,0],[-48,-14],[-214,-13],[-229,-8],[-229,8],[-214,13],[-48,14]],'rgba(89,180,255,.48)');g.shadowBlur=0;
  let gr=g.createLinearGradient(0,-14,0,14);gr.addColorStop(0,'#f6ffff');gr.addColorStop(.23,'#8cd9ff');gr.addColorStop(.48,'#244e88');gr.addColorStop(.5,'#f8ffff');gr.addColorStop(.63,'#bcecff');gr.addColorStop(1,'#427bc6');poly(g,[[0,0],[-47,-11],[-214,-10],[-224,0],[-214,10],[-47,11]],gr);line(g,-220,0,-2,0,'rgba(255,255,255,.98)',1.4);line(g,-214,-10,-48,-11,'#c3f5ff',1);line(g,-48,-11,0,0,'#e8ffff',1.2);
  // chuôi thanh thoát, gờ chắn tay và ánh phản quang chạy dọc lưỡi
  poly(g,[[-219,-4],[-235,-24],[-244,-22],[-236,0],[-244,22],[-235,24],[-219,4]],'#a5dfff');poly(g,[[-237,-5],[-273,-4],[-283,0],[-273,4],[-237,5]],'#6c9ebd');line(g,-274,-3,-241,-3,'#e7fdff',1.4);let p=-215+((t*370)%215);star(g,p,0,22,.85);g.restore()}
  function gather(g,t){let a=smooth(t/.38)*(1-smooth((t-.68)/.15));if(!a)return;g.save();g.globalCompositeOperation='lighter';for(let i=0;i<180;i++){let q=(rnd(i+4)+t*1.6)%1,ang=rnd(i+500)*TAU+t*.7,r=12+q*114;let x=src.x+Math.cos(ang)*r,y=src.y+Math.sin(ang)*r*.64;g.globalAlpha=a*(1-q)*.78;line(g,x,y,x+Math.cos(ang)*7,y+Math.sin(ang)*4,'#9edfff',.6+rnd(i+7)*1.4)}g.globalAlpha=a;glow(g,src.x,src.y,84,.54);star(g,src.x,src.y,35,.8);g.restore()}
  function strike(g,t){let p=clamp((t-.73)/.34),a=smooth((t-.68)/.09)*(1-smooth((t-1.08)/.19));if(a<=0)return;let x=dist*p+115*p*p;const [px,py]=world(x,0);wake(g,px,py,Math.min(710,170+x),34+36*p,a,t);for(let j=3;j>0;j--){let [xx,yy]=world(x-j*36,0);sword(g,xx,yy,.45+.59*smooth(p/.3),a*.075*(4-j),t)}sword(g,px,py,.48+.62*smooth(p/.3),a,t);g.save();g.globalCompositeOperation='lighter';for(let i=0;i<180;i++){let q=rnd(i+200),u=x-q*Math.min(640,x+80),off=(rnd(i+900)-.5)*(20+90*q);let [xx,yy]=world(u,off);g.globalAlpha=a*(1-q)*(.25+.75*rnd(i+30));line(g,xx,yy,xx-cs*(3+q*35),yy-sn*(3+q*35),'#c0efff',.5+rnd(i+90)*1.3)}g.restore()}
  function impact(g,t){
   const dt=t-1.02;if(dt<0||dt>1.7)return;
   const x=dst.x,y=dst.y,f=Math.exp(-dt*7.8),a=1-smooth(dt/1.55);
   g.save();g.globalCompositeOperation='lighter';
   // Bloom nhiều lớp, lõi trắng bạc và quầng xanh băng.
   glow(g,x,y,234+dt*20,.86*f,'55,135,255');
   glow(g,x,y,156+dt*28,.98*Math.exp(-dt*5.2),'105,216,255');
   glow(g,x,y,82+dt*30,.98*f,'224,249,255');
   glow(g,x,y,37+dt*18,.99*Math.exp(-dt*11),'255,255,255');
   star(g,x,y,245*Math.exp(-dt*8)+10,f);
   g.save();g.translate(x,y);g.rotate(Math.PI/2);star(g,0,0,177*Math.exp(-dt*8)+8,f*.9);g.restore();
   // Các tia nổ nhọn, không biến thành một khối trắng đặc.
   for(let i=0;i<88;i++){
    let th=(i/88)*TAU+(rnd(i+923)-.5)*.11,q=rnd(i+415),u=Math.exp(-dt*(3.8+q*4)),r=(70+q*155)*(.38+.62*smooth(dt/.07))*u;
    let dx=Math.cos(th),dy=Math.sin(th),w=(.6+q*2.6)*u;
    let gr=g.createLinearGradient(x,y,x+dx*r,y+dy*r);gr.addColorStop(0,`rgba(250,255,255,${u*.9})`);gr.addColorStop(.35,`rgba(140,229,255,${u*.75})`);gr.addColorStop(1,'rgba(64,148,255,0)');
    poly(g,[[x-dy*w,y+dx*w],[x+dx*r,y+dy*r],[x+dy*w,y-dx*w]],gr);
   }
   // Sóng xung kích trong không trung và trên mặt đất.
   for(let k=0;k<4;k++){let u=dt-k*.07;if(u<0)continue;let r=12+u*250;ellipse(g,x,y,r,r*.83,Math.exp(-u*5)*.58,'#b5f2ff',2.6-k*.35);ellipse(g,x,y+58,16+u*188,4+u*42,Math.exp(-u*4)*.68,'#81d9ff',2.5-k*.4)}
   // 840 tia/hạt bay nhiều hướng, giảm tốc và tan dần.
   for(let i=0;i<840;i++){
    let th=rnd(i+1000)*TAU,v=65+rnd(i+1700)*410,life=.23+rnd(i+2100)*1.3;if(dt>life)continue;
    let fade=(1-dt/life)**1.65,q=rnd(i+1300),r=v*(1-Math.exp(-dt*2.5))/2.5;
    let dx=Math.cos(th)*r,dy=Math.sin(th)*r*.91+dt*dt*14,xx=x+dx,yy=y+dy;
    g.globalAlpha=fade*(.38+.62*q);let len=(4+v*.085)*(.4+.6*fade);
    line(g,xx,yy,xx-Math.cos(th)*len,yy-Math.sin(th)*len*.91,i%5?'#a7eaff':'#ffffff',.45+rnd(i+1400)*1.9);
    if(i%9===0){g.fillStyle='#f0ffff';g.beginPath();g.arc(xx,yy,.9+q*1.6,0,TAU);g.fill()}
   }
   g.globalAlpha=1;glow(g,x,y,69+dt*50,a*.27,'112,203,255');g.restore();
  }
  function residual(g,t){let dt=t-.91;if(dt<0||dt>1.2)return;let a=Math.exp(-dt*4.8);g.save();g.globalCompositeOperation='lighter';let [x,y]=world(dist+65,0);wake(g,x,y,dist+90,11+dt*35,a*.68,t);g.globalAlpha=a;line(g,src.x-25,src.y,x,y,'rgba(220,251,255,.86)',1.3);g.restore()}

  function play(battle, caster, targets, impactMs, duration, active) {
    const width = battle.box.clientWidth, height = battle.box.clientHeight;
    if (!width || !height) return;
    const canvas = document.createElement('canvas');
    const g = canvas.getContext('2d');
    if (!g) return;
    const dpr = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = Math.ceil(width * dpr);
    canvas.height = Math.ceil(height * dpr);
    canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;pointer-events:none;z-index:104';
    canvas.setAttribute('aria-hidden', 'true');
    battle.box.appendChild(canvas);
    battle.made.push(canvas);

    const x = caster.x * width / 100, y = caster.y * height / 100;
    const paths = targets.map(target => {
      const dx = target.x * width / 100 - x, dy = target.y * height / 100 - y;
      return { angle: Math.atan2(dy, dx), scale: Math.max(1, Math.hypot(dx, dy)) / dist };
    });
    const start = performance.now();
    function frame(now) {
      const elapsed = now - start;
      if (!active() || !canvas.isConnected || elapsed >= duration) {
        canvas.remove();
        return;
      }
      g.setTransform(dpr, 0, 0, dpr, 0, 0);
      g.clearRect(0, 0, width, height);
      g.lineCap = g.lineJoin = 'round';
      const t = elapsed <= impactMs ? 1.02 * elapsed / impactMs
        : 1.02 + 1.7 * (elapsed - impactMs) / (duration - impactMs);
      paths.forEach(({ angle, scale }, i) => {
        g.save();
        g.translate(x, y);
        g.rotate(angle);
        g.scale(scale, scale);
        g.translate(-src.x, -src.y);
        if (i === 0) gather(g, t);
        residual(g, t);
        strike(g, t);
        impact(g, t);
        g.restore();
      });
      requestAnimationFrame(frame);
    }
    frame(start);
  }

  return { play };
})();
