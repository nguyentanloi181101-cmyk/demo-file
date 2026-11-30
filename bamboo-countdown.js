/* Canvas cây trúc của Bắc Cái và đếm ngược vào trận. */
const BattleBamboo = (() => {
const TAU=Math.PI*2, lerp=(a,b,t)=>a+(b-a)*t;
const rnd=n=>{const v=Math.sin(n*127.1+311.7)*43758.5453123;return v-Math.floor(v)};
const nodes=[0,.115,.23,.35,.47,.59,.705,.81,.905,1];
function drawBamboo(c,x,y,scale,t,wind=1){
 c.save();c.translate(x,y);c.scale(scale,scale);c.lineCap='round';c.lineJoin='round';
 const sway=(h)=>wind*(Math.sin(t*1.65+h*2.8)*10+Math.sin(t*2.7+h*5)*3)*h*h;
 const stem=h=>({x: -5+36*h*h+21*h*h*h+sway(h),y:-590*h});
 function path(points){c.beginPath();c.moveTo(points[0][0],points[0][1]);for(let i=1;i<points.length;i++)c.lineTo(points[i][0],points[i][1]);c.closePath()}
 function strokeCurve(a,b,d,color,width){c.beginPath();c.moveTo(a.x,a.y);c.quadraticCurveTo(b.x,b.y,d.x,d.y);c.strokeStyle=color;c.lineWidth=width;c.stroke()}
 function leaf(x,y,angle,len,w,seed,back){
  c.save();c.translate(x,y);c.rotate(angle);const bend=(rnd(seed+2)-.5)*len*.25;const lift=wind*Math.sin(t*3.4+seed*.77)*len*.045;
  let colors=back?['#152f24','#416945','#789b56']:['#153b24','#3c853c','#b9d77a'];
  if(rnd(seed+33)>.7) colors=back?['#223a25','#638646','#a8b96a']:['#28512c','#68a34b','#d4e78e'];
  let gr=c.createLinearGradient(0,-w,0,w);gr.addColorStop(0,colors[0]);gr.addColorStop(.38,colors[1]);gr.addColorStop(.49,colors[2]);gr.addColorStop(.53,colors[1]);gr.addColorStop(1,colors[0]);
  c.beginPath();c.moveTo(0,0);c.bezierCurveTo(len*.22,-w*.92,len*.64,-w*.75+bend,len,bend+lift);c.bezierCurveTo(len*.63,w*.72+bend,len*.17,w*.67,0,0);c.fillStyle=gr;c.fill();
  c.strokeStyle=back?'#203d29':'#284d29';c.lineWidth=.48;c.stroke();
  c.beginPath();c.moveTo(1,0);c.quadraticCurveTo(len*.48,bend*.20,len*.95,bend+lift*.8);c.strokeStyle=back?'rgba(172,205,120,.34)':'rgba(219,239,156,.55)';c.lineWidth=.56;c.stroke();
  for(let i=1;i<=4;i++){let q=i/5,px=len*q,py=bend*q*q;c.beginPath();c.moveTo(px,py);c.lineTo(px+len*.13,py-w*.36*Math.sin(q*Math.PI));c.moveTo(px,py);c.lineTo(px+len*.12,py+w*.30*Math.sin(q*Math.PI));c.strokeStyle='rgba(211,231,156,.17)';c.lineWidth=.38;c.stroke()}
  c.restore();
 }
 // Each branch grows at a node, with alternating secondary twigs and lance-shaped leaves.
 const branches=[
 {h:.35,side:-1,len:100,up:54,seed:13},{h:.47,side:1,len:143,up:72,seed:23},
 {h:.59,side:-1,len:155,up:78,seed:38},{h:.705,side:1,len:156,up:85,seed:47},
 {h:.81,side:-1,len:141,up:65,seed:57},{h:.905,side:1,len:106,up:53,seed:78},
 {h:.94,side:-1,len:66,up:55,seed:87},{h:.705,side:-1,len:69,up:40,seed:96,back:true},
 {h:.59,side:1,len:75,up:46,seed:106,back:true}];
 function branch(b){let a=stem(b.h),s=b.side,L=b.len,U=b.up,k=b.seed,flex=wind*Math.sin(t*2.25+k)*5;
  const f=p=>({x:a.x+s*L*p,y:a.y-U*p+13*Math.sin(p*Math.PI)+flex*p*p});
  strokeCurve(a,{x:a.x+s*L*.42,y:a.y-U*.1},f(1),b.back?'#304a29':'#31552b',b.back?2.2:3.1);
  strokeCurve({x:a.x,y:a.y-1},{x:a.x+s*L*.42,y:a.y-U*.1-1},f(1),'#8caa52',.75);
  for(let j=0;j<5;j++){let p=.24+j*.165,root=f(p),sign=j%2?1:-1,ang=(s>0?0:Math.PI)+s*sign*(.55+rnd(k+j)*.45)-s*.22;
   let tl=(24+rnd(k+10+j)*25)*(1-.22*p),end={x:root.x+Math.cos(ang)*tl,y:root.y+Math.sin(ang)*tl};
   strokeCurve(root,{x:lerp(root.x,end.x,.55),y:lerp(root.y,end.y,.55)+3},end,'#668744',1.15);
   for(let m=0;m<3;m++){let u=.25+m*.33,ox=lerp(root.x,end.x,u),oy=lerp(root.y,end.y,u),dir=ang+(m%2?-.58:.63)+wind*Math.sin(t*2.9+k+j*.9+m)*.06;
    let ll=(38+rnd(k*9+j*17+m)*32)*(b.h>.9?.76:1);leaf(ox,oy,dir,ll,5+rnd(k+j*8+m)*3.5,k*100+j*10+m,b.back)}
   leaf(end.x,end.y,ang+s*.14,38+rnd(k+j+20)*22,5.5,k*100+j*10+7,b.back);
  }
  let tip=f(1);leaf(tip.x,tip.y,s>0?-.5:Math.PI+.45,45,5.8,k+900,b.back);
 }
 branches.filter(b=>b.back||b.side===-1).forEach(branch);
 // Cylindrical stem segments. Broad highlights on left, deep shadow on right.
 for(let i=0;i<nodes.length-1;i++){let h0=nodes[i],h1=nodes[i+1],a=stem(h0),b=stem(h1),dx=b.x-a.x,dy=b.y-a.y,len=Math.hypot(dx,dy),r0=lerp(13,2.2,h0),r1=lerp(13,2.2,h1);
  c.save();c.translate(a.x,a.y);c.rotate(Math.atan2(dx,-dy));
  let gr=c.createLinearGradient(-r0,0,r0,0);gr.addColorStop(0,'#254d28');gr.addColorStop(.15,'#568b38');gr.addColorStop(.32,'#a8ca66');gr.addColorStop(.40,'#d1df8a');gr.addColorStop(.52,'#76a84a');gr.addColorStop(.76,'#386a30');gr.addColorStop(1,'#173e24');
  c.beginPath();c.moveTo(-r0,0);c.bezierCurveTo(-r0+.4,-len*.3,-r1-.6,-len*.7,-r1,-len);c.lineTo(r1,-len);c.bezierCurveTo(r1+.6,-len*.7,r0-.4,-len*.3,r0,0);c.closePath();c.fillStyle=gr;c.fill();c.strokeStyle='#244c29';c.lineWidth=.65;c.stroke();
  for(let j=0;j<8;j++){let q=rnd(i*40+j),xx=(q*1.7-.85)*r0;c.beginPath();c.moveTo(xx,-5);c.lineTo(xx*r1/r0,-len+5);c.strokeStyle=j%2?'rgba(223,238,147,.11)':'rgba(16,60,24,.15)';c.lineWidth=.5;c.stroke()}
  let ng=c.createLinearGradient(-r0,0,r0,0);ng.addColorStop(0,'#244c29');ng.addColorStop(.25,'#9eb95d');ng.addColorStop(.45,'#e0d899');ng.addColorStop(.7,'#799145');ng.addColorStop(1,'#254b28');
  c.beginPath();c.ellipse(0,0,r0+1.6,3.3,0,0,TAU);c.fillStyle=ng;c.fill();c.strokeStyle='#30532c';c.lineWidth=.8;c.stroke();c.beginPath();c.ellipse(0,-1.2,r0+.3,2,0,Math.PI,TAU);c.strokeStyle='rgba(241,229,158,.7)';c.lineWidth=.8;c.stroke();c.restore();
 }
 branches.filter(b=>!b.back&&b.side===1).forEach(branch);
 let top=stem(1);leaf(top.x,top.y,-1.27,39,3.5,211,false);leaf(top.x,top.y,-.65,31,3.8,213,false);leaf(top.x,top.y,-2.1,29,3.2,218,false);
 c.restore();
}

  const rootX = 150.5 / 320 * 100;
  const rootY = 349.5 / 380 * 100;
  let source;
  function mount(host, mirrored) {
    if (!source) {
      const buffer = document.createElement('canvas');
      buffer.width = 320; buffer.height = 380;
      const ctx = buffer.getContext('2d');
      if (!ctx) return;
      drawBamboo(ctx, 153, 349.5, .5, .65);
      source = buffer;
    }
    const art = document.createElement('canvas');
    art.width = source.width; art.height = source.height;
    const ctx = art.getContext('2d');
    if (!ctx) return;
    ctx.drawImage(source, 0, 0);
    art.style.cssText = `position:absolute;inset:0;width:100%;height:100%;transform-origin:${rootX}% ${rootY}%;`;
    if (mirrored) art.style.transform = 'scaleX(-1)';
    art.setAttribute('aria-hidden', 'true');
    host.appendChild(art);
  }
  return { mount, rootX, rootY };
})();

