/* Battle-only Canvas effects adapted from the supplied skill previews. */
window.BeastSkillArt = (() => {
  function canvasLayer(layer, W, H) {
    const canvas = document.createElement('canvas');
    const dpr = Math.min(devicePixelRatio || 1, 1.5);
    canvas.width = Math.max(1, Math.round(W * dpr));
    canvas.height = Math.max(1, Math.round(H * dpr));
    canvas.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;pointer-events:none';
    layer.appendChild(canvas);
    const ctx = canvas.getContext('2d');
    if (ctx) ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    return [canvas, ctx];
  }
  function longQuy(layer, W, H, CA, TG, index) {
    const [, ctx] = canvasLayer(layer, W, H);
    if (!ctx) return null;
    const K = W / 390;
    let shk = 0;
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),ei=t=>cl(t)**2,fr=x=>x-Math.floor(x);

    function glow(x,y,r,c,a){if(r<=0)return;const g=ctx.createRadialGradient(x,y,0,x,y,r);g.addColorStop(0,`rgba(${c},${a})`);g.addColorStop(1,`rgba(${c},0)`);ctx.fillStyle=g;ctx.beginPath();ctx.arc(x,y,r,0,TAU);ctx.fill()}
    function ell(x,y,rx,ry,c,a,lw){ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=lw;ctx.beginPath();ctx.ellipse(x,y,rx,ry,0,0,TAU);ctx.stroke()}
    function floorGlow(x,y,r,c,a){ctx.save();ctx.translate(x,y);ctx.scale(1,.3);glow(0,0,r,c,a);ctx.restore()}
    function rune(x,y,r,t,c,a){ell(x,y,r,r*.3,c,a,2*K);ell(x,y,r*.82,r*.246,c,a*.6,K);ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=2*K;
      for(let i=0;i<12;i++){const th=t*1.5+i*TAU/12,co=Math.cos(th),s=Math.sin(th);ctx.beginPath();ctx.moveTo(x+co*r*.82,y+s*r*.246);ctx.lineTo(x+co*r*1.08,y+s*r*.324);ctx.stroke()}
      ctx.beginPath();for(let i=0;i<=3;i++){const th=-t*.8+i*TAU/3;ctx.lineTo(x+Math.cos(th)*r*.7,y+Math.sin(th)*r*.21)}ctx.stroke()}

    /* vệt sáng mượt: đuôi mảnh mờ dần -> đầu sáng, nối bo tròn */
    function streak(fn,u0,u1,n,hue,l,al,lw){let pr=fn(u0);
      for(let i=1;i<=n;i++){const f=i/n,pt=fn(lerp(u0,u1,f));
        ctx.strokeStyle=`hsla(${hue},100%,${l}%,${Math.min(1,al)*f*f})`;ctx.lineWidth=lw*(.2+.8*f);
        ctx.beginPath();ctx.moveTo(pr[0],pr[1]);ctx.lineTo(pt[0],pt[1]);ctx.stroke();pr=pt}}

    /* ============ PHONG VÂN : phong vân hội tụ, cuồng phong quét thiên địa ============ */
    const TN=[];for(let i=0;i<900;i++)TN.push({h:R(),a:R()*TAU,k:.7+R()*.6,s:R()});
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    function bolt(x1,y1,x2,y2,seed,a){
      const mk=(xa,ya,xb,yb,n,amp,sd)=>{const pts=[[xa,ya]];for(let i=1;i<=n;i++){const f=i/n;pts.push([lerp(xa,xb,f)+(i<n?((hs(sd+i)-.5)*1.6+(hs(sd+i+50)-.5)*.4)*amp*Math.sin(f*Math.PI):0),lerp(ya,yb,f)])}return pts};
      const dr=(pts,al)=>{for(const[lw,c,m]of[[3*K,'60,255,140',.16],[1.1*K,'150,255,200',.6],[.6*K,'255,255,255',1]]){ctx.strokeStyle=`rgba(${c},${al*m})`;ctx.lineWidth=lw;ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1]));ctx.stroke()}};
      const main=mk(x1,y1,x2,y2,18,W*.07,seed);dr(main,a);
      for(let k=0;k<3;k++){const m=main[3+k*5],dir=hs(seed+k*7)<.5?-1:1;dr(mk(m[0],m[1],m[0]+dir*W*(.08+.06*hs(seed+k)),m[1]+H*.08,6,W*.03,seed+k*20),a*.55)}}
    function storm(t,A){for(let i=0;i<16;i++){const bx=((i*.0625+t*.012*(1+i%3*.3))%1.1-.05)*W,by=H*(.04+.2*hs(i)+.03*Math.sin(t+i)),r=W*(.16+.1*hs(i+9));
      glow(bx,by,r,'30,170,95',.17*A);glow(bx+r*.15,by-r*.1,r*.55,'160,255,205',.06*A)}}
    function slash(x,y,sz,a,line){ctx.save();ctx.translate(x,y);ctx.scale(1,.8);ctx.beginPath();ctx.arc(0,0,sz,-1.2,1.2);ctx.arc(-sz*.5,0,sz*1.27,.8226,-.8226,true);ctx.closePath();
      const g=ctx.createLinearGradient(-sz*.8,0,sz,0);g.addColorStop(0,'rgba(60,255,150,0)');g.addColorStop(.7,`rgba(150,255,200,${a*.4})`);g.addColorStop(1,`rgba(240,255,245,${a*.6})`);ctx.fillStyle=g;ctx.fill();
      if(line){ctx.strokeStyle=`rgba(240,255,245,${a})`;ctx.lineWidth=1.1*K;ctx.beginPath();ctx.arc(0,0,sz,-1.2,1.2);ctx.stroke();ctx.beginPath();ctx.arc(-sz*.5,0,sz*1.27,.8226,-.8226,true);ctx.stroke()}
      ctx.restore()}
    /* tường vân: hoa văn mây cuộn nét mảnh */
    function xyun(x,y,s,a,rot,lw){const pts=[];
      for(let i=16;i>=1;i--){const f=i/16;pts.push([x+Math.cos(rot)*s*(1+f*3.2),y+Math.sin(rot)*s*(1+f*3.2)*.8+Math.sin(f*TAU)*s*.35])}
      for(let i=0;i<=44;i++){const f=i/44,th=f*Math.PI*3.4,r=s*(1-f*.92);pts.push([x+Math.cos(th+rot)*r,y+Math.sin(th+rot)*r*.8])}
      const n=pts.length-1;streak(u=>pts[Math.round(u*n)],0,1,n,140,82,a,lw)}
    function xyAll(t,A){for(let i=0;i<7;i++){const x=((i*.15+t*.02)%1.2-.1)*W,y=H*(.06+.17*hs(i+20)),s=W*(.04+.03*hs(i+30)),rot=hs(i)*TAU+t*.1;xyun(x,y,s,.55*A,rot,1.1*K);xyun(x+s*2.4,y+s*.4,s*.7,.4*A,rot+2.8,.9*K)}}
    function tornado(x,y,hh,rb,t,A,sp){
      for(let j=0;j<9;j++){const h=j/8,rx=rb*(.2+h*h)*sp;ell(x,y-h*hh,rx,rx*.34,'170,255,210',.06*A,.6*K)}
      for(let j=1;j<=5;j++){const r=rb*sp*(.35+j*.28);ell(x,y,r,r*.3,'170,255,210',.18*A/j,.7*K)}
      for(let i=0;i<480;i++){const p=TN[i],h=fr(p.h+t*.1*p.k),th=p.a+t*(5-h*2.5)*p.k+h*4,rad=rb*(.18+h*h)*sp,al=A*(.25+.6*(1-Math.abs(h-.5)*1.1))*(Math.sin(th)>0?1:.5);
        streak(a=>[x+Math.cos(a)*rad,y-h*hh+Math.sin(a)*rad*.34],th-1.1,th,5,135+p.s*25,66+p.s*28,al,(p.s<.08?1.5:.6)*K)}
      for(let r=0;r<10;r++){const uh=.4+.6*fr(t*.12+r*.1),ph=r*.63,f=u=>{const rad=rb*(.18+u*u)*sp*(1+.08*Math.sin(u*10+r)),th=ph+t*(4-u*2)+u*9;return[x+Math.cos(th)*rad,y-u*hh+Math.sin(th)*rad*.34]};streak(f,Math.max(0,uh-.55),uh,36,140+r*3,82,.85*A,K)}
      for(let i=0;i<7;i++){const h=i/6,th=t*3+i*1.3;glow(x+Math.cos(th)*rb*h*.5*sp,y-h*hh,rb*(.45+h*.5)*sp,'190,255,215',.07*A)}
      glow(x,y-hh,rb*1.7*sp,'150,255,200',.22*A);
      for(let i=0;i<6;i++){const a=i*TAU/6+t*.25;xyun(x+Math.cos(a)*rb*sp*1.35,y+Math.sin(a)*rb*sp*1.35*.3,W*.028,.5*A,a+1.5,K)}
      for(let i=0;i<90;i++){const q=TN[i],th=q.a+t*(4+q.k*2),r=rb*(.5+q.s*.9)*sp;streak(a=>[x+Math.cos(a)*r,y+Math.sin(a)*r*.3],th-.7,th,5,140,70,A*.5,1.2*K)}}
    function phongVan(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ch=cl((t-.2)/.9),p=eo((t-1)/1.4),im=cl((t-2.4)/1.3);
      const x=lerp(gx,tx,p),y=lerp(gy,ty,p),A=ch*(t<3.4?1:1-cl((t-3.4)/.8)),big=.55+.45*ch,hh=W*.5*big,rb=W*.15*big;
      {const sv=cl(t)*(t<3.5?1:1-cl((t-3.5)/.7));storm(t,sv);xyAll(t,sv)}
      if(t<2){const a=Math.pow(Math.sin(cl(t/2)*Math.PI),.6);floorGlow(gx,gy,W*.3,'60,255,150',.45*a);rune(gx,gy,W*.26*(.5+cl(t)*.5),t,'160,255,205',.95*a);rune(gx,gy,W*.17,-t*1.2,'100,255,170',.7*a)}
      if(t<1.2)for(let i=0;i<120;i++){const q=TN[i],u=fr(q.s+t*.6),al=.8*u*(1-cl((t-.9)/.3)),f=v=>{const rad=W*.45*(1-v)*(1-v)*q.k,th=q.a+v*5;return[gx+Math.cos(th)*rad,gy+Math.sin(th)*rad*.3-v*W*.05]};streak(f,Math.max(0,u-.12),u,5,140,75,al,1.4*K)}
      if(t>1&&t<3)for(let k=1;k<18;k++){const pk=Math.max(0,p-k*.04);glow(lerp(gx,tx,pk)+Math.sin(t*4+k)*6*K,lerp(gy,ty,pk)-W*.03,W*.07,'170,255,210',.2*(1-k/18)*A)}
      if(t>.2){floorGlow(x,y,W*.24,'80,255,160',.6*A);tornado(x,y,hh,rb,t,A,1+im*.7)}
      for(let k=0;k<4;k++){const st=1+k*.22,s2=eo((t-st)/1);if(t>st&&s2<1){const sz=W*(.09+.02*k),a=Math.sin(s2*Math.PI)*.95,sx=lerp(gx,tx+W*.08,s2),sy=lerp(gy,ty,s2)-W*(.06+.04*k);
        for(let g=0;g<6;g++)slash(sx-g*sz*.32,sy,sz*(1-g*.06),a*(1-g/6)*.8,g<1);for(let l=0;l<7;l++){const ly=sy+(l-3)*sz*.1,ll=sz*(1+hs(k*9+l)*1.6);streak(v=>[lerp(sx-sz*.4-ll,sx-sz*.3,v),ly],0,1,6,140,85,a*.7,.8*K)}}}
      if(t>.8&&t<3.4){const slot=Math.floor(t*4),f4=fr(t*4);if(f4<.45&&hs(slot)>.3){bolt(W*(.2+.6*hs(slot+3)),H*.1,x,y-hh,slot*10,f4<.2?1:.6);glow(x,y-hh,W*.2,'200,255,220',.3)}}
      if(t>2.4){const k0=cl((t-2.4)/.8),bw=W*.07*(1-.5*im);
        glow(tx,ty-W*.15,W*.7,'60,255,150',.35*(1-k0));
        const g=ctx.createLinearGradient(tx-bw,0,tx+bw,0);g.addColorStop(0,'rgba(80,255,160,0)');g.addColorStop(.5,`rgba(220,255,235,${.6*(1-cl((t-2.4)/1))})`);g.addColorStop(1,'rgba(80,255,160,0)');ctx.fillStyle=g;ctx.fillRect(tx-bw,0,bw*2,ty);
        for(let j=0;j<3;j++){const k=cl((t-2.4-j*.15)/1.1),r=W*.5*eo(k);ell(tx,ty,r,r*.3,'170,255,205',(1-k)*.8,(3*(1-k)+.8)*K);ell(tx,ty,r*.9,r*.27,'60,220,130',(1-k)*.1,W*.03)}
        for(let i=0;i<140;i++){const q=TN[i],d=W*.4*q.k*eo(im),px=tx+Math.cos(q.a)*d,py=ty+Math.sin(q.a)*d*.3-Math.sin(im*Math.PI)*W*.2*q.h;glow(px,py,(1.5+q.s*2.5)*K,'150,255,190',.9*(1-im))}
        for(let i=0;i<70;i++){const q=TN[i],r1=W*(.1+.45*eo(im)*q.k),rs=r1*.55,ca=Math.cos(q.a),sa=Math.sin(q.a);streak(v=>[tx+ca*lerp(rs,r1,v),ty+sa*lerp(rs,r1,v)*.3],0,1,4,140,82,.8*(1-im),.8*K)}
        shk=W*.018*(1-k0)}
      else if(t>1&&p<1)shk=W*.004;
      return t<4.3}

    /* ============ THÔN PHỆ : hố đen nuốt chửng, lỗ đen vũ trụ ============ */
    const DB=[],DS=[];for(let i=0;i<240;i++)DB.push({a:R()*TAU,r:.22+R()*.3,v:.7+R()*.6,s:R(),d:.8+R()*.4});
    for(let i=0;i<380;i++)DS.push({a:R()*TAU,r:R(),j:R()});
    function thonPhe(t){
      const gx=TG.x*W,gy=TG.y*H,hH=W*.13,cx=gx,cy=gy-hH,g1=eo(t),dy=ei((t-3.1)/.7),sz=g1*(1-.92*dy);
      const R0=W*.055*sz,Rd=W*.22*sz,aA=t>4.3?1-cl((t-4.3)/.5):1,GC='70,255,150';
      ctx.globalCompositeOperation='source-over';
      const va=.6*cl(t/1.2)*(t<3.3?1:1-cl((t-3.3)/.8))*aA,vg=ctx.createRadialGradient(cx,gy,W*.1,cx,gy,Math.max(W,H)*.8);
      vg.addColorStop(0,'rgba(0,10,5,0)');vg.addColorStop(1,`rgba(0,6,3,${va})`);ctx.fillStyle=vg;ctx.fillRect(0,0,W,H);
      ctx.save();ctx.translate(gx,gy);ctx.scale(1,.3);const fR=W*.4*g1*(1-.6*dy)+1,fg=ctx.createRadialGradient(0,0,0,0,0,fR);
      fg.addColorStop(0,`rgba(0,0,0,${.9*aA})`);fg.addColorStop(.6,`rgba(0,24,12,${.5*aA})`);fg.addColorStop(1,'rgba(0,0,0,0)');ctx.fillStyle=fg;ctx.beginPath();ctx.arc(0,0,fR,0,TAU);ctx.fill();ctx.restore();
      ctx.globalCompositeOperation='lighter';
      for(let j=0;j<2;j++){const r=W*(.42-.16*j)*g1*(1-.6*dy);ell(gx,gy,r,r*.3,GC,(.16-.05*j)*aA,1.2*K)}
      // tia sáng bị hút xoáy vào: vệt dài, mảnh dần ở đuôi, sáng dần về tâm
      if(t>.4&&t<3.5){const aD=cl((t-.4)/.4)*(1-cl((t-3.1)/.4));
        const P=(p,u)=>{const rad=p.r*W*Math.pow(1-u,1.6)+R0*.6,th=p.a+Math.pow(u,1.3)*7*p.d;return[gx+Math.cos(th)*rad,gy+Math.sin(th)*rad*.3-Math.pow(u,2.2)*hH]};
        for(const p of DB){const u=fr(p.s+(t-.4)*.2*p.v);if(u<.03)continue;
          streak(v=>P(p,v),Math.max(0,u-.15),u,7,150-u*20,58+u*38,aD*(.3+.7*u),(.8+u*1.8)*K)}}
      if(sz>.02){
        glow(cx,cy,R0*5,GC,.28*aA);
        const rmin=R0*1.5,pos=p=>{const w=2.4*Math.pow(1.6/(.5+p.r*1.5),1.5),th=p.a+t*w,r=rmin+(Rd-rmin)*p.r;return{th,r,s:Math.sin(th),c:Math.cos(th)}};
        const draw=far=>{for(const p of DS){const o=pos(p);if((o.s<0)!==far)continue;const b=Math.pow(1-p.r,.8),al=aA*(.35+.65*(.5-.5*o.c))*(.45+.55*b),hue=125+b*35,l=40+b*45,lw=(1+b*1.4)*K;
          streak(th=>[cx+Math.cos(th)*o.r,cy+Math.sin(th)*o.r*.27],o.th-.55,o.th,6,hue,l,al,lw);
          if(far){const rho=R0*(1.15+p.r*.9);streak(th=>[cx+Math.cos(th)*rho,cy-Math.abs(Math.sin(th))*rho*1.05],o.th-.4,o.th,5,hue+5,l+10,al*.6,lw*.8)}}};
        draw(true);
        ctx.globalCompositeOperation='source-over';ctx.fillStyle='#000';ctx.beginPath();ctx.arc(cx,cy,R0,0,TAU);ctx.fill();
        ctx.globalCompositeOperation='lighter';ell(cx,cy,R0*1.05,R0*1.05,'200,255,220',.95*aA,2.5*K);ell(cx,cy,R0*1.18,R0*1.18,GC,.5*aA,1.5*K);
        draw(false);glow(cx,cy,R0*1.6,'190,255,215',.2*aA);
      }
      if(t>3.7){const k=cl((t-3.7)/1),r=W*.62*eo(k);glow(cx,cy,W*.5*k+1,'190,255,215',.9*(1-k)*(1-k));
        ell(gx,gy,r,r*.3,'120,255,170',1-k,(4*(1-k)+.8)*K);ell(gx,gy,r*.7,r*.21,GC,(1-k)*.6,2*K)}
      shk=(t>3&&t<3.9)?W*.012*cl(1-Math.abs(t-3.7)/.7):0;
      return t<4.8}

    /* ============ TẤT SÁT : Long Quy Trấn Địa ============ */
    const CR=[];for(let i=0;i<16;i++)CR.push({a:i*TAU/16+hs(i)*.3,l:.28+.3*hs(i+5),sd:i*13});
    function shell(cx,cy,rx,ry,t,A){
      const g=ctx.createRadialGradient(cx,cy-ry*.3,0,cx,cy,rx);g.addColorStop(0,`rgba(90,255,170,${.3*A})`);g.addColorStop(.7,`rgba(20,120,70,${.2*A})`);g.addColorStop(1,`rgba(120,255,190,${.45*A})`);
      ctx.save();ctx.beginPath();ctx.ellipse(cx,cy,rx,ry,0,0,TAU);ctx.fillStyle=g;ctx.fill();ctx.clip();
      const hr=.2,dx=hr*1.732,dy=hr*1.5;
      for(let j=-6;j<=6;j++)for(let i=-6;i<=6;i++){const u=i*dx+(j&1?dx/2:0),v=j*dy,d=u*u+v*v;if(d>1)continue;const k=.3+.7*Math.sqrt(1-d),pl=.6+.4*Math.sin(t*3+i+j);
        ctx.beginPath();for(let a=0;a<6;a++){const th=a*Math.PI/3+Math.PI/6,px=cx+(u+Math.cos(th)*hr*k*.98)*rx,py=cy+(v+Math.sin(th)*hr*k*.98)*ry;a?ctx.lineTo(px,py):ctx.moveTo(px,py)}
        ctx.closePath();ctx.strokeStyle=((i+j+8)%5==0)?`rgba(255,226,140,${.85*A*pl})`:`rgba(170,255,210,${.55*A*pl})`;ctx.lineWidth=1.3*K;ctx.stroke()}
      ctx.restore();ell(cx,cy,rx,ry,'190,255,215',.9*A,2.5*K);ell(cx,cy,rx*1.04,ry*1.06,'60,255,150',.4*A,5*K);ell(cx,cy,rx*1.09,ry*1.12,'255,226,140',.7*A,1.6*K);ell(cx,cy,rx*1.3,ry*1.3,'255,226,140',.35*A,K);glow(cx,cy,rx*1.2,'60,255,150',.18*A)}
    function dragon(cx,cy,rx,ry,t,A,ph){
      const f=u=>{const a=ph+u*9-t*2.2,s=.9+.35*Math.sin(u*7+t);return[cx+Math.cos(a)*rx*s,cy+Math.sin(a)*ry*s-u*ry*.9+ry*.4]};
      streak(f,0,1,50,140,68,.9*A,6*K);const h=f(1),h2=f(.97),an=Math.atan2(h[1]-h2[1],h[0]-h2[0]);
      glow(h[0],h[1],W*.05,'255,240,190',.7*A);for(let i=0;i<14;i++){const p2=f(fr(i/14+t*.25));glow(p2[0],p2[1],3*K,'255,226,140',.9*A)}ctx.strokeStyle=`rgba(230,255,240,${.9*A})`;ctx.lineWidth=1.8*K;
      for(const s of[-.6,.6]){ctx.beginPath();ctx.moveTo(h[0],h[1]);ctx.lineTo(h[0]+Math.cos(an+s)*16*K,h[1]+Math.sin(an+s)*16*K);ctx.stroke()}}
    function bagua(x,y,r,t,A){for(let i=0;i<8;i++){const a=i*TAU/8+t*.15,w=.1;
      for(let b=0;b<3;b++){const rr=r*(.9+b*.07);ctx.strokeStyle=`rgba(255,226,140,${.9*A})`;ctx.lineWidth=2.2*K;ctx.beginPath();
        if(hs(i*3+b)>.5)ctx.ellipse(x,y,rr,rr*.3,0,a-w,a+w);else{ctx.ellipse(x,y,rr,rr*.3,0,a-w,a-.025);ctx.moveTo(x+Math.cos(a+.025)*rr,y+Math.sin(a+.025)*rr*.3);ctx.ellipse(x,y,rr,rr*.3,0,a+.025,a+w)}ctx.stroke()}}
      ell(x,y,r*.84,r*.252,'255,226,140',.55*A,1.2*K);ell(x,y,r*1.2,r*.36,'255,226,140',.5*A,1.2*K)}
    function rays(x,y,L,t,A,n){for(let i=0;i<n;i++){const a=i*TAU/n+t*.12,w=.035+.02*hs(i),g=ctx.createLinearGradient(x,y,x+Math.cos(a)*L,y+Math.sin(a)*L);
      g.addColorStop(0,`rgba(255,240,180,${.35*A})`);g.addColorStop(1,'rgba(255,240,180,0)');ctx.fillStyle=g;ctx.beginPath();ctx.moveTo(x,y);ctx.lineTo(x+Math.cos(a-w)*L,y+Math.sin(a-w)*L);ctx.lineTo(x+Math.cos(a+w)*L,y+Math.sin(a+w)*L);ctx.closePath();ctx.fill()}}
    function lotus(x,y,L,open,A,n,rot){for(let i=0;i<n;i++){const a=i*TAU/n+rot,c=Math.cos(a),s=Math.sin(a),pc=-s,ps=c,w=L*.16;
      const P=(d,wd,lift)=>[x+c*d+pc*wd,y+(s*d+ps*wd)*.3-lift],p0=P(0,0,0);
      ctx.beginPath();ctx.moveTo(p0[0],p0[1]);let c1=P(L*.35,w*1.6,L*.35*open),c2=P(L*.85,w,L*.55*open);const e=P(L,0,L*.45*open);
      ctx.bezierCurveTo(c1[0],c1[1],c2[0],c2[1],e[0],e[1]);c1=P(L*.85,-w,L*.55*open);c2=P(L*.35,-w*1.6,L*.35*open);ctx.bezierCurveTo(c1[0],c1[1],c2[0],c2[1],p0[0],p0[1]);
      const g=ctx.createLinearGradient(p0[0],p0[1],e[0],e[1]);g.addColorStop(0,`rgba(255,240,190,${.5*A})`);g.addColorStop(1,`rgba(60,255,150,${.08*A})`);ctx.fillStyle=g;ctx.fill();
      ctx.strokeStyle=`rgba(255,230,150,${.85*A})`;ctx.lineWidth=1.3*K;ctx.stroke()}}
    function tatSat(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,rx=W*.3,ry=W*.17;
      const fl=ei((t-1.2)/1.4),sc=lerp(.6,1,cl((t-1.2)/1.4)),cy=lerp(-W*.3,ty-ry*.55,fl);
      const sA=cl((t-1)/.4)*(t<3?1:1-cl((t-3)/.7)),vis=cl(t)*(t<3.5?1:1-cl((t-3.5)/1)),sealA=cl(t/.6)*(t<3?1:1-cl((t-3)/.8));
      ctx.globalCompositeOperation='source-over';
      const vg=ctx.createRadialGradient(tx,ty,W*.1,tx,ty,Math.max(W,H)*.8),va=.65*cl(t/.8)*(t<3.2?1:1-cl((t-3.2)/1.2));
      vg.addColorStop(0,'rgba(0,10,5,0)');vg.addColorStop(1,`rgba(0,6,3,${va})`);ctx.fillStyle=vg;ctx.fillRect(0,0,W,H);
      ctx.globalCompositeOperation='lighter';
      storm(t,.6*vis);
      if(t<2){const a=Math.sin(cl(t/2)*Math.PI);floorGlow(gx,gy,W*.22,'60,255,150',.4*a);rune(gx,gy,W*.18,t,'160,255,205',.9*a)}
      floorGlow(tx,ty,W*.42,'60,255,150',.35*sealA);rune(tx,ty,W*.36*eo(t),t,'120,255,180',.9*sealA);rune(tx,ty,W*.24*eo(t),-t*1.5,'190,255,215',.7*sealA);bagua(tx,ty,W*.3*eo(t),t,sealA);
      if(t<1.8)for(let i=0;i<100;i++){const q=TN[i],u=fr(q.s+t*.5),al=.8*Math.sin(u*Math.PI)*(1-cl((t-1.4)/.4));
        streak(v=>{const r=W*.5*(1-v)+W*.02,th=q.a+v*3;return[tx+Math.cos(th)*r,ty+Math.sin(th)*r*.3-v*W*.03]},Math.max(0,u-.15),u,5,145,72,al,1.4*K)}
      if(t>1.2&&t<2.7)for(let i=0;i<40;i++){const x=tx+(hs(i)-.5)*rx*1.8*sc;streak(v=>[x,lerp(cy-W*.6,cy-ry*sc,v)],0,1,6,140,75,.5*fl,1.2*K)}
      if(t>1&&t<3)for(let i=0;i<40;i++){const u=fr(hs(i+80)+t*.35);glow(tx+(hs(i+60)-.5)*rx*2.4+Math.sin(t*2+i)*8*K,u*ty*.9,2.2*K,'255,226,140',.7*Math.sin(u*Math.PI)*sA)}
      if(sA>0){rays(tx,cy,W*.75,t,sA*.8,18);shell(tx,cy,rx*sc,ry*sc,t,sA);dragon(tx,cy,rx*sc,ry*sc,t,sA*.9,0);dragon(tx,cy,rx*sc,ry*sc,t,sA*.9,Math.PI)}
      if(t>2.6){const kk=cl((t-2.6)/1.4),kf=cl((t-2.6)/.5),g=eo((t-2.6)/.6),ca=(t<4.2?1:1-cl((t-4.2)/1.2))*(.75+.25*Math.sin(t*8));
        for(const c of CR){const pts=[];for(let i=0;i<=12;i++){const f=i/12,a=c.a+(hs(c.sd+i)-.5)*.35*f,r=W*c.l*f*g;pts.push([tx+Math.cos(a)*r,ty+Math.sin(a)*r*.3])}
          for(const[lw,col,m]of[[5*K,'60,255,140',.2],[1.8*K,'150,255,200',.7],[.8*K,'255,255,255',1]]){ctx.strokeStyle=`rgba(${col},${ca*m})`;ctx.lineWidth=lw;ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1]));ctx.stroke()}}
        const beam=(px,py,h,bw,al)=>{const gr=ctx.createLinearGradient(0,py,0,py-h);gr.addColorStop(0,`rgba(255,244,205,${al})`);gr.addColorStop(1,'rgba(60,255,150,0)');ctx.fillStyle=gr;ctx.beginPath();ctx.moveTo(px-bw,py);ctx.lineTo(px+bw,py);ctx.lineTo(px+bw*.3,py-h);ctx.lineTo(px-bw*.3,py-h);ctx.closePath();ctx.fill()};
        const km=cl((t-2.6)/1.2);beam(tx,ty,ty,W*.12*(1-.5*km),.8*Math.pow(1-km,.7));
        for(let i=0;i<7;i++){const k=cl((t-2.7-i*.09)/1);if(k<=0||k>=1)continue;const a=i*TAU/7+.4,px=tx+Math.cos(a)*W*.24,py=ty+Math.sin(a)*W*.072;floorGlow(px,py,W*.08,'120,255,180',.6*(1-k));beam(px,py,W*.55*eo(k*3),W*.035*(1-.4*k),.85*(1-k))}
        for(let j=0;j<4;j++){const k=cl((t-2.6-j*.12)/1.2),r=W*.6*eo(k);ell(tx,ty,r,r*.3,'190,255,215',(1-k)*.9,(4*(1-k)+1)*K);ell(tx,ty,r*.9,r*.27,'60,220,130',(1-k)*.1,W*.04)}
        for(let i=0;i<100;i++){const q=TN[i],d=W*.45*q.k*eo(kk);glow(tx+Math.cos(q.a)*d,ty+Math.sin(q.a)*d*.3-Math.sin(kk*Math.PI)*W*.3*q.h,(2+q.s*3)*K,'150,255,190',.9*(1-kk))}
        if(t>2.8&&t<5.4)for(let i=0;i<80;i++){const q=TN[i+100],u=fr(q.s+(t-2.8)*.25*q.k),r=W*(.05+.3*q.h);glow(tx+Math.cos(q.a)*r+Math.sin(t*2+i)*6*K,ty+Math.sin(q.a)*r*.3-u*W*.5,2.2*K,i%3?'180,255,210':'255,226,140',Math.sin(u*Math.PI)*.8*(t<4.6?1:1-cl((t-4.6)/.8)))}
        rays(tx,ty-W*.08,W*.95,t*1.5,.9*(1-cl((t-2.6)/1.3)),26);if(t>2.8){const op=eo((t-2.8)/.9),la=t<4.2?1:1-cl((t-4.2)/1);lotus(tx,ty,W*.32,op,la,12,0);lotus(tx,ty,W*.21,op,la*.9,8,.39)}
        glow(tx,ty-W*.1,W*.9,'255,240,200',.8*Math.pow(1-kf,2));ctx.fillStyle=`rgba(150,255,190,${.3*Math.pow(1-kf,2)})`;ctx.fillRect(0,0,W,H);
        shk=W*.03*(1-cl((t-2.6)/.8))}
      else if(t>1.2)shk=W*.004*fl;
      if(t>.4&&t<3.2){const a=cl((t-.4)/.4)*(1-cl((t-2.6)/.6));ctx.save();ctx.textAlign='center';if('letterSpacing'in ctx)ctx.letterSpacing=(W*.015)+'px';ctx.font=`800 ${W*.12}px "Noto Serif","Times New Roman",serif`;ctx.globalAlpha=a;ctx.shadowColor='rgba(60,255,150,1)';ctx.shadowBlur=24*K;const tg=ctx.createLinearGradient(W*.25,0,W*.75,0);tg.addColorStop(0,'#fff2c0');tg.addColorStop(.5,'#ffd25e');tg.addColorStop(1,'#fff2c0');ctx.fillStyle=tg;ctx.fillText('TẤT SÁT',W/2,H*.13);ctx.font=`600 ${W*.032}px serif`;if('letterSpacing'in ctx)ctx.letterSpacing=(W*.02)+'px';ctx.shadowBlur=10*K;ctx.fillStyle='#c9ffe0';ctx.fillText('LONG QUY · TRẤN ĐỊA',W/2,H*.165);ctx.restore()}
      return t<5.8}


    const draw = [phongVan,thonPhe,tatSat][index];
    const duration = [4.3, 4.8, 5.8][index];
    return (progress) => {
      ctx.clearRect(0, 0, W, H);
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      ctx.lineCap = ctx.lineJoin = 'round';
      draw(Math.min(.9999, progress) * duration);
      ctx.restore();
    };
  }
  function hacDieu(layer, W, H, CA, TG, index) {
    const [, ctx] = canvasLayer(layer, W, H);
    if (!ctx) return null;
    const K = W / 390;
    let shk = 0;
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),ei=t=>cl(t)**2,fr=x=>x-Math.floor(x);

    function glow(x,y,r,c,a){if(r<=0)return;const g=ctx.createRadialGradient(x,y,0,x,y,r);g.addColorStop(0,`rgba(${c},${a})`);g.addColorStop(1,`rgba(${c},0)`);ctx.fillStyle=g;ctx.beginPath();ctx.arc(x,y,r,0,TAU);ctx.fill()}
    function ell(x,y,rx,ry,c,a,lw){ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=lw;ctx.beginPath();ctx.ellipse(x,y,rx,ry,0,0,TAU);ctx.stroke()}
    function floorGlow(x,y,r,c,a){ctx.save();ctx.translate(x,y);ctx.scale(1,.3);glow(0,0,r,c,a);ctx.restore()}
    function rune(x,y,r,t,c,a){ell(x,y,r,r*.3,c,a,2*K);ell(x,y,r*.82,r*.246,c,a*.6,K);ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=2*K;
      for(let i=0;i<12;i++){const th=t*1.5+i*TAU/12,co=Math.cos(th),s=Math.sin(th);ctx.beginPath();ctx.moveTo(x+co*r*.82,y+s*r*.246);ctx.lineTo(x+co*r*1.08,y+s*r*.324);ctx.stroke()}
      ctx.beginPath();for(let i=0;i<=3;i++){const th=-t*.8+i*TAU/3;ctx.lineTo(x+Math.cos(th)*r*.7,y+Math.sin(th)*r*.21)}ctx.stroke()}

    /* vệt sáng mượt: đuôi mảnh mờ dần -> đầu sáng, nối bo tròn */
    function streak(fn,u0,u1,n,hue,l,al,lw){let pr=fn(u0);
      for(let i=1;i<=n;i++){const f=i/n,pt=fn(lerp(u0,u1,f));
        ctx.strokeStyle=`hsla(${hue},100%,${l}%,${Math.min(1,al)*f*f})`;ctx.lineWidth=lw*(.2+.8*f);
        ctx.beginPath();ctx.moveTo(pr[0],pr[1]);ctx.lineTo(pt[0],pt[1]);ctx.stroke();pr=pt}}

    /* ============ HẮC ĐIÊU : 3 skill (lông vũ · bóng · bão tối) ============ */
    const PUR='175,120,255',VIO='110,60,200',LIL='232,218,255';
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    const TN=[];for(let i=0;i<300;i++)TN.push({h:R(),a:R()*TAU,k:.7+R()*.6,s:R()});
    function dark(cx,cy,a){ctx.save();ctx.globalCompositeOperation='source-over';const g=ctx.createRadialGradient(cx,cy,W*.08,cx,cy,Math.max(W,H)*.8);g.addColorStop(0,'rgba(10,0,24,0)');g.addColorStop(1,`rgba(10,0,24,${a})`);ctx.fillStyle=g;ctx.fillRect(0,0,W,H);ctx.restore()}
    function smoke(x,y,r,a){if(a<=0)return;ctx.save();ctx.globalCompositeOperation='source-over';const g=ctx.createRadialGradient(x,y,0,x,y,r);g.addColorStop(0,`rgba(14,6,30,${a})`);g.addColorStop(1,'rgba(14,6,30,0)');ctx.fillStyle=g;ctx.beginPath();ctx.arc(x,y,r,0,TAU);ctx.fill();ctx.restore()}
    /* lông vũ đen: gốc ở (x,y), mũi hướng theo ang, dài L */
    function feather(x,y,L,ang,A){if(A<=0)return;ctx.save();ctx.translate(x,y);ctx.rotate(ang);const w=L*.17;ctx.globalCompositeOperation='source-over';
      const g=ctx.createLinearGradient(0,0,L,0);g.addColorStop(0,`rgba(45,25,90,${.95*A})`);g.addColorStop(1,`rgba(8,3,20,${.95*A})`);
      ctx.beginPath();ctx.moveTo(0,0);ctx.bezierCurveTo(L*.25,-w*1.3,L*.7,-w*1.1,L,0);ctx.bezierCurveTo(L*.7,w*.9,L*.25,w*1.2,0,0);ctx.fillStyle=g;ctx.fill();
      ctx.globalCompositeOperation='lighter';ctx.strokeStyle=`rgba(${PUR},${.9*A})`;ctx.lineWidth=1.2*K;ctx.stroke();
      ctx.strokeStyle=`rgba(${LIL},${.65*A})`;ctx.lineWidth=K;ctx.beginPath();ctx.moveTo(-L*.1,0);ctx.lineTo(L*.95,0);
      for(let i=1;i<6;i++){const u=i/6*L;ctx.moveTo(u,0);ctx.lineTo(u+L*.1,-w*(1-i/7));ctx.moveTo(u,0);ctx.lineTo(u+L*.1,w*(1-i/7))}ctx.stroke();ctx.restore()}
    /* lá lông vũ mềm: gốc (x,y), hướng ang, dài L, rộng w */
    function plume(x,y,ang,L,w,c0,c1,A,rim){ctx.save();ctx.translate(x,y);ctx.rotate(ang);ctx.globalCompositeOperation='source-over';
      const g=ctx.createLinearGradient(0,0,L,0);g.addColorStop(0,`rgba(${c0},${.98*A})`);g.addColorStop(1,`rgba(${c1},${.95*A})`);
      ctx.beginPath();ctx.moveTo(0,0);ctx.bezierCurveTo(L*.3,-w,L*.75,-w*.9,L,0);ctx.bezierCurveTo(L*.75,w*.7,L*.3,w,0,0);ctx.fillStyle=g;ctx.fill();
      if(rim){ctx.globalCompositeOperation='lighter';ctx.strokeStyle=`rgba(${PUR},${.3*A})`;ctx.lineWidth=.8*K;ctx.stroke();
        ctx.strokeStyle=`rgba(${LIL},${.2*A})`;ctx.lineWidth=.6*K;ctx.beginPath();ctx.moveTo(L*.05,0);ctx.lineTo(L*.96,0);
        for(let i=1;i<6;i++){const u=i/6*L,v=w*.8*Math.sin(i/6*Math.PI*.9);ctx.moveTo(u,0);ctx.lineTo(u+L*.13,-v);ctx.moveTo(u,w*.05);ctx.lineTo(u+L*.13,v*.8)}ctx.stroke()}ctx.restore()}
    /* đại bàng đen: nhát đập xuống nhanh – nhấc lên chậm, lông đầu cánh trễ nhịp và xòe/khép theo nhịp, thân chao nhẹ, đuôi lái.
       fold 0..1: khép cánh ra sau khi bổ nhào · claw 0..1: duỗi móng vuốt */
    function eagle(cx,cy,s,flap,rot,A,fold=0,claw=0){if(A<=0)return;
      const sk=x=>Math.sin(x+.5*Math.sin(x)),fk=1-fold*.75,al=sk(flap)*.9*fk,sw=Math.sin(flap*.5),C0='12,8,26',C1='58,40,104',D0='28,18,56',D1='100,72,168';
      ctx.save();ctx.translate(cx,cy-sk(flap)*s*.045);ctx.rotate(rot+sw*.035*(1-fold));
      for(let i=0;i<7;i++){const a=Math.PI/2+(i-3)*.17*(1.3-.3*fold)+sw*.1;plume(0,s*.4,a,s*(.62-.04*Math.abs(i-3)),s*.07,C0,C1,A,1)}
      for(const d of[-1,1]){
        const J=(x,y,l)=>{const aj=al*(.35+.65*l);return[d*x*s*Math.cos(aj)*(1-.38*fold),(y+Math.sin(aj)*x*.28+fold*x*.8)*s]};
        const S=J(.14,-.04,0),E=J(.6,-.2,.3),Wr=J(1,-.3,.65),at=u=>u<.5?[lerp(S[0],E[0],u*2),lerp(S[1],E[1],u*2)]:[lerp(E[0],Wr[0],u*2-1),lerp(E[1],Wr[1],u*2-1)];
        const sec=(u,th)=>Math.atan2(Math.cos(th),d*Math.sin(th));
        for(let i=7;i>=0;i--){const u=.12+i/7*.88,b=at(u),lg=sk(flap-.25-u*.5)*.9*fk;plume(b[0],b[1],sec(u,.3+lg*.12*u),s*(.46-.07*Math.abs(u-.4)),s*.075,C0,C1,A,1)}
        for(let i=8;i>=0;i--){const t=i/8,lg=sk(flap-.5-t*.8)*.9*fk,ph=lerp(-.35,1.25*(1+.1*al),t)+lg*.34*t-fold*.45*t;plume(Wr[0],Wr[1],Math.atan2(Math.sin(ph),d*Math.cos(ph)),s*(.52+.14*Math.sin((i+1.2)/10*Math.PI))*(1+.04*lg),s*.065,C0,C1,A,1)}
        ctx.globalCompositeOperation='source-over';ctx.lineCap='round';ctx.lineJoin='round';ctx.strokeStyle=`rgba(20,12,40,${.98*A})`;ctx.lineWidth=s*.12;ctx.beginPath();ctx.moveTo(S[0],S[1]);ctx.quadraticCurveTo(E[0],E[1]-s*.02,Wr[0],Wr[1]);ctx.stroke();
        for(let i=0;i<7;i++){const u=.08+i/6*.82,b=at(u),lg=sk(flap-.2-u*.4)*.9*fk;plume(b[0],b[1],sec(u,.34+lg*.1*u),s*.21,s*.06,D0,D1,A,1)}
        ctx.globalCompositeOperation='lighter';ctx.strokeStyle=`rgba(${PUR},${.35*A})`;ctx.lineWidth=K;ctx.beginPath();ctx.moveTo(S[0],S[1]-s*.05);ctx.quadraticCurveTo(E[0],E[1]-s*.07,Wr[0],Wr[1]-s*.05);ctx.stroke()}
      ctx.globalCompositeOperation='source-over';
      const bg=ctx.createRadialGradient(-s*.05,-s*.02,0,0,s*.1,s*.34);bg.addColorStop(0,`rgba(84,60,142,${A})`);bg.addColorStop(1,`rgba(14,9,30,${A})`);
      ctx.beginPath();ctx.moveTo(0,-s*.3);ctx.bezierCurveTo(s*.21,-s*.2,s*.2,s*.3,0,s*.5);ctx.bezierCurveTo(-s*.2,s*.3,-s*.21,-s*.2,0,-s*.3);ctx.fillStyle=bg;ctx.fill();
      /* lông ngực xếp vảy */
      for(let r=0;r<4;r++)for(let i=0;i<5-(r>>1);i++){const n=5-(r>>1),x=(i-(n-1)/2)*s*.065,y=-s*.12+r*s*.1;plume(x,y,Math.PI/2+(i-(n-1)/2)*.12,s*.13,s*.045,D0,D1,A*.9,1)}
      /* ruff cổ */
      for(let i=0;i<7;i++){const a=-Math.PI/2+(i-3)*.42;plume(Math.cos(a)*s*.07,-s*.22+Math.sin(a)*s*.03,a+Math.PI/2*Math.sign(i-3)*.2+Math.PI*.5*(i<3?-1:i>3?1:0)*0+(i-3)*.35+Math.PI/2*0,s*.12,s*.04,D0,D1,A*.9,0)}
      ctx.beginPath();ctx.ellipse(0,-s*.3,s*.1,s*.12,0,0,TAU);ctx.fillStyle=`rgba(40,26,76,${A})`;ctx.fill();
      ctx.fillStyle=`rgba(10,5,22,${A})`;for(const d of[-1,1]){ctx.beginPath();ctx.moveTo(d*s*.015,-s*.35);ctx.lineTo(d*s*.095,-s*.345);ctx.lineTo(d*s*.085,-s*.31);ctx.closePath();ctx.fill()}
      const bk=ctx.createLinearGradient(0,-s*.5,0,-s*.33);bk.addColorStop(0,`rgba(255,214,110,${A})`);bk.addColorStop(1,`rgba(160,105,30,${A})`);
      ctx.beginPath();ctx.moveTo(-s*.045,-s*.34);ctx.bezierCurveTo(-s*.05,-s*.46,0,-s*.54,s*.02,-s*.45);ctx.bezierCurveTo(s*.01,-s*.43,s*.04,-s*.4,s*.045,-s*.34);ctx.closePath();ctx.fillStyle=bk;ctx.fill();
      ctx.globalCompositeOperation='lighter';ctx.strokeStyle=`rgba(${PUR},${.3*A})`;ctx.lineWidth=K;ctx.beginPath();ctx.moveTo(0,-s*.28);ctx.bezierCurveTo(s*.2,-s*.18,s*.19,s*.28,0,s*.48);ctx.stroke();
      for(const d of[-1,1]){glow(d*s*.058,-s*.32,s*.07,'255,190,70',.9*A);ctx.fillStyle=`rgba(255,235,170,${A})`;ctx.beginPath();ctx.arc(d*s*.058,-s*.32,s*.016,0,TAU);ctx.fill()}
      if(claw>.05){ctx.lineCap='round';for(const d of[-1,1]){const fx=d*s*.13,fy=s*.12-s*.5*claw;ctx.globalCompositeOperation='source-over';ctx.strokeStyle=`rgba(22,14,44,${A})`;ctx.lineWidth=s*.07;ctx.beginPath();ctx.moveTo(d*s*.1,s*.32);ctx.lineTo(fx,fy);ctx.stroke();
        ctx.strokeStyle=`rgba(235,230,245,${A*claw})`;ctx.lineWidth=1.8*K;for(let i=-1;i<=1;i++){ctx.beginPath();ctx.moveTo(fx,fy);ctx.quadraticCurveTo(fx+i*s*.05,fy-s*.08,fx+i*s*.075+d*s*.01,fy-s*.15*claw);ctx.stroke()}}}
      ctx.restore()}
    function bolt(x0,y0,x1,y1,sd,A){if(A<=0)return;const n=9,pts=[[x0,y0]];for(let i=1;i<n;i++){const u=i/n;pts.push([lerp(x0,x1,u)+(hs(sd+i)-.5)*W*.09*Math.sin(u*Math.PI),lerp(y0,y1,u)])}pts.push([x1,y1]);
      for(const[lw,c,m]of[[5*K,PUR,.35],[1.6*K,LIL,1]]){ctx.strokeStyle=`rgba(${c},${A*m})`;ctx.lineWidth=lw;ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1]));ctx.stroke()}}
    function slash(P0,P1,P2,pr,fa){const f=u=>{const m=1-u;return[m*m*P0[0]+2*m*u*P1[0]+u*u*P2[0],m*m*P0[1]+2*m*u*P1[1]+u*u*P2[1]]};
      ctx.save();ctx.globalCompositeOperation='source-over';ctx.strokeStyle=`rgba(8,0,20,${.85*fa})`;ctx.lineWidth=8*K;ctx.beginPath();for(let i=0;i<=14;i++){const p=f(pr*i/14);i?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1])}ctx.stroke();ctx.restore();
      streak(f,0,pr,14,275,72,fa,3.6*K);streak(f,0,pr,14,290,95,fa,1.1*K)}

    /* ---------- 1. HẮC VŨ LIÊN XẠ : loạt lông vũ đen xé gió cắm xuống mục tiêu ---------- */
    function hacVu(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,vis=cl(t*2)*(t<3.4?1:1-cl((t-3.4)/.5));dark(tx,ty,.5*vis);
      if(t<1.3){const a=Math.sin(cl(t/1.3)*Math.PI);floorGlow(gx,gy,W*.2,PUR,.5*a);rune(gx,gy,W*.15*(.6+cl(t/.6)*.4),t,PUR,.9*a);
        for(let i=0;i<30;i++){const q=TN[i],u=fr(q.s+t*.9);streak(v=>{const r=W*.22*(1-v);return[gx+Math.cos(q.a+v*3)*r,gy+Math.sin(q.a+v*3)*r*.3-v*W*.05]},Math.max(0,u-.15),u,4,270,80,.8*a,1.2*K)}}
      const L=W*.1;
      for(let i=0;i<14;i++){const t0=.7+i*.1,age=(t-t0)/.55;if(age<0)continue;
        const sx=gx+(hs(i)-.5)*W*.05,sy=gy-W*.06-hs(i+3)*W*.1,ex=tx+(hs(i+9)-.5)*W*.14,ey=ty+(hs(i+13)-.5)*W*.05,arc=-W*.25-hs(i+20)*W*.15,pos=u=>[lerp(sx,ex,u),lerp(sy,ey,u)+arc*Math.sin(u*Math.PI)];
        if(age<1){const p=pos(age),pp=pos(Math.max(0,age-.03)),ang=Math.atan2(p[1]-pp[1],p[0]-pp[0]);streak(pos,Math.max(0,age-.35),age,10,270,78,.9*vis,2*K);feather(p[0]-Math.cos(ang)*L,p[1]-Math.sin(ang)*L,L,ang,vis)}
        else{const ang=1.1+hs(i)*.7,A=1-cl((age-1.8)/1);feather(ex-Math.cos(ang)*L,ey-Math.sin(ang)*L,L,ang,A*vis);
          if(age<1.35){const kk=(age-1)/.35;glow(ex,ey,W*.07,PUR,.8*(1-kk));ell(ex,ey,W*.08*kk,W*.025*kk,PUR,.8*(1-kk),1.5*K);shk=Math.max(shk,W*.004*(1-kk))}}}
      if(t>1.5){const k=cl((t-1.5)/1.6),A=1-cl((t-2.8)/.6);for(let i=0;i<5;i++)smoke(tx+(hs(i)-.5)*W*.2,ty-W*.04-W*.12*eo(k)*(.4+hs(i+2)),W*.13,.5*A*(1-k*.5))}
      if(t>2.1){const k=cl((t-2.1)/1),fa=1-cl((t-2.8)/.6),r=W*.42*eo(k);ell(tx,ty,r,r*.3,PUR,(1-k)*.9*fa,(3*(1-k)+.8)*K);ell(tx,ty,r*.7,r*.21,LIL,(1-k)*.6*fa,2*K);floorGlow(tx,ty,W*.22,VIO,.5*fa);
        for(let i=0;i<10;i++){const a=i*TAU/10,d=W*.3*eo(k)*(.5+hs(i)*.5);feather(tx+Math.cos(a)*d*.4,ty+Math.sin(a)*d*.12-eo(k)*W*.08,W*.06,a+k*3,(1-k)*fa)}}
      return t<3.9}

    /* ---------- 2. ĐIÊU ẢNH PHI TRẢO : đại bàng bóng đêm bổ nhào, ba vuốt xé toạc ---------- */
    function dieuAnh(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,vis=cl(t*2)*(t<3.3?1:1-cl((t-3.3)/.5));dark(tx,ty,.55*vis);
      if(t<1.2){const a=Math.sin(cl(t/1.2)*Math.PI);floorGlow(gx,gy,W*.2,VIO,.6*a);rune(gx,gy,W*.15,t,PUR,.9*a);smoke(gx,gy-W*.04,W*.18,.6*a)}
      const pos=u=>[lerp(W*.02,tx,u)+Math.sin(u*Math.PI)*W*.12,lerp(-H*.04,ty-W*.07,u*u)],rot=u=>{const a=pos(u),b=pos(Math.min(1,u+.02));return Math.atan2(b[0]-a[0],-(b[1]-a[1]))};
      if(t>.7&&t<1.95){const u0=cl((t-.7)/1.1),u=lerp(u0,u0*u0,.5),fa=t<1.8?1:1-cl((t-1.8)/.15);
        for(let j=3;j>=1;j--){const v=Math.max(0,u-j*.06),p=pos(v);eagle(p[0],p[1],W*(.1+.16*v),t*7,rot(v),.2*(1-j/4)*fa,cl((v-.3)/.4),cl((v-.6)/.35))}
        const p=pos(u);streak(pos,Math.max(0,u-.4),u,14,275,75,.8*fa,3*K);glow(p[0],p[1],W*.14,PUR,.3*fa);eagle(p[0],p[1],W*(.1+.16*u),t*7,rot(u),fa,cl((u-.3)/.4),cl((u-.6)/.35))}
      for(let k=0;k<3;k++){const age=t-(1.8+k*.14);if(age<0||age>1)continue;const pr=eo(age/.18),fa=1-cl((age-.18)/.7),o=k*W*.045;
        slash([tx-W*.17+o,ty-W*.2],[tx-W*.02+o,ty-W*.14],[tx+W*.12+o,ty],pr,fa);
        if(age<.5)for(let i=0;i<12;i++){const a=hs(k*20+i)*TAU,d=W*.2*eo(age/.5)*(.3+hs(k*7+i));glow(tx+Math.cos(a)*d,ty-W*.08+Math.sin(a)*d*.6,(1.5+hs(i)*2)*K,PUR,.9*(1-age/.5))}
        if(age<.12)shk=W*.008}
      if(t>1.8){const k=cl((t-1.8)/1.3),A=1-k;for(let i=0;i<10;i++){const a=hs(i)*TAU,d=W*.45*eo(k)*(.4+hs(i+5)*.6);feather(tx+Math.cos(a)*d*.5,ty-W*.05+Math.sin(a)*d*.2-eo(k)*W*.1,W*.08,a+k*3,A)}
        const r=W*.4*eo(k);ell(tx,ty,r,r*.3,PUR,A*.9,(3*A+.8)*K);for(let i=0;i<4;i++)smoke(tx+(hs(i)-.5)*W*.16,ty-W*.05-W*.1*eo(k),W*.13,.5*A)}
      return t<4.0}

    /* ---------- 3. HẮC ĐIÊU GIÁNG THẾ : bão tối, đại bàng khổng lồ lao xuống nổ tung ---------- */
    function hacDieu(t){
      const tx=TG.x*W,ty=TG.y*H,vis=cl(t/.7)*(t<5.4?1:1-cl((t-5.4)/.8));dark(tx,ty,.78*vis);
      for(let i=0;i<7;i++)smoke(W*(.1+i*.13)+Math.sin(t*.5+i)*W*.03,H*.07+hs(i)*H*.06,W*.28,.5*vis);
      for(const bt of[1.1,1.7,2.3])if(t>bt&&t<bt+.18)bolt(W*(.2+hs(bt)*.6),0,W*(.3+hs(bt+1)*.4),H*.4,bt*10,1-(t-bt)/.18);
      const ra=.8*vis*(t<3.4?1:1-cl((t-3.4)/.5));floorGlow(tx,ty,W*.4,VIO,.35*ra);rune(tx,ty,W*.34*eo(t/1.2),t*.6,PUR,ra);
      if(t>1.3&&t<3.5){const k=cl((t-1.3)/1.9),a=cl((t-1.3)/.4)*(1-cl((t-3.2)/.3)),L=W*.07;
        for(let i=0;i<18;i++){const th=t*3.2+i*TAU/18,rr=W*.34*(1-eo(k))+W*.04+hs(i)*W*.04,px=tx+Math.cos(th)*rr,py=ty+Math.sin(th)*rr*.3-hs(i+2)*W*.2*Math.sin(k*Math.PI)-W*.02,ang=Math.atan2(Math.cos(th)*.3,-Math.sin(th));
          feather(px-Math.cos(ang)*L,py-Math.sin(ang)*L,L,ang,a)}}
      const ea=cl((t-1)/.6);
      if(t>1&&t<3.5){const dv=eo((t-2.9)/.5),S=W*.36*(1-.6*dv),ex=lerp(W*.5,tx,dv),ey=lerp(H*.2,ty-W*.12,dv)+Math.sin(t*1.5)*W*.01;glow(ex,ey,S*1.4,VIO,.25*ea);eagle(ex,ey,S,t*2.1,dv*Math.PI+Math.sin(t*1.3)*.05*(1-dv),ea,dv,dv)}
      if(t>3.4){const k=cl((t-3.4)/1.2),A=1-k;glow(tx,ty-W*.08,W,LIL,.8*Math.pow(1-cl((t-3.4)/.5),2));
        for(let j=0;j<3;j++){const kk=cl((t-3.4-j*.12)/1.1),r=W*.6*eo(kk);ell(tx,ty,r,r*.3,PUR,(1-kk)*.9,(4*(1-kk)+.8)*K)}
        for(let i=0;i<8;i++){const u=cl((t-3.4-i*.05)/1.3);smoke(tx+(hs(i)-.5)*W*.14,ty-W*.4*eo(u),W*.14,.6*(1-u))}
        for(let i=0;i<20;i++){const a=i*TAU/20+.2,d=W*.5*eo(k)*(.5+hs(i)*.5);feather(tx+Math.cos(a)*d*.5,ty+Math.sin(a)*d*.2-eo(k)*W*.15*(.5+hs(i+3)),W*.08,a+eo(k)*3,A)}
        for(let i=0;i<4;i++){const bt=3.4+i*.12;if(t>bt&&t<bt+.12)bolt(tx+(hs(i)-.5)*W*.5,0,tx+(hs(i+5)-.5)*W*.1,ty,i*7,1-(t-bt)/.12)}
        for(let i=0;i<100;i++){const q=TN[i],d=W*.5*q.k*eo(k);glow(tx+Math.cos(q.a)*d,ty+Math.sin(q.a)*d*.3-Math.sin(k*Math.PI)*W*.25*q.h,(1.5+q.s*2)*K,PUR,.9*(1-k))}
        shk=W*.025*(1-cl((t-3.4)/.7))}
      if(t>4.4)for(let i=0;i<14;i++){const u=fr(hs(i+3)+(t-4.4)*.25);feather(tx+(hs(i)-.5)*W*.9,ty-H*.25+u*H*.45,W*.05,1.2+hs(i)*1.5+t,Math.sin(u*Math.PI)*.7*(1-cl((t-5.4)/1)))}
      if(t>.8&&t<3.2){const a=cl((t-.8)/.4)*(1-cl((t-2.6)/.6));ctx.save();ctx.textAlign='center';if('letterSpacing'in ctx)ctx.letterSpacing=(W*.01)+'px';ctx.font=`800 ${W*.052}px "Noto Serif","Times New Roman",serif`;ctx.globalAlpha=a;ctx.shadowColor='rgba(170,110,255,1)';ctx.shadowBlur=22*K;
        const g=ctx.createLinearGradient(W*.15,0,W*.85,0);g.addColorStop(0,'#e4d4ff');g.addColorStop(.5,'#ffffff');g.addColorStop(1,'#b79cff');ctx.fillStyle=g;ctx.fillText('HẮC ĐIÊU GIÁNG THẾ',W/2,H*.07);ctx.restore()}
      return t<6.4}


    const draw = [hacVu,dieuAnh,hacDieu][index];
    const duration = [3.9, 4.0, 6.4][index];
    return (progress) => {
      ctx.clearRect(0, 0, W, H);
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      ctx.lineCap = ctx.lineJoin = 'round';
      draw(Math.min(.9999, progress) * duration);
      ctx.restore();
    };
  }
  function baoTuyet(layer, W, H, CA, TG, index) {
    const [, ctx] = canvasLayer(layer, W, H);
    if (!ctx) return null;
    const K = W / 390;
    let shk = 0;
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),ei=t=>cl(t)**2,fr=x=>x-Math.floor(x);

    function glow(x,y,r,c,a){if(r<=0)return;const g=ctx.createRadialGradient(x,y,0,x,y,r);g.addColorStop(0,`rgba(${c},${a})`);g.addColorStop(1,`rgba(${c},0)`);ctx.fillStyle=g;ctx.beginPath();ctx.arc(x,y,r,0,TAU);ctx.fill()}
    function ell(x,y,rx,ry,c,a,lw){ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=lw;ctx.beginPath();ctx.ellipse(x,y,rx,ry,0,0,TAU);ctx.stroke()}
    function floorGlow(x,y,r,c,a){ctx.save();ctx.translate(x,y);ctx.scale(1,.3);glow(0,0,r,c,a);ctx.restore()}
    function rune(x,y,r,t,c,a){ell(x,y,r,r*.3,c,a,2*K);ell(x,y,r*.82,r*.246,c,a*.6,K);ctx.strokeStyle=`rgba(${c},${a})`;ctx.lineWidth=2*K;
      for(let i=0;i<12;i++){const th=t*1.5+i*TAU/12,co=Math.cos(th),s=Math.sin(th);ctx.beginPath();ctx.moveTo(x+co*r*.82,y+s*r*.246);ctx.lineTo(x+co*r*1.08,y+s*r*.324);ctx.stroke()}
      ctx.beginPath();for(let i=0;i<=3;i++){const th=-t*.8+i*TAU/3;ctx.lineTo(x+Math.cos(th)*r*.7,y+Math.sin(th)*r*.21)}ctx.stroke()}

    /* vệt sáng mượt: đuôi mảnh mờ dần -> đầu sáng, nối bo tròn */
    function streak(fn,u0,u1,n,hue,l,al,lw){let pr=fn(u0);
      for(let i=1;i<=n;i++){const f=i/n,pt=fn(lerp(u0,u1,f));
        ctx.strokeStyle=`hsla(${hue},100%,${l}%,${Math.min(1,al)*f*f})`;ctx.lineWidth=lw*(.2+.8*f);
        ctx.beginPath();ctx.moveTo(pr[0],pr[1]);ctx.lineTo(pt[0],pt[1]);ctx.stroke();pr=pt}}

    /* ============ BÁO TUYẾT : 3 skill mới (băng · tuyết · cực quang) ============ */
    const ICE='150,215,255',WHT='235,250,255';
    const TN=[];for(let i=0;i<900;i++)TN.push({h:R(),a:R()*TAU,k:.7+R()*.6,s:R()});
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    const SN=[];for(let i=0;i<220;i++)SN.push({x:R(),y:R(),z:R(),p:R()*TAU});
    function snow(t,A){for(const s of SN){const y=fr(s.y+t*(.04+.09*s.z))*H,x=fr(s.x+t*.012*(1+s.z)+Math.sin(t*.8+s.p)*.01)*W;glow(x,y,(1+s.z*2.2)*K,WHT,(.25+.5*s.z)*A)}}
    function flake(x,y,s,rot,A,lw,yk=1){ctx.strokeStyle=`rgba(${WHT},${A})`;ctx.lineWidth=lw;ctx.beginPath();
      for(let i=0;i<6;i++){const a=rot+i*Math.PI/3,c=Math.cos(a),sn=Math.sin(a);ctx.moveTo(x,y);ctx.lineTo(x+c*s,y+sn*s*yk);
        for(const f of[.5,.75]){const bx=x+c*s*f,by=y+sn*s*f*yk,l=s*.28;for(const d of[-.6,.6]){ctx.moveTo(bx,by);ctx.lineTo(bx+Math.cos(a+d)*l,by+Math.sin(a+d)*l*yk)}}}ctx.stroke()}
    function spike(x,y,w,h,A,lean=0,sub){if(A<=0||h<=0)return;
      if(!sub)w*=1.5;
      const sd=x*.131+w*977,r=i=>hs(sd+i*3.7);
      if(!sub&&h>W*.09){const d=r(9)>.5?1:-1;spike(x+d*w*1.1,y+w*.12,w*.6,h*.45*(.7+r(10)*.6),A*.95,-d*w*.5+lean*.3,1)}
      const Q=(u,v)=>[x+u*w+lean*v,y-v*h],BL=Q(-1,0),BR=Q(.95+.3*r(2),0),LK=Q(-.75+.35*r(5),.42+.25*r(6)),RM=Q(.6+.3*r(2),.3+.3*r(3)),T=Q((r(4)-.5)*.9,1),RB=[x+(-.2+.5*r(7))*w,y+w*.28],k=.45+.15*r(8),M=[RB[0]+(T[0]-RB[0])*k,RB[1]+(T[1]-RB[1])*k];
      const fs=[[[BL,LK,M,RB],'24,80,165','190,225,250',.92],[[LK,T,M],'190,232,255','245,253,255',.95],[[M,T,RM],'110,185,240','225,246,255',.88],[[RB,M,RM,BR],'40,115,200','150,210,248',.9]];
      const path=pts=>{ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1]));ctx.closePath()};
      const out=[BL,LK,T,RM,BR];
      ctx.save();ctx.globalCompositeOperation='source-over';
      ctx.beginPath();ctx.ellipse(x,y+w*.2,w*1.5,w*.5,0,0,TAU);ctx.fillStyle=`rgba(140,205,245,${.2*A})`;ctx.fill();
      for(const[pts,c0,c1,a]of fs){const g=ctx.createLinearGradient(0,y,0,T[1]);g.addColorStop(0,`rgba(${c0},${a*A})`);g.addColorStop(1,`rgba(${c1},${.8*a*A})`);path(pts);ctx.fillStyle=g;ctx.fill()}
      ctx.lineJoin='round';ctx.strokeStyle=`rgba(255,255,255,${.22*A})`;ctx.lineWidth=.8*K;for(const[pts]of fs){path(pts);ctx.stroke()}
      ctx.strokeStyle=`rgba(225,246,255,${.75*A})`;ctx.lineWidth=1.1*K;path(out);ctx.stroke();
      const g2=ctx.createLinearGradient(0,y,0,T[1]);g2.addColorStop(0,'rgba(255,255,255,0)');g2.addColorStop(.6,`rgba(255,255,255,${.6*A})`);g2.addColorStop(1,'rgba(255,255,255,.05)');
      ctx.strokeStyle=g2;ctx.lineWidth=Math.max(1.3*K,w*.14);ctx.beginPath();ctx.moveTo(LK[0]+w*.2,LK[1]+h*.2);ctx.lineTo(LK[0]+w*.1+(T[0]-LK[0])*.45,LK[1]+(T[1]-LK[1])*.55);ctx.stroke();
      ctx.restore();
      glow(x,y-h*.35,w*2.2,ICE,.07*A);
      if(!sub&&A>.4&&h>W*.09){const nt=performance.now()/1000,ph=Math.sin(nt*2.5+x*.07)*.5+.5;if(ph>.8)glint(T[0],T[1]+h*.06,(2+3*ph)*K,(ph-.6)*2.2*A)}}
    function paw(x,y,s,A){ctx.save();ctx.translate(x,y);ctx.scale(1,.55);glow(0,0,s*1.8,ICE,.4*A);ctx.fillStyle=`rgba(${WHT},${.85*A})`;
      ctx.beginPath();ctx.ellipse(0,s*.25,s*.55,s*.45,0,0,TAU);ctx.fill();
      for(const[dx,dy]of[[-.75,-.35],[-.28,-.75],[.28,-.75],[.75,-.35]]){ctx.beginPath();ctx.ellipse(dx*s*.9,dy*s,s*.22,s*.3,0,0,TAU);ctx.fill()}ctx.restore()}
    function glint(x,y,s,A){if(A<=0)return;glow(x,y,s*1.6,WHT,.5*A);ctx.strokeStyle=`rgba(${WHT},${A})`;ctx.lineWidth=1.2*K;ctx.beginPath();ctx.moveTo(x-s,y);ctx.lineTo(x+s,y);ctx.moveTo(x,y-s*1.4);ctx.lineTo(x,y+s*1.4);ctx.stroke()}
    function coldV(cx,cy,a){ctx.globalCompositeOperation='source-over';const g=ctx.createRadialGradient(cx,cy,W*.1,cx,cy,Math.max(W,H)*.8);g.addColorStop(0,'rgba(0,8,20,0)');g.addColorStop(1,`rgba(0,10,28,${a})`);ctx.fillStyle=g;ctx.fillRect(0,0,W,H);ctx.globalCompositeOperation='lighter'}
    function frost(x,y,g,A,n,len,sd){if(A<=0)return;for(let i=0;i<n;i++){const a0=i*TAU/n+hs(sd+i)*.4,pts=[];for(let k=0;k<=10;k++){const f=k/10,a=a0+(hs(sd+i*9+k)-.5)*.4*f,r=len*f*g;pts.push([x+Math.cos(a)*r,y+Math.sin(a)*r*.3])}
      for(const[lw,c,m]of[[3.5*K,ICE,.2],[1.2*K,WHT,.8]]){ctx.strokeStyle=`rgba(${c},${A*m})`;ctx.lineWidth=lw;ctx.beginPath();pts.forEach((p,k)=>k?ctx.lineTo(p[0],p[1]):ctx.moveTo(p[0],p[1]));ctx.stroke()}}}
    function shard(x,y,sz,rot,A){if(A<=0)return;const sd=sz*997;
      const p=[0,1,2,3].map(j=>{const th=rot+j*TAU/4+hs(sd+j)*.7,rr=sz*(j%2?.75:1.8);return[x+Math.cos(th)*rr,y+Math.sin(th)*rr]});
      ctx.save();ctx.globalCompositeOperation='source-over';
      [[p[0],p[1],p[2],'240,252,255',.78],[p[0],p[2],p[3],'100,180,240',.62]].forEach(([a,b,c,co,al])=>{ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.lineTo(c[0],c[1]);ctx.closePath();ctx.fillStyle=`rgba(${co},${al*A})`;ctx.fill()});
      ctx.beginPath();p.forEach((q,i)=>i?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]));ctx.closePath();ctx.strokeStyle=`rgba(${WHT},${.95*A})`;ctx.lineWidth=K;ctx.stroke();ctx.restore()}

    /* ---------- 1. TUYẾT ẢNH LIÊN TRẢO : lướt đi để lại dấu chân băng, ba vuốt xé gió ---------- */
    const CLW=[-.55,.6,-1.2,1.1];
    function tuyetAnh(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,cy0=ty-W*.07,vis=cl(t*2)*(t<3.2?1:1-cl((t-3.2)/.6)),dp=eo((t-.6)/.7);
      coldV(tx,ty,.45*vis);snow(t,.7*vis);
      if(t<.9){const a=Math.sin(cl(t/.9)*Math.PI);floorGlow(gx,gy,W*.2,ICE,.5*a);rune(gx,gy,W*.15*(.6+cl(t/.6)*.4),t,'170,225,255',.9*a);
        for(let i=0;i<40;i++){const q=TN[i],u=fr(q.s+t*.8);streak(v=>{const r=W*.25*(1-v);return[gx+Math.cos(q.a+v*3)*r,gy+Math.sin(q.a+v*3)*r*.3-v*W*.03]},Math.max(0,u-.15),u,4,200,88,.8*a,1.2*K)}}
      if(t>.6&&t<2.3){const fd=t<1.3?1:1-cl((t-1.3)/.9);
        for(let r=0;r<7;r++){const oy=(r-3)*W*.011;streak(u=>{const p=u*dp;return[lerp(gx,tx,p),lerp(gy,ty,p)+oy*(1+u*.8)-Math.sin(u*9+t*10+r)*2.5*K-W*.02]},0,1,16,200,88,.85*fd,1.4*K)}
        glow(lerp(gx,tx,dp),lerp(gy,ty,dp)-W*.02,W*.07,WHT,.7*fd)}
      for(let i=0;i<9;i++){const pi=i/9,age=t-(.6+pi*.7);if(age<0)continue;const A=1-cl(age/1.3);if(A>0)paw(lerp(gx,tx,pi),lerp(gy,ty,pi)+(i%2?1:-1)*W*.022+W*.01,W*.017,A)}
      for(let k=0;k<4;k++){const age=t-(1.35+k*.22);if(age<0||age>1)continue;
        const pr=eo(age/.18),fa=1-cl((age-.18)/.7),ang=CLW[k],dx=Math.cos(ang),dy=Math.sin(ang),px=-dy,py=dx,len=W*.3,bow=W*.06*(k%2?1:-1);
        for(let c=-1;c<=1;c++){const o=c*W*.028,P0=[tx-dx*len/2+px*o,cy0-dy*len/2+py*o],P1=[tx+px*(bow+o*1.2),cy0+py*(bow+o*1.2)],P2=[tx+dx*len/2+px*o,cy0+dy*len/2+py*o];
          const f=u=>{const m=1-u;return[m*m*P0[0]+2*m*u*P1[0]+u*u*P2[0],m*m*P0[1]+2*m*u*P1[1]+u*u*P2[1]]};
          streak(f,0,pr,14,195,86,fa,(c?2.6:3.8)*K);streak(f,0,pr,14,200,98,fa,1.1*K)}
        if(age<.5)for(let i=0;i<14;i++){const a=hs(k*20+i)*TAU,d=W*.2*eo(age/.5)*(.3+hs(k*7+i));glow(tx+Math.cos(a)*d,cy0+Math.sin(a)*d*.6,(1.5+hs(i)*2)*K,WHT,.9*(1-age/.5))}
        glow(tx,cy0,W*.16,WHT,.5*(1-cl(age/.2)));if(age<.12)shk=W*.007}
      if(t>2.25){const k=cl((t-2.25)/1),fa=t<3.1?1:1-cl((t-3.1)/.7),r=W*.4*eo(k);
        ell(tx,ty,r,r*.3,WHT,(1-k)*.9,(3*(1-k)+.8)*K);ell(tx,ty,r*.7,r*.21,ICE,(1-k)*.6,2*K);floorGlow(tx,ty,W*.22,ICE,.4*fa);frost(tx,ty,eo(k),.9*fa,10,W*.3,5);
        for(let i=0;i<7;i++){const a=i*TAU/7+.3,kk=cl((t-2.25-i*.03)/.45);spike(tx+Math.cos(a)*W*.12,ty+Math.sin(a)*W*.036,W*.012,W*(.06+.05*hs(i+3))*eo(kk),fa,Math.cos(a)*W*.015)}
        for(let i=0;i<8;i++){const a=i*TAU/8+hs(i)*.4,d=W*.28*eo(k)*(.5+hs(i+5)*.5);flake(tx+Math.cos(a)*d,ty+Math.sin(a)*d*.35-eo(k)*W*.06,W*.022,t*2+i,(1-k)*.9,K)}
        if(t<2.45)shk=W*.01*(1-(t-2.25)/.2)}
      return t<3.8}

    /* ---------- 2. HÀN BĂNG PHONG TỎA : băng trụ trồi dọc đường đi, đóng băng mục tiêu rồi vỡ vụn ---------- */
    function hanBang(t){
      const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,vis=cl(t*2)*(t<4.2?1:1-cl((t-4.2)/.4)),hold=t<3.5?1:1-cl((t-3.5)/.25);
      coldV(tx,ty,.4*vis);snow(t,.6*vis);
      if(t<1.2){const a=Math.sin(cl(t/1.2)*Math.PI);floorGlow(gx,gy,W*.22,ICE,.5*a);rune(gx,gy,W*.17,t,'170,225,255',.9*a);rune(gx,gy,W*.11,-t*1.4,WHT,.6*a)}
      const sp=cl((t-.9)/1);for(let i=0;i<12;i++){const f=i/11;if(f<=sp){const X=lerp(gx,tx,f),Y=lerp(gy,ty,f);floorGlow(X,Y,W*.09,ICE,.22*hold);ctx.beginPath();ctx.ellipse(X,Y,W*.05,W*.016,0,0,TAU);ctx.fillStyle=`rgba(200,238,255,${.16*hold})`;ctx.fill();ctx.strokeStyle=`rgba(${WHT},${.35*hold})`;ctx.lineWidth=K;ctx.stroke()}}
      for(let i=0;i<6;i++)for(const s of[-1,1]){const pi=(i+.5)/6,k=cl((t-(.9+pi*.8+(s>0?.04:0)))/.5);if(k<=0)continue;
        spike(lerp(gx,tx,pi)+s*W*.035*(1+.5*hs(i)),lerp(gy,ty,pi)+s*W*.012,W*.017,W*(.06+.09*hs(i+s*5+9))*(1+pi*.6)*eo(k),hold,s*W*.01)}
      if(t>1.9){const g=eo((t-1.9)/.6);
        spike(tx,ty-W*.02,W*.045,W*.3*g,hold*.7,0);
        for(let i=0;i<6;i++){const a=i*TAU/6+.2,c=Math.cos(a),s=Math.sin(a);spike(tx+c*W*.075,ty+s*W*.022,W*.02,W*(.14+.08*hs(i+3))*g,hold,c*W*.035)}
        const B=[[-.1,-.04],[-.09,-.2],[0,-.25],[.09,-.2],[.1,-.04],[0,.02]],C=[0,-.11],P=q=>[tx+q[0]*W*g,ty+q[1]*W*g],al=hold*g,fk=[.6,1,.4,.85,.5,.75];
        ctx.globalCompositeOperation='source-over';
        B.forEach((p,i)=>{const q=B[(i+1)%6],a=P(p),b=P(q),c=P(C),lt=i%2,gr=ctx.createLinearGradient(a[0],a[1],c[0],c[1]);
          gr.addColorStop(0,`rgba(${lt?'245,253,255':'70,150,225'},${(.55+.4*fk[i])*al})`);gr.addColorStop(1,`rgba(${lt?'150,215,252':'30,95,185'},${(.5+.4*fk[i])*al})`);
          ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.lineTo(c[0],c[1]);ctx.closePath();ctx.fillStyle=gr;ctx.fill();ctx.strokeStyle=`rgba(230,248,255,${.7*al})`;ctx.lineWidth=1.1*K;ctx.stroke()});
        ctx.beginPath();B.forEach((p,i)=>{const pp=P([C[0]+(p[0]-C[0])*.55,C[1]+(p[1]-C[1])*.55]);i?ctx.lineTo(pp[0],pp[1]):ctx.moveTo(pp[0],pp[1])});ctx.closePath();ctx.strokeStyle=`rgba(${WHT},${.3*al})`;ctx.lineWidth=K;ctx.stroke();
        ctx.beginPath();for(const[a,b,c2,d]of[[-.03,-.2,.02,-.1],[.02,-.1,-.04,-.03],[.05,-.17,.08,-.09]]){const u=P([a,b]),v=P([c2,d]);ctx.moveTo(u[0],u[1]);ctx.lineTo(v[0],v[1])}ctx.strokeStyle=`rgba(${WHT},${.5*al})`;ctx.stroke();
        const h1=P([-.07,-.19]),h2=P([-.04,-.225]),h3=P([-.045,-.07]),h4=P([-.075,-.06]);ctx.beginPath();[h1,h2,h3,h4].forEach((q,i)=>i?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]));ctx.closePath();ctx.fillStyle=`rgba(255,255,255,${.5*al})`;ctx.fill();
        ctx.globalCompositeOperation='lighter';
        for(let i=0;i<3;i++){const ph=Math.sin(t*5+i*2)*.5+.5;if(ph>.6)glint(tx+(hs(i)-.5)*W*.14,ty-W*(.02+hs(i+4)*.2),(1.5+2*ph)*K,ph*hold*g)}
        glow(tx,ty-W*.1,W*.3,ICE,.3*hold*g);
        for(let i=0;i<8;i++){const a=-Math.PI/2+(i-3.5)*.4+Math.sin(t*.6+i)*.04,L=W*(.32+.22*hs(i+50))*g,x0=tx,y0=ty-W*.12,x1=x0+Math.cos(a)*L,y1=y0+Math.sin(a)*L*.9,gr=ctx.createLinearGradient(x0,y0,x1,y1);
          gr.addColorStop(0,`hsla(${175+i*20},100%,85%,${.13*hold*g})`);gr.addColorStop(1,`hsla(${175+i*12},100%,75%,0)`);ctx.strokeStyle=gr;ctx.lineWidth=(1.5+2*hs(i))*K;ctx.beginPath();ctx.moveTo(x0,y0);ctx.lineTo(x1,y1);ctx.stroke()}
        ['120,255,240','150,200,255','200,160,255','255,170,230','170,255,220'].forEach((c,i)=>floorGlow(tx+(i-2)*W*.075,ty+W*.035,W*.06,c,.32*hold*g))}
      if(t>3.5){const k=cl((t-3.5)/1),r=W*.55*eo(k);
        glow(tx,ty-W*.1,W*.8,WHT,.7*Math.pow(1-cl((t-3.5)/.4),2));ell(tx,ty,r,r*.3,WHT,(1-k)*.9,(4*(1-k)+.8)*K);ell(tx,ty,r*.7,r*.21,ICE,(1-k)*.6,2*K);
        for(let i=0;i<70;i++){const a=hs(i)*TAU,s=.3+hs(i+9),ox=tx+(hs(i+20)-.5)*W*.14,oy=ty-W*(.03+.2*hs(i+30));
          shard(ox+Math.cos(a)*s*k*W*.45,oy-Math.abs(Math.sin(a))*s*.9*k*W*.3+k*k*W*.45,W*(.012+.02*hs(i+40)),a*3+k*8,1-k)}
        shk=W*.016*(1-cl((t-3.5)/.5))}
      return t<4.6}

    /* ---------- 3. TUYẾT VƯƠNG GIÁNG THẾ : cực quang, tinh đồ Báo Tuyết gầm thét phun hàn băng ---------- */
    const HR=[[0,-.6],[.2,-.66],[.38,-1],[.54,-.64],[.76,-.52],[.9,-.22],[.98,.08],[.86,.38],[.66,.6],[.4,.8],[.16,.9],[0,.93]],mir=p=>p.map(([x,y])=>[-x,y]);
    const EY=[[.18,-.14],[.34,-.27],[.54,-.17],[.36,-.07],[.18,-.14]],BR=[[.12,-.34],[.4,-.46],[.7,-.36]],WH1=[[.3,.3],[.95,.2]],WH2=[[.3,.38],[.98,.4]],IE=[[.28,-.66],[.38,-.88],[.48,-.65]],CS1=[[.78,-.1],[.58,-.02]],CS2=[[.82,.12],[.6,.14]];
    const HP=[HR,mir(HR),EY,mir(EY),BR,mir(BR),[[0,-.5],[0,.08]],[[-.1,.08],[.1,.08],[0,.22],[-.1,.08]],[[0,.22],[0,.36],[.16,.47]],[[0,.36],[-.16,.47]],WH1,WH2,mir(WH1),mir(WH2),IE,mir(IE),CS1,CS2,mir(CS1),mir(CS2)];
    const SP=[[0,-.45],[.2,-.4],[-.2,-.4],[.42,-.42],[-.42,-.42],[.62,-.3],[-.62,-.3],[.26,.62],[-.26,.62],[0,-.3]];
    function head(cx,cy,S,t0,t,A){
      HP.forEach((pts,i)=>{const pr=cl((t-t0-i*.05)/.6);if(pr<=0)return;const cum=[0];for(let k=1;k<pts.length;k++)cum.push(cum[k-1]+Math.hypot(pts[k][0]-pts[k-1][0],pts[k][1]-pts[k-1][1]));const d=pr*cum[cum.length-1];
        ctx.beginPath();ctx.moveTo(cx+pts[0][0]*S,cy+pts[0][1]*S);
        for(let k=1;k<pts.length;k++){const f=cl((d-cum[k-1])/(cum[k]-cum[k-1]));if(f<=0)break;ctx.lineTo(cx+(pts[k-1][0]+(pts[k][0]-pts[k-1][0])*f)*S,cy+(pts[k-1][1]+(pts[k][1]-pts[k-1][1])*f)*S)}
        ctx.strokeStyle=`rgba(${ICE},${.3*A})`;ctx.lineWidth=4*K;ctx.stroke();ctx.strokeStyle=`rgba(${WHT},${.9*A})`;ctx.lineWidth=1.2*K;ctx.stroke();
        for(let k=0;k<pts.length;k++)if(d>=cum[k]-1e-6)glow(cx+pts[k][0]*S,cy+pts[k][1]*S,3*K,WHT,.9*A)});
      const sa=cl((t-t0-.8)/.6)*A;for(const[x,y]of SP){ell(cx+x*S,cy+y*S,S*.05,S*.038,WHT,.6*sa,K);glow(cx+x*S,cy+y*S,S*.03,ICE,.5*sa)}
      const ea=cl((t-t0-1.3)/.4)*A;for(const s of[-1,1]){glow(cx+s*.36*S,cy-.17*S,S*.22,'120,230,255',.85*ea);ell(cx+s*.36*S,cy-.17*S,S*.012,S*.05,'255,255,255',ea,1.5*K)}}
    function tuyetVuong(t){
      const tx=TG.x*W,ty=TG.y*H,aA=cl(t/1.2)*(t<5.2?1:1-cl((t-5.2)/1)),sealA=cl(t/.6)*(t<4.6?1:1-cl((t-4.6)/.8)),hA=cl((t-1)/.4)*(t<4.4?1:1-cl((t-4.4)/1));
      coldV(tx,ty,.6*cl(t/.8)*(t<5?1:1-cl((t-5)/1)));snow(t,.8*aA);
      floorGlow(tx,ty,W*.42,ICE,.3*sealA);rune(tx,ty,W*.34*eo(t/1.2),t*.6,'170,225,255',.85*sealA);flake(tx,ty,W*.26*eo(t/1.2),t*.1,.7*sealA,1.4*K,.3);
      const hcx=W*.56,hcy=H*.3+Math.sin(t*1.2)*W*.008,S=W*.3*(1+.16*eo((t-3)/.3)),mx=hcx,my=hcy+.42*S;
      if(hA>0){glow(hcx,hcy,S*1.5,ICE,.18*hA);head(hcx,hcy,S,1,t,hA)}
      if(t>2.3&&t<3.1)for(let i=0;i<80;i++){const q=TN[i],u=fr(q.s+t*1.2),sx=hcx+Math.cos(q.a)*W*.45,sy=hcy+Math.sin(q.a)*W*.3,al=.8*Math.sin(cl((t-2.3)/.8)*Math.PI);
        streak(v=>[lerp(sx,mx,v*v),lerp(sy,my,v*v)],Math.max(0,u-.2),u,5,200,90,al,1.3*K)}
      const T=[tx,ty-W*.04];
      if(t>3&&t<4.4){const bk=eo((t-3)/.25),fb=t<4?1:1-cl((t-4)/.4),E=[lerp(mx,T[0],bk),lerp(my,T[1],bk)],dx=T[0]-mx,dy=T[1]-my,L=Math.hypot(dx,dy),nx=-dy/L,ny=dx/L;
        for(const[w,a]of[[W*.05,.12],[W*.02,.35],[W*.006,.95]]){ctx.strokeStyle=`rgba(${w>W*.01?ICE:WHT},${a*fb})`;ctx.lineWidth=w;ctx.beginPath();ctx.moveTo(mx,my);ctx.lineTo(E[0],E[1]);ctx.stroke()}
        for(let i=0;i<10;i++)streak(u=>{const p=[lerp(mx,E[0],u),lerp(my,E[1],u)],o=Math.sin(u*14+t*14+i)*W*.03*(i%2?1:-1);return[p[0]+nx*o,p[1]+ny*o]},0,1,16,200,90,.8*fb,1.2*K);
        glow(mx,my,W*.08,WHT,.7*fb)}
      if(t>3.25){const k=cl((t-3.25)/1.2),spA=t<4.8?1:1-cl((t-4.8)/.8);
        glow(tx,ty-W*.08,W*.9,WHT,.8*Math.pow(1-cl((t-3.25)/.5),2));
        for(let j=0;j<3;j++){const kk=cl((t-3.25-j*.12)/1.1),r=W*.6*eo(kk);ell(tx,ty,r,r*.3,WHT,(1-kk)*.9,(4*(1-kk)+.8)*K);ell(tx,ty,r*.9,r*.27,ICE,(1-kk)*.12,W*.04)}
        frost(tx,ty,eo(k),.9*spA,14,W*.5,9);
        for(let i=0;i<10;i++){const a=i*TAU/10+.3,kk=cl((t-3.35-i*.03)/.5);spike(tx+Math.cos(a)*W*.16,ty+Math.sin(a)*W*.048,W*.02,W*(.12+.14*hs(i))*eo(kk),spA,Math.cos(a)*W*.02)}
        for(let i=0;i<120;i++){const q=TN[i],d=W*.5*q.k*eo(k);glow(tx+Math.cos(q.a)*d,ty+Math.sin(q.a)*d*.3-Math.sin(k*Math.PI)*W*.25*q.h,(1.5+q.s*2)*K,WHT,.9*(1-k))}
        for(let i=0;i<12;i++){const a=i*TAU/12,d=W*.4*eo(k)*(.5+hs(i)*.5);flake(tx+Math.cos(a)*d,ty+Math.sin(a)*d*.35-eo(k)*W*.1,W*.025,t*2+i,(1-k)*.9,K)}
        shk=W*.025*(1-cl((t-3.25)/.7))}
      if(t>4.4)for(let i=0;i<30;i++){const u=fr(hs(i+3)+(t-4.4)*.3);flake(hcx+(hs(i)-.5)*S*1.8,hcy+u*H*.6,W*.02,t+i,Math.sin(u*Math.PI)*.8*(1-cl((t-5.4)/1)),K)}
      if(t>.8&&t<3.2){const a=cl((t-.8)/.4)*(1-cl((t-2.6)/.6));ctx.save();ctx.textAlign='center';if('letterSpacing'in ctx)ctx.letterSpacing=(W*.01)+'px';ctx.font=`800 ${W*.052}px "Noto Serif","Times New Roman",serif`;ctx.globalAlpha=a;ctx.shadowColor='rgba(120,210,255,1)';ctx.shadowBlur=22*K;
        const g=ctx.createLinearGradient(W*.15,0,W*.85,0);g.addColorStop(0,'#e8f6ff');g.addColorStop(.5,'#ffffff');g.addColorStop(1,'#b9dcff');ctx.fillStyle=g;ctx.fillText('TUYẾT VƯƠNG GIÁNG THẾ',W/2,H*.07);ctx.restore()}
      return t<6.4}


    const draw = [tuyetAnh,hanBang,tuyetVuong][index];
    const duration = [3.8, 4.6, 6.4][index];
    return (progress) => {
      ctx.clearRect(0, 0, W, H);
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      ctx.lineCap = ctx.lineJoin = 'round';
      draw(Math.min(.9999, progress) * duration);
      ctx.restore();
    };
  }
  function cuongNguu(layer, W, H, CA, TG, index) {
    const [, D] = canvasLayer(layer, W, H);
    const [cG, G] = canvasLayer(layer, W, H);
    if (!D || !G) return null;
    const K = W / 390;
    const B1 = document.createElement('canvas'), B2 = document.createElement('canvas');
    B1.width = Math.ceil(cG.width / 4); B1.height = Math.ceil(cG.height / 4);
    B2.width = Math.ceil(B1.width / 3); B2.height = Math.ceil(B1.height / 3);
    const b1 = B1.getContext('2d'), b2 = B2.getContext('2d');
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),eio=t=>{t=cl(t);return t*t*(3-2*t)},fr=x=>x-Math.floor(x),rr=(a,b)=>a+R()*(b-a);
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    const nz=x=>{const i=Math.floor(x),f=x-i;return lerp(hs(i),hs(i+1),f*f*(3-2*f))};
    const GLD='255,105,55',ORG='225,50,28',RED='150,18,18',CRM='255,130,85';

    /* ============ nền tảng vẽ: sprite mềm, bloom, hạt ============ */
    const softC={};
    function soft(c){if(softC[c])return softC[c];const s=64,o=document.createElement('canvas');o.width=o.height=s;const g=o.getContext('2d'),r=g.createRadialGradient(32,32,0,32,32,32);
      [[0,1],[.15,.7],[.4,.3],[.7,.07],[1,0]].forEach(([p,a])=>r.addColorStop(p,`rgba(${c},${a})`));g.fillStyle=r;g.fillRect(0,0,s,s);return softC[c]=o}
    function spr(c,x,y,r,col,a){if(a<=.004||r<=.3)return;c.globalAlpha=a>1?1:a;c.drawImage(soft(col),x-r,y-r,r*2,r*2);c.globalAlpha=1}
    const gl=(x,y,r,col,a)=>spr(G,x,y,r,col,a),dk=(x,y,r,col,a)=>spr(D,x,y,r,col,a);
    /* thang màu lửa: trắng nóng → vàng → cam → đỏ sẫm */
    const RS=[[0,255,175,115],[.14,255,100,45],[.42,220,38,24],[.75,125,14,16],[1,46,6,8]],RC=[];
    for(let i=0;i<28;i++){const u=i/27;let j=0;while(j<RS.length-2&&u>RS[j+1][0])j++;const a=RS[j],b=RS[j+1],f=cl((u-a[0])/(b[0]-a[0]));RC.push([1,2,3].map(k=>Math.round(lerp(a[k],b[k],f))).join())}

    function floorGlow(x,y,r,c,a){G.save();G.translate(x,y);G.scale(1,.3);spr(G,0,0,r,c,a);G.restore()}
    function shock(x,y,r,a,col){if(a<=.01||r<4)return;G.save();G.translate(x,y);G.scale(1,.3);const g=G.createRadialGradient(0,0,r*.72,0,0,r);
      g.addColorStop(0,`rgba(${col},0)`);g.addColorStop(.75,`rgba(${col},${a*.35})`);g.addColorStop(.93,`rgba(${col},${a*.9})`);g.addColorStop(1,`rgba(${col},0)`);G.fillStyle=g;G.beginPath();G.arc(0,0,r,0,TAU);G.fill();G.restore()}
    function rune(x,y,r,t,c,a){if(a<=.01||r<=1)return;const g=G;g.save();g.translate(x,y);g.scale(1,.3);spr(g,0,0,r*1.2,c,a*.35);g.lineCap='round';
      const ring=(q,lw,al)=>{for(const[w,m]of[[lw*3,.22],[lw,1]]){g.lineWidth=w;g.strokeStyle=`rgba(${c},${a*al*m})`;g.beginPath();g.arc(0,0,q,0,TAU);g.stroke()}};
      ring(r,2.2*K,.8);ring(r*.84,1.2*K,.6);ring(r*.56,1.2*K,.4);g.strokeStyle=`rgba(${c},${a*.7})`;g.lineWidth=1.6*K;
      for(let i=0;i<16;i++){const th=t*.9+i*TAU/16,co=Math.cos(th),s=Math.sin(th),a0=r*.84,a1=r*(i%2?.96:1.1);g.beginPath();g.moveTo(co*a0,s*a0);g.lineTo(co*a1,s*a1);g.stroke()}
      g.lineWidth=1.4*K;for(const ph of[0,Math.PI/3]){g.beginPath();for(let i=0;i<=3;i++){const th=-t*.6+ph+i*TAU/3;g.lineTo(Math.cos(th)*r*.56,Math.sin(th)*r*.56)}g.stroke()}
      g.restore()}
    function dark(cx,cy,a){if(a<=.003)return;const g=D.createRadialGradient(cx,cy,W*.1,cx,cy,Math.max(W,H)*.85);g.addColorStop(0,'rgba(24,2,0,0)');g.addColorStop(.6,`rgba(24,2,0,${a*.6})`);g.addColorStop(1,`rgba(18,0,0,${Math.min(1,a*1.25)})`);D.fillStyle=g;D.fillRect(0,0,W,H);D.fillStyle=`rgba(60,0,0,${a*.4})`;D.fillRect(0,0,W,H)}

    /* hạt: f=lửa  s=khói  d=mây bụi  e=tàn lửa/tia lửa */
    const P=[];
    function em(o){if(P.length>1700)P.splice(0,50);P.push({x:0,y:0,vx:0,vy:0,age:0,life:1,s0:10,s1:10,a:1,k:'f',dr:1,bu:0,g:0,sw:0,tw:R()*500,c:null,...o})}
    function updateP(dt){for(let i=P.length-1;i>=0;i--){const p=P[i];p.age+=dt;if(p.age>=p.life){P[i]=P[P.length-1];P.pop();continue}
      const k=Math.exp(-p.dr*dt);p.vx*=k;p.vy*=k;p.vy+=(p.g-p.bu)*dt;
      if(p.sw){p.vx+=(nz(p.tw+p.age*2.3)-.5)*p.sw*dt*2;p.vy+=(nz(p.tw+77+p.age*2.1)-.5)*p.sw*dt*.6}
      p.x+=p.vx*dt;p.y+=p.vy*dt}}
    function drawPD(){for(const p of P){const u=p.age/p.life;
      if(p.k==='s'){dk(p.x,p.y,lerp(p.s0,p.s1,eo(u)),p.c||'46,24,16',p.a*Math.min(1,p.age/.15)*Math.pow(1-u,1.3))}
      else if(p.k==='r'){const a=Math.min(1,(1-u)*4),c=p.tw%3;D.save();D.translate(p.x,p.y);D.rotate(p.tw+p.age*((p.tw%7)-3)*3);D.fillStyle=`rgba(${60+c*14},${42+c*8},34,${a})`;D.beginPath();D.moveTo(-p.s0,-p.s0*.5);D.lineTo(p.s0*.3,-p.s0);D.lineTo(p.s0,p.s0*.2);D.lineTo(-p.s0*.2,p.s0*.8);D.closePath();D.fill();D.restore()}
      else if(p.k==='d'){const r=lerp(p.s0,p.s1,eo(u)),a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);dk(p.x,p.y,r,p.c||'150,96,66',a)}}}
    function drawPG(){for(const p of P){const u=p.age/p.life;
      if(p.k==='f'){const a=p.a*Math.pow(1-u,1.4)*Math.min(1,p.age*18);spr(G,p.x,p.y,lerp(p.s0,p.s1,u),RC[Math.min(27,(u*27)|0)],a)}
      else if(p.k==='d'){const a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);spr(G,p.x,p.y-p.s0*.2,lerp(p.s0,p.s1,eo(u))*.8,'255,190,100',a*.22)}
      else if(p.k==='r'){if(u<.45)spr(G,p.x,p.y,p.s0*2.4,'255,110,40',.3*(1-u*2.2))}
      else if(p.k==='e'){const a=Math.min(1,(1-u)*2.2)*(.65+.35*Math.sin(p.age*45+p.tw));G.strokeStyle=`rgba(${p.c||'255,120,55'},${a*.8})`;G.lineWidth=Math.max(1,p.s0*1.1);G.beginPath();G.moveTo(p.x,p.y);G.lineTo(p.x-p.vx*.03,p.y-p.vy*.03);G.stroke();spr(G,p.x,p.y,p.s0*3.2,'255,90,40',a*.55)}}}

    /* hiệu ứng theo thời gian (vòng sóng, chớp sáng, vết cháy…) */
    const FX=[];function fx(life,d,dl=0){FX.push({age:-dl,life,d})}
    function drawFX(dt){for(let i=FX.length-1;i>=0;i--){const f=FX[i];f.age+=dt;if(f.age>=f.life){FX.splice(i,1);continue}if(f.age>=0)f.d(f.age/f.life,f.age)}}
    const HT=[];     // sóng nhiệt (méo nền)
    const BO=[];     // tia sét
    let tr=0,slowT=0,slowD=1,slowF=1,F={a:0,x:0,y:0},litC=0,CLK=0;
    const trauma=v=>{tr=Math.min(1,Math.max(tr,v))},slow=(d,f)=>{slowT=d;slowD=d;slowF=f};
    function flash(x,y,a){F.x=x;F.y=y;F.a=Math.max(F.a,a)}

    /* tia sét phân nhánh */
    function mid(a,b,d,n,res){if(n===0){res.push(b);return}const mx=(a[0]+b[0])/2,my=(a[1]+b[1])/2,dx=b[0]-a[0],dy=b[1]-a[1],L=Math.hypot(dx,dy)||1,o=(R()-.5)*d,m=[mx-dy/L*o,my+dx/L*o];mid(a,m,d/2,n-1,res);mid(m,b,d/2,n-1,res)}
    function mkBolt(x0,y0,x1,y1,depth,n=6){const res=[[x0,y0]];mid([x0,y0],[x1,y1],Math.hypot(x1-x0,y1-y0)*.3,n,res);const out=[{p:res,w:1}];
      if(depth>0)for(let i=4;i<res.length-4;i++)if(R()<.06){const a=res[i],ang=Math.atan2(y1-y0,x1-x0)+(R()<.5?-1:1)*(.35+R()*.5),L=Math.hypot(x1-x0,y1-y0)*(.1+R()*.18);
        mkBolt(a[0],a[1],a[0]+Math.cos(ang)*L,a[1]+Math.sin(ang)*L,depth-1,5).forEach(s=>{s.w*=.5;out.push(s)})}
      return out}
    function strike(x0,y0,x1,y1,w=1,life=.3,depth=1,n=6){BO.push({segs:mkBolt(x0,y0,x1,y1,depth,n),age:0,life,w,seed:R()*99,x0,y0,x1,y1});litC=1}
    function groundArcs(x,y,n=5){for(let i=0;i<n;i++){const a=R()*TAU,L=W*rr(.07,.16);strike(x,y,x+Math.cos(a)*L,y+Math.sin(a)*L*.3,.55,.18,0,4);litC=.4}}
    function drawBolts(dt){G.lineCap='round';G.lineJoin='round';
      for(let i=BO.length-1;i>=0;i--){const b=BO[i];b.age+=dt;if(b.age>=b.life){BO.splice(i,1);continue}const u=b.age/b.life,A=(1-u*u)*(.6+.4*hs(Math.floor(b.age*50)+b.seed));
        for(const[lw,col,m]of[[9,'255,150,40',.26],[3.4,'255,214,110',.7],[1.3,'255,252,235',1]]){G.strokeStyle=`rgba(${col},${A*m})`;
          for(const s of b.segs){G.lineWidth=Math.max(.6,lw*K*s.w*b.w);G.beginPath();s.p.forEach((q,j)=>j?G.lineTo(q[0],q[1]):G.moveTo(q[0],q[1]));G.stroke()}}
        gl(b.x1,b.y1,W*.07*b.w,'255,220,140',A*.8);gl(b.x0,b.y0,W*.05*b.w,'255,220,140',A*.5)}}

    /* mây */
    function mkClouds(n,x0,x1,y0,y1,r0,r1,sd){return Array.from({length:n},(_,i)=>({x:lerp(x0,x1,(i+.5)/n)+(hs(sd+i)-.5)*W*.05,y:lerp(y0,y1,hs(sd+i+9)),r:lerp(r0,r1,hs(sd+i+3)),ph:hs(sd+i+5)*TAU,sp:.15+hs(sd+i)*.2}))}
    function drawClouds(cs,a,lit,t){if(a<=.01)return;for(const c of cs){const x=c.x+Math.sin(t*c.sp+c.ph)*W*.015,y=c.y+Math.cos(t*c.sp*.8+c.ph)*H*.004;
      for(let j=0;j<4;j++){const ox=(hs(j*3+c.ph)-.5)*c.r*1.1,oy=(hs(j*7+c.ph)-.3)*c.r*.35,q=c.r*(.55+.4*hs(j+c.ph*3));dk(x+ox,y+oy,q,'66,46,58',.8*a)}
      gl(x,y+c.r*.3,c.r*.95,'255,160,60',(.08+lit*.55)*a)}}

    /* ============ nổ ============ */
    function boom(x,y,p=1,o={}){const q=Math.min(p,1.1);flash(x,y-W*.04,Math.min(.36,.25*p));trauma(.6*p);slow(.1+.06*p,.22);
      HT.push({x,y,r:W*.3*p,t0:CLK,dur:.9});
      fx(.7,u=>{gl(x,y-W*.03,W*.4*p*(.55+.45*eo(u)),'225,45,26',.75*(1-u)*(1-u));gl(x,y-W*.04,W*.17*p,'255,110,70',.5*Math.pow(1-u,2.5))});
      fx(1,u=>shock(x,y,W*.44*p*eo(u),Math.pow(1-u,1.3),'255,80,45'));
      fx(1.2,u=>shock(x,y,W*.3*p*eo(u),Math.pow(1-u,1.5),'190,25,22'),.08);
      fx(2.6,u=>{D.save();D.translate(x,y);D.scale(1,.3);spr(D,0,0,W*.14*p,'14,4,4',.5*(1-u*u));D.restore()});
      fx(2.4,(u,age)=>floorGlow(x,y,W*.22*p,'225,45,26',.4*(1-u)*(.85+.15*Math.sin(age*31))),.1);
      for(let i=0;i<Math.round(60*q);i++)em({x:x+rr(-.04,.04)*W*p,y,vx:rr(-.08,.08)*W*p,vy:-W*rr(.12,.62)*p,life:rr(.7,1.4),s0:W*rr(.035,.065)*p,s1:W*.012,a:.4,dr:1.5,bu:W*.2,sw:W*1.1});
      for(let i=0;i<Math.round(30*q);i++){const a=R()*TAU;em({x:x+Math.cos(a)*W*.02,y:y+Math.sin(a)*W*.006,vx:Math.cos(a)*W*rr(.12,.34)*p,vy:-W*rr(.03,.13)+Math.sin(a)*W*.05,life:rr(.5,.9),s0:W*rr(.028,.045)*p,s1:W*.01,a:.38,dr:2,bu:W*.18,sw:W*.8})}
      for(let i=0;i<Math.round(36*p);i++){const sp=W*rr(.2,.75)*p,a=R()*Math.PI;em({k:'e',x,y:y-W*.01,vx:Math.cos(a)*sp,vy:-Math.sin(a)*sp*1.1,life:rr(.9,1.9),s0:K*rr(.9,1.7),g:W*1.1,dr:.35})}
      for(let i=0;i<Math.round(22*p);i++)em({k:'s',x:x+rr(-.06,.06)*W,y:y-W*.01,vx:rr(-.04,.04)*W,vy:-W*rr(.06,.2),life:rr(2,3.5),s0:W*.06,s1:W*rr(.12,.2)*p,a:.55,dr:.7,c:'26,9,9'});
      for(let i=0;i<Math.round(22*p);i++){const a=R()*TAU;em({k:'s',x:x+Math.cos(a)*W*.02,y:y+Math.sin(a)*W*.006,vx:Math.cos(a)*W*rr(.25,.55)*p,vy:Math.sin(a)*W*.06,life:rr(1,2.2),s0:W*.035,s1:W*.1*p,a:.4,dr:2.2,bu:W*.02,c:'78,48,36'})}}

    /* ============ CUỒNG NGƯU: 4 skill đứng yên tung chiêu ============ */
    const RD='235,40,28';
    function rocks(x,y,n,p=1,fall=false){for(let i=0;i<n;i++)em({k:'r',x:x+rr(-.04,.04)*W,y:fall?y-H*rr(.2,.45):y,vx:rr(-.5,.5)*W*p*(fall?.3:1),vy:fall?W*rr(.1,.4):-W*rr(.3,.85)*p,g:W*1.5,dr:.25,s0:W*rr(.008,.02),life:rr(.9,1.7)})}
    function stomp(x,y,p=1){trauma(.55*p);fx(.8,u=>shock(x,y,W*.3*p*eo(u),(1-u)*.9,'255,85,45'));fx(1,u=>shock(x,y,W*.2*p*eo(u),(1-u)*.8,RD),.1);
      for(let i=0;i<18;i++){const a=R()*TAU;em({k:'s',x:x+Math.cos(a)*W*.02,y:y+Math.sin(a)*W*.006,vx:Math.cos(a)*W*rr(.2,.45)*p,vy:Math.sin(a)*W*.05,life:rr(.9,1.6),s0:W*.025,s1:W*.08*p,a:.32,dr:2.2,c:'80,50,34'})}
      rocks(x,y,14*p,.7*p);for(let i=0;i<10;i++)em({k:'e',x,y,vx:rr(-.4,.4)*W,vy:-W*rr(.1,.5),life:rr(.5,1),s0:K,g:W*1,dr:.6})}
    function mkCrack(x0,y0,x1,y1){const r=[[x0,y0]];mid([x0,y0],[x1,y1],Math.hypot(x1-x0,y1-y0)*.14,5,r);return r}
    function crack(pts,prog,a){const n=Math.floor(pts.length*prog);if(n<2||a<=.01)return;G.lineCap='round';G.lineJoin='round';
      for(const[w,c,m]of[[16,'190,20,18',.35],[6,'255,70,32',.75],[1.8,'255,180,120',1]]){G.strokeStyle=`rgba(${c},${a*m})`;G.lineWidth=w*K;G.beginPath();for(let i=0;i<n;i++)i?G.lineTo(pts[i][0],pts[i][1]):G.moveTo(pts[i][0],pts[i][1]);G.stroke()}
      const q=pts[n-1];gl(q[0],q[1],W*.04,'255,150,50',a*.8)}
    function boulder(x,y,r,rot,A,sd){if(A<=.01)return;D.save();D.translate(x,y);D.rotate(rot);const g=D.createRadialGradient(-r*.3,-r*.3,r*.1,0,0,r*1.1);g.addColorStop(0,`rgba(130,96,74,${A})`);g.addColorStop(1,`rgba(48,32,28,${A})`);D.fillStyle=g;D.beginPath();
      for(let i=0;i<9;i++){const a=i/9*TAU,q=r*(.78+.3*hs(sd+i));i?D.lineTo(Math.cos(a)*q,Math.sin(a)*q):D.moveTo(q,0)}D.closePath();D.fill();D.restore();gl(x,y,r*1.7,RD,.4*A);gl(x,y,r*.9,ORG,.3*A)}
    function casterAura(gx,gy,k,t,dt,o){o.a+=dt*140*k;while(o.a>1){o.a--;const a=R()*TAU;em({x:gx+Math.cos(a)*W*.06,y:gy+Math.sin(a)*W*.018,vx:rr(-.02,.02)*W,vy:-W*rr(.1,.3),life:rr(.5,.9),s0:W*rr(.02,.035),s1:W*.006,a:.32,dr:1,bu:W*.15,sw:W*.5})}
      gl(gx,gy-W*.07,W*.16*k,RD,.4*k);gl(gx,gy-W*.07,W*.09*k,'255,105,50',.4*k)}

    /* 1. ĐỊA THÍCH: giậm chân, trụ đá nhọn trồi lên nối tiếp tới đích */
    function mkDiaThich(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[],au={a:0},n=7;
      const sp=Array.from({length:n},(_,i)=>{const u=(i+1)/n,last=i==n-1,t0=.85+i*.13;return{t0,last,x:lerp(gx+W*.06,tx,u)+(last?0:(hs(i)-.5)*W*.015),y:lerp(gy,ty,u)+(last?0:(hs(i+3)-.5)*W*.012),h:W*(last?.3:.1+.1*u),sd:i*7,tilt:(hs(i+1)-.5)*.5}});
      ev.push([.6,()=>stomp(gx,gy,1.1)]);
      sp.forEach(q=>ev.push([q.t0,()=>{trauma(q.last?.8:.25);rocks(q.x,q.y,q.last?26:8,q.last?1.1:.5);fx(.6,u=>shock(q.x,q.y,W*(q.last?.3:.12)*eo(u),(1-u)*.9,'255,85,45'));
        for(let i=0;i<(q.last?16:7);i++){const a=R()<.5?-1:1;em({k:'s',x:q.x,y:q.y,vx:a*W*rr(.05,.25),vy:-W*rr(0,.06),life:rr(.8,1.5),s0:W*.025,s1:W*.08,a:.4,dr:1.8,c:'78,48,36'})}
        if(q.last){boom(tx,ty,1.2)}}]));
      const A=(q,t)=>{const a=t-q.t0;return a<0?0:1-cl((a-1.5)/.7)};
      return{dur:4.2,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.4)/.7));dark(tx,ty,.5*vis);
        if(t<.9){const k=cl(t/.7);rune(gx,gy,W*.17,t,RD,.85*k);floorGlow(gx,gy,W*.22,RD,.5*k);casterAura(gx,gy,k,t,dt,au)}
        sp.forEach(q=>{const a=A(q,t);if(a<=0)return;floorGlow(q.x,q.y,q.h*.9,RD,.45*a*(1-cl((t-q.t0)/1.8)*.5));if(t-q.t0<1&&R()<dt*40)em({k:'e',x:q.x+rr(-1,1)*q.h*.2,y:q.y,vx:rr(-1,1)*W*.1,vy:-W*rr(.1,.4),life:rr(.4,.9),s0:K*rr(.8,1.4),g:W*.9,dr:.5})})},
        top(t){sp.forEach(q=>{const a=A(q,t);if(a<=0)return;const k=eo((t-q.t0)/.16),h=q.h*k*(1-.25*(1-a)),w=q.h*.4,x=q.x,y=q.y;
          const g=D.createLinearGradient(0,y-h,0,y);g.addColorStop(0,`rgba(112,78,62,${a})`);g.addColorStop(1,`rgba(34,20,20,${a})`);D.fillStyle=g;
          D.beginPath();D.moveTo(x-w,y);D.lineTo(x-w*.62,y-h*.45);D.lineTo(x-w*.3+q.tilt*w,y-h*.72);D.lineTo(x+q.tilt*w*1.4,y-h);D.lineTo(x+w*.4,y-h*.62);D.lineTo(x+w*.7,y-h*.4);D.lineTo(x+w,y);D.closePath();D.fill();
          D.strokeStyle=`rgba(20,10,10,${a*.7})`;D.lineWidth=1.2*K;D.beginPath();D.moveTo(x-w*.1,y);D.lineTo(x+q.tilt*w*.6,y-h*.55);D.lineTo(x+q.tilt*w,y-h*.85);D.stroke();
          const m=a*(1-cl((t-q.t0)/1.6)*.6);G.strokeStyle=`rgba(255,70,35,${m*.8})`;G.lineWidth=2.2*K;G.beginPath();G.moveTo(x-w*.1,y);G.lineTo(x+q.tilt*w*.6,y-h*.55);G.lineTo(x+q.tilt*w,y-h*.85);G.stroke();
          gl(x,y-h*.2,w*1.8,RD,.35*m);gl(x,y,w*1.3,'255,110,60',.4*m)})}}}

    /* 2. NGƯU HỐNG: gầm thét, những vòng tròn sóng âm lan tới đích */
    function ringS(x,y,rx,ry,a,col,th=.25){if(a<=.01||rx<3)return;G.save();G.translate(x,y);G.scale(1,ry/rx);const g=G.createRadialGradient(0,0,rx*(1-th),0,0,rx);g.addColorStop(0,`rgba(${col},0)`);g.addColorStop(.6,`rgba(${col},${a*.45})`);g.addColorStop(.9,`rgba(${col},${a})`);g.addColorStop(1,`rgba(${col},0)`);G.fillStyle=g;G.beginPath();G.arc(0,0,rx,0,TAU);G.fill();G.restore()}
    function mkNguuHong(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[],au={a:0},ws=[0,1,2,3,4].map(i=>({s:1.05+i*.13,d:.6}));
      ev.push([1,()=>{trauma(.7);flash(gx,gy-W*.08,.3)}]);
      ws.forEach((w,i)=>{ev.push([w.s,()=>{fx(.8,u=>shock(gx,gy,W*(.12+.3*eo(u)),(1-u)*.9,'255,80,45'));stomp(gx,gy,.35)}]);ev.push([w.s+w.d,()=>{boom(tx,ty,i==4?1.1:.45);if(i==4)rocks(tx,ty,24,1)}])});ev.sort((a,b)=>a[0]-b[0]);
      return{dur:4,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.2)/.7));dark(gx,gy,.5*vis);
        if(t<1.1){const k=cl(t/.9);rune(gx,gy,W*.16,t,RD,.85*k);casterAura(gx,gy,k,t,dt,au);
          if(R()<dt*150*k){const a=R()*TAU,d=W*rr(.1,.2),life=.3;em({x:gx+Math.cos(a)*d,y:gy-W*.08+Math.sin(a)*d*.6,vx:-Math.cos(a)*d/life,vy:-Math.sin(a)*d*.6/life,life,s0:W*.018,s1:W*.005,a:.55,dr:0})}}
        ws.forEach((w,i)=>{const age=(t-w.s)/w.d;if(age<0||age>=1)return;const e=eo(age),x=lerp(gx+W*.05,tx,e),y=lerp(gy,ty,e)-W*.075,ry=W*.06*(.5+age*1.2),rx=ry*.8,a=Math.min(1,age*8)*(1-age*.5);
          gl(x,y,ry*1.5,RD,.14*a);ringS(x,y,rx*1.1,ry*1.1,a*.5,'200,25,22',.5);ringS(x,y,rx,ry,a,'255,75,40',.3);ringS(x,y,rx*.95,ry*.95,a*.7,'255,170,120',.09);
          if(R()<dt*100)em({k:'s',x,y:lerp(gy,ty,e),vx:W*rr(.05,.2),vy:-W*rr(0,.04),life:rr(.6,1.1),s0:W*.025,s1:W*.07,a:.35,dr:1.5,c:'78,48,36'})})}}}

    /* 3. PHI THẠCH: đất trồi thành tảng đá lửa, ném liên tiếp */
    function mkPhiThach(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[];ev.push([.4,()=>stomp(gx,gy,.9)]);
      const bl=[0,1,2].map(i=>{const t0=1+i*.38,fl=.75,sx=gx+W*(.04+i*.02),sy=gy-W*.07,ex=tx+(i-1)*W*.05,ey=ty+(i-1)*W*.012,arc=-W*(.3+.04*i),pos=u=>[lerp(sx,ex,u),lerp(sy,ey,u)+arc*Math.sin(u*Math.PI)];
        ev.push([t0,()=>{trauma(.3);rocks(sx,gy,8,.5);fx(.5,u=>shock(sx,gy,W*.12*eo(u),1-u,'255,85,45'))}]);ev.push([t0+fl,()=>{boom(ex,ey,.85);rocks(ex,ey,20,1)}]);return{t0,fl,pos,sx,sy,f:0,i}});
      ev.sort((a,b)=>a[0]-b[0]);const au={a:0};
      const st=(b,t)=>{const age=(t-b.t0)/b.fl;if(age<-.55||age>=1)return null;if(age<0){const k=eo((t-(b.t0-.55))/.55);return{x:b.sx,y:lerp(gy+W*.03,b.sy,k),A:k,rot:0,fly:0}}const p=b.pos(Math.pow(age,1.3));return{x:p[0],y:p[1],A:1,rot:age*9+b.i,fly:age}};
      return{dur:4.2,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.4)/.7));dark(tx,ty,.4*vis);
        if(t<1.5){const k=Math.sin(cl(t/1.5)*Math.PI);rune(gx,gy,W*.17,t,RD,.85*k);floorGlow(gx,gy,W*.22,RD,.5*k);casterAura(gx,gy,k*.7,t,dt,au)}
        bl.forEach(b=>{const s=st(b,t);if(!s||!s.fly)return;b.f+=dt*240;while(b.f>1){b.f--;em({x:s.x+rr(-1,1)*W*.01,y:s.y+rr(-1,1)*W*.01,vx:rr(-1,1)*W*.08,vy:rr(-1,1)*W*.08,life:rr(.35,.65),s0:W*rr(.025,.04),s1:W*.008,a:.4,dr:2,bu:W*.2,sw:W*.8})}if(R()<dt*40)em({k:'s',x:s.x,y:s.y,vy:-W*.03,life:1.1,s0:W*.02,s1:W*.07,a:.25})})},
        top(t){bl.forEach(b=>{const s=st(b,t);if(s)boulder(s.x,s.y,W*.05,s.rot,s.A,b.i*5)})}}}

    /* 4. CUỒNG HUYẾT BẠO: tụ cuồng nộ, bùng nổ, sóng nứt đất quét tới đích */
    function mkCuongHuyet(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[],au={a:0},bm={a:0},rn={a:0},cr=[-1,0,1].map(i=>mkCrack(gx+W*.05,gy+i*W*.01,tx+i*W*.05,ty+i*W*.012));
      ev.push([1.6,()=>{flash(gx,gy-W*.08,.4);stomp(gx,gy,1.5);fx(.9,u=>gl(gx,gy-W*.08,W*.6*eo(u),RD,.6*(1-u)*(1-u)))}]);
      ev.push([2.3,()=>{boom(tx,ty,1.7);rocks(tx,ty,40,1.3);fx(1.2,u=>shock(tx,ty,W*.7*eo(u),(1-u)*.8,RD),.05)}]);
      return{dur:5.4,ev,fr(t,dt){const vis=cl(t*2)*(1-cl((t-4.4)/.8));dark(gx,gy,.6*vis);
        if(t<2.6){const k=cl(t/1.5)*(t<1.6?1:.5);rune(gx,gy,W*.2*eo(t/.8),t*1.3,RD,.9*vis);floorGlow(gx,gy,W*.3,RD,.5*k);if(t<1.6){casterAura(gx,gy,k*1.4,t,dt,au);rn.a+=dt*140*k;while(rn.a>1){rn.a--;const a=R()*TAU,d=W*rr(.18,.3),life=.4;em({x:gx+Math.cos(a)*d,y:gy-W*.07+Math.sin(a)*d*.5,vx:-Math.cos(a)*d/life,vy:-Math.sin(a)*d*.5/life,life,s0:W*.014,s1:W*.004,a:.55,dr:0})}}}
        if(t>1.7&&t<3){const f=eo((t-1.7)/.6),fa=1-cl((t-2.6)/.4),x=lerp(gx,tx,f),y=lerp(gy,ty,f);cr.forEach(c=>crack(c,f,fa));
          G.lineCap='round';for(const[w,c,a]of[[W*.12,RD,.2],[W*.055,'255,80,38',.4],[W*.02,'255,185,130',.8]]){G.strokeStyle=`rgba(${c},${a*fa})`;G.lineWidth=w;G.beginPath();G.moveTo(gx+W*.04,gy);G.lineTo(x,y);G.stroke()}
          for(let i=0;i<12;i++){const u=i/11*f;gl(lerp(gx,tx,u),lerp(gy,ty,u),W*.07,RD,.3*fa)}
          bm.a+=dt*320*fa;while(bm.a>1){bm.a--;const u=R()*f;em({x:lerp(gx,tx,u),y:lerp(gy,ty,u),vy:-W*rr(.1,.35),life:rr(.35,.6),s0:W*.03,s1:W*.008,a:.4,dr:1,bu:W*.2,sw:W*.6})}}
        if(t>2.4&&t<3.6&&R()<dt*50)rocks(tx,ty,1,.2,true);
        if(t>2.5&&t<4.2&&R()<dt*28)em({k:'e',x:tx+rr(-.3,.3)*W,y:ty,vy:-W*rr(.1,.4),life:rr(1,1.8),s0:K*rr(.8,1.4),dr:.3})},
        top(t){if(t>.8&&t<2.8){const a=cl((t-.8)/.4)*(1-cl((t-2.3)/.5));D.save();D.textAlign='center';if('letterSpacing'in D)D.letterSpacing=(W*.01)+'px';D.font=`800 ${W*.052}px "Noto Serif","Times New Roman",serif`;D.globalAlpha=a;D.shadowColor='rgba(255,60,30,1)';D.shadowBlur=22*K;
          const g=D.createLinearGradient(W*.15,0,W*.85,0);g.addColorStop(0,'#ffd0a0');g.addColorStop(.5,'#ffffff');g.addColorStop(1,'#ff9a60');D.fillStyle=g;D.fillText('CUỒNG HUYẾT BẠO',W/2,H*.07);D.restore()}}}}


    const skill = [mkDiaThich,mkNguuHong,mkPhiThach,mkCuongHuyet][index]();
    let time = 0, event = 0;
    return (progress) => {
      const end = Math.min(.9999, progress) * skill.dur;
      D.clearRect(0, 0, W, H);
      G.clearRect(0, 0, W, H);
      G.globalCompositeOperation = 'lighter';
      G.lineCap = G.lineJoin = 'round';
      const dt = Math.min(.08, Math.max(0, end - time));
      time = end;
      CLK = end;
      litC = Math.max(0, litC - dt * 3.2);
      while (event < skill.ev.length && skill.ev[event][0] <= time) skill.ev[event++][1]();
      skill.fr(time, dt);
      updateP(dt); drawPD(); drawFX(dt); skill.top?.(time); drawPG(); drawBolts(dt);
      if (F.a > .01) { gl(F.x, F.y, W * .85, CRM, F.a * .8); F.a *= Math.exp(-dt * 7); }
      b1.clearRect(0, 0, B1.width, B1.height);
      b1.drawImage(cG, 0, 0, B1.width, B1.height);
      b2.clearRect(0, 0, B2.width, B2.height);
      b2.drawImage(B1, 0, 0, B2.width, B2.height);
      G.save();
      G.setTransform(1, 0, 0, 1, 0, 0);
      G.globalAlpha = .3; G.drawImage(B1, 0, 0, cG.width, cG.height);
      G.globalAlpha = .4; G.drawImage(B2, 0, 0, cG.width, cG.height);
      G.restore();
    };
  }
  function khongTuoc(layer, W, H, CA, TG, index) {
    const [, D] = canvasLayer(layer, W, H);
    const [cG, G] = canvasLayer(layer, W, H);
    if (!D || !G) return null;
    const K = W / 390;
    const B1 = document.createElement('canvas'), B2 = document.createElement('canvas');
    B1.width = Math.ceil(cG.width / 4); B1.height = Math.ceil(cG.height / 4);
    B2.width = Math.ceil(B1.width / 3); B2.height = Math.ceil(B1.height / 3);
    const b1 = B1.getContext('2d'), b2 = B2.getContext('2d');
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),eio=t=>{t=cl(t);return t*t*(3-2*t)},fr=x=>x-Math.floor(x),rr=(a,b)=>a+R()*(b-a);
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    const nz=x=>{const i=Math.floor(x),f=x-i;return lerp(hs(i),hs(i+1),f*f*(3-2*f))};
    const GLD='255,105,55',ORG='225,50,28',RED='150,18,18',CRM='255,240,250';

    /* ============ nền tảng vẽ: sprite mềm, bloom, hạt ============ */
    const softC={};
    function soft(c){if(softC[c])return softC[c];const s=64,o=document.createElement('canvas');o.width=o.height=s;const g=o.getContext('2d'),r=g.createRadialGradient(32,32,0,32,32,32);
      [[0,1],[.15,.7],[.4,.3],[.7,.07],[1,0]].forEach(([p,a])=>r.addColorStop(p,`rgba(${c},${a})`));g.fillStyle=r;g.fillRect(0,0,s,s);return softC[c]=o}
    function spr(c,x,y,r,col,a){if(a<=.004||r<=.3)return;c.globalAlpha=a>1?1:a;c.drawImage(soft(col),x-r,y-r,r*2,r*2);c.globalAlpha=1}
    const gl=(x,y,r,col,a)=>spr(G,x,y,r,col,a),dk=(x,y,r,col,a)=>spr(D,x,y,r,col,a);
    /* thang màu lửa: trắng nóng → vàng → cam → đỏ sẫm */
    const RS=[[0,255,175,115],[.14,255,100,45],[.42,220,38,24],[.75,125,14,16],[1,46,6,8]],RC=[];
    for(let i=0;i<28;i++){const u=i/27;let j=0;while(j<RS.length-2&&u>RS[j+1][0])j++;const a=RS[j],b=RS[j+1],f=cl((u-a[0])/(b[0]-a[0]));RC.push([1,2,3].map(k=>Math.round(lerp(a[k],b[k],f))).join())}

    function floorGlow(x,y,r,c,a){G.save();G.translate(x,y);G.scale(1,.3);spr(G,0,0,r,c,a);G.restore()}
    function shock(x,y,r,a,col){if(a<=.01||r<4)return;G.save();G.translate(x,y);G.scale(1,.3);const g=G.createRadialGradient(0,0,r*.72,0,0,r);
      g.addColorStop(0,`rgba(${col},0)`);g.addColorStop(.75,`rgba(${col},${a*.35})`);g.addColorStop(.93,`rgba(${col},${a*.9})`);g.addColorStop(1,`rgba(${col},0)`);G.fillStyle=g;G.beginPath();G.arc(0,0,r,0,TAU);G.fill();G.restore()}
    function rune(x,y,r,t,c,a){if(a<=.01||r<=1)return;const g=G;g.save();g.translate(x,y);g.scale(1,.3);spr(g,0,0,r*1.2,c,a*.35);g.lineCap='round';
      const ring=(q,lw,al)=>{for(const[w,m]of[[lw*3,.22],[lw,1]]){g.lineWidth=w;g.strokeStyle=`rgba(${c},${a*al*m})`;g.beginPath();g.arc(0,0,q,0,TAU);g.stroke()}};
      ring(r,2.2*K,.8);ring(r*.84,1.2*K,.6);ring(r*.56,1.2*K,.4);g.strokeStyle=`rgba(${c},${a*.7})`;g.lineWidth=1.6*K;
      for(let i=0;i<16;i++){const th=t*.9+i*TAU/16,co=Math.cos(th),s=Math.sin(th),a0=r*.84,a1=r*(i%2?.96:1.1);g.beginPath();g.moveTo(co*a0,s*a0);g.lineTo(co*a1,s*a1);g.stroke()}
      g.lineWidth=1.4*K;for(const ph of[0,Math.PI/3]){g.beginPath();for(let i=0;i<=3;i++){const th=-t*.6+ph+i*TAU/3;g.lineTo(Math.cos(th)*r*.56,Math.sin(th)*r*.56)}g.stroke()}
      g.restore()}
    function dark(cx,cy,a){if(a<=.003)return;const g=D.createRadialGradient(cx,cy,W*.1,cx,cy,Math.max(W,H)*.85);g.addColorStop(0,'rgba(10,4,30,0)');g.addColorStop(.6,`rgba(10,4,30,${a*.6})`);g.addColorStop(1,`rgba(6,2,22,${Math.min(1,a*1.25)})`);D.fillStyle=g;D.fillRect(0,0,W,H);D.fillStyle=`rgba(30,10,70,${a*.3})`;D.fillRect(0,0,W,H)}

    /* hạt: f=lửa  s=khói  d=mây bụi  e=tàn lửa/tia lửa */
    const P=[];
    function em(o){if(P.length>1700)P.splice(0,50);P.push({x:0,y:0,vx:0,vy:0,age:0,life:1,s0:10,s1:10,a:1,k:'f',dr:1,bu:0,g:0,sw:0,tw:R()*500,c:null,h:0,dh:0,...o})}
    function updateP(dt){for(let i=P.length-1;i>=0;i--){const p=P[i];p.age+=dt;if(p.age>=p.life){P[i]=P[P.length-1];P.pop();continue}
      const k=Math.exp(-p.dr*dt);p.vx*=k;p.vy*=k;p.vy+=(p.g-p.bu)*dt;
      if(p.sw){p.vx+=(nz(p.tw+p.age*2.3)-.5)*p.sw*dt*2;p.vy+=(nz(p.tw+77+p.age*2.1)-.5)*p.sw*dt*.6}
      p.x+=p.vx*dt;p.y+=p.vy*dt}}
    function drawPD(){for(const p of P){const u=p.age/p.life;
      if(p.k==='s'){dk(p.x,p.y,lerp(p.s0,p.s1,eo(u)),p.c||'46,24,16',p.a*Math.min(1,p.age/.15)*Math.pow(1-u,1.3))}
      else if(p.k==='r'){const a=Math.min(1,(1-u)*4),c=p.tw%3;D.save();D.translate(p.x,p.y);D.rotate(p.tw+p.age*((p.tw%7)-3)*3);D.fillStyle=`rgba(${60+c*14},${42+c*8},34,${a})`;D.beginPath();D.moveTo(-p.s0,-p.s0*.5);D.lineTo(p.s0*.3,-p.s0);D.lineTo(p.s0,p.s0*.2);D.lineTo(-p.s0*.2,p.s0*.8);D.closePath();D.fill();D.restore()}
      else if(p.k==='d'){const r=lerp(p.s0,p.s1,eo(u)),a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);dk(p.x,p.y,r,p.c||'150,96,66',a)}}}
    function drawPG(){for(const p of P){const u=p.age/p.life;
      if(p.k==='f'){const a=p.a*Math.pow(1-u,1.4)*Math.min(1,p.age*18);spr(G,p.x,p.y,lerp(p.s0,p.s1,u),RC[Math.min(27,(u*27)|0)],a)}
      else if(p.k==='d'){const a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);spr(G,p.x,p.y-p.s0*.2,lerp(p.s0,p.s1,eo(u))*.8,'255,190,100',a*.22)}
      else if(p.k==='r'){if(u<.45)spr(G,p.x,p.y,p.s0*2.4,'255,110,40',.3*(1-u*2.2))}
      else if(p.k==='c'){spr(G,p.x,p.y,lerp(p.s0,p.s1,u),hue(p.h+p.dh*u),p.a*Math.pow(1-u,1.2)*Math.min(1,p.age*16))}
      else if(p.k==='t'){const a=Math.sin(u*Math.PI)*(.7+.3*Math.sin(p.age*30+p.tw)),r=p.s0*(.6+.4*Math.sin(p.age*20+p.tw)),col=hue(p.h);G.strokeStyle=`rgba(${col},${a})`;G.lineWidth=Math.max(1,K*1.1);G.beginPath();G.moveTo(p.x-r,p.y);G.lineTo(p.x+r,p.y);G.moveTo(p.x,p.y-r);G.lineTo(p.x,p.y+r);G.stroke();spr(G,p.x,p.y,r*.9,col,a*.7);spr(G,p.x,p.y,r*.35,'255,255,255',a)}
      else if(p.k==='v'){feather(p.x,p.y,p.s0*2.2,Math.PI/2+Math.sin(p.age*3+p.tw)*.7,Math.min(1,(1-u)*3)*Math.min(1,p.age*8)*.9,p.h,false)}
      else if(p.k==='e'){const a=Math.min(1,(1-u)*2.2)*(.65+.35*Math.sin(p.age*45+p.tw));G.strokeStyle=`rgba(${p.c||'255,120,55'},${a*.8})`;G.lineWidth=Math.max(1,p.s0*1.1);G.beginPath();G.moveTo(p.x,p.y);G.lineTo(p.x-p.vx*.03,p.y-p.vy*.03);G.stroke();spr(G,p.x,p.y,p.s0*3.2,'255,90,40',a*.55)}}}

    /* hiệu ứng theo thời gian (vòng sóng, chớp sáng, vết cháy…) */
    const FX=[];function fx(life,d,dl=0){FX.push({age:-dl,life,d})}
    function drawFX(dt){for(let i=FX.length-1;i>=0;i--){const f=FX[i];f.age+=dt;if(f.age>=f.life){FX.splice(i,1);continue}if(f.age>=0)f.d(f.age/f.life,f.age)}}
    const HT=[];     // sóng nhiệt (méo nền)
    const BO=[];     // tia sét
    let tr=0,slowT=0,slowD=1,slowF=1,F={a:0,x:0,y:0},litC=0,CLK=0;
    const trauma=v=>{tr=Math.min(1,Math.max(tr,v))},slow=(d,f)=>{slowT=d;slowD=d;slowF=f};
    function flash(x,y,a){F.x=x;F.y=y;F.a=Math.max(F.a,a)}

    /* tia sét phân nhánh */
    function mid(a,b,d,n,res){if(n===0){res.push(b);return}const mx=(a[0]+b[0])/2,my=(a[1]+b[1])/2,dx=b[0]-a[0],dy=b[1]-a[1],L=Math.hypot(dx,dy)||1,o=(R()-.5)*d,m=[mx-dy/L*o,my+dx/L*o];mid(a,m,d/2,n-1,res);mid(m,b,d/2,n-1,res)}
    function mkBolt(x0,y0,x1,y1,depth,n=6){const res=[[x0,y0]];mid([x0,y0],[x1,y1],Math.hypot(x1-x0,y1-y0)*.3,n,res);const out=[{p:res,w:1}];
      if(depth>0)for(let i=4;i<res.length-4;i++)if(R()<.06){const a=res[i],ang=Math.atan2(y1-y0,x1-x0)+(R()<.5?-1:1)*(.35+R()*.5),L=Math.hypot(x1-x0,y1-y0)*(.1+R()*.18);
        mkBolt(a[0],a[1],a[0]+Math.cos(ang)*L,a[1]+Math.sin(ang)*L,depth-1,5).forEach(s=>{s.w*=.5;out.push(s)})}
      return out}
    function strike(x0,y0,x1,y1,w=1,life=.3,depth=1,n=6){BO.push({segs:mkBolt(x0,y0,x1,y1,depth,n),age:0,life,w,seed:R()*99,x0,y0,x1,y1});litC=1}
    function groundArcs(x,y,n=5){for(let i=0;i<n;i++){const a=R()*TAU,L=W*rr(.07,.16);strike(x,y,x+Math.cos(a)*L,y+Math.sin(a)*L*.3,.55,.18,0,4);litC=.4}}
    function drawBolts(dt){G.lineCap='round';G.lineJoin='round';
      for(let i=BO.length-1;i>=0;i--){const b=BO[i];b.age+=dt;if(b.age>=b.life){BO.splice(i,1);continue}const u=b.age/b.life,A=(1-u*u)*(.6+.4*hs(Math.floor(b.age*50)+b.seed));
        for(const[lw,col,m]of[[9,'255,150,40',.26],[3.4,'255,214,110',.7],[1.3,'255,252,235',1]]){G.strokeStyle=`rgba(${col},${A*m})`;
          for(const s of b.segs){G.lineWidth=Math.max(.6,lw*K*s.w*b.w);G.beginPath();s.p.forEach((q,j)=>j?G.lineTo(q[0],q[1]):G.moveTo(q[0],q[1]));G.stroke()}}
        gl(b.x1,b.y1,W*.07*b.w,'255,220,140',A*.8);gl(b.x0,b.y0,W*.05*b.w,'255,220,140',A*.5)}}

    /* mây */
    function mkClouds(n,x0,x1,y0,y1,r0,r1,sd){return Array.from({length:n},(_,i)=>({x:lerp(x0,x1,(i+.5)/n)+(hs(sd+i)-.5)*W*.05,y:lerp(y0,y1,hs(sd+i+9)),r:lerp(r0,r1,hs(sd+i+3)),ph:hs(sd+i+5)*TAU,sp:.15+hs(sd+i)*.2}))}
    function drawClouds(cs,a,lit,t){if(a<=.01)return;for(const c of cs){const x=c.x+Math.sin(t*c.sp+c.ph)*W*.015,y=c.y+Math.cos(t*c.sp*.8+c.ph)*H*.004;
      for(let j=0;j<4;j++){const ox=(hs(j*3+c.ph)-.5)*c.r*1.1,oy=(hs(j*7+c.ph)-.3)*c.r*.35,q=c.r*(.55+.4*hs(j+c.ph*3));dk(x+ox,y+oy,q,'66,46,58',.8*a)}
      gl(x,y+c.r*.3,c.r*.95,'255,160,60',(.08+lit*.55)*a)}}

    /* ============ nổ ============ */
    /* ============ KHỔNG TƯỚC 7 MÀU ============ */
    const HC={};function hue(h){h=((Math.round(h/10)*10)%360+360)%360;if(HC[h])return HC[h];const c=n=>{const k=(n+h/30)%12;return Math.round(255*(.62-.38*Math.max(-1,Math.min(k-3,9-k,1))))};return HC[h]=`${c(0)},${c(8)},${c(4)}`}
    function ringS(x,y,rx,ry,a,col,th=.25){if(a<=.01||rx<3)return;G.save();G.translate(x,y);G.scale(1,ry/rx);const g=G.createRadialGradient(0,0,rx*(1-th),0,0,rx);g.addColorStop(0,`rgba(${col},0)`);g.addColorStop(.6,`rgba(${col},${a*.45})`);g.addColorStop(.9,`rgba(${col},${a})`);g.addColorStop(1,`rgba(${col},0)`);G.fillStyle=g;G.beginPath();G.arc(0,0,rx,0,TAU);G.fill();G.restore()}
    /* lông công: thân, phiến lông cầu vồng, mắt lông nhiều lớp */
    function feather(x,y,L,ang,A,h,eye=true){if(A<=.01||L<2)return;G.save();G.translate(x,y);G.rotate(ang);const w=L*.16,c1=hue(h),c2=hue(h+60);
      G.beginPath();G.moveTo(0,0);G.bezierCurveTo(L*.25,-w*1.3,L*.8,-w*1.1,L,0);G.bezierCurveTo(L*.8,w*1.1,L*.25,w*1.3,0,0);G.closePath();
      const g=G.createLinearGradient(0,0,L,0);g.addColorStop(0,`rgba(${c1},${A*.12})`);g.addColorStop(.7,`rgba(${c1},${A*.45})`);g.addColorStop(1,`rgba(${c2},${A*.65})`);G.fillStyle=g;G.fill();
      G.lineWidth=Math.max(1,K);G.strokeStyle=`rgba(${c2},${A*.75})`;G.stroke();G.beginPath();G.moveTo(0,0);G.lineTo(L,0);G.strokeStyle=`rgba(255,255,255,${A*.5})`;G.stroke();
      if(eye){const ry=w*.95;for(const[k,c,a2]of[[1.3,'40,70,255',.8],[.95,'30,210,210',.9],[.6,'255,215,80',.95],[.28,'210,70,255',1]])spr(G,L*.8,0,ry*k,c,a2*A)}
      G.restore()}
    function runeR(x,y,r,t,a){if(a<=.01||r<2)return;for(let i=0;i<7;i++){const q=r*(1-i*.08);ringS(x,y,q,q*.3,a*.6,hue(i*50+t*60),.12)}
      G.save();G.translate(x,y);G.scale(1,.3);G.lineWidth=2*K;G.lineCap='round';for(let i=0;i<21;i++){const th=t*.9+i*TAU/21;G.strokeStyle=`rgba(${hue(i*17+t*60)},${a*.8})`;G.beginPath();G.moveTo(Math.cos(th)*r*.5,Math.sin(th)*r*.5);G.lineTo(Math.cos(th)*r*.58,Math.sin(th)*r*.58);G.stroke()}spr(G,0,0,r*1.1,'200,160,255',a*.25);G.restore()}
    function auraR(gx,gy,k,t,dt,o){o.a+=dt*120*k;while(o.a>1){o.a--;const a=R()*TAU;em({k:'c',x:gx+Math.cos(a)*W*.06,y:gy+Math.sin(a)*W*.018,vx:rr(-.02,.02)*W,vy:-W*rr(.1,.3),life:rr(.6,1),s0:W*rr(.025,.04),s1:W*.008,a:.45,dr:1,bu:W*.15,h:(t*150+R()*120)%360,dh:60,sw:W*.4})}
      for(let i=0;i<7;i++){const a=t*2.2+i*TAU/7;gl(gx+Math.cos(a)*W*.07,gy-W*.08+Math.sin(a)*W*.03,W*.035,hue(i*50),.6*k)}gl(gx,gy-W*.08,W*.12*k,'220,200,255',.25*k)}
    function pillar(x,y,life){fx(life,u=>{const a=Math.pow(1-u,1.3)*Math.min(1,u*12),w=W*.02,top=H*.03;for(let i=0;i<7;i++){const cx=x+(i-3)*w*.9,g=G.createLinearGradient(0,top,0,y);g.addColorStop(0,`rgba(${hue(i*50)},0)`);g.addColorStop(.3,`rgba(${hue(i*50)},${a*.55})`);g.addColorStop(1,`rgba(${hue(i*50)},${a*.7})`);G.fillStyle=g;G.fillRect(cx-w*.6,top,w*1.2,y-top)}
      const g=G.createLinearGradient(0,top,0,y);g.addColorStop(0,'rgba(255,255,255,0)');g.addColorStop(1,`rgba(255,255,255,${a*.4})`);G.fillStyle=g;G.fillRect(x-w*.9,top,w*1.8,y-top)})}
    function burstC(x,y,p=1){flash(x,y-W*.04,Math.min(.22,.14*p));trauma(.5*p);slow(.09+.05*p,.25);HT.push({x,y,r:W*.28*p,t0:CLK,dur:.8});
      fx(.7,u=>{gl(x,y-W*.04,W*.12*p,'255,255,255',.4*Math.pow(1-u,2.5));for(let i=0;i<7;i++)gl(x,y-W*.04,W*.34*p*(.5+.5*eo(u)),hue(i*50),.1*(1-u)*(1-u))});
      for(let i=0;i<7;i++)fx(1,u=>shock(x,y,W*(.2+.05*i)*p*eo(u),Math.pow(1-u,1.4)*.9,hue(i*50)),i*.05);
      fx(2,(u,age)=>floorGlow(x,y,W*.22*p,hue(age*220),.4*(1-u)),.05);
      for(let i=0;i<Math.round(46*Math.min(p,1.2));i++){const a=R()*TAU,sp=W*rr(.1,.55)*p;em({k:'c',x,y,vx:Math.cos(a)*sp,vy:-Math.abs(Math.sin(a))*sp*1.1,life:rr(.7,1.4),s0:W*rr(.025,.04),s1:W*.01,a:.38,dr:1.2,g:W*.5,h:R()*360,dh:80})}
      for(let i=0;i<Math.round(34*p);i++){const a=R()*TAU,sp=W*rr(.05,.4)*p;em({k:'t',x,y:y-W*.02,vx:Math.cos(a)*sp,vy:-Math.abs(Math.sin(a))*sp,life:rr(.9,1.8),s0:W*rr(.016,.03),g:W*.15,dr:1,h:R()*360})}}

    /* 1. VŨ PHIẾN: xoè đuôi, bảy chiếc lông bay tới đích để lại vệt cầu vồng */
    function mkVuPhien(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,bx=gx-W*.02,by=gy-W*.08,L=W*.2,ev=[],au={a:0};
      const fs=Array.from({length:7},(_,i)=>{const ang=-Math.PI/2-.35+(i-3)*.3,sx=bx+Math.cos(ang)*L,sy=by+Math.sin(ang)*L,ex=tx+(i-3)*W*.02,ey=ty-Math.abs(i-3)*W*.004,cx=(sx+ex)/2,cy=Math.min(sy,ey)-W*(.22+.08*hs(i)),t0=1.1+i*.1,fl=.7;
        ev.push([t0+fl,()=>burstC(ex,ey,i==6?1.3:.5)]);return{ang,sx,sy,ex,ey,cx,cy,t0,fl,h:i*50,f:0,pos:u=>[(1-u)*(1-u)*sx+2*(1-u)*u*cx+u*u*ex,(1-u)*(1-u)*sy+2*(1-u)*u*cy+u*u*ey]}});
      ev.sort((a,b)=>a[0]-b[0]);
      return{dur:3.8,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3)/.7));dark(tx,ty,.4*vis);
        if(t<2.4){const k=Math.sin(cl(t/2.4)*Math.PI);runeR(gx,gy,W*.16,t,.85*k);auraR(gx,gy,k,t,dt,au)}
        const open=eo((t-.2)/.8);
        fs.forEach(f=>{const age=(t-f.t0)/f.fl;if(age<0){feather(bx,by,L*open,f.ang+Math.sin(t*2+f.h)*.02,.95,f.h)}
          else if(age<1){const u=Math.pow(age,1.3),p=f.pos(u),q=f.pos(Math.min(1,u+.02)),ang=Math.atan2(q[1]-p[1],q[0]-p[0]);feather(p[0],p[1],W*.11,ang,1,f.h+age*80);gl(p[0],p[1],W*.05,hue(f.h),.5);
            f.f+=dt*200;while(f.f>1){f.f--;em({k:'c',x:p[0]+rr(-1,1)*W*.006,y:p[1]+rr(-1,1)*W*.006,vx:rr(-1,1)*W*.04,vy:rr(-1,1)*W*.04,life:rr(.4,.8),s0:W*rr(.02,.035),s1:W*.006,a:.5,dr:1.5,h:f.h,dh:70})}
            if(R()<dt*40)em({k:'t',x:p[0],y:p[1],life:rr(.5,1),s0:W*.02,h:f.h+R()*80,dr:2})}})}}}

    /* 2. THẤT SẮC HÀ: tụ cầu bảy màu rồi phóng chùm cầu vồng */
    function mkThatSacHa(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ox=gx+W*.07,oy=gy-W*.1,ax=tx,ay=ty-W*.03,ev=[],au={a:0},ac={c:0,b:0};
      ev.push([1.55,()=>burstC(tx,ty,1.4)]);ev.push([2.0,()=>{fx(.9,u=>{for(let i=0;i<7;i++)shock(tx,ty,W*(.15+.05*i)*eo(u),(1-u)*.8,hue(i*50))});trauma(.4)}]);
      const dx=ax-ox,dy=ay-oy,Ln=Math.hypot(dx,dy),ux=dx/Ln,uy=dy/Ln,nx=-uy,ny=ux;
      return{dur:4.2,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.4)/.7));dark(tx,ty,.45*vis);
        if(t<3){const k=Math.sin(cl(t/3)*Math.PI*.9+.1);runeR(gx,gy,W*.16,t,.8*vis);auraR(gx,gy,k*.6,t,dt,au)}
        if(t<1.5){const k=eo(t/1.2);for(let i=0;i<7;i++){const a=t*3+i*TAU/7;gl(ox+Math.cos(a)*W*.05*k,oy+Math.sin(a)*W*.05*k,W*.05*k,hue(i*50),.8)}gl(ox,oy,W*.07*k,'255,255,255',.9*k);gl(ox,oy,W*.16*k,'200,180,255',.35*k);
          ac.c+=dt*160*k;while(ac.c>1){ac.c--;const a=R()*TAU,d=W*rr(.12,.22),life=.3;em({k:'c',x:ox+Math.cos(a)*d,y:oy+Math.sin(a)*d,vx:-Math.cos(a)*d/life,vy:-Math.sin(a)*d/life,life,s0:W*.016,s1:W*.005,a:.6,dr:0,h:R()*360})}}
        if(t>1.3&&t<2.9){const f=eo((t-1.3)/.25),fa=1-cl((t-2.4)/.5),ex=lerp(ox,ax,f),ey=lerp(oy,ay,f);G.lineCap='round';G.lineJoin='round';
          for(let i=0;i<7;i++){const off=(i-3)*W*.013;for(const[w,a]of[[W*.024,.22],[W*.009,.85]]){G.strokeStyle=`rgba(${hue(i*50)},${a*fa})`;G.lineWidth=w;G.beginPath();for(let j=0;j<=22;j++){const u=j/22,wv=Math.sin(u*9-t*14+i*.9)*W*.006*(.4+u);const x=lerp(ox,ex,u)+nx*(off+wv),y=lerp(oy,ey,u)+ny*(off+wv);j?G.lineTo(x,y):G.moveTo(x,y)}G.stroke()}}
          G.strokeStyle=`rgba(255,255,255,${.4*fa})`;G.lineWidth=W*.006;G.beginPath();G.moveTo(ox,oy);G.lineTo(ex,ey);G.stroke();gl(ox,oy,W*.07,'255,255,255',.45*fa);gl(ex,ey,W*.05,'255,255,255',.4*fa);
          ac.b+=dt*160*fa;while(ac.b>1){ac.b--;const u=R()*f;em({k:R()<.3?'t':'c',x:lerp(ox,ex,u)+nx*rr(-.05,.05)*W,y:lerp(oy,ey,u)+ny*rr(-.05,.05)*W,vy:-W*rr(0,.1),life:rr(.4,.9),s0:W*rr(.016,.03),s1:W*.006,a:.5,dr:1,h:R()*360,dh:60})}}}}}

    /* 3. KHAI BÌNH: mở đuôi khổng lồ, các mắt lông phóng sao băng hội tụ, trụ sáng giáng xuống */
    function mkKhaiBinh(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,bx=gx,by=gy-W*.03,L=W*.3,n=11,ev=[],au={a:0};
      const fs=Array.from({length:n},(_,i)=>{const ang=-Math.PI*.96+i*(Math.PI*.92/(n-1)),ex=bx+Math.cos(ang)*L*.8,ey=by+Math.sin(ang)*L*.8,t0=1.5+i*.07,fl=.5,cx=(ex+tx)/2+(i-5)*W*.01,cy=Math.min(ey,ty)-W*.1;
        return{ang,ex,ey,t0,fl,h:i*33,f:0,pos:u=>[(1-u)*(1-u)*ex+2*(1-u)*u*cx+u*u*tx,(1-u)*(1-u)*ey+2*(1-u)*u*cy+u*u*ty]}});
      ev.push([2.35,()=>{burstC(tx,ty,1.5);pillar(tx,ty,1);for(let i=0;i<7;i++)fx(1.4,u=>ringS(tx,ty,W*(.06+.045*i)*(.5+.5*eo(u)),W*(.06+.045*i)*.3*(.5+.5*eo(u)),(1-u)*.9,hue(i*50),.2),i*.03)}]);
      return{dur:4.4,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.6)/.7));dark(tx,ty,.45*vis);
        if(t<.8){const k=cl(t/.6);runeR(gx,gy,W*.17,t,.85*k);auraR(gx,gy,k,t,dt,au)}
        const fa=1-cl((t-3.2)/.8),pu=.75+.25*Math.sin(t*6);
        fs.forEach((f,i)=>{const k=eo((t-.4-i*.04)/.5);if(k>0)feather(bx,by,L*k,f.ang,.95*fa,f.h);const g=(t-f.t0)/f.fl;
          if(t>1.4&&t<f.t0+.1)gl(f.ex,f.ey,W*.05*pu,hue(f.h),.6*fa);
          if(g>=0&&g<1){const p=f.pos(Math.pow(g,1.2));gl(p[0],p[1],W*.05,hue(f.h),.9);gl(p[0],p[1],W*.02,'255,255,255',1);f.f+=dt*220;while(f.f>1){f.f--;em({k:'c',x:p[0]+rr(-1,1)*W*.005,y:p[1]+rr(-1,1)*W*.005,vx:rr(-1,1)*W*.03,vy:rr(-1,1)*W*.03,life:rr(.4,.8),s0:W*rr(.02,.035),s1:W*.006,a:.5,dr:1.5,h:f.h,dh:80})}}});
        if(t>2.35&&t<3.6){const k=1-cl((t-2.35)/1.3);floorGlow(tx,ty,W*.35,hue(t*200),.35*k);if(R()<dt*60*k)em({k:'t',x:tx+rr(-.2,.2)*W,y:ty+rr(-.04,.04)*W,vy:-W*rr(.05,.25),life:rr(.8,1.5),s0:W*rr(.015,.028),h:R()*360,dr:.5})}}}}

    /* 4. THẦN QUANG: cầu vồng khổng lồ bắc ngang, lông rơi như mưa, sụp xuống nổ lớn */
    function mkThanQuang(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[],au={a:0},ac={f:0,c:0,s:0};
      const P0=[gx,gy-W*.03],P1=[tx,ty-W*.03],arc=v=>[lerp(P0[0],P1[0],v),lerp(P0[1],P1[1],v)-Math.sin(Math.PI*v)*W*.5];
      ev.push([2.6,()=>{burstC(tx,ty,1.8);pillar(tx,ty,1.4);fx(1.4,u=>{for(let i=0;i<7;i++)shock(tx,ty,W*(.3+.07*i)*eo(u),(1-u)*.8,hue(i*50))});trauma(1)}]);
      ev.push([2.75,()=>burstC(tx+W*.05,ty,1)]);
      return{dur:5.6,ev,fr(t,dt){const vis=cl(t*2)*(1-cl((t-4.6)/.8));dark(tx,ty,.6*vis);
        if(t<2.8){runeR(gx,gy,W*.18,t,.8*vis);runeR(tx,ty,W*.3*eo(t),t*.8,.6*vis*cl(t/.6));auraR(gx,gy,.7,t,dt,au)}
        const pr=eo((t-.6)/1.3),fa=1-cl((t-2.4)/.3);
        if(pr>0&&fa>0){G.lineCap='round';G.lineJoin='round';const N=44,m=Math.floor(N*pr);
          for(let i=0;i<7;i++){const off=(i-3)*W*.016;for(const[w,a]of[[W*.03,.18],[W*.013,.75]]){G.strokeStyle=`rgba(${hue(i*50)},${a*fa})`;G.lineWidth=w;G.beginPath();for(let j=0;j<=m;j++){const v=j/N,p=arc(v),q=arc(Math.min(1,v+.01)),nl=Math.hypot(q[0]-p[0],q[1]-p[1])||1,nx=-(q[1]-p[1])/nl,ny=(q[0]-p[0])/nl;j?G.lineTo(p[0]+nx*off,p[1]+ny*off):G.moveTo(p[0]+nx*off,p[1]+ny*off)}G.stroke()}}
          const h=arc(pr);gl(h[0],h[1],W*.1,'255,255,255',.5*fa);
          ac.f+=dt*34*fa;while(ac.f>1){ac.f--;const v=R()*pr,p=arc(v);em({k:'v',x:p[0]+rr(-1,1)*W*.02,y:p[1],vx:rr(-.04,.04)*W,vy:W*rr(.05,.15),g:W*.25,dr:.5,s0:W*rr(.035,.06),life:rr(1.4,2.2),h:v*320+R()*40,tw:R()*6})}}
        if(t>1.9&&t<2.6){ac.c+=dt*260;while(ac.c>1){ac.c--;const v=R(),p=arc(v),life=.5;em({k:'c',x:p[0],y:p[1],vx:(tx-p[0])/life,vy:(ty-p[1])/life,life,s0:W*.025,s1:W*.01,a:.5,dr:0,h:v*320})}}
        if(t>2.7&&t<4.6){const k=1-cl((t-2.7)/1.9);floorGlow(tx,ty,W*.4,hue(t*200),.4*k);ac.s+=dt*50*k;while(ac.s>1){ac.s--;em({k:R()<.5?'t':'v',x:tx+rr(-.4,.4)*W,y:ty-H*rr(.1,.35),vx:rr(-.03,.03)*W,vy:W*rr(.05,.2),g:W*.12,s0:W*rr(.02,.04),life:rr(1.2,2),h:R()*360,tw:R()*6,dr:.3})}}},
        top(t){if(t>.8&&t<3.2){const a=cl((t-.8)/.4)*(1-cl((t-2.7)/.5));D.save();D.textAlign='center';if('letterSpacing'in D)D.letterSpacing=(W*.008)+'px';D.font=`800 ${W*.05}px "Noto Serif","Times New Roman",serif`;D.globalAlpha=a;D.shadowColor='rgba(190,120,255,1)';D.shadowBlur=22*K;
          const g=D.createLinearGradient(W*.12,0,W*.88,0);['#ff7a9a','#ffb76a','#fff08a','#8affb0','#7ad8ff','#a99bff','#e58aff'].forEach((c,i)=>g.addColorStop(i/6,c));D.fillStyle=g;D.fillText('THẤT SẮC KHỔNG TƯỚC',W/2,H*.07);D.restore()}}}}


    const skill = [mkVuPhien,mkThatSacHa,mkKhaiBinh,mkThanQuang][index]();
    let time = 0, event = 0;
    return (progress) => {
      const end = Math.min(.9999, progress) * skill.dur;
      D.clearRect(0, 0, W, H);
      G.clearRect(0, 0, W, H);
      G.globalCompositeOperation = 'lighter';
      G.lineCap = G.lineJoin = 'round';
      const dt = Math.min(.08, Math.max(0, end - time));
      time = end;
      CLK = end;
      litC = Math.max(0, litC - dt * 3.2);
      while (event < skill.ev.length && skill.ev[event][0] <= time) skill.ev[event++][1]();
      skill.fr(time, dt);
      updateP(dt); drawPD(); drawFX(dt); skill.top?.(time); drawPG(); drawBolts(dt);
      if (F.a > .01) { gl(F.x, F.y, W * .85, CRM, F.a * .8); F.a *= Math.exp(-dt * 7); }
      b1.clearRect(0, 0, B1.width, B1.height);
      b1.drawImage(cG, 0, 0, B1.width, B1.height);
      b2.clearRect(0, 0, B2.width, B2.height);
      b2.drawImage(B1, 0, 0, B2.width, B2.height);
      G.save();
      G.setTransform(1, 0, 0, 1, 0, 0);
      G.globalAlpha = .3; G.drawImage(B1, 0, 0, cG.width, cG.height);
      G.globalAlpha = .4; G.drawImage(B2, 0, 0, cG.width, cG.height);
      G.restore();
    };
  }
  function kyLan(layer, W, H, CA, TG, index) {
    const [, D] = canvasLayer(layer, W, H);
    const [cG, G] = canvasLayer(layer, W, H);
    if (!D || !G) return null;
    const K = W / 390;
    const B1 = document.createElement('canvas'), B2 = document.createElement('canvas');
    B1.width = Math.ceil(cG.width / 4); B1.height = Math.ceil(cG.height / 4);
    B2.width = Math.ceil(B1.width / 3); B2.height = Math.ceil(B1.height / 3);
    const b1 = B1.getContext('2d'), b2 = B2.getContext('2d');
    const TAU=Math.PI*2,R=Math.random,lerp=(a,b,t)=>a+(b-a)*t,cl=(x,a=0,b=1)=>Math.min(b,Math.max(a,x)),eo=t=>1-Math.pow(1-cl(t),3),eio=t=>{t=cl(t);return t*t*(3-2*t)},fr=x=>x-Math.floor(x),rr=(a,b)=>a+R()*(b-a);
    const hs=n=>{const x=Math.sin(n*127.1+311.7)*43758.5453;return x-Math.floor(x)};
    const nz=x=>{const i=Math.floor(x),f=x-i;return lerp(hs(i),hs(i+1),f*f*(3-2*f))};
    const GLD='255,205,90',ORG='255,120,35',RED='190,35,15',CRM='255,246,215';

    /* ============ nền tảng vẽ: sprite mềm, bloom, hạt ============ */
    const softC={};
    function soft(c){if(softC[c])return softC[c];const s=64,o=document.createElement('canvas');o.width=o.height=s;const g=o.getContext('2d'),r=g.createRadialGradient(32,32,0,32,32,32);
      [[0,1],[.15,.7],[.4,.3],[.7,.07],[1,0]].forEach(([p,a])=>r.addColorStop(p,`rgba(${c},${a})`));g.fillStyle=r;g.fillRect(0,0,s,s);return softC[c]=o}
    function spr(c,x,y,r,col,a){if(a<=.004||r<=.3)return;c.globalAlpha=a>1?1:a;c.drawImage(soft(col),x-r,y-r,r*2,r*2);c.globalAlpha=1}
    const gl=(x,y,r,col,a)=>spr(G,x,y,r,col,a),dk=(x,y,r,col,a)=>spr(D,x,y,r,col,a);
    /* thang màu lửa: trắng nóng → vàng → cam → đỏ sẫm */
    const RS=[[0,255,232,160],[.16,255,200,86],[.42,255,125,36],[.72,205,50,18],[1,100,22,10]],RC=[];
    for(let i=0;i<28;i++){const u=i/27;let j=0;while(j<RS.length-2&&u>RS[j+1][0])j++;const a=RS[j],b=RS[j+1],f=cl((u-a[0])/(b[0]-a[0]));RC.push([1,2,3].map(k=>Math.round(lerp(a[k],b[k],f))).join())}

    function floorGlow(x,y,r,c,a){G.save();G.translate(x,y);G.scale(1,.3);spr(G,0,0,r,c,a);G.restore()}
    function shock(x,y,r,a,col){if(a<=.01||r<4)return;G.save();G.translate(x,y);G.scale(1,.3);const g=G.createRadialGradient(0,0,r*.72,0,0,r);
      g.addColorStop(0,`rgba(${col},0)`);g.addColorStop(.75,`rgba(${col},${a*.35})`);g.addColorStop(.93,`rgba(${col},${a*.9})`);g.addColorStop(1,`rgba(${col},0)`);G.fillStyle=g;G.beginPath();G.arc(0,0,r,0,TAU);G.fill();G.restore()}
    function rune(x,y,r,t,c,a){if(a<=.01||r<=1)return;const g=G;g.save();g.translate(x,y);g.scale(1,.3);spr(g,0,0,r*1.2,c,a*.35);g.lineCap='round';
      const ring=(q,lw,al)=>{for(const[w,m]of[[lw*3,.22],[lw,1]]){g.lineWidth=w;g.strokeStyle=`rgba(${c},${a*al*m})`;g.beginPath();g.arc(0,0,q,0,TAU);g.stroke()}};
      ring(r,2.2*K,.8);ring(r*.84,1.2*K,.6);ring(r*.56,1.2*K,.4);g.strokeStyle=`rgba(${c},${a*.7})`;g.lineWidth=1.6*K;
      for(let i=0;i<16;i++){const th=t*.9+i*TAU/16,co=Math.cos(th),s=Math.sin(th),a0=r*.84,a1=r*(i%2?.96:1.1);g.beginPath();g.moveTo(co*a0,s*a0);g.lineTo(co*a1,s*a1);g.stroke()}
      g.lineWidth=1.4*K;for(const ph of[0,Math.PI/3]){g.beginPath();for(let i=0;i<=3;i++){const th=-t*.6+ph+i*TAU/3;g.lineTo(Math.cos(th)*r*.56,Math.sin(th)*r*.56)}g.stroke()}
      g.restore()}
    function dark(cx,cy,a){if(a<=.003)return;const g=D.createRadialGradient(cx,cy,W*.1,cx,cy,Math.max(W,H)*.85);g.addColorStop(0,'rgba(24,4,0,0)');g.addColorStop(.6,`rgba(24,4,0,${a*.55})`);g.addColorStop(1,`rgba(24,4,0,${a})`);D.fillStyle=g;D.fillRect(0,0,W,H)}

    /* hạt: f=lửa  s=khói  d=mây bụi  e=tàn lửa/tia lửa */
    const P=[];
    function em(o){if(P.length>1700)P.splice(0,50);P.push({x:0,y:0,vx:0,vy:0,age:0,life:1,s0:10,s1:10,a:1,k:'f',dr:1,bu:0,g:0,sw:0,tw:R()*500,c:null,...o})}
    function updateP(dt){for(let i=P.length-1;i>=0;i--){const p=P[i];p.age+=dt;if(p.age>=p.life){P[i]=P[P.length-1];P.pop();continue}
      const k=Math.exp(-p.dr*dt);p.vx*=k;p.vy*=k;p.vy+=(p.g-p.bu)*dt;
      if(p.sw){p.vx+=(nz(p.tw+p.age*2.3)-.5)*p.sw*dt*2;p.vy+=(nz(p.tw+77+p.age*2.1)-.5)*p.sw*dt*.6}
      p.x+=p.vx*dt;p.y+=p.vy*dt}}
    function drawPD(){for(const p of P){const u=p.age/p.life;
      if(p.k==='s'){dk(p.x,p.y,lerp(p.s0,p.s1,eo(u)),p.c||'46,24,16',p.a*Math.min(1,p.age/.15)*Math.pow(1-u,1.3))}
      else if(p.k==='d'){const r=lerp(p.s0,p.s1,eo(u)),a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);dk(p.x,p.y,r,p.c||'150,96,66',a)}}}
    function drawPG(){for(const p of P){const u=p.age/p.life;
      if(p.k==='f'){const a=p.a*Math.pow(1-u,1.4)*Math.min(1,p.age*18);spr(G,p.x,p.y,lerp(p.s0,p.s1,u),RC[Math.min(27,(u*27)|0)],a)}
      else if(p.k==='d'){const a=p.a*Math.min(1,p.age/.12)*Math.pow(1-u,1.1);spr(G,p.x,p.y-p.s0*.2,lerp(p.s0,p.s1,eo(u))*.8,'255,190,100',a*.22)}
      else if(p.k==='e'){const a=Math.min(1,(1-u)*2.2)*(.65+.35*Math.sin(p.age*45+p.tw));G.strokeStyle=`rgba(${p.c||'255,196,90'},${a*.8})`;G.lineWidth=Math.max(1,p.s0*1.1);G.beginPath();G.moveTo(p.x,p.y);G.lineTo(p.x-p.vx*.03,p.y-p.vy*.03);G.stroke();spr(G,p.x,p.y,p.s0*3.2,'255,170,60',a*.55)}}}

    /* hiệu ứng theo thời gian (vòng sóng, chớp sáng, vết cháy…) */
    const FX=[];function fx(life,d,dl=0){FX.push({age:-dl,life,d})}
    function drawFX(dt){for(let i=FX.length-1;i>=0;i--){const f=FX[i];f.age+=dt;if(f.age>=f.life){FX.splice(i,1);continue}if(f.age>=0)f.d(f.age/f.life,f.age)}}
    const HT=[];     // sóng nhiệt (méo nền)
    const BO=[];     // tia sét
    let tr=0,slowT=0,slowD=1,slowF=1,F={a:0,x:0,y:0},litC=0,CLK=0;
    const trauma=v=>{tr=Math.min(1,Math.max(tr,v))},slow=(d,f)=>{slowT=d;slowD=d;slowF=f};
    function flash(x,y,a){F.x=x;F.y=y;F.a=Math.max(F.a,a)}

    /* tia sét phân nhánh */
    function mid(a,b,d,n,res){if(n===0){res.push(b);return}const mx=(a[0]+b[0])/2,my=(a[1]+b[1])/2,dx=b[0]-a[0],dy=b[1]-a[1],L=Math.hypot(dx,dy)||1,o=(R()-.5)*d,m=[mx-dy/L*o,my+dx/L*o];mid(a,m,d/2,n-1,res);mid(m,b,d/2,n-1,res)}
    function mkBolt(x0,y0,x1,y1,depth,n=6){const res=[[x0,y0]];mid([x0,y0],[x1,y1],Math.hypot(x1-x0,y1-y0)*.3,n,res);const out=[{p:res,w:1}];
      if(depth>0)for(let i=4;i<res.length-4;i++)if(R()<.06){const a=res[i],ang=Math.atan2(y1-y0,x1-x0)+(R()<.5?-1:1)*(.35+R()*.5),L=Math.hypot(x1-x0,y1-y0)*(.1+R()*.18);
        mkBolt(a[0],a[1],a[0]+Math.cos(ang)*L,a[1]+Math.sin(ang)*L,depth-1,5).forEach(s=>{s.w*=.5;out.push(s)})}
      return out}
    function strike(x0,y0,x1,y1,w=1,life=.3,depth=1,n=6){BO.push({segs:mkBolt(x0,y0,x1,y1,depth,n),age:0,life,w,seed:R()*99,x0,y0,x1,y1});litC=1}
    function groundArcs(x,y,n=5){for(let i=0;i<n;i++){const a=R()*TAU,L=W*rr(.07,.16);strike(x,y,x+Math.cos(a)*L,y+Math.sin(a)*L*.3,.55,.18,0,4);litC=.4}}
    function drawBolts(dt){G.lineCap='round';G.lineJoin='round';
      for(let i=BO.length-1;i>=0;i--){const b=BO[i];b.age+=dt;if(b.age>=b.life){BO.splice(i,1);continue}const u=b.age/b.life,A=(1-u*u)*(.6+.4*hs(Math.floor(b.age*50)+b.seed));
        for(const[lw,col,m]of[[9,'255,150,40',.26],[3.4,'255,214,110',.7],[1.3,'255,252,235',1]]){G.strokeStyle=`rgba(${col},${A*m})`;
          for(const s of b.segs){G.lineWidth=Math.max(.6,lw*K*s.w*b.w);G.beginPath();s.p.forEach((q,j)=>j?G.lineTo(q[0],q[1]):G.moveTo(q[0],q[1]));G.stroke()}}
        gl(b.x1,b.y1,W*.07*b.w,'255,220,140',A*.8);gl(b.x0,b.y0,W*.05*b.w,'255,220,140',A*.5)}}

    /* mây */
    function mkClouds(n,x0,x1,y0,y1,r0,r1,sd){return Array.from({length:n},(_,i)=>({x:lerp(x0,x1,(i+.5)/n)+(hs(sd+i)-.5)*W*.05,y:lerp(y0,y1,hs(sd+i+9)),r:lerp(r0,r1,hs(sd+i+3)),ph:hs(sd+i+5)*TAU,sp:.15+hs(sd+i)*.2}))}
    function drawClouds(cs,a,lit,t){if(a<=.01)return;for(const c of cs){const x=c.x+Math.sin(t*c.sp+c.ph)*W*.015,y=c.y+Math.cos(t*c.sp*.8+c.ph)*H*.004;
      for(let j=0;j<4;j++){const ox=(hs(j*3+c.ph)-.5)*c.r*1.1,oy=(hs(j*7+c.ph)-.3)*c.r*.35,q=c.r*(.55+.4*hs(j+c.ph*3));dk(x+ox,y+oy,q,'66,46,58',.8*a)}
      gl(x,y+c.r*.3,c.r*.95,'255,160,60',(.08+lit*.55)*a)}}

    /* ============ nổ ============ */
    function boom(x,y,p=1,o={}){const L=o.l;flash(x,y-W*.04,Math.min(.42,.3*p));trauma(.5*p);slow(.1+.06*p,L?.4:.22);
      HT.push({x,y,r:W*.3*p,t0:CLK,dur:.9});
      fx(.55,u=>{gl(x,y-W*.03,W*.34*p*(.55+.45*eo(u)),'255,150,45',.6*(1-u)*(1-u));gl(x,y-W*.04,W*.13*p,CRM,.8*Math.pow(1-u,3))});
      fx(1,u=>shock(x,y,W*.44*p*eo(u),Math.pow(1-u,1.4),L?CRM:GLD));
      fx(1.1,u=>shock(x,y,W*.3*p*eo(u),Math.pow(1-u,1.6),'255,130,40'),.08);
      fx(2.4,u=>{D.save();D.translate(x,y);D.scale(1,.3);spr(D,0,0,W*.12*p,'20,8,4',.4*(1-u*u));D.restore()});
      fx(2.2,(u,age)=>floorGlow(x,y,W*.2*p,'255,110,30',.34*(1-u)*(.85+.15*Math.sin(age*31))),.1);
      const f=(L?.4:1)*p;
      for(let i=0;i<Math.round(48*f);i++)em({x:x+rr(-.04,.04)*W*p,y,vx:rr(-.08,.08)*W*p,vy:-W*rr(.15,.75)*p,life:rr(.55,1.2),s0:W*rr(.025,.05)*p,s1:W*.01,a:.36,dr:1.6,bu:W*.25,sw:W*1.2});
      for(let i=0;i<Math.round(26*f);i++){const a=R()*TAU;em({x:x+Math.cos(a)*W*.02,y:y+Math.sin(a)*W*.006,vx:Math.cos(a)*W*rr(.12,.36)*p,vy:-W*rr(.03,.15)+Math.sin(a)*W*.05,life:rr(.4,.8),s0:W*rr(.02,.035)*p,s1:W*.008,a:.34,dr:2,bu:W*.2,sw:W*.8})}
      for(let i=0;i<Math.round(34*p);i++){const sp=W*rr(.2,.8)*p,a=R()*Math.PI;em({k:'e',x,y:y-W*.01,vx:Math.cos(a)*sp,vy:-Math.sin(a)*sp*1.1,life:rr(.8,1.8),s0:K*rr(.8,1.5),g:W*1.1,dr:.35,c:L?'255,240,200':null})}
      for(let i=0;i<Math.round(14*p);i++)em({k:'s',x:x+rr(-.05,.05)*W,y:y-W*.01,vx:rr(-.04,.04)*W,vy:-W*rr(.05,.16),life:rr(1.8,3),s0:W*.05,s1:W*rr(.1,.17)*p,a:.45,dr:.8});
      for(let i=0;i<Math.round(20*p);i++){const a=R()*TAU;em({k:'s',x:x+Math.cos(a)*W*.02,y:y+Math.sin(a)*W*.006,vx:Math.cos(a)*W*rr(.25,.55)*p,vy:Math.sin(a)*W*.06,life:rr(1,2),s0:W*.03,s1:W*.09*p,a:.32,dr:2.2,bu:W*.02,c:'70,36,18'})}}

    function strand(c,x,y,ang,L,w,ph,t,A,c0,c1){if(A<=0)return;const n=10,Lp=[],Rp=[];let px=x,py=y;
      for(let i=0;i<=n;i++){const u=i/n,a=ang+Math.sin(t*3.2-u*4.5+ph)*.5*u,ww=w*Math.pow(1-u,.8)+w*.08,nx=-Math.sin(a),ny=Math.cos(a);Lp.push([px+nx*ww,py+ny*ww]);Rp.push([px-nx*ww,py-ny*ww]);px+=Math.cos(a)*L/n;py+=Math.sin(a)*L/n}
      const g=c.createLinearGradient(x,y,px,py);g.addColorStop(0,`rgba(${c0},${.9*A})`);g.addColorStop(1,`rgba(${c1},0)`);
      c.beginPath();Lp.forEach((p,i)=>i?c.lineTo(p[0],p[1]):c.moveTo(p[0],p[1]));for(let i=n;i>=0;i--)c.lineTo(Rp[i][0],Rp[i][1]);c.closePath();c.fillStyle=g;c.fill()}
    function qilin(cx,cy,s,t,dir,A,m=0){if(A<=0)return;const px=1.5*K/s,Cs=[D,G];Cs.forEach(c=>{c.save();c.translate(cx,cy);c.scale(dir*s,s)});
      strand(D,-.2,.08,Math.PI-.35,1.5,.17,0,t,A*.6,'125,22,12','60,8,4');
      for(let i=0;i<20;i++){const u=i/19;strand(G,-.12-.38*u,-.32+.42*u,Math.PI*1.18+(u-.5)*1.2,.9+.6*hs(i),.055,i*.7,t,A,i%3?GLD:CRM,RED)}
      if(m>.02){D.beginPath();D.moveTo(.15,.13);D.lineTo(.78,.1);D.lineTo(.78,.1+m*.45);D.lineTo(.15,.2);D.closePath();D.fillStyle=`rgba(50,4,2,${A})`;D.fill()}
      const jaw=new Path2D();jaw.moveTo(.15,.13);jaw.lineTo(.78,.1+m*.45);jaw.lineTo(.7,.2+m*.5);jaw.lineTo(.35,.3+m*.4);jaw.lineTo(-.05,.34+m*.2);jaw.lineTo(-.2,.2);jaw.closePath();D.fillStyle=`rgba(95,13,8,${A})`;D.fill(jaw);
      const hg=D.createLinearGradient(0,-.35,0,.3);hg.addColorStop(0,`rgba(238,100,36,${A})`);hg.addColorStop(.55,`rgba(190,56,22,${A})`);hg.addColorStop(1,`rgba(115,16,10,${A})`);
      const hd=new Path2D();hd.moveTo(-.45,.12);hd.bezierCurveTo(-.45,-.2,-.2,-.34,.15,-.33);hd.bezierCurveTo(.4,-.32,.55,-.2,.72,-.12);hd.bezierCurveTo(.82,-.08,.88,-.02,.86,.06);hd.bezierCurveTo(.84,.12,.7,.1,.55,.12);hd.lineTo(.15,.13);hd.bezierCurveTo(-.1,.2,-.3,.22,-.45,.12);hd.closePath();
      D.fillStyle=hg;D.fill(hd);G.strokeStyle=`rgba(${GLD},${.5*A})`;G.lineWidth=px;G.stroke(hd);
      const hn=D.createLinearGradient(-.62,-.95,.02,-.3);hn.addColorStop(0,`rgba(255,215,120,${A})`);hn.addColorStop(1,`rgba(255,248,222,${A})`);
      const horn=new Path2D();horn.moveTo(.02,-.3);horn.quadraticCurveTo(-.2,-.75,-.62,-.95);horn.quadraticCurveTo(-.3,-.62,.18,-.3);horn.closePath();D.fillStyle=hn;D.fill(horn);G.strokeStyle=`rgba(${GLD},${.55*A})`;G.stroke(horn);
      if(m>.03){D.fillStyle=`rgba(255,244,220,${A})`;for(let i=0;i<4;i++){const x=.45+i*.1;D.beginPath();D.moveTo(x,.115);D.lineTo(x+.035,.115);D.lineTo(x+.018,.17);D.closePath();D.fill()}}
      G.strokeStyle=`rgba(${GLD},${.32*A})`;G.lineWidth=px*.7;for(let r=0;r<3;r++)for(let i=0;i<4;i++){G.beginPath();G.arc(-.3+i*.13+(r%2)*.065,-.02+r*.08,.045,.1,Math.PI-.1);G.stroke()}
      G.fillStyle=`rgba(255,215,90,${A})`;G.beginPath();G.moveTo(.2,-.17);G.quadraticCurveTo(.32,-.25,.43,-.14);G.quadraticCurveTo(.3,-.1,.2,-.17);G.fill();
      D.strokeStyle=`rgba(60,5,0,${A})`;D.lineWidth=px*1.2;D.beginPath();D.moveTo(.32,-.21);D.lineTo(.32,-.12);D.stroke();
      for(const[o,a]of[[0,.82],[.04,.95]])strand(G,.82,.06+o,Math.PI*a,1.1,.035,o*30,t,A,GLD,ORG);
      Cs.forEach(c=>c.restore());gl(cx+dir*.31*s,cy-.16*s,s*.1,ORG,.7*A);gl(cx,cy,s*.9,RED,.1*A)}

    /* ============ 1. LÂN HỎA ============ */
    function mkLanHoa(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[];
      const fb=[0,1,2].map(i=>{const t0=.7+i*.3,fl=.8,sx=gx+W*.01,sy=gy-W*.1,ex=tx+(i-1)*W*.06,ey=ty+(i-1)*W*.012,arc=-W*(.28+.05*i),pos=u=>[lerp(sx,ex,u),lerp(sy,ey,u)+arc*Math.sin(u*Math.PI)];
        ev.push([t0+fl,()=>boom(ex,ey,i==2?1:.75)]);return{t0,fl,pos,f:0,s:0,e:0}});
      ev.sort((a,b)=>a[0]-b[0]);let ce=0;
      return{dur:4.2,ev,fr(t,dt){const vis=cl(t*2.5)*(1-cl((t-3.4)/.7));dark(tx,ty,.4*vis);
        if(t<1.5){const a=Math.sin(cl(t/1.5)*Math.PI);rune(gx,gy,W*.15*(.6+.4*eo(t/.7)),t,GLD,.85*a);floorGlow(gx,gy,W*.2,ORG,.5*a);ce+=dt*60*a;while(ce>1){ce--;const q=R()*TAU;em({k:'e',x:gx+Math.cos(q)*W*.13,y:gy+Math.sin(q)*W*.04,vx:rr(-.02,.02)*W,vy:-W*rr(.1,.28),life:rr(.6,1.1),s0:K*rr(.7,1.2),dr:.6})}}
        for(const f of fb){const age=(t-f.t0)/f.fl;if(age<0||age>=1)continue;const u=Math.pow(age,1.4),p=f.pos(u),q=f.pos(Math.min(1,u+.02)),L=Math.hypot(q[0]-p[0],q[1]-p[1])||1,dx=(q[0]-p[0])/L,dy=(q[1]-p[1])/L;
          gl(p[0],p[1],W*.11,ORG,.5*vis);gl(p[0],p[1],W*.06,'255,190,70',.85);gl(p[0],p[1],W*.028,CRM,1);
          f.f+=dt*230;while(f.f>1){f.f--;em({x:p[0]+rr(-1,1)*W*.008,y:p[1]+rr(-1,1)*W*.008,vx:-dx*W*rr(.1,.35)+rr(-1,1)*W*.05,vy:-dy*W*rr(.1,.35)+rr(-1,1)*W*.05,life:rr(.35,.7),s0:W*rr(.025,.04),s1:W*.008,a:.45,dr:2,bu:W*.2,sw:W*.8})}
          f.s+=dt*28;while(f.s>1){f.s--;em({k:'s',x:p[0],y:p[1],vx:-dx*W*.05,vy:-W*.03,life:1.2,s0:W*.02,s1:W*.07,a:.25,dr:1})}
          f.e+=dt*50;while(f.e>1){f.e--;em({k:'e',x:p[0],y:p[1],vx:-dx*W*rr(.1,.4)+rr(-1,1)*W*.1,vy:-dy*W*rr(.1,.4)+rr(-1,1)*W*.1,life:rr(.4,.9),s0:K*rr(.7,1.2),g:W*.5,dr:1})}}}}}

    /* ============ 2. THỤY LÔI ============ */
    function mkThuyLoi(){const tx=TG.x*W,ty=TG.y*H,ev=[],cs=mkClouds(9,W*.1,W*.98,H*.04,H*.11,W*.15,W*.22,10);
      [1,1.45,1.9,2.4].map((h,i)=>({h,x:tx+(hs(i*3+1)-.5)*W*.3,y:ty+(hs(i+7)-.5)*W*.04})).forEach((s,i)=>{ev.push([s.h-.15,()=>{litC=Math.max(litC,.5)}]);
        ev.push([s.h,()=>{strike(s.x+(hs(i+9)-.5)*W*.1,H*.075,s.x,s.y,1,.32);boom(s.x,s.y,.5,{l:1});groundArcs(s.x,s.y)}])});
      ev.push([2.9,()=>{for(let j=0;j<3;j++)strike(tx+(j-1)*W*.07,H*.06,tx+(j-1)*W*.015,ty,1.8,.4);boom(tx,ty,1.4,{l:1});groundArcs(tx,ty,8);
        fx(.45,u=>{const a=Math.pow(1-u,1.6),g=G.createLinearGradient(tx-W*.09,0,tx+W*.09,0);g.addColorStop(0,'rgba(255,200,90,0)');g.addColorStop(.5,`rgba(255,248,225,${a*.9})`);g.addColorStop(1,'rgba(255,200,90,0)');G.fillStyle=g;G.fillRect(tx-W*.09,H*.06,W*.18,ty-H*.06)})}]);
      ev.sort((a,b)=>a[0]-b[0]);
      return{dur:4.6,ev,fr(t,dt){const vis=cl(t*2)*(1-cl((t-3.9)/.6)),ca=cl(t/.9)*vis;dark(tx,ty,.5*vis);drawClouds(cs,ca,litC,t);
        rune(tx,ty,W*.32*eo(t),t*.7,GLD,.7*vis*cl(t/.6));floorGlow(tx,ty,W*.3,ORG,.25*ca);
        if(t>.6&&t<3.9&&R()<dt*14)em({k:'e',x:tx+rr(-.25,.25)*W,y:ty+rr(-.04,.04)*W,vx:0,vy:-W*rr(.05,.15),life:rr(.8,1.5),s0:K,c:'255,235,170',dr:.4})}}}

    /* ============ 3. ĐẠP VÂN (sprite sheet) ============ */
    function mkDapVan(){const gx=CA.x*W,gy=CA.y*H,tx=TG.x*W,ty=TG.y*H,ev=[],t1=.85,rd=.95,th=t1+rd,ex=tx-W*.075,ey=ty+W*.012,hh=()=>W*.21,lift=W*.012;
      const st=t=>{const u=cl((t-t1)/rd),v=lerp(u,u*u*(3-2*u),.35),bob=-Math.abs(Math.sin(v*TAU*3))*W*.03*Math.sin(Math.PI*cl(v*1.1));
        let A=eo((t-.35)/.45);if(t>th)A*=1-cl((t-th-.15)/.55);return{x:lerp(gx,ex,v),y:lerp(gy,ey,v)-lift,bob,v,u,A}};
      ev.push([.35,()=>{flash(gx,gy-W*.05,.25);fx(.6,u=>{gl(gx,gy-W*.06,W*.2*(.5+.5*eo(u)),'255,190,80',.8*(1-u)*(1-u));shock(gx,gy,W*.2*eo(u),1-u,GLD)});
        for(let i=0;i<26;i++){const a=R()*TAU;em({k:'e',x:gx,y:gy-W*.04,vx:Math.cos(a)*W*rr(.1,.4),vy:Math.sin(a)*W*rr(.05,.3)-W*.1,life:rr(.6,1.2),s0:K*rr(.8,1.4),g:W*.5,dr:1.2})}}]);
      ev.push([th,()=>{boom(ex+W*.03,ey,1.25);for(let i=0;i<30;i++){const a=R()*TAU;em({k:'d',x:ex+Math.cos(a)*W*.02,y:ey+Math.sin(a)*W*.008-W*.01,vx:Math.cos(a)*W*rr(.15,.45),vy:Math.sin(a)*W*.06-W*rr(0,.06),life:rr(.8,1.5),s0:W*.035,s1:W*rr(.08,.13),a:.5,dr:2,bu:W*.02})}}]);
      let pc=0,pf=0;
      return{dur:4,ev,fr(t,dt){const s=st(t),vis=cl(t*2)*(1-cl((t-3.3)/.6));dark(tx,ty,.38*vis);
        if(t<1.3){const a=Math.sin(cl(t/1.3)*Math.PI);rune(gx,gy,W*.15,t,GLD,.85*a);floorGlow(gx,gy,W*.2,ORG,.5*a)}
        if(s.u>0&&s.u<1){
          pc+=dt*75;while(pc>1){pc--;em({k:'d',x:s.x-W*.03+rr(-1,1)*W*.025,y:s.y+W*.012+lift,vx:-W*rr(.03,.14),vy:-W*rr(0,.03),life:rr(.5,.95),s0:W*.03,s1:W*.085,a:.5,dr:1.5})}
          pf+=dt*130;while(pf>1){pf--;em({x:s.x-hh()*.28+rr(-1,1)*W*.01,y:s.y+s.bob-hh()*.45+rr(-1,1)*hh()*.15,vx:-W*rr(.1,.3),vy:rr(-.04,.04)*W,life:rr(.3,.55),s0:W*rr(.02,.035),s1:W*.006,a:.35,dr:2,bu:W*.15,sw:W*.6})}
          if(R()<dt*40)em({k:'e',x:s.x,y:s.y+lift,vx:-W*rr(.1,.4),vy:-W*rr(.05,.25),life:rr(.4,.9),s0:K,g:W*.5,dr:1})}},
        top(t){const s=st(t),h=hh();if(s.A<=.004)return;const y=s.y+s.bob;
          D.save();D.translate(s.x,s.y+lift*.6);D.scale(1,.28);spr(D,0,0,h*.5,'10,4,2',.35*s.A*(1+s.bob/(W*.06)));D.restore();
          gl(s.x,y-h*.5,h*.85,ORG,.3*s.A);
          qilin(s.x,y-h*.55,W*.085,t,Math.sign(tx-gx)||1,s.A,.1)}}}

    /* ============ 4. KỲ LÂN GIÁNG THẾ ============ */
    function mkGiangThe(){const tx=TG.x*W,ty=TG.y*H,S=W*.28,ev=[],cs=mkClouds(7,W*.08,W*.95,H*.045,H*.12,W*.17,W*.26,40),ac={c:0,b:0,g:0,gs:0,ge:0};
      const head=t=>({x:W*.36+Math.sin(t*1.2)*W*.008,y:H*.27+Math.cos(t*1.5)*W*.008}),mo=t=>cl((t-2)/.5)*(t<4.1?1:1-cl((t-4.1)/.3))*.4,
        mouth=t=>{const h=head(t),m=mo(t);return[h.x+.82*S,h.y+(.1+m*.2)*S]};
      ev.push([.9,()=>{litC=.7}]);
      ev.push([3.2,()=>boom(tx,ty,1.5)]);ev.push([3.5,()=>boom(tx+W*.05,ty,1)]);
      for(let i=0;i<4;i++)ev.push([3.2+i*.14,()=>strike(tx+(hs(i)-.5)*W*.5,H*.05,tx+(hs(i+5)-.5)*W*.1,ty,1.3,.3)]);
      ev.sort((a,b)=>a[0]-b[0]);
      return{dur:6.6,ev,fr(t,dt){const vis=cl(t/.7)*(t<5.6?1:1-cl((t-5.6)/.8));dark(tx,ty,.72*vis);drawClouds(cs,vis,litC,t);
        rune(tx,ty,W*.34*eo(t/1.2),t*.6,GLD,.8*vis*(t<4.6?1:1-cl((t-4.6)/.6)));floorGlow(tx,ty,W*.4,ORG,.28*vis);
        const[mx,my]=mouth(t);
        if(t>2&&t<3.4){const k=cl((t-2)/.9),f=t<3.1?1:1-cl((t-3.1)/.3);gl(mx,my,S*.5*k,ORG,.55*f);gl(mx,my,S*.3*k,GLD,.85*f);gl(mx,my,S*.12*k,CRM,f);
          if(t<3.05){ac.c+=dt*150*k;while(ac.c>1){ac.c--;const a=R()*TAU,d=S*rr(.35,.75),life=.32;em({x:mx+Math.cos(a)*d,y:my+Math.sin(a)*d,vx:-Math.cos(a)*d/life,vy:-Math.sin(a)*d/life,life,s0:W*.014,s1:W*.004,a:.6,dr:0})}}}
        if(t>3&&t<4.15){const ax=tx,ay=ty-W*.03,dx=ax-mx,dy=ay-my,Ln=Math.hypot(dx,dy),ux=dx/Ln,uy=dy/Ln,k=cl((t-3)/.1)*(1-cl((t-4)/.15));ac.b+=dt*380*k;
          while(ac.b>1){ac.b--;const sp=W*rr(1.1,1.6),w=rr(-1,1);em({x:mx+ux*S*.05,y:my+uy*S*.05,vx:ux*sp-uy*w*W*.07,vy:uy*sp+ux*w*W*.07,life:rr(.25,.38),s0:W*.018,s1:W*.06,a:.5,dr:.3,sw:W*.6})}
          const bk=eo((t-3)/.2),ex=lerp(mx,ax,bk),ey=lerp(my,ay,bk);G.lineCap='round';for(const[w,c,a]of[[W*.05,ORG,.16],[W*.02,GLD,.4],[W*.006,CRM,.9]]){G.strokeStyle=`rgba(${c},${a*k})`;G.lineWidth=w;G.beginPath();G.moveTo(mx,my);G.lineTo(ex,ey);G.stroke()}
          gl(mx,my,W*.08,CRM,.7*k)}
        const gk=cl((t-3.3)/.2)*(1-cl((t-4.7)/.9));
        if(gk>0){floorGlow(tx,ty,W*.35,ORG,.35*gk*(.85+.15*Math.sin(t*17)));ac.g+=dt*150*gk;while(ac.g>1){ac.g--;const a=R()*TAU,d=Math.sqrt(R())*W*.17;em({x:tx+Math.cos(a)*d,y:ty+Math.sin(a)*d*.28,vy:-W*rr(.08,.3),life:rr(.6,1.1),s0:W*rr(.03,.05),s1:W*.01,a:.42,dr:1.2,bu:W*.22,sw:W*1})}
          ac.gs+=dt*14*gk;while(ac.gs>1){ac.gs--;em({k:'s',x:tx+rr(-.15,.15)*W,y:ty,vy:-W*rr(.06,.15),life:rr(1.6,2.6),s0:W*.05,s1:W*.15,a:.4,dr:.8})}
          ac.ge+=dt*32*gk;while(ac.ge>1){ac.ge--;em({k:'e',x:tx+rr(-.17,.17)*W,y:ty,vx:rr(-.05,.05)*W,vy:-W*rr(.15,.5),life:rr(.9,1.8),s0:K*rr(.8,1.4),g:W*.25,dr:.5})}}
        if(t>4.4&&t<6&&R()<dt*30)em({k:'e',x:tx+rr(-.35,.35)*W,y:ty+rr(-.03,.03)*W,vy:-W*rr(.1,.3),life:rr(1,1.8),s0:K*rr(.8,1.4),dr:.3})},
        top(t){const ea=cl((t-.9)/.8)*(t<5?1:1-cl((t-5)/.8)),h=head(t);if(ea>0){gl(h.x,h.y,S*1.4,RED,.22*ea);qilin(h.x,h.y,S*(.93+.07*eo((t-.9)/.8)),t,1,ea,mo(t))}
          if(t>.8&&t<3.2){const a=cl((t-.8)/.4)*(1-cl((t-2.6)/.6));D.save();D.textAlign='center';if('letterSpacing'in D)D.letterSpacing=(W*.01)+'px';D.font=`800 ${W*.052}px "Noto Serif","Times New Roman",serif`;D.globalAlpha=a;D.shadowColor='rgba(255,140,40,1)';D.shadowBlur=22*K;
            const g=D.createLinearGradient(W*.15,0,W*.85,0);g.addColorStop(0,'#ffe9b0');g.addColorStop(.5,'#ffffff');g.addColorStop(1,'#ffc15a');D.fillStyle=g;D.fillText('KỲ LÂN GIÁNG THẾ',W/2,H*.07);D.restore()}}}}

    const skill = [mkLanHoa, mkThuyLoi, mkDapVan, mkGiangThe][index]();
    let time = 0, event = 0;
    return (progress) => {
      const end = Math.min(.9999, progress) * skill.dur;
      D.clearRect(0, 0, W, H);
      G.clearRect(0, 0, W, H);
      G.globalCompositeOperation = 'lighter';
      G.lineCap = G.lineJoin = 'round';
      const dt = Math.min(.08, Math.max(0, end - time));
      time = end;
      CLK = end;
      litC = Math.max(0, litC - dt * 3.2);
      while (event < skill.ev.length && skill.ev[event][0] <= time) skill.ev[event++][1]();
      skill.fr(time, dt);
      updateP(dt); drawPD(); drawFX(dt); skill.top?.(time); drawPG(); drawBolts(dt);
      if (F.a > .01) { gl(F.x, F.y, W * .85, CRM, F.a * .8); F.a *= Math.exp(-dt * 7); }
      b1.clearRect(0, 0, B1.width, B1.height);
      b1.drawImage(cG, 0, 0, B1.width, B1.height);
      b2.clearRect(0, 0, B2.width, B2.height);
      b2.drawImage(B1, 0, 0, B2.width, B2.height);
      G.save();
      G.setTransform(1, 0, 0, 1, 0, 0);
      G.globalAlpha = .3; G.drawImage(B1, 0, 0, cG.width, cG.height);
      G.globalAlpha = .4; G.drawImage(B2, 0, 0, cG.width, cG.height);
      G.restore();
    };
  }
  const sets = { kyLan, longQuy, hacDieu, baoTuyet, cuongNguu, khongTuoc };
  function play(name, index, K, duration, active) {
    const reduced = matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (!duration || !K.g.W || !K.g.H) return;
    const { layer, ex, ey, tx, ty, g: { W, H } } = K;
    const draw = sets[name](layer, W, H, { x: ex / W, y: ey / H }, { x: tx / W, y: ty / H }, index);
    if (!draw) return;
    const started = performance.now();
    const interval = 1000 / (reduced ? 12 : 30);
    let previous = -Infinity;
    function frame(now) {
      if (!layer.isConnected || !active() || now - started >= duration) return;
      if (now - previous >= interval - 1) {
        draw((now - started) / duration);
        previous = now;
      }
      requestAnimationFrame(frame);
    }
    requestAnimationFrame(frame);
  }
  return { play };
})();
