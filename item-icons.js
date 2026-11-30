/* Shared Canvas artwork for the game and admin. */
(() => {
  const itemIds = ['gold', 'silver', 'rice', 'stamina', 'immortal_pill', 'divine_pill', 'secret_book', 'manual', 'exp', 'peach'];
  const names = {
    'Vàng': 'gold', 'Thỏi vàng': 'gold', 'Bạc': 'silver', 'Thỏi bạc': 'silver', 'Gạo': 'rice',
    'Viên Thể Lực': 'stamina', 'Tiên Đan': 'immortal_pill', 'Thần Đan': 'divine_pill',
    'Bí Kíp': 'secret_book', 'Yếu Quyết': 'manual', EXP: 'exp', 'Đào Tiên': 'peach', 'Đào Tiên Vương': 'peach'
  };
  const gems = { 'Ngọc Công': 'atk', 'Ngọc Thủ': 'def', 'Ngọc Tốc': 'spd', 'Ngọc HP': 'hp' };
  const keys = { than: 'divine_pill', tien: 'immortal_pill', pill: 'stamina' };
  const cache = new Map();

  function drawItem(canvas, index, { shadow = false } = {}) {
    if (typeof index === 'string') index = itemIds.indexOf(index);
    if (!Number.isInteger(index) || index < 0 || index >= itemIds.length) {
      throw new RangeError('ID vật phẩm không hợp lệ');
    }
    const c = canvas.getContext('2d');
    const s = Math.min(canvas.width, canvas.height) / 200;
    c.save();
    c.setTransform(1, 0, 0, 1, 0, 0);
    c.clearRect(0, 0, canvas.width, canvas.height);
    c.setTransform(s, 0, 0, s, (canvas.width - 200 * s) / 2, (canvas.height - 200 * s) / 2);
    let seed = 1234 + index;
    const rand = () => {
      seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0;
      return seed / 4294967296;
    };
    const stops = (gradient, colors) => {
      colors.forEach((color, i) => {
        const [offset, value] = typeof color === 'string' ? [i / (colors.length - 1), color] : color;
        gradient.addColorStop(offset, value);
      });
      return gradient;
    };
    const lg = (x, y, X, Y, colors) => stops(c.createLinearGradient(x, y, X, Y), colors);
    const rg = (x, y, r, X, Y, R, colors) => stops(c.createRadialGradient(x, y, r, X, Y, R), colors);
    function path(d, fill, stroke, width = 1) {
      const p = new Path2D(d);
      if (fill) { c.fillStyle = fill; c.fill(p); }
      if (stroke) {
        c.strokeStyle = stroke;
        c.lineWidth = width;
        c.lineJoin = c.lineCap = 'round';
        c.stroke(p);
      }
    }
    const line = (d, color, width) => path(d, null, color, width);
    function oval(x, y, a, b, fill, stroke, width = 1, rotation = 0) {
      c.beginPath();
      c.ellipse(x, y, a, b, rotation, 0, Math.PI * 2);
      if (fill) { c.fillStyle = fill; c.fill(); }
      if (stroke) { c.strokeStyle = stroke; c.lineWidth = width; c.stroke(); }
    }
    function sparkle(x, y, r) {
      c.save();
      c.globalAlpha = .85;
      path(`M${x} ${y-r} Q${x+1} ${y-1} ${x+r*.65} ${y} Q${x+1} ${y+1} ${x} ${y+r} Q${x-1} ${y+1} ${x-r*.65} ${y} Q${x-1} ${y-1} ${x} ${y-r}`, '#fff7d3');
      c.restore();
    }
    function ingot(silver) {
      const [light, mid, dark, deep] = silver
        ? ['#f8fcff', '#a7b7c4', '#364554', '#17232d']
        : ['#fff3ac', '#df9a20', '#713707', '#492003'];
      const body = 'M22 66 Q16 45 30 38 Q42 32 58 60 Q72 66 83 64 L120 64 Q137 62 146 49 Q158 31 169 42 Q182 53 176 75 L163 112 Q149 141 102 147 Q52 147 36 120 Z';
      path(body, lg(38, 48, 152, 146, [[0,dark],[.2,mid],[.39,light],[.52,mid],[.77,dark],[.89,mid],[1,deep]]), deep, 2);
      path('M23 65 Q29 87 63 93 Q105 102 148 89 Q168 83 176 65 Q173 98 155 112 Q111 130 52 112 Q27 101 23 65', lg(0, 65, 0, 125, [light,mid,dark,mid]));
      path('M27 53 Q40 36 58 65 Q97 91 143 58 Q163 35 173 54 Q176 70 158 80 Q105 106 45 81 Q25 74 27 53', lg(20, 38, 155, 95, [light,mid,dark,light,mid]), dark, 1.2);
      path('M44 72 Q67 88 79 83 Q65 68 68 53 Q72 32 98 29 Q128 30 135 50 Q143 71 127 83 Q151 78 162 68 Q144 93 100 94 Q62 94 44 72', lg(70, 28, 131, 92, [[0,light],[.28,mid],[.47,light],[.68,mid],[1,dark]]), dark, 1.2);
      oval(98, 48, 24, 12, rg(88, 42, 0, 98, 48, 25, [light,mid,'#ffffff00']));
      line('M75 45 Q96 25 122 43', light, 2.8);
      line('M31 73 Q83 112 166 73', light, 2.4);
      line('M46 117 Q102 143 153 115', mid, 2);
      c.save();
      c.clip(new Path2D(body));
      for (let i = 0; i < 280; i++) {
        const x = 23 + rand() * 153, y = 39 + rand() * 107;
        c.fillStyle = rand() > .5 ? '#ffffff12' : '#20100812';
        c.fillRect(x, y, rand() * 2 + .3, .5);
      }
      c.restore();
      sparkle(139, 43, 10);
    }
    function leaf(x, y, angle, len, w, colors) {
      c.save();
      c.translate(x, y);
      c.rotate(angle);
      const edge = `M0 0 Q${-w} ${-len*.5} 0 ${-len}`;
      path(`${edge} Q${w} ${-len*.5} 0 0`, lg(-w, 0, w, -len, colors), colors[2]);
      path(`${edge} L0 0`, lg(-w, -len, 0, 0, colors));
      line(`M0 -2 Q-2 ${-len*.5} 0 ${-len+2}`, colors[0], 1.3);
      for (let j = 1; j < 5; j++) {
        const yy = -len * j / 6;
        line(`M0 ${yy} l${-w*.4} ${-len*.13}`, colors[0] + '88', .6);
        line(`M0 ${yy} l${w*.4} ${-len*.13}`, colors[2] + '88', .6);
      }
      c.restore();
    }
    function sphere(x, y, r, colors, veins = false) {
      oval(x, y, r, r, rg(x-r*.38, y-r*.48, 1, x, y, r, colors.map((color,i) => [[0,.17,.47,.82,1][i],color])), colors[4]);
      c.save();
      c.beginPath();
      c.arc(x, y, r - .5, 0, Math.PI * 2);
      c.clip();
      for (let i = 0; i < 440; i++) {
        const X = x + (rand()-.5)*r*2, Y = y + (rand()-.5)*r*2;
        oval(X,Y,.4+rand()*1.2,.4+rand()*.8,rand()>.5?'#ffffff14':'#240e1714');
      }
      if (veins) for (let j = 0; j < 7; j++) {
        const yy = y-r+j*r*.3;
        line(`M${x-r} ${yy} Q${x-r*.1} ${yy+r*.6} ${x+r} ${yy-r*.25}`, colors[1]+'65',1.8);
      }
      const hx = x-r*.34, hy = y-r*.46;
      oval(hx,hy,r*.34,r*.12,rg(hx,hy,0,hx,hy,r*.35,['#ffffffc9','#ffffff00']),null,1,-.5);
      oval(x+r*.38,y+r*.64,r*.35,r*.08,'#ffffff19',null,1,-.6);
      c.restore();
    }
    function lotus(divine) {
      const col = divine ? ['#ffb850','#b74432','#631833'] : ['#c7e968','#4f9b22','#17421c'];
      oval(100,146,57,18,lg(0,126,0,166,col),col[2],2);
      for (let j=0;j<7;j++) leaf(100+(j-3)*16,137,(j-3)*.39,39,14,col);
      path('M51 139 Q75 154 100 161 Q125 154 149 139 L139 155 105 174 95 174 61 155Z',lg(0,136,0,174,col),col[2],1.4);
      line('M53 139 Q76 153 100 161 Q126 153 147 139',col[0],2);
      if (divine) for (const x of [58,142,100]) sphere(x,x===100?168:149,5,['#ffffc8','#9bffb1','#32aa64','#145a36','#143820']);
    }
    function rice() {
      const d='M52 72 Q38 90 32 128 Q26 159 57 166 Q102 179 149 165 Q176 157 168 130 Q160 94 148 72Z';
      path(d,rg(73,94,4,99,118,85,['#f4d6a2','#c7a16c','#987044','#4b301e']),'#513821',1.5);
      c.save();
      c.clip(new Path2D(d));
      for(let j=0;j<2800;j++){
        const x=28+rand()*145,y=72+rand()*100;
        c.strokeStyle=rand()>.5?'#f6dfae25':'#4c301c30';
        c.lineWidth=.7;
        c.beginPath(); c.moveTo(x,y); c.lineTo(x+3,y+1); c.stroke();
      }
      c.restore();
      oval(100,70,51,22,'#62432b');
      oval(100,67,45,19,'#d5bd86');
      for(let j=0;j<300;j++){
        const a=rand()*6.28,r=Math.sqrt(rand());
        oval(100+Math.cos(a)*44*r,65+Math.sin(a)*18*r,4.6,1.6,['#fff5d7','#e3d2aa','#fffbe6','#c8b68b'][j%4],'#a9967744',.5,rand()*3.14);
      }
      path('M48 67 Q94 95 152 66 L150 82 Q101 105 50 83Z',lg(0,66,0,102,['#e2c296','#9c7348','#d3ad77','#6b472d']),'#6b472d');
      line('M53 86 Q100 108 148 85','#68401f',5);
      line('M54 83 Q100 103 147 82','#e0ba7c',2);
      line('M50 101 Q40 135 55 155 M149 99 Q162 132 146 154','#76502e',3);
      path('M76 113 Q101 108 125 115 L121 148 Q99 151 78 146Z','#a84b33','#683222');
      c.font='bold 26px serif';
      c.textAlign='center';
      c.fillStyle='#f4d6a0';
      c.fillText('米',100,140);
      for(let j=0;j<15;j++) oval(137+rand()*28,162+rand()*10,4,1.5,'#f8e7c0','#ad956c',.5,rand()*3.14);
    }
    function pill() {
      const palettes=[
        ['#fff4c3','#ffb458','#df4c20','#872615','#4d160e'],
        ['#fff9d2','#ffb74d','#e8470b','#a52b08','#681807'],
        ['#fff0ff','#ed8fff','#a323d3','#5d117f','#310b4c']
      ];
      if(index===3){
        sphere(82,111,35,palettes[0]);
        sphere(128,126,26,palettes[0]);
        sphere(109,69,38,palettes[0],true);
        path('M110 43 95 73 109 71 103 94 130 62 116 65 123 44Z',lg(97,40,120,94,['#fff4c2','#eac15d','#b86a15']),'#973c14',1.3);
        return;
      }
      const divine=index===5;
      lotus(divine);
      sphere(100,87,43,palettes[index-3],divine);
      if(divine){
        line('M48 87 Q76 120 151 72','#f0b5ff99',2);
        sparkle(137,47,10);
        sparkle(51,69,6);
      } else sparkle(129,48,7);
      const colors=divine?['#ffbc50','#c34b35','#7a2330']:['#dbf17a','#60a72a','#23521b'];
      for(let j=0;j<5;j++) leaf(100+(j-2)*18,154,(j-2)*.58,31,12,colors);
    }
    function book(red) {
      const colors=red?['#ed9b42','#a85316','#643013','#3e190d']:['#759bc1','#385d89','#23364e','#142134'];
      c.save();
      c.translate(100,99); c.rotate(-.22); c.translate(-100,-99);
      path('M40 40 L139 29 159 47 164 154 66 171 42 153Z',colors[3],'#211711',2);
      path('M48 49 L148 38 154 145 61 162Z',lg(49,47,153,159,['#fff3c7','#c49d60','#f4dcaa','#8e653b']),'#76532d');
      for(let i=0;i<12;i++) line(`M61 ${150+i*.8} L153 ${133+i*.9}`,'#98754b',.7);
      path('M40 34 Q42 30 49 29 L139 20 151 132 Q151 140 145 142 L53 157 Q47 157 45 149Z',lg(43,25,150,155,colors),'#241910',2);
      line('M47 34 L54 149','#e1bd7c',2);
      const border=red?'#e9bb64':'#aabed0';
      path('M58 42 L130 34 139 128 66 140Z',null,border,2);
      path('M62 47 L126 40 134 124 70 135Z',null,border+'88',.8);
      c.save();
      c.clip(new Path2D('M54 34 L138 25 148 136 62 149Z'));
      for(let j=0;j<500;j++){
        const x=55+rand()*94,y=29+rand()*120;
        c.fillStyle=rand()>.5?'#ffdab217':'#180a1018';
        c.fillRect(x,y,rand()*2,1);
      }
      c.restore();
      path('M83 52 L113 48 120 113 89 119Z',lg(80,48,120,120,['#f7dfaa','#d9b476','#a77c43']),'#664924');
      c.fillStyle='#4e2a18'; c.textAlign='center'; c.font='bold 19px serif';
      c.fillText(red?'秘':'要',99,79);
      c.fillText(red?'笈':'訣',103,103);
      for(const y of [45,73,102,132]){
        const binding=`M46 ${y} Q34 ${y+3} 51 ${y+8}`;
        line(binding,'#cdbb8f',3.2);
        line(binding,'#f9e3b1',1.1);
      }
      for(const [x,y] of [[59,43],[130,34],[67,139],[139,129]]) oval(x,y,3,3,lg(x-3,y-3,x+3,y+3,['#fff0a4','#b58730','#624018']));
      c.restore();
    }
    function exp() {
      path('M100 20 141 43 165 86 151 133 100 168 49 133 35 86 59 43Z',lg(30,20,170,168,['#f0ffff','#65ddff','#297ac2','#29276a']),'#162e55',2);
      for(const [d,color] of [
        ['M100 20 100 62 59 43Z','#c6fcff'],['M100 20 141 43 100 62Z','#70d8f5'],
        ['M59 43 100 62 62 91 35 86Z','#45b5e9'],['M141 43 165 86 138 91 100 62Z','#3379c8'],
        ['M35 86 62 91 70 128 49 133Z','#2666ab'],['M165 86 138 91 130 128 151 133Z','#392b8c'],
        ['M49 133 70 128 100 145 100 168Z','#427fc6'],['M151 133 130 128 100 145 100 168Z','#25245c']
      ]) path(d,color);
      path('M100 62 138 91 130 128 100 145 70 128 62 91Z',lg(65,62,134,143,['#a0ecff','#378acb','#16396e']),'#8fe7ff',1.4);
      line('M59 43 100 62 141 43 M35 86 62 91 M165 86 138 91 M49 133 70 128 M151 133 130 128','#d1f6ff88',1.5);
      c.font='900 32px system-ui'; c.textAlign='center'; c.strokeStyle='#18385e'; c.lineWidth=5;
      c.strokeText('EXP',100,112);
      c.fillStyle=lg(0,84,0,116,['#fff','#d4faff','#80c8f7']);
      c.fillText('EXP',100,112);
      sparkle(137,43,12); sparkle(51,82,7);
    }
    function peach() {
      const d='M100 51 Q74 27 46 45 Q18 65 30 112 Q43 148 99 169 Q153 147 170 111 Q186 66 151 44 Q123 28 100 51Z';
      path(d,rg(72,66,4,100,102,84,[[0,'#fff5bc'],[.25,'#ffe2a4'],[.48,'#fbb294'],[.76,'#ef7787'],[1,'#a83b50']]),'#a85251',1.5);
      c.save();
      c.clip(new Path2D(d));
      path('M100 51 Q81 80 97 109 Q111 141 99 169 Q151 147 170 111 Q186 66 151 44 Q123 28 100 51Z',rg(130,75,2,131,105,66,['#fff4c988','#ff9f8a44','#a2304f70']));
      line('M100 51 Q80 78 97 109 Q111 140 99 169','#b3475666',3);
      line('M103 55 Q88 84 101 111','#ffe8b866',1.5);
      for(let j=0;j<950;j++){
        const x=25+rand()*151,y=38+rand()*131;
        oval(x,y,.4+rand()*.5,.5,rand()>.5?'#fff5d02b':'#a3484230');
      }
      c.restore();
      line('M99 52 Q99 31 112 19','#72512b',5);
      line('M101 50 Q103 30 114 20','#c3a265',1.6);
      leaf(101,52,-1.22,76,29,['#c8e77d','#6a9e3a','#2e552c']);
      leaf(104,49,1.13,68,26,['#d7ee87','#6a9a32','#28552a']);
      sparkle(146,70,7);
    }

    if (shadow) oval(100,165,75,14,rg(100,165,0,100,165,75,['#0009','#0000']));
    if (index < 2) {
      c.save();
      c.translate(12,13); c.scale(.88,.88);
      ingot(index===1);
      c.restore();
    } else if (index===2) rice();
    else if (index<=5) pill();
    else if (index<=7) book(index===6);
    else if (index===8) exp();
    else peach();
    c.restore();
  }

  // Canvas 2D tĩnh, không thư viện, không ảnh ngoài.
  // x, y là tâm; size là chiều rộng/cao ô chứa, đơn vị pixel.
  function drawGem(ctx, type, x, y, size = 128) {
    const data = {
      atk: { h: 350, light: '#ffdfbd', points: [[-25,-44],[25,-44],[44,-25],[47,1],[30,31],[0,49],[-30,31],[-47,1],[-44,-25]] },
      def: { h: 211, light: '#c8f6ff', points: [[-27,-46],[27,-46],[46,-29],[45,14],[27,36],[0,51],[-27,36],[-45,14],[-46,-29]] },
      spd: { h: 158, light: '#d5ffbe', points: [[0,-52],[31,-33],[45,-8],[33,26],[0,52],[-33,26],[-45,-8],[-31,-33]] },
      hp:  { h: 306, light: '#ffe2fb', points: [[0,-35],[19,-48],[38,-41],[48,-24],[44,0],[29,24],[0,50],[-29,24],[-44,0],[-48,-24],[-38,-41],[-19,-48]] }
    };
    const d=data[type] || data.atk, h=d.h, o=d.points, n=o.length;
    const c=(l,s=90,delta=0)=>`hsl(${h+delta},${s}%,${l}%)`;
    const lerp=(a,b,t)=>[a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t];
    const path=pts=>{ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(...p):ctx.moveTo(...p));ctx.closePath();};
    function grad(a,b,stops){const g=ctx.createLinearGradient(...a,...b);stops.forEach(([t,v])=>g.addColorStop(t,v));return g;}
    function poly(pts,fill,stroke,width=.4){path(pts);ctx.fillStyle=fill;ctx.fill();if(stroke){ctx.strokeStyle=stroke;ctx.lineWidth=width;ctx.stroke();}}
    function facet(pts,l1,l2,delta=0){poly(pts,grad(pts[0],pts[2],[[0,c(l1,92,delta)],[.43,c((l1+l2)/2,95,delta)],[1,c(l2,88,delta)]]),c(14,85),.35);}
    function line(pts,color,width){ctx.beginPath();pts.forEach((p,i)=>i?ctx.lineTo(...p):ctx.moveTo(...p));ctx.strokeStyle=color;ctx.lineWidth=width;ctx.stroke();}
    ctx.save();ctx.translate(x,y);ctx.scale(size/116,size/116);ctx.lineJoin='round';ctx.lineCap='round';
    // Viền đá dày, bóng đổ sát thân, không có ô nền.
    ctx.save();ctx.shadowColor='rgba(0,0,0,.55)';ctx.shadowBlur=size*.035;ctx.shadowOffsetY=size*.018;
    poly(o,grad([-40,-45],[30,55],[[0,c(60)],[.35,c(25)],[1,c(6)]]),c(8),1.6);ctx.restore();
    const rim=o.map(p=>lerp(p,[0,-2],.06));
    const mid=o.map(p=>lerp(p,[-4,-5],.30));
    const table=o.map(p=>lerp(p,[-5,-6],.54));
    // Vành girdle: cạnh sáng phía nguồn sáng, cạnh tối phía đối diện.
    for(let i=0;i<n;i++){
      const j=(i+1)%n, a=o[i],b=o[j], light=Math.max(0,Math.min(1,.56-(a[0]+b[0]+a[1]+b[1])/165));
      poly([a,b,rim[j],rim[i]],grad(a,b,[[0,c(20+light*66)],[.48,c(14+light*46)],[1,c(9+light*64)]]),c(12),.25);
    }
    // Các giác cắt crown dạng tam giác và hình thoi.
    for(let i=0;i<n;i++){
      const j=(i+1)%n, a=rim[i],b=rim[j], m=lerp(mid[i],mid[j],.5);
      const v=Math.max(0,Math.min(1,.56-(a[0]+b[0]+a[1]+b[1])/164));
      const alt=(i%3===0?1:0);
      facet([a,b,m],25+v*65,9+v*27,alt*10-5);
      facet([a,m,table[i]],13+v*35,35+v*54,-10);
      facet([b,table[j],m],10+(1-v)*28,24+v*55,13);
      facet([m,table[j],table[i]],32+v*53,12+v*32,alt*9);
    }
    // Mặt bàn trong suốt, lõi sáng và phản chiếu nhiều lớp.
    poly(table,grad([-24,-30],[20,30],[[0,c(83,82)],[.27,c(54)],[.53,c(20)],[.8,c(44)],[1,c(72,95,14)]]),c(77,72),.65);
    ctx.save();path(table);ctx.clip();
    const core=ctx.createRadialGradient(-10,-17,1,0,0,40);core.addColorStop(0,c(90,85,8));core.addColorStop(.23,c(57,100));core.addColorStop(.58,c(26,100));core.addColorStop(1,c(12));ctx.fillStyle=core;ctx.fillRect(-60,-60,120,120);
    poly([[-46,-35],[0,-45],[22,-18],[-6,-4],[-22,13]],grad([-25,-34],[4,9],[[0,'rgba(255,255,255,.77)'],[.4,'rgba(255,255,255,.24)'],[1,'rgba(255,255,255,0)']]));
    poly([[30,-30],[37,20],[4,40],[-12,22],[11,4]],grad([22,-20],[-7,32],[[0,c(12,95,-12)],[.55,c(24)],[1,c(70,95,18)]]));
    poly([[-32,14],[-10,8],[14,33],[-26,38]],grad([-20,5],[0,33],[[0,'rgba(255,255,255,0)'],[1,'rgba(255,255,255,.32)']]));
    line([[-29,-16],[-10,-25],[8,-24]],'rgba(255,255,255,.52)',.8);
    ctx.restore();
    // Các cạnh hứng ánh sáng sắc như kính.
    for(let i=0;i<n;i++){
      const j=(i+1)%n,a=rim[i],b=rim[j];
      if((a[0]+b[0]+a[1]+b[1])<-35)line([a,b],d.light,.95);
      if(i%3===1)line([rim[i],table[i]],c(77,95,10),.48);
    }
    // Biểu tượng nhỏ, khắc nổi màu kim loại sáng.
    ctx.save();ctx.translate(0,-3);ctx.scale(.79,.79);
    const symbols={
      atk:[[0,-25],[5,-17],[4,7],[12,7],[12,11],[3,11],[3,24],[-3,24],[-3,11],[-12,11],[-12,7],[-4,7],[-5,-17]],
      def:[[0,-22],[17,-16],[15,3],[10,13],[0,21],[-10,13],[-15,3],[-17,-16]],
      spd:[[4,-25],[-16,2],[-2,2],[-8,24],[17,-7],[4,-7],[11,-25]]
    };
    function symbolPath(){if(type==='hp'){ctx.beginPath();ctx.moveTo(0,21);ctx.bezierCurveTo(-10,12,-22,2,-21,-8);ctx.bezierCurveTo(-20,-22,-6,-24,0,-12);ctx.bezierCurveTo(6,-24,20,-22,21,-8);ctx.bezierCurveTo(22,2,10,12,0,21);ctx.closePath();}else path(symbols[type]||symbols.atk);}
    symbolPath();ctx.shadowColor=c(5);ctx.shadowBlur=3;ctx.shadowOffsetY=1.4;
    ctx.fillStyle=grad([-12,-24],[13,24],[[0,'#fffef0'],[.25,d.light],[.49,'#fffefb'],[.66,c(68,68,8)],[.82,d.light],[1,c(38,76)]]);ctx.fill();ctx.shadowBlur=0;ctx.shadowOffsetY=0;ctx.strokeStyle=c(15,75);ctx.lineWidth=1.1;ctx.stroke();
    ctx.save();symbolPath();ctx.clip();
    if(type==='atk')line([[0,-21],[0,6]],'#ffffff',1.1);
    if(type==='def')poly([[0,-17],[12,-12],[10,4],[0,15]],grad([0,-15],[8,10],[[0,c(79,80)],[1,c(44,75)]]));
    if(type==='hp')line([[-13,-10],[-8,-15],[-3,-13]],'rgba(255,255,255,.9)',1.6);
    if(type==='spd')line([[4,-20],[-9,-1]],'#ffffff',.9);
    ctx.restore();ctx.restore();
    // Hai điểm lóe sáng tĩnh, không hạt động.
    const q=o.reduce((a,b)=>a[0]+a[1]<b[0]+b[1]?a:b);
    function sparkle(px,py,r){ctx.save();ctx.translate(px,py);const g=ctx.createRadialGradient(0,0,0,0,0,r*1.8);g.addColorStop(0,'rgba(255,255,255,.85)');g.addColorStop(1,'rgba(255,255,255,0)');ctx.fillStyle=g;ctx.fillRect(-r*2,-r*2,r*4,r*4);poly([[0,-r],[r*.17,-r*.17],[r*.68,0],[r*.17,r*.17],[0,r],[-r*.17,r*.17],[-r*.68,0],[-r*.17,-r*.17]],'#fffef8');ctx.restore();}
    sparkle(q[0]+4,q[1]+4,5.4);sparkle(table[1][0],table[1][1],2.4);
    ctx.restore();
  }

  function src(name) {
    const id = Object.hasOwn(keys, name) ? keys[name] : Object.hasOwn(names, name) ? names[name] : name;
    const gem = Object.hasOwn(gems, name) ? gems[name] : null;
    const cacheKey = gem ? 'gem:' + gem : id;
    if (!gem && !itemIds.includes(id)) return '';
    if (!cache.has(cacheKey)) {
      const canvas = document.createElement('canvas');
      canvas.width = canvas.height = 200;
      if (gem) drawGem(canvas.getContext('2d'), gem, 100, 100, 200);
      else drawItem(canvas, id);
      cache.set(cacheKey, canvas.toDataURL());
    }
    return cache.get(cacheKey);
  }
  window.ItemIcons = { drawItem, src };
})();