const BattleCountdown = (() => {
const words = ['2', '1', 'Bắt đầu'];
const startPhase = words.length - 1;
const T=Math.PI*2;
const R=n=>{let x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
const cl=x=>Math.max(0,Math.min(1,x)),sm=x=>{x=cl(x);return x*x*(3-2*x)};
function glow(g,x,y,r,col,a){
if(r<1)return;
g.save();g.globalCompositeOperation='lighter';g.globalAlpha=cl(a);
let q=g.createRadialGradient(x,y,0,x,y,r);q.addColorStop(0,col);q.addColorStop(1,'transparent');g.fillStyle=q;g.fillRect(x-r,y-r,r*2,r*2);g.restore()
}
function circle(g,r,a,col,w,alpha){
g.save();g.rotate(a);g.globalAlpha=alpha;g.strokeStyle=col;g.lineWidth=w;g.beginPath();g.arc(0,0,r,0,T);g.stroke();
for(let i=0;i<32;i++){
g.save();g.rotate(i*T/32);g.beginPath();g.moveTo(r-9,0);g.lineTo(r-3,-3);g.lineTo(r+4,0);g.lineTo(r-3,3);g.closePath();g.stroke();g.restore()
}
g.restore()
}
function draw(g,t){
let n=Math.min(startPhase,Math.floor(t)),p=t-n,go=n===startPhase,text=words[n];
let f=1-sm((p-.78)/.35),power=Math.exp(-p*5),form=sm(p/.12);
g.save();g.translate(400,224);
glow(g,0,0,240,go?'rgba(92,194,255,.32)':'rgba(255,181,60,.23)',f);
g.globalCompositeOperation='lighter';
for(let k=0;k<5;k++){
let a=t*(k%2?-2:2)+k*T/5;
for(let j=0;j<60;j++){
let u=j/60,b=a+u*2.9,r=130+25*Math.sin(u*Math.PI)+p*30;
let x=Math.cos(b)*r,y=Math.sin(b)*r*.76;
g.globalAlpha=f*Math.sin(u*Math.PI)*.23;
g.fillStyle=k%2?'#63ccff':'#ffca68';
g.beginPath();g.arc(x,y,1+2*Math.sin(u*Math.PI),0,T);g.fill()
}}
circle(g,148,t*.9,'#edc77d',1.1,f*.65);
circle(g,133,-t*1.8,'#80d5ed',.8,f*.5);
circle(g,112,t*1.1,'#eac778',.6,f*.3);
for(let i=0;i<560;i++){
let a=R(i*7+1)*T+p*.8,r=22+Math.pow(R(i*13+4),.6)*110+p*(80+R(i*11+8)*130);
let x=Math.cos(a)*r,y=Math.sin(a)*r*.76;
g.globalAlpha=f*(1-cl(p))*(.05+R(i+5)*.57);
g.fillStyle=i%9===0?'#fff7d9':i%3===0?'#81d9ff':'#e8b65c';
let s=.35+R(i+9)*1.3;g.fillRect(x,y,s*(1+power*3),s)
}
for(let i=0;i<3;i++){
let r=30+p*210+i*12;g.globalAlpha=f*power*.65;g.strokeStyle=go?'#a7eaff':'#ffe2a0';g.lineWidth=1.5;g.beginPath();g.ellipse(0,0,r,r*.76,0,0,T);g.stroke()
}
g.globalCompositeOperation='source-over';
g.save();let scale=(.55+.45*form)+.25*Math.sin(form*Math.PI)*power;
g.scale(scale,scale);g.globalAlpha=f;
g.font=go?'italic 900 136px Georgia,serif':'900 210px Georgia,serif';g.textAlign='center';g.textBaseline='middle';g.lineJoin='round';
for(let j=14;j>=1;j--){
g.strokeStyle='#513011';g.fillStyle=j%2?'#68451b':'#956728';g.lineWidth=4;g.strokeText(text,j*.55,j*.75);g.fillText(text,j*.55,j*.75)
}
let q=g.createLinearGradient(0,-110,0,110);
q.addColorStop(0,'#fff9dc');q.addColorStop(.24,'#dfaf54');q.addColorStop(.43,'#fff2b8');q.addColorStop(.5,'#f5d68c');q.addColorStop(.65,'#b68131');q.addColorStop(.84,'#f8df9a');q.addColorStop(1,'#94601e');
g.shadowColor=go?'#76ceff':'#ffbd4d';g.shadowBlur=22;g.strokeStyle='#fff1ba';g.lineWidth=2;g.strokeText(text,0,0);g.shadowBlur=0;g.fillStyle=q;g.fillText(text,0,0);
g.globalCompositeOperation='lighter';
let x=-220+p*440,l=g.createLinearGradient(x-40,0,x+40,0);l.addColorStop(0,'transparent');l.addColorStop(.5,'#fff9df');l.addColorStop(1,'transparent');g.fillStyle=l;g.fillText(text,0,0);
g.restore();
if(go){
glow(g,0,0,260, 'rgba(177,232,255,.38)',power);
g.globalCompositeOperation='lighter';
for(let i=0;i<48;i++){
let a=i*T/48,r=70+p*210,l=20+R(i)*70;g.globalAlpha=f*power*.8;g.strokeStyle=i%2?'#a8e5ff':'#ffdd96';g.lineWidth=.7+R(i);g.beginPath();g.moveTo(Math.cos(a)*r,Math.sin(a)*r*.65);g.lineTo(Math.cos(a)*(r+l),Math.sin(a)*(r+l)*.65);g.stroke()
}}
g.restore();g.globalAlpha=1;g.globalCompositeOperation='source-over';
}

  function ting(getAudio, phase) {
    try {
      const audio = getAudio?.();
      if (!audio) return;
      const now = audio.currentTime;
      const pitch = [880, 1174.66, 1567.98][phase];
      for (const [ratio, volume, length] of [[1, .16, .27], [2.76, .025, .12]]) {
        const note = audio.createOscillator();
        const gain = audio.createGain();
        note.frequency.value = pitch * ratio;
        gain.gain.setValueAtTime(.0001, now);
        gain.gain.exponentialRampToValueAtTime(volume, now + .008);
        gain.gain.exponentialRampToValueAtTime(.0001, now + length);
        note.connect(gain);
        gain.connect(audio.destination);
        note.onended = () => { note.disconnect(); gain.disconnect(); };
        note.start(now);
        note.stop(now + length);
      }
    } catch (_) {}
  }

  async function play(host, ready, valid, getAudio) {
    if (!host || !valid()) return;
    const canvas = document.createElement('canvas');
    canvas.width = 800; canvas.height = 490;
    canvas.style.cssText = 'display:block;width:100%;height:auto';
    canvas.setAttribute('aria-hidden', 'true');
    const ctx = canvas.getContext('2d');
    const status = document.createElement('span');
    status.setAttribute('role', 'status');
    if (ctx) status.style.cssText = 'position:absolute;clip-path:inset(50%);width:1px;height:1px;overflow:hidden';
    host.appendChild(status);
    if (ctx) host.appendChild(canvas);
    else host.style.cssText += ';color:#ffeac2;font:bold 40px Georgia,serif;text-align:center';
    const started = performance.now();
    let loaded = false;
    ready.then(() => { loaded = true; }, () => { loaded = true; });
    return new Promise(resolve => {
      let frame, finish;
      let word = -1;
      const limit = setTimeout(end, 6600);
      function end() {
        clearTimeout(limit);
        clearTimeout(finish);
        cancelAnimationFrame(frame);
        resolve();
      }
      let launch;
      function tick(now) {
        if (!valid()) { end(); return; }
        const elapsed = (now - started) / 1000;
        if (elapsed >= startPhase && loaded && launch === undefined) {
          launch = now;
          finish = setTimeout(end, 560);
        }
        const t = launch === undefined ? Math.min(elapsed, startPhase - .27) : startPhase + (now - launch) / 1000;
        const phase = Math.min(startPhase, Math.floor(t));
        if (phase !== word) {
          word = phase;
          status.textContent = words[phase];
          ting(getAudio, phase);
        }
        if (ctx) {
          ctx.clearRect(0, 0, canvas.width, canvas.height);
          draw(ctx, t);
        }
        frame = requestAnimationFrame(tick);
      }
      tick(started);
    });
  }
  return { play };
})();
