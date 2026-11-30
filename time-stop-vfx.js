/* Time Stop 3D — Canvas 2D, independent renderer. x,y = ground pivot. t in seconds. */
const TimeStop3D = (() => {
  const duration=3.6, TAU=Math.PI*2;
  const sat=x=>Math.max(0,Math.min(1,x));
  const ease=x=>{x=sat(x);return x*x*(3-2*x)};
  const rand=n=>{let x=Math.sin(n*127.1+78.233)*43758.5453;return x-Math.floor(x)};
  const pts=Array.from({length:190},(_,i)=>[rand(i+12),rand(i+212),rand(i+412),rand(i+612)]);
  let clock, frozen;
  function makeClock(gray=false){
    const cv=document.createElement('canvas');cv.width=cv.height=420;
    const c=cv.getContext('2d');c.translate(210,210);c.scale(2,2);
    const gold=gray?['#f0f7ff','#a9b6c6','#414c60','#e2ecfa','#657687']:['#fff6cd','#d69b48','#674019','#fff0a3','#986027'];
    const G=(a,b,d,e,colors)=>{let g=c.createLinearGradient(a,b,d,e);colors.forEach((v,i)=>g.addColorStop(i/(colors.length-1),v));return g};
    const ring=(r,w,col)=>{c.strokeStyle=col;c.lineWidth=w;c.beginPath();c.arc(0,0,r,0,TAU);c.stroke()};
    const disc=(r,col)=>{c.fillStyle=col;c.beginPath();c.arc(0,0,r,0,TAU);c.fill()};
    const metal=G(-75,-90,75,90,gold);
    disc(94,metal);ring(92,1.4,gold[0]);ring(88,1.7,gold[2]);disc(84,gray?'#1c2535':'#181c39');
    let bg=c.createRadialGradient(-24,-28,3,0,0,83);bg.addColorStop(0,gray?'#6c7d96':'#324e75');bg.addColorStop(.55,gray?'#27364b':'#172b50');bg.addColorStop(1,'#080e21');disc(81,bg);
    ring(81,2,metal);ring(75,.7,gold[1]);ring(57,.7,gold[1]);ring(45,.8,gray?'#8399b9':'#5397c3');ring(39,.6,gold[1]);
    c.lineCap='round';c.lineJoin='round';
    for(let i=0;i<60;i++){
      const a=i*TAU/60;c.save();c.rotate(a);c.strokeStyle=i%5?gold[1]:gold[0];c.lineWidth=i%5?.65:2;c.beginPath();c.moveTo(0,-72);c.lineTo(0,i%5?-69:-63);c.stroke();c.restore();
    }
    const roman=['XII','I','II','III','IV','V','VI','VII','VIII','IX','X','XI'];
    c.font='bold 10px Georgia,serif';c.textAlign='center';c.textBaseline='middle';c.fillStyle=gold[0];
    for(let i=0;i<12;i++){let a=i*TAU/12;c.fillText(roman[i],Math.sin(a)*64,-Math.cos(a)*64);}
    for(let i=0;i<12;i++){
      c.save();c.rotate(i*TAU/12);c.fillStyle=metal;c.beginPath();c.moveTo(0,-98);c.lineTo(4,-92);c.lineTo(0,-86);c.lineTo(-4,-92);c.closePath();c.fill();c.strokeStyle=gold[2];c.lineWidth=.6;c.stroke();
      c.strokeStyle=gray?'#9cb0c6':'#6fbed8';c.lineWidth=.8;c.beginPath();c.moveTo(-10,-43);c.quadraticCurveTo(0,-34,10,-43);c.moveTo(0,-47);c.lineTo(0,-39);c.stroke();c.restore();
    }
    c.strokeStyle=gold[1];c.lineWidth=.8;
    for(let i=0;i<6;i++){let a=i*TAU/6;c.beginPath();c.moveTo(39*Math.cos(a),39*Math.sin(a));c.lineTo(39*Math.cos(a+TAU/3),39*Math.sin(a+TAU/3));c.stroke()}
    disc(13,metal);disc(10,gray?'#72839c':'#294967');ring(8,.8,gold[0]);
    return cv;
  }
  function hands(c,a,gray){
    for(const [ang,len,w] of [[a*.33+.5,43,3.4],[a,58,2.4]]){
      c.save();c.rotate(ang);c.beginPath();c.moveTo(0,10);c.lineTo(-w,0);c.lineTo(-w*.6,-len+10);c.lineTo(0,-len);c.lineTo(w*.6,-len+10);c.lineTo(w,0);c.closePath();let g=c.createLinearGradient(-w,0,w,0);g.addColorStop(0,gray?'#5f718a':'#875021');g.addColorStop(.5,'#fff8db');g.addColorStop(1,gray?'#aabbd4':'#dba441');c.fillStyle=g;c.fill();c.restore();
    }c.fillStyle=gray?'#dfefff':'#ffebba';c.beginPath();c.arc(0,0,3.8,0,TAU);c.fill();
  }
  function draw(c,x,y,size=240,t=0){
    if(!Number.isFinite(t)||t<0||t>=duration||!Number.isFinite(size)||size<=0)return false;
    if(!clock){clock=makeClock(false);frozen=makeClock(true)}
    const appear=ease(t/.48),freeze=1.55,breakAt=2.34,sh=t>=breakAt,stopped=t>=freeze;
    const motion=stopped?freeze:t;
    const a=1.1+TAU*1.32*(1-Math.pow(1-motion/freeze,2));
    const fade=sh?1-ease((t-breakAt)/1.26):1;
    c.save();c.translate(x,y);c.scale(size/240,size/240);c.lineCap='round';c.lineJoin='round';
    function glow(X,Y,r,col,alpha,flat=1){if(alpha<=0||r<=0)return;c.save();c.translate(X,Y);c.scale(1,flat);c.globalCompositeOperation='lighter';c.globalAlpha=sat(alpha);let g=c.createRadialGradient(0,0,0,0,0,r);g.addColorStop(0,col+'85');g.addColorStop(.33,col+'32');g.addColorStop(1,col+'00');c.fillStyle=g;c.fillRect(-r,-r,r*2,r*2);c.restore()}
    function stroke(points,col,w,alpha){c.save();c.strokeStyle=col;c.lineWidth=w;c.globalAlpha=sat(alpha);c.beginPath();points.forEach((p,i)=>i?c.lineTo(p[0],p[1]):c.moveTo(p[0],p[1]));c.stroke();c.restore()}
    const col=stopped?'#bcdcff':'#79bfff', gold=stopped?'#c4d6ea':'#ffd78b';
    const cy=-101-5*appear, R=88*appear;
    glow(0,0,115,col,.55*appear*fade,.26);glow(0,cy,120,'#6446ff',.6*appear*fade);glow(0,cy,73,col,.48*appear*fade);
    // ground plane: three concentric rings with rotating runes
    for(let j=0;j<3;j++){
      let r=(45+j*22)*appear;c.save();c.scale(1,.32);c.rotate(motion*(j%2?-1:1)*(.65+j*.2));c.globalAlpha=appear*fade*.74;c.strokeStyle=j===1?gold:col;c.lineWidth=1.2;c.beginPath();c.arc(0,0,r,0,TAU);c.stroke();
      for(let i=0;i<24;i++){let q=i*TAU/24;c.save();c.rotate(q);c.strokeStyle=i%3?col:gold;c.lineWidth=1.7;c.beginPath();c.moveTo(r-4,0);c.lineTo(r+2,0);c.stroke();if(i%3===0){c.beginPath();c.moveTo(r-8,-3);c.lineTo(r-5,0);c.lineTo(r-8,3);c.stroke()}c.restore()}c.restore();
    }
    // Three spatial orbits, separated into back and front halves by depth.
    function orbit(front){
      for(let j=0;j<3;j++){
        const yaw=motion*(j%2?-1:1)*(.85+j*.24)+j*1.96, tilt=.55+j*.35;
        let prev=null;
        for(let i=0;i<=144;i++){
          const q=i/144*TAU, rr=R*(1.04+j*.12), X=rr*Math.cos(q),Y=rr*Math.sin(q)*Math.cos(tilt),Z=rr*Math.sin(q)*Math.sin(tilt);
          const px=X*Math.cos(yaw)+Z*Math.sin(yaw),pz=-X*Math.sin(yaw)+Z*Math.cos(yaw),k=350/(350+pz),p=[px*k,cy+Y*k,pz];
          if(prev&&(((p[2]+prev[2])<0)===front)){
            const bright=.25+.75*Math.pow(.5+.5*Math.sin(q*3-motion*3+j),2),f=appear*fade*bright;
            stroke([prev,p],j===1?'#a77bff':col,4.5,f*.10);stroke([prev,p],j===1?'#bba1ff':col,1.4,f*.66);stroke([prev,p],'#f4f5ff',.46,f*.72);
          }prev=p;
        }
      }
    }
    orbit(false);
    // particles hang in the air at the exact freeze frame
    for(let i=0;i<pts.length;i++){
      let [u,v,w,z]=pts[i],q=u*TAU+motion*(.4+v*.8),r=(75+v*45)*appear,py=cy+(w-.5)*177*appear;
      if(sh){let dt=t-breakAt;r+=dt*(20+v*65);py+=dt*dt*54-dt*(10+z*25)}
      let px=Math.cos(q)*r,depth=Math.sin(q),k=1/(1+.2*depth),f=appear*fade*(.2+.8*z);
      c.save();c.globalCompositeOperation='lighter';c.globalAlpha=f*.8;c.fillStyle=i%5===0?gold:col;c.beginPath();c.arc(px*k,py,(.32+z*.95)*k,0,TAU);c.fill();c.restore();
    }
    // Clock face with an oblique 3D plane and extruded metallic rim.
    c.save();c.translate(0,cy);c.transform(.88*appear,.10*appear,-.09*appear,.91*appear,0,0);
    const img=stopped?frozen:clock;
    if(!sh){
      for(let d=7;d>=1;d--){c.fillStyle=stopped?'#465369':d%2?'#6e411b':'#a66c2a';c.beginPath();c.arc(d*.55,d*.65,93,0,TAU);c.fill()}
      c.drawImage(img,-105,-105,210,210);hands(c,a,stopped);
      if(stopped){let k=ease((t-freeze)/.28);c.globalAlpha=k*.68;stroke([[0,0],[-14,-15],[-12,-34],[-28,-48],[-24,-66],[-38,-88]],'#e7f3ff',1.05,k);stroke([[0,0],[19,-8],[33,-2],[49,-18],[69,-13],[91,-24]],'#e7f3ff',1.15,k);stroke([[0,0],[8,22],[-3,34],[14,53],[11,69],[25,90]],'#e7f3ff',1,k);stroke([[-14,-15],[-29,-9],[-51,-15],[-78,-8]],'#b6d8ff',.65,k);c.globalAlpha=1;}
    }else{
      let dt=t-breakAt;
      for(let i=0;i<22;i++){
        const q=i*TAU/22,q2=(i+1)*TAU/22,m=(q+q2)/2,vel=28+rand(i+81)*65;
        const dx=Math.cos(m)*vel*dt,dy=Math.sin(m)*vel*dt-45*dt+85*dt*dt;
        c.save();c.translate(dx,dy);c.rotate((rand(i+901)-.5)*dt*2.3);c.globalAlpha=fade;
        c.beginPath();c.moveTo(0,0);c.lineTo(102*Math.cos(q),102*Math.sin(q));c.arc(0,0,102,q,q2);c.closePath();c.clip();c.drawImage(frozen,-105,-105,210,210);hands(c,a,true);c.restore();
        stroke([[dx,dy],[dx+Math.cos(q)*92,dy+Math.sin(q)*92]],'#d2edff',.65,fade*.35);
      }
    }c.restore();
    orbit(true);
    // Thin expanding shockwave at freeze and fracture.
    for(const [start,d] of [[freeze,.5],[breakAt,.66]]){let u=(t-start)/d;if(u<0||u>1)continue;let r=15+145*ease(u);c.save();c.globalCompositeOperation='lighter';c.globalAlpha=(1-u)*.8;c.strokeStyle='#c7e9ff';c.lineWidth=1.8*(1-u)+.3;c.beginPath();c.ellipse(0,cy,r,r*.85,0,0,TAU);c.stroke();c.restore();glow(0,cy,75+30*u,'#d6eaff',Math.pow(1-u,4)*.78)}
    c.restore();return true;
  }
  return {draw,duration};
})();
