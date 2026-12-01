// Bộ vẽ Song Long và Hắc Tử Kiếm từ mẫu Canvas gốc.
const SongLongThienDia = (() => {
const T=Math.PI*2;
const R=n=>{let x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
const cl=x=>Math.max(0,Math.min(1,x)),sm=x=>{x=cl(x);return x*x*(3-2*x)};
const dots=[];
function add(u,x,y,z,k,l){let i=dots.length;dots.push({u,x,y,z,k,l,q:R(i*17+1),a:R(i*13+7)*T,b:R(i*31+5)*T})}
function oval(n,x,y,z,rx,ry,rz,k){
for(let i=0;i<n;i++){let j=dots.length,a=R(j*17+2)*T,b=2*R(j*7+4)-1,r=Math.sqrt(1-b*b);add(0,x+rx*r*Math.cos(a),y+ry*b,z+rz*r*Math.sin(a),k,b)}
}
function tube(n,u,fn,rf,k){
for(let i=0;i<n;i++){let j=dots.length,v=R(j*7+1),a=R(j*11+2)*T,p=fn(v),r=rf(v);add(u,p[0]+Math.sin(a)*r*.6,p[1]+Math.cos(a)*r,p[2]+Math.sin(a)*r,k,Math.cos(a))}
}
for(let i=0;i<34500;i++){
let u=R(i*7+1),a=R(i*13+3)*T,r=21*Math.pow(1-u,.65)+.4;
let s=1+.065*Math.sin(u*700+Math.sin(a*14)*2);
add(u,0,Math.cos(a)*r*s,Math.sin(a)*r*s,Math.cos(a)<-.5?2:0,Math.cos(a))
}
oval(3000,-5,2,0,30,24,23,0);
oval(2200,24,0,0,29,13,17,0);
oval(1400,18,-18,0,26,5,13,2);
oval(500,46,3,0,8,7,13,1);
for(let s of [-1,1]){
oval(350,13,11,s*19,10,5,3,3);
oval(180,16,11,s*21,3,3.5,1.8,4);
tube(800,0,u=>[-12-32*u,17+49*u,s*(12+17*u)],u=>4.5*(1-u)+.4,1);
tube(350,0,u=>[-25-29*u,34+13*u,s*(18+11*u)],u=>3*(1-u)+.3,1);
tube(300,0,u=>[-31-9*u,43+25*u,s*(23+8*u)],u=>2*(1-u)+.3,1);
tube(700,0,u=>[40-95*u,-5+18*Math.sin(u*5),s*(15+30*Math.sin(u*2))],u=>1.6*(1-u)+.3,1);
for(let a=0;a<2;a++){
tube(600,.14+a*.34,u=>[-28*u,-7-19*Math.sin(u*2.6),s*(13+18*u)],u=>5*(1-u)+1,0);
for(let j=0;j<3;j++)tube(100,.14+a*.34,u=>[-28+13*u,-16-9*u,s*(28+j*4)],u=>1.5*(1-u)+.25,1)
}}
while(dots.length<56000){
let i=dots.length,u=R(i*13+5),v=R(i*17+4),r=21*Math.pow(1-u,.65);
add(u,-v*20*(1-u),r+v*26*(1-u)*(.5+.5*Math.sin(u*150)),(R(i*5)-.5)*8,1,v)
}
const palette=Array.from({length:2},(_,d)=>Array.from({length:5},(_,k)=>Array.from({length:32},(_,i)=>{
let l=i/31;
if(k===3)return d?'#fff3ac':'#fffbd4';
if(k===4)return '#24100a';
if(d)return k===1?`rgb(${170+85*l|0},${25+140*l|0},${10+70*l|0})`:k===2?`rgb(${120+135*l|0},${30+120*l|0},${12+40*l|0})`:`rgb(${85+170*l|0},${5+65*l|0},${10+35*l|0})`;
return k===1?`rgb(${155+100*l|0},${80+165*l|0},${10+150*l|0})`:k===2?`rgb(${120+135*l|0},${65+170*l|0},${10+100*l|0})`:`rgb(${105+150*l|0},${48+164*l|0},${5+65*l|0})`
})));
function path(p,d){
let a=p*T*2*(d?-1:1)+d*Math.PI;
let r=116+25*Math.sin(p*Math.PI);
let h=(.5-p)*390*(d?-1:1);
return [Math.sin(a)*r,h,Math.cos(a)*r];
}
function draw(g,t){
let form=sm(t/.3),p=(t-.3)/1.65,ending=sm((t-2.65)/.9);
if(t<0||ending>=1)return;
let bins=Array.from({length:48},()=>Array(320));
let frames=[];
for(let d=0;d<2;d++){
let fs=[];
for(let i=0;i<=640;i++){
let u=i/640,pp=p-u*.8,b=path(pp,d),f=path(pp+.0001,d),dx=f[0]-b[0],dy=f[1]-b[1],dz=f[2]-b[2],l=Math.hypot(dx,dy,dz)||1;
dx/=l;dy/=l;dz/=l;let q=Math.hypot(dx,dz)||1;
fs.push([b[0],b[1],b[2],dx,dy,dz,dz/q,-dx/q,-dy*dx/q,q,-dy*dz/q])
}
frames.push(fs);
for(let index=0;index<dots.length;index+=6){
let a=dots[index];
let f=fs[a.u*640|0],dis=sm((t-2.5-a.u*.32-a.q*.13)/.65);
if(dis>=1)continue;
let y=a.y+(a.k===1?Math.sin(t*19+a.x*.12)*a.q*3:0);
let x=f[0]+a.x*f[3]+a.z*f[6]+y*f[8],yy=f[1]+a.x*f[4]+y*f[9],z=f[2]+a.x*f[5]+a.z*f[7]+y*f[10];
let sp=(1-form)*60+dis*120;
x+=Math.cos(a.a)*sp;yy+=Math.sin(a.a)*sp;z+=Math.sin(a.b)*sp;
let s=950/(950-z),px=380+x*s,py=345-yy*s+z*.19;
let wave=Math.pow(.5+.5*Math.cos(a.u*25-t*14),10);
let light=cl(.4+a.l*.35+a.z*.007+a.q*.15+wave*.3);
let col=d*160+a.k*32+(light*31|0),bi=Math.max(0,Math.min(47,(z+260)/520*48|0));
let size=(1.02+a.q*.78)*s*(1-dis*.4);
(bins[bi][col] ??= []).push(px,py,size,dis)
}}
for(let bin of bins)for(let k=0;k<320;k++){
let a=bin[k];if(!a?.length)continue;
g.fillStyle=palette[k/160|0][(k%160)/32|0][k%32];
for(let j=0;j<a.length;j+=4){
g.globalAlpha=form*(1-a[j+3])*.96;
let s=a[j+2];g.fillRect(a[j]-s/2,a[j+1]-s/2,s,s)
}}
g.globalCompositeOperation='lighter';
for(let d=0;d<2;d++){
let fs=frames[d];
for(let i=0;i<120;i++){
let u=i/120,f=fs[u*640|0],s=950/(950-f[2]),x=380+f[0]*s,y=345-(f[1]+12*(1-u))*s+f[2]*.19;
let power=.15+.85*Math.pow(.5+.5*Math.cos(u*25-t*14),8),r=(12+power*18)*s;
let gr=g.createRadialGradient(x,y,0,x,y,r);
gr.addColorStop(0,d?'rgba(255,70,20,.38)':'rgba(255,211,78,.38)');gr.addColorStop(1,'transparent');
g.globalAlpha=form*(1-ending)*power;g.fillStyle=gr;g.fillRect(x-r,y-r,r*2,r*2)
}
for(let i=0;i<190;i++){
let u=R(i*7+3),f=fs[u*640|0],a=R(i*13+5)*T,r=22+ending*95+R(i*11)*17,z=f[2]+Math.sin(a)*r,s=950/(950-z);
let x=380+(f[0]+Math.cos(a)*r)*s,y=345-(f[1]+Math.sin(a)*r)*s+z*.19;
g.globalAlpha=form*(1-ending)*(.12+.68*Math.pow(Math.sin(t*15+i),4));
g.fillStyle=d?(i%7?'#ff4823':'#ffce80'):(i%7?'#ffce43':'#fff4be');
g.beginPath();g.ellipse(x,y,.5+R(i)*1.7,.6+R(i+7)*.8,0,0,T);g.fill()
}}
g.globalAlpha=1;g.globalCompositeOperation='source-over';
}
return {draw,duration:3.55};
})();

/* HẮC TỬ KIẾM — Canvas 2D + phối cảnh, mặt lưới 3D thuần JS.
   API: HacTuKiem.create(ctx,{caster:{x,y,z}, enemies:[{x,y,z}],project})
   fx.draw(seconds); fx.duration; fx.done(seconds). y là độ cao, z là chiều sâu.
   project(x,y,z) trả {x,y,s}; không bắt buộc, mặc định sân 760x690.
   Không xóa canvas trong effect. Không dùng ảnh, thư viện hay WebGL. */
const HacTuKiem=(()=>{
 const T=Math.PI*2, C=x=>Math.max(0,Math.min(1,x)), S=x=>{x=C(x);return x*x*(3-2*x)}, L=(a,b,t)=>a+(b-a)*t;
 const R=n=>{let v=Math.sin(n*127.1+311.7)*43758.5453123;return v-Math.floor(v)};
 const V=(x=0,y=0,z=0)=>({x,y,z});
 const defaultProject=(x,y,z)=>{let s=1050/(1050-z);return {x:380+x*s,y:500-y*s+z*.34,s}};
 function create(g,opts={}){
  const P=opts.project||defaultProject;
  const point=p=>V(p.x,p.y??0,p.z??0);
  const caster=point(opts.caster||V(-228,0,20)), enemies=(opts.enemies||[]).map(point);
  const n=enemies.length, stagger=Math.min(.075,.32/Math.max(1,n-1)), hit=i=>2.22+i*stagger, duration=(n?hit(n-1):2.22)+1.15;
  const fallStart=i=>1.35+i*stagger;
  const sky=(e,i)=>V(e.x,e.y+650,e.z);
  function state(t,i){
   let e=enemies[i],h=hit(i),a=sky(e,i),p,flip=0,roll=.45+Math.sin(t*2)*.25+i*.32,alpha=0;
   if(t<1.05){let u=C((t-.12)/.90);p=V(caster.x,caster.y+162+620*u*u,caster.z);roll=t*2.2;alpha=S(t/.18)*(1-S((t-.83)/.20))}
   else if(t<fallStart(i)){p=a;flip=Math.PI}
   else if(t<h){let u=C((t-fallStart(i))/(h-fallStart(i)));let drop=u*u*(.82+.18*u);flip=Math.PI;p=V(e.x,L(a.y,e.y-5,drop),e.z);alpha=S(u/.10);roll=.45+i*.32+.20*Math.sin(u*3)}
   else{let d=t-h;flip=Math.PI;p=V(e.x,e.y-5,e.z);roll=.45+i*.32;alpha=(1-S(d/.38))*.83}
   return {p,flip,roll,alpha};
  }
  function glow(x,y,r,a,col='143,62,255'){if(a<=0||r<=0)return;let q=g.createRadialGradient(x,y,0,x,y,r);q.addColorStop(0,`rgba(${col},${C(a)})`);q.addColorStop(.3,`rgba(${col},${C(a*.42)})`);q.addColorStop(1,`rgba(${col},0)`);g.fillStyle=q;g.fillRect(x-r,y-r,r*2,r*2)}
  function line(a,b,w,col){g.strokeStyle=col;g.lineWidth=w;g.beginPath();g.moveTo(a.x,a.y);g.lineTo(b.x,b.y);g.stroke()}
  function star(p,r,a){if(a<=0)return;g.save();g.globalAlpha=C(a);glow(p.x,p.y,r*1.6,.45,'185,124,255');for(let j=0;j<4;j++){let q=j*Math.PI/2;line(p,{x:p.x+Math.cos(q)*r*(j%2?.55:1),y:p.y+Math.sin(q)*r*(j%2?.55:1)},.85,'#f5e5ff')}glow(p.x,p.y,3,.95,'255,244,255');g.restore()}
  function path(points){g.beginPath();points.forEach((p,i)=>i?g.lineTo(p.x,p.y):g.moveTo(p.x,p.y));g.closePath()}
  function transform(a,s){let [x,y,z]=a,co=Math.cos(s.roll),si=Math.sin(s.roll),X=x*co-z*si,Z=x*si+z*co;let f=Math.cos(s.flip),k=Math.sin(s.flip);return V(s.p.x+X*f-y*k,s.p.y+X*k+y*f,s.p.z+Z)}
  // Kiếm khí: thân mờ, mặt vát trong suốt, viền và sống kiếm phát quang.
  // Không dùng khối kim loại đặc; toàn bộ ánh sáng được dựng bằng Canvas.
  function sword(s,t,i){
   if(s.alpha<=0)return;
   const descending=s.flip===Math.PI;
   const wide=descending?1.65:1, long=descending?2.0:1, power=descending?1.9:1;
   const Q=(x,y,z=0)=>{let p=transform([x*wide,y*long,z*wide],s);return P(p.x,p.y,p.z)};
   const tip=Q(0,0),heel=Q(0,-111),pommel=Q(0,-165),scale=tip.s||1;
   const outline=[[0,0],[-12,-25],[-16,-88],[-11,-105],[-31,-101],[-38,-109],[-23,-117],[-7,-113],[-5,-151],[-10,-157],[0,-166],[10,-157],[5,-151],[7,-113],[23,-117],[38,-109],[31,-101],[11,-105],[16,-88],[12,-25]].map(p=>Q(...p));
   g.save();g.globalAlpha=s.alpha;g.lineJoin='round';g.lineCap='round';
   g.globalCompositeOperation='lighter';
   // Vầng tím mềm và luồng khí kéo dài phía sau mũi kiếm.
   for(let j=0;j<(descending?16:8);j++){let u=j/(descending?16:8),p=Q(0,-u*128-8);glow(p.x,p.y,(25+7*Math.sin(u*Math.PI))*scale*wide,.15*power,'116,24,255')}
   for(let j=0;j<4;j++){let p=Q(0,-j*32);glow(p.x,p.y,13*scale*wide,.17*power,'205,129,255')}
   for(let j=0;j<4;j++){path(outline);g.strokeStyle=`rgba(123,42,255,${[.025,.045,.08,.14][j]*power})`;g.lineWidth=[25,16,9,4][j]*scale*wide;g.stroke()}
   // Thân tím đen gần trong suốt; các mặt vát ánh tím không đục nền.
   g.globalCompositeOperation='source-over';
   const grad=g.createLinearGradient(tip.x-14*scale*wide,tip.y,tip.x+14*scale*wide,tip.y+1);
   grad.addColorStop(0,'rgba(133,67,233,.19)');grad.addColorStop(.28,'rgba(42,11,72,.14)');grad.addColorStop(.52,'rgba(168,105,255,.12)');grad.addColorStop(.76,'rgba(22,5,47,.20)');grad.addColorStop(1,'rgba(196,134,255,.20)');path(outline);g.fillStyle=grad;g.fill();
   g.globalCompositeOperation='lighter';
   for(const side of [-1,1]){
    let facet=[tip,Q(side*12,-25),Q(side*16,-88),Q(side*11,-105),Q(0,-108,5),Q(0,-24,3)];path(facet);g.fillStyle=side<0?'rgba(147,60,255,.095)':'rgba(215,154,255,.065)';g.fill();
    line(tip,Q(side*12,-25),1.1*scale*power,'rgba(242,219,255,.86)');line(Q(side*12,-25),Q(side*16,-88),.85*scale*power,'rgba(194,129,255,.75)');line(Q(side*16,-88),Q(side*11,-105),1*scale*power,'rgba(245,220,255,.88)');
   }
   path(outline);g.strokeStyle='rgba(183,115,255,.55)';g.lineWidth=.85*scale*power;g.stroke();
   line(tip,Q(0,-100,4),3.8*scale*power,'rgba(146,63,255,.24)');line(tip,Q(0,-100,4),.9*scale*power,'rgba(247,228,255,.92)');
   line(Q(-30,-107),Q(30,-107),1.25*scale,'rgba(209,159,255,.80)');line(heel,pommel,.8*scale,'rgba(185,124,255,.65)');
   // Ánh lóe chạy dọc lưỡi, không làm thân kiếm biến thành một khối trắng.
   let u=(t*1.8+i*.17)%1, shine=Math.pow(Math.sin(u*Math.PI),2),p=Q(0,-u*104,4);
   glow(p.x,p.y,24*scale*wide,.37*shine*power,'220,168,255');star(p,12*scale*wide,shine*.8*power);star(tip,17*scale*wide,.73*power);glow(heel.x,heel.y,20*scale*wide,.36*power,'177,79,255');
   // Hạt khí quanh thân: điểm sáng mảnh, chuyển động trượt theo trục kiếm.
   for(let j=0;j<(descending?190:95);j++){let k=R(j*17+i*911),u=(k+t*(.42+R(j*3)*.65))%1,y=-u*172,spread=7+14*Math.sin(u*Math.PI),ang=R(j*31)*T+t*.8;let p=Q(Math.cos(ang)*spread*(.7+R(j*11)*.65),y,Math.sin(ang)*spread);let f=Math.sin(u*Math.PI)*(.25+.75*Math.pow(.5+.5*Math.sin(t*9+j),3));g.globalAlpha=s.alpha*f;g.fillStyle=j%6?'#ba70ff':'#fff0ff';g.beginPath();g.arc(p.x,p.y,(.35+R(j*7)*.95)*scale,0,T);g.fill()}
   g.restore();
  }
  function ground(e,r,col,w){let a=[];for(let j=0;j<=72;j++){let q=j*T/72;a.push(P(e.x+Math.cos(q)*r,e.y+.2,e.z+Math.sin(q)*r))}g.beginPath();a.forEach((p,i)=>i?g.lineTo(p.x,p.y):g.moveTo(p.x,p.y));g.strokeStyle=col;g.lineWidth=w;g.stroke()}
  function trail(t,i,s){
   const fs=fallStart(i),h=hit(i),rising=t<1.05;
   if((!rising&&t<fs)||t>=h||s.alpha<=0)return;
   const begin=rising?.12:fs, boost=rising?1:1.8;g.save();g.globalCompositeOperation='lighter';
   for(let j=0;j<34;j++){let age=j*.009,tt=t-age;if(tt<begin)continue;let a=state(tt,i),b=state(Math.min(t,tt+.009),i);let p=P(a.p.x,a.p.y,a.p.z),q=P(b.p.x,b.p.y,b.p.z);let k=1-j/34;if(Math.hypot(p.x-q.x,p.y-q.y)<.1)continue;g.globalAlpha=s.alpha*k;line(p,q,(7+13*k)*p.s*boost,'rgba(122,38,255,.075)');line(p,q,(1+4*k)*p.s*boost,'rgba(176,91,255,.24)');line(p,q,.85*p.s*boost,'rgba(245,216,255,.73)')}
   // Các dải khí vút dọc đường bay, mỏng dần về đuôi.
   for(let j=0;j<100;j++){let u=R(i*331+j*11),tt=t-u*.32;if(tt<begin)continue;let a=state(tt,i),r=3+u*24,ang=R(j*17+i)*T,dx=Math.cos(ang)*r*(.4+R(j*3)*.6),dz=Math.sin(ang)*r;let p=P(a.p.x+dx,a.p.y,a.p.z+dz),q=P(a.p.x+dx*.94,a.p.y+(rising?-1:1)*(5+R(j*7)*24)*u,a.p.z+dz);g.globalAlpha=s.alpha*(1-u)*(.2+R(j*5)*.75);line(p,q,.35+R(j*9)*.9,j%5?'#a95aff':'#f8dfff')}
   g.restore();
  }
  function impact(t,i){let e=enemies[i],d=t-hit(i);if(d<0||d>1.25)return;let p=P(e.x,e.y,e.z),fade=1-S(d/1.25);g.save();g.globalCompositeOperation='lighter';
   if(d<.30){let f=1-S(d/.30);glow(p.x,p.y-9,85*p.s,f*.8,'126,45,255');glow(p.x,p.y,29*p.s,f*.88,'242,216,255');star(p,54*p.s,f);let top=P(e.x,e.y+160*(1-d/.30),e.z);line(p,top,2.5*p.s,`rgba(234,198,255,${f*.85})`)}
   for(let j=0;j<3;j++){let age=d-j*.085;if(age<0||age>.75)continue;let u=age/.75;ground(e,8+u*86,`rgba(${j?'150,70,255':'225,180,255'},${(1-u)*.8})`,(1-u)*2.4+.35)}
   for(let j=0;j<100;j++){let a=R(i*419+j*11)*T,v=40+R(j*17+i)*115,life=.34+R(j*31)*.79,u=d/life;if(u>=1)continue;let r=v*d*(1-.3*u),y=Math.max(0,(45+R(j*8)*145)*d-125*d*d),q=P(e.x+Math.cos(a)*r,e.y+y,e.z+Math.sin(a)*r),q2=P(e.x+Math.cos(a)*Math.max(0,r-5),e.y+Math.max(0,y-8),e.z+Math.sin(a)*Math.max(0,r-5));g.globalAlpha=(1-u)*.9;line(q,q2,.6+R(j*5)*1.6,j%5?'#a65aff':'#f9e8ff')}
   g.globalAlpha=1;glow(p.x,p.y,29*p.s,fade*.19);g.restore();
  }
  function draw(t){if(t<0||t>duration||!n)return;g.save();g.globalAlpha=1;g.globalCompositeOperation='source-over';
   if(t<.8){let p=P(caster.x,caster.y,caster.z),a=S(t/.17)*(1-S((t-.35)/.45));g.save();g.globalCompositeOperation='lighter';glow(p.x,p.y-66,82*p.s,a*.22);ground(caster,29+t*24,`rgba(156,69,255,${a*.55})`,1.1);g.restore()}
   let active=t<1.05?1:n,ss=Array.from({length:active},(_,i)=>({i,s:state(t,i)})).sort((a,b)=>a.s.p.z-b.s.p.z);
   for(let i=0;i<n;i++)impact(t,i);
   for(let {i,s} of ss)trail(t,i,s);
   for(let {i,s} of ss)sword(s,t,i);

   g.restore();
  }
  return {draw,hit,duration,done:t=>t>=duration};
 }
 return {create,project:defaultProject};
})();
