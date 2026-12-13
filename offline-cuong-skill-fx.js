'use strict';

// Lua and the FX banks supply the event, layer order, art and blending. Canvas
// reconstructs the layer placement and motion while native emitter curves are unavailable.
const cuongSkillLayout={
  'A-xz1':{main:[1,3,4]},
  'H-zhangwujixz':{main:[0,3,6]},
  DuanYanQin_AA:{main:[0,2]},
  'H-tianbgxz':{main:[0,1,4]},
  'H-qf-1':{main:[0,2,3]},
  modongxie:{main:[0,7,12],floating:[1,2,5,13,14]},
  moxidu:{main:[0,4,5,6],ground:[0,1,2,3],offsets:{5:-.36,6:.36}},
  monandi:{main:[0,1,2,3,9],ground:[2,9,10]},
  mobeigai:{main:[3,6,11],floating:[0,1,3,10,11]},
  mowangchongyan_dz:{main:[0,1,10,12,13],ground:[0,1,5,6,9,11,12,13],offsets:{0:-.18,1:.18}}
};
const cuongSkillNames={28:'H-qf-1',70:'A-xz1',114:'H-tianbgxz',137:'H-zhangwujixz',207:'DuanYanQin_AA',
  261:'modongxie',262:'monandi',263:'mobeigai',264:'mowangchongyan_dz',265:'moxidu'};
const cuongSkillRoles=/^mo(?:dongxie|xidu|nandi|beigai|wangchongyang)[345]$/;
const cuongSkillArt=new Map();
const cuongSkillSpecs=new Map();
const cuongSkillPrepared=new WeakSet();
let cuongSkillCues=[];

function cuongSkillTextures(name){
  if(!cuongSkillSpecs.has(name)){
    const layout=cuongSkillLayout[name];
    cuongSkillSpecs.set(name,fxRaw40[name].layers.map((layer,index)=>{
      // The two big-endian grid counts after the blend pair agree with the PNG atlases.
      const fields=layer.suffix.split(' ').map(byte=>parseInt(byte,16));
      const cols=fields[9]*256+fields[10],rows=fields[11]*256+fields[12];
      return {path:'particles/'+layer.texture,blend:blend45(name,index),cols,rows,
        main:layout.main.includes(index),ground:layout.ground?.includes(index),
        floating:layout.floating?.includes(index),offset:layout.offsets?.[index]??0};
    }));
  }
  return cuongSkillSpecs.get(name);
}
function loadCuongSkillArt(role,timelines){
  if(!cuongSkillRoles.test(role)||cuongSkillPrepared.has(timelines))return;
  cuongSkillPrepared.add(timelines);
  for(const mode of ['attack','burstattack']){
    for(const record of timelines[mode]?.Event??[]){
      for(const event of String(record||'').split(';')){
        const cue=parseCuongSkillCue(event);
        if(!cue)continue;
        for(const {path} of cuongSkillTextures(cue.name)){
          if(cuongSkillArt.has(path))continue;
          const image=new Image();
          image.src=path;
          cuongSkillArt.set(path,image);
        }
      }
    }
  }
}
function parseCuongSkillCue(event){
  const match=/^([238]):(-?\d+)(?:,(\d+))?$/.exec(event);
  if(!match)return null;
  const [,type,value,visual]=match;
  const name=cuongSkillNames[type==='2'?visual:value];
  return name?{type,name}:null;
}
function queueCuongSkillFx(action,frame){
  if(!cuongSkillRoles.test(action.u.hero))return;
  const timelines=(action.u.roleData||heroes[action.u.hero])?.t;
  if(!timelines)return;
  const timeline=timelines[action.m];
  if(!timeline)return;
  loadCuongSkillArt(action.u.hero,timelines);
  for(const event of String(timeline.Event[frame-1]||'').split(';')){
    const shake=/^5:(-?\d+)$/.exec(event);
    if(shake){
      const target=Number(shake[1])<0?action.target:units.find(unit=>unit.side===action.target.side&&unit.i===Number(shake[1]));
      if(target?.hp>0)hitTimes65.set(target,clock);
      continue;
    }
    const cue=parseCuongSkillCue(event);
    if(!cue)continue;
    const side=cue.type==='8'?action.u.side:1-action.u.side;
    const area=cue.type!=='2';
    // BattleMainFrame.lua / AddTotalDamageParticleFXView: fixed StandPointToXY(side, 0), Y+5.
    // Never bind the area effect to the current occupant, its motion or its sprite height.
    const targets=area?[pveBPPosition(side,0)]:
      (action.mdhTargets?.length?action.mdhTargets:[action.target]);
    for(const target of targets){
      if(!target)continue;
      const data=area?null:(target.roleData||heroes[target.hero]);
      const foot=data?.d?.Actions?.standby?.DryFrames?.[0]?.[4]??124;
      cuongSkillCues.push({battle:mdhBattleDropState(),x:target.x,y:target.y+5,foot,area,
        side:target.side??side,start:clock,duration:Math.max(12,timeline.TotalFrameNum-frame+1),
        textures:cuongSkillTextures(cue.name)});
    }
  }
}
// Some native atlas dimensions are not divisible by their encoded grid counts.
// Partition the source in whole pixels; keep nominal cell size for the destination.
// This is a conservative browser adaptation, not a decoded native UV/padding rule.
function cuongSkillAtlasCell(width,height,cols,rows,cell){
  const col=cell%cols,row=Math.floor(cell/cols);
  const x=Math.floor(col*width/cols),y=Math.floor(row*height/rows);
  const right=Math.floor((col+1)*width/cols),bottom=Math.floor((row+1)*height/rows);
  return [x,y,right-x,bottom-y];
}
function drawCuongSkillFx(battle){
  cuongSkillCues=cuongSkillCues.filter(cue=>cue.battle===battle&&clock>=cue.start&&clock-cue.start<cue.duration);
  for(const cue of cuongSkillCues){
    const progress=(clock-cue.start)/cue.duration;
    const opacity=Math.min(1,.38+progress*8)*(1-progress)**.65;
    const size=(cue.area?230:110)*(0.78+0.35*progress);
    ctx.save();ctx.translate(cue.x,cue.y);ctx.scale(cue.side===0?-1:1,1);
    for(const [index,layer] of cue.textures.entries()){
      const image=cuongSkillArt.get(layer.path);
      if(!image?.naturalWidth)continue;
      const cols=layer.cols||1,rows=layer.rows||1;
      const frameCount=cols*rows,cell=Math.min(frameCount-1,Math.floor(progress*frameCount));
      const cellW=image.naturalWidth/cols,cellH=image.naturalHeight/rows;
      const scale=size*(layer.main ? .85 : .45)/Math.max(cellW,cellH);
      const w=cellW*scale,h=cellH*scale*(layer.ground ? .55 : 1);
      const direction=index%2?-1:1,spread=(1+(index%4))*.07;
      const drift=layer.main&&!layer.floating?0:direction*spread*(.4+progress);
      const x=size*(layer.offset+drift);
      const baseline=layer.ground?-12:cue.area?-cue.foot*.47:-cue.foot*.5;
      const y=baseline-(layer.floating?size*spread*progress:0);
      ctx.globalCompositeOperation=layer.blend;
      ctx.globalAlpha=opacity*(layer.main ? .82 : .37);
      const [sx,sy,sw,sh]=cuongSkillAtlasCell(image.naturalWidth,image.naturalHeight,cols,rows,cell);
      if(sw>0&&sh>0)ctx.drawImage(image,sx,sy,sw,sh,x-w/2,y-h/2,w,h);
    }
    ctx.restore();
  }
}
