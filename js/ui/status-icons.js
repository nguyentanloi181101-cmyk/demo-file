/* Icon tĩnh Canvas 2D
   Không ảnh ngoài, không animation.
   Tốc = tia sét, Né = tàn ảnh.
*/

const StatusIcons = (() => {
  const stats = [
    ['atk','Công','sword'],
    ['def','Thủ','shield'],
    ['spd','Tốc','lightning'],
    ['dodge','Né','afterimage'],
    ['crit','Bạo','burst'],
    ['critDmg','Bạo Sát','critDmg'],
    ['accuracy','Chính Xác','target'],
    ['pierce','Phá Giáp','pierce'],
    ['hp','HP','heart'],
    ['heal','Hồi','heal'],
    ['rage','Nộ','rage'],
    ['block','Đỡ Đòn','block']
  ];

  const states = [
    ['immortal','Bất Tử','immortal','#f6d47c'],
    ['silence','Câm Lặng','silence','#a9b4eb'],
    ['bleed','Chảy Máu','bleed','#ff777b'],
    ['haste','Chạy Nhanh','haste','#75e9ff'],
    ['stun','Choáng','stun','#f9d267'],
    ['guard','Đỡ Đòn','block','#87c7ff'],
    ['moon','Khiên Trăng Khuyết','shield','#f6d47c'],
    ['resist','Kháng','resist','#b3a5ff'],
    ['buffLock','Khóa Tăng Phúc','buffLock','#eb99f2'],
    ['charm','Mê Hoặc','charm','#ff9bd5'],
    ['seal','Phong Ấn','seal','#e6c0ff'],
    ['burn','Thiêu Đốt','burn','#ffab58'],
    ['poison','Trúng Độc','poison','#b7ef65']
  ];

  const items = [
    ...stats.map(([k,n,s]) => ({
      id: 'up_' + k,
      name: 'Tăng ' + n,
      symbol: s,
      group: 'up',
      color: '#7af3b5'
    })),
    ...stats.slice(0,11).map(([k,n,s]) => ({
      id: 'down_' + k,
      name: 'Giảm ' + n,
      symbol: s,
      group: 'down',
      color: '#ff8589'
    })),
    ...states.map(([id,name,symbol,color]) => ({
      id,name,symbol,group:'state',color
    }))
  ];

  const byId = Object.fromEntries(
    items.map(i => [i.id,i])
  );

  const P = d => new Path2D(d);

  function draw(ctx,id,x,y,size=48) {
    const item = byId[id];

    if (!item || !Number.isFinite(size) || size <= 0)
      return false;

    const {group,color,symbol} = item;

    ctx.save();
    ctx.translate(x,y);
    ctx.scale(size/96,size/96);
    ctx.lineJoin = 'round';
    ctx.lineCap = 'round';

    const grad = (x1,y1,x2,y2,stops) => {
      const g = ctx.createLinearGradient(x1,y1,x2,y2);
      stops.forEach(([p,c]) => g.addColorStop(p,c));
      return g;
    };

    const fill = (d,c) => {
      ctx.fillStyle = c;
      ctx.fill(P(d));
    };

    const line = (d,c,w=2) => {
      ctx.strokeStyle = c;
      ctx.lineWidth = w;
      ctx.stroke(P(d));
    };

    const circle = (x,y,r,c,stroke,w=2) => {
      ctx.beginPath();
      ctx.arc(x,y,r,0,Math.PI*2);

      if(c){
        ctx.fillStyle=c;
        ctx.fill();
      }

      if(stroke){
        ctx.strokeStyle=stroke;
        ctx.lineWidth=w;
        ctx.stroke();
      }
    };

    // KHUNG KIM LOẠI

    const rim = grad(10,5,87,90,[
      [0,'#fff5d1'],
      [.19,color],
      [.45,'#35494f'],
      [.72,color],
      [1,'#18202a']
    ]);

    const plate =
      'M26 5 H70 L91 26 V70 L70 91 H26 L5 70 V26 Z';

    ctx.shadowColor = 'rgba(0,0,0,.65)';
    ctx.shadowBlur = 4;
    ctx.shadowOffsetY = 2;

    fill(plate,'#080d15');

    ctx.shadowBlur = 0;
    ctx.shadowOffsetY = 0;

    fill(plate,rim);

    fill(
      'M27 9 H69 L87 27 V69 L69 87 H27 L9 69 V27 Z',
      grad(12,9,80,86,[
        [0,'#263447'],
        [.5,'#101923'],
        [1,'#080d17']
      ])
    );

    const inner =
      'M29 13 H67 L83 29 V67 L67 83 H29 L13 67 V29 Z';

    const bg = ctx.createRadialGradient(
      42,34,3,48,48,49
    );

    bg.addColorStop(0,color+'55');
    bg.addColorStop(.5,color+'20');
    bg.addColorStop(1,'#091019');

    fill(inner,bg);
    line(inner,color+'60',1);

    line('M29 13 H67 L83 29','#ffffff45',1.2);
    line('M13 67 L29 83 H67 L83 67','#00000080',1.5);

    for(const [a,b] of [
      [0,0],[96,0],[96,96],[0,96]
    ]){
      ctx.save();
      ctx.translate(a,b);
      ctx.scale(a?-1:1,b?-1:1);

      fill('M11 27 L27 11 H34 L14 31 Z',color+'65');
      line('M16 23 L23 16','#ffffff88',1);

      ctx.restore();
    }

    ctx.save();

    ctx.translate(
      group==='state'?0:-4,
      group==='state'?0:-3
    );

    ctx.translate(48,48);

    ctx.scale(
      group==='state'?1:.91,
      group==='state'?1:.91
    );

    ctx.translate(-48,-48);

    const metal = grad(22,20,70,76,[
      [0,'#fffdf0'],
      [.25,'#f8ffff'],
      [.55,color],
      [1,'#397078']
    ]);

    const shade = grad(20,15,74,80,[
      [0,color],
      [.5,color+'88'],
      [1,'#172431']
    ]);

    const gold = grad(20,20,75,75,[
      [0,'#fff8be'],
      [.4,'#f5c16b'],
      [1,'#8b4f2b']
    ]);

    const dark = '#101923';

    const shape = (d,f=metal,w=1.8) => {
      ctx.shadowColor=color+'50';
      ctx.shadowBlur=4;
      fill(d,f);
      ctx.shadowBlur=0;
      line(d,dark,w);
    };

    const hi = d => line(d,'#ffffffbd',1.5);

    const slash = (x1,y1,x2,y2) => {
      const d=`M${x1} ${y1} L${x2} ${y2}`;
      line(d,dark,9);
      line(d,'#ff8f9d',5);
    };

    // KIẾM - CÔNG

    const sword = () => {
      shape('M67 16 L81 15 L78 30 L46 61 L37 52 Z');

      fill(
        'M67 16 L81 15 L42 56 L37 52 Z',
        '#fff9e0a0'
      );

      shape('M29 44 L53 68 L47 74 L23 50 Z',gold);
      shape('M34 61 L40 67 L25 82 L18 75 Z',shade);
      shape('M15 73 L24 82 L19 87 L10 78 Z',gold);

      hi('M42 49 L72 21');
    };

    // KHIÊN - THỦ

    const shield = () => {
      shape(
        'M48 15 Q60 23 76 25 V45 Q74 65 48 82 Q22 65 20 45 V25 Q36 23 48 15 Z',
        gold
      );

      shape(
        'M48 24 Q59 30 68 31 V45 Q65 61 48 72 Q31 61 28 45 V31 Q40 30 48 24 Z',
        shade
      );

      fill(
        'M48 25 V71 Q66 57 68 45 V31 Z',
        metal
      );

      hi('M25 29 Q36 29 47 21');
    };

    // TRÁI TIM - HP

    const heart = () => {
      shape(
        'M48 79 C40 70 16 55 16 37 C16 19 36 14 48 30 C60 14 80 19 80 37 C80 55 56 70 48 79 Z',
        grad(20,17,70,78,[
          [0,'#fff3f3'],
          [.25,color],
          [1,'#9c2856']
        ])
      );

      hi('M23 36 Q23 26 35 26');
    };

    // NGỌN LỬA

    const flame = () => {
      shape(
        'M50 12 C62 32 51 36 63 45 C71 39 73 32 72 29 C89 52 76 78 50 82 C25 83 13 65 23 47 C25 55 30 59 33 58 C26 36 44 33 50 12 Z',
        grad(30,12,63,82,[
          [0,'#fff3b1'],
          [.45,'#ffab43'],
          [1,'#ad2b29']
        ])
      );

      shape(
        'M48 78 C34 72 36 59 47 48 C46 60 54 61 58 55 C69 68 59 78 48 78 Z',
        grad(40,47,60,80,[
          [0,'#fffbd7'],
          [1,'#ffc45b']
        ]),
        1
      );
    };

    // NGÔI SAO

    const star = (x,y,r,n=4) => {
      let d='';

      for(let i=0;i<n*2;i++){
        const a=-Math.PI/2+i*Math.PI/n;
        const rr=i%2?r*.35:r;

        d+=(i?' L':'M')+
          (x+Math.cos(a)*rr)+' '+
          (y+Math.sin(a)*rr);
      }

      return d+' Z';
    };

    // TIA SÉT - TỐC

    const lightning = () => {
      shape(
        'M58 13 L33 49 H47 L38 83 L72 42 H55 L68 13 Z',
        grad(30,12,70,82,[
          [0,'#fffef6'],
          [.22,'#fff7b6'],
          [.55,color],
          [1,'#226a77']
        ])
      );

      fill(
        'M56 20 L40 45 H51 L45 69 L65 39 H54 L61 20 Z',
        '#fff8dc95'
      );

      hi('M57 20 L47 42');

      line(
        'M17 31 H33 M12 45 H27 M17 59 H31',
        metal,4
      );
    };

    // TÀN ẢNH - NÉ

    const afterimage = () => {
      const ghost = (dx,dy,alpha,scale=1) => {
        ctx.save();

        ctx.translate(dx,dy);
        ctx.translate(48,48);
        ctx.scale(scale,scale);
        ctx.translate(-48,-48);

        const body =
          'M47 19 C54 19 60 24 60 31 C60 36 57 40 54 43 C52 45 52 48 56 52 C64 59 67 66 67 73 C67 79 60 83 50 83 H38 C30 83 25 78 25 72 C25 64 30 58 38 54 C45 51 47 47 43 42 C39 37 36 33 36 29 C36 23 41 19 47 19 Z';

        fill(body,`rgba(255,255,255,${alpha})`);

        line(
          body,
          `rgba(18,28,40,${Math.max(alpha,.25)})`,
          1.7
        );

        line(
          'M44 31 Q48 28 52 31',
          `rgba(255,255,255,${Math.min(1,alpha+.2)})`,
          1.1
        );

        ctx.restore();
      };

      ghost(12,4,.22,.94);
      ghost(6,2,.42,.97);
      ghost(0,0,.92,1);

      shape('M22 62 L31 56 L26 69 Z',gold,1.2);

      line(
        'M14 64 H25 M11 52 H22 M17 40 H27',
        metal,3.6
      );
    };

    // VẼ TỪNG BIỂU TƯỢNG

    switch(symbol){

      case 'sword':
        sword();
        break;

      case 'shield':
        shield();
        break;

      case 'lightning':
        lightning();
        break;

      case 'afterimage':
        afterimage();
        break;

      // BẠO

      case 'burst':
        shape(star(48,48,36,8));
        shape(star(48,48,17,4),gold);
        break;

      // BẠO SÁT

      case 'critDmg':
        ctx.save();
        ctx.translate(0,1);
        ctx.scale(.88,.88);
        sword();
        ctx.restore();

        shape(star(66,62,21,6),gold);
        shape(star(66,62,8,4),'#fff8d5',1);
        break;

      // CHÍNH XÁC

      case 'target':
        circle(48,48,30,null,dark,11);
        circle(48,48,30,null,metal,7);
        circle(48,48,17,null,metal,4);
        circle(48,48,5,gold);

        line(
          'M48 12 V28 M48 68 V84 M12 48 H28 M68 48 H84',
          metal,4
        );
        break;

      // PHÁ GIÁP

      case 'pierce':
        shield();

        line(
          'M43 26 L51 39 L41 49 L54 57 L46 74',
          dark,5
        );

        shape(
          'M11 66 L53 33 L45 27 L82 16 L68 50 L61 42 L18 74 Z',
          metal
        );
        break;

      // HP

      case 'heart':
        heart();
        break;

      // HỒI PHỤC

      case 'heal':
        heart();

        shape(
          'M42 34 H54 V46 H66 V58 H54 V70 H42 V58 H30 V46 H42 Z',
          '#fff9e9'
        );
        break;

      // NỘ

      case 'rage':
        flame();

        shape(
          'M53 25 L35 51 H47 L42 71 L64 42 H51 Z',
          '#fff8d9',1.2
        );
        break;

      // ĐỠ ĐÒN

      case 'block':
        shield();

        shape(
          'M18 55 L25 43 L35 52 L47 33 L56 38 L42 61 L34 66 Z',
          metal
        );

        line('M66 15 L72 8 M80 24 L88 22',gold,3);
        break;

      // BẤT TỬ

      case 'immortal':
        circle(48,29,18,null,gold,5);

        shape(
          'M48 19 L56 35 L77 28 L69 48 L85 55 L63 64 L48 82 L33 64 L11 55 L27 48 L19 28 L40 35 Z',
          gold
        );

        shape(
          'M48 34 L59 51 L48 72 L37 51 Z',
          metal
        );
        break;

      // CÂM LẶNG

      case 'silence':
        shape('M24 38 H36 L55 23 V73 L36 58 H24 Z');

        line('M63 35 Q79 48 63 61',metal,4);
        slash(20,76,77,20);
        break;

      // CHẢY MÁU

      case 'bleed':
        shape(
          'M45 15 C39 33 21 45 21 61 C21 76 33 83 45 83 C60 83 69 72 69 60 C69 44 53 31 45 15 Z',
          grad(25,18,60,82,[
            [0,'#ffe1db'],
            [.32,'#ff656e'],
            [1,'#8f1534']
          ])
        );

        shape(
          'M74 22 C68 34 62 40 62 47 A12 12 0 0 0 86 47 C86 39 80 33 74 22 Z',
          shade
        );

        hi('M30 61 Q29 50 38 43');
        break;

      // CHẠY NHANH

      case 'haste':
        shape(
          'M19 59 L40 36 L55 45 L68 24 L80 34 L61 62 L47 56 L30 75 Z',
          metal
        );

        line('M14 28 H36 M10 40 H28 M9 52 H20',metal,4);

        shape(
          'M57 13 L79 13 L86 29 L74 26 Z',
          gold
        );
        break;

      // CHOÁNG

      case 'stun':
        line(
          'M24 65 C15 43 78 39 75 61 C72 78 28 83 23 64 C20 54 50 49 62 57',
          gold,3.5
        );

        shape(star(28,29,16,5),gold);
        shape(star(64,22,12,5),metal);
        shape(star(70,48,9,4),gold);
        break;

      // KHÁNG

      case 'resist':
        circle(48,48,30,null,metal,4);
        circle(48,48,24,null,color+'80',1.5);

        shape('M48 18 L67 48 L48 78 L29 48 Z',shade);
        shape('M48 29 L59 48 L48 66 L37 48 Z',metal);

        hi('M48 34 L40 48');
        break;

      // KHÓA TĂNG PHÚC

      case 'buffLock':
        line(
          'M32 44 V32 A16 16 0 0 1 64 32 V44',
          dark,11
        );

        line(
          'M32 44 V32 A16 16 0 0 1 64 32 V44',
          metal,7
        );

        shape('M23 43 H73 V77 H23 Z',shade);

        shape(
          'M48 49 L60 62 H53 V72 H43 V62 H36 Z',
          metal
        );

        slash(21,76,77,20);
        break;

      // MÊ HOẶC

      case 'charm':
        heart();
        shape(star(73,22,13,4),gold);
        shape(star(19,61,8,4),'#fff0fc');
        break;

      // PHONG ẤN

      case 'seal':
        circle(48,48,31,null,metal,3);

        line(
          'M48 18 L74 63 H22 Z M48 78 L22 33 H74 Z',
          color,2.5
        );

        shape(
          'M48 34 L62 48 L48 62 L34 48 Z',
          metal
        );

        for(let i=0;i<6;i++){
          const a=i*Math.PI/3;

          circle(
            48+Math.cos(a)*31,
            48+Math.sin(a)*31,
            2.6,gold
          );
        }
        break;

      // THIÊU ĐỐT

      case 'burn':
        flame();
        break;

      // TRÚNG ĐỘC

      case 'poison':
        shape(
          'M38 17 H58 V27 L55 31 V42 L73 65 Q80 81 63 81 H33 Q16 81 23 65 L41 42 V31 L38 27 Z',
          metal
        );

        shape(
          'M27 63 Q36 57 48 64 Q60 70 69 62 L73 72 Q74 77 63 77 H33 Q22 77 27 63 Z',
          '#6abb46',1
        );

        circle(41,55,4,'#d5ff9a',dark,1);
        circle(56,68,3,'#caff85');

        shape('M36 13 H60 V23 H36 Z',gold);
        break;
    }

    ctx.restore();

    // MŨI TÊN TĂNG / GIẢM CHỈ SỐ

    if(group!=='state'){

      const badge =
        'M72 52 L91 62 V81 L72 92 L53 81 V62 Z';

      fill(badge,'#080f18');
      line(badge,'#10141a',4);

      fill(
        badge,
        grad(59,54,85,90,
          group==='up'
          ? [
              [0,'#c8ffdc'],
              [.35,'#2c9c69'],
              [1,'#084a3e']
            ]
          : [
              [0,'#ffd5ce'],
              [.35,'#c74e59'],
              [1,'#631b35']
            ]
        )
      );

      line(badge,color,1.4);

      shape(
        group==='up'
        ? 'M72 59 L84 72 H77 V83 H67 V72 H60 Z'
        : 'M67 60 H77 V71 H84 L72 84 L60 71 H67 Z',
        '#fffdf1',1.4
      );
    }

    ctx.restore();

    return true;
  }

  const cache = new Map();

  function src(id) {
    if (!Object.hasOwn(byId, id)) return '';
    if (!cache.has(id)) {
      const canvas = document.createElement('canvas');
      canvas.width = canvas.height = 96;
      draw(canvas.getContext('2d'), id, 0, 0, 96);
      cache.set(id, canvas.toDataURL());
    }
    return cache.get(id);
  }

  return {items,draw,src};

})();

if(typeof module!=='undefined' && module.exports)
  module.exports=StatusIcons;