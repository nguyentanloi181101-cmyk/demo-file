'use strict';
// Drop generation and collection follow BattleMainFrame.lua. Flights are adapted to the browser clock.
const pveBPPositions={our:[[502,436],[411,376],[424,495],[551,337],[574,543],[605,436]],enemy:[[131,438],[78,337],[64,543],[226,378],[215,496],[38,438]]};
let pveBPAuto=true;
function pveBPPosition(side,i){const [x,y]=(side?pveBPPositions.enemy:pveBPPositions.our)[i];return {x,y:y*660/600};}
// V32 PvP-only Nộ: explicit side is passed by practice, Tỷ Võ and Luận Kiếm.
const mdhPvpCuongRageV32=new Set(['mo_dong_xie','mo_xi_du','mo_nan_di','mo_bei_gai','mo_wang_chong_yang']);
function mdhPvpRageInitV32(card){
  if(!card)return null;
  const max=Math.max(0,Number(card.moraleMax)||0),initial=max===999?999:Math.max(0,Math.min(max,Number(card.moraleInit)||0));
  return {bpMax:max,rage:initial,element:Number(card.elementAttr)||0,ultRequested:false,mdhPvpRageV32:true};
}
function mdhPvpNormalRageV32(action){
  if(action.mdhR3Forced==='charm'||!action.u.mdhPvpRageV32||action.u.isBeast||action.m!=='attack'||action.mdhPvpRageGrantedV32||action.u.hp<=0)return;
  action.mdhPvpRageGrantedV32=true;pveBPAdd(action.u,5);
}
function pveBPInit(card,practiceSide=null){
  if(practiceSide===0||practiceSide===1){const pvp=mdhPvpRageInitV32(card);if(pvp)return pvp;}
  const red=mdhRedCardV32(card);if(red&&!red.preserveRage)return {bpMax:red.max,rage:red.rage,element:Number(card.elementAttr)||0,ultRequested:false};
  const max=Math.max(0,Number(card.moraleMax)||0);
  const initial=0; // BattleMainFrame.lua: ordinary PvE heroes begin at zero.
  return {bpMax:max,rage:max===999?999:Math.min(max,initial),element:Number(card.elementAttr)||0,ultRequested:false};
}
function pveBPRatio(u){return Math.max(0,Math.min(1,u.rage/(u.bpMax??100)||0));}
function pveBPReady(u){return !!u&&u.hp>0&&!u.noUlt&&!u.bpSilence&&!mdhStatus(u,3)&&!(u.combatBuffs||[]).some(b=>(b.mdhRedKey||mdhRedCardV32(G12.card_base[u.cardId]))&&b.type===3&&b.effect===3&&b.rounds>0)&&(u.bpMax??100)>0&&u.rage>=(u.bpMax??100);}
function pveBPAdd(u,n){if(mdhSealedV32(u)||(n>0&&mdhRageLockedV32(u)))return;if(u.bpMax===999)u.rage=999;else u.rage=Math.max(0,Math.min(u.bpMax??100,u.rage+n));}
function pveBPAction(u){
  if(u.bpMax==null){const m=u.rage>=100&&!u.noUlt?'burstattack':'attack';u.rage=m==='burstattack'?0:(mdhSealedV32(u)||mdhRageLockedV32(u))?u.rage:Math.min(100,u.rage+40);return m;}
  const burst=pveBPReady(u)&&(pveBPAuto||u.ultRequested);u.ultRequested=false;
  if(burst&&u.bpMax!==999)u.rage=0;
  return burst?'burstattack':'attack';
}
function pveBPDropCount(type,aoe,roll){const thresholds=({1:[600,1000,1000],2:[600,1000,1000],3:[400,700,0],4:[400,700,0],5:[400,700,0],6:[400,700,1000],7:[600,1000,0]})[type];if(!thresholds)return 0;const decay=aoe ? 0.33333 : 1;for(let i=0;i<3;i++)if(thresholds[i]>0&&roll<=thresholds[i]*decay)return i+1;return 0;}
let pveBPFlights=[];
let campaignDropLimits;
const pveDropSprites=Object.fromEntries(Object.entries({bp:5,heart:5,coin:4,food:6}).map(([type,count])=>[
  type,Array.from({length:count},(_,index)=>{
    const sprite=new Image();sprite.src='png/common/'+type+'/'+(index+1)+'.png';return sprite;
  })
]));
const pveBPDropSprites=pveDropSprites.bp;
function loadCampaignDropLimits(){
  campaignDropLimits??=fetch('data-json/item_drop_limit.json').then(response=>{
    if(!response.ok)throw Error('Không tải được giới hạn vật rơi.');
    return response.json();
  }).catch(error=>{campaignDropLimits=null;throw error;});
  return campaignDropLimits;
}
function mdhBattleDropState(){return fight53??units.find(u=>u.practiceBattle)?.practiceBattle;}
function pveBPOnHit(a,skill=resolveSkill71(a.u,a.m),random=Math.random){
  const battle=mdhBattleDropState();
  if(a.mdhR3Forced==='charm'||!battle||a.u.side!==0||a.target.side!==1)return;
  const type=battle.mission.type,aoe=a.m==='burstattack'&&Number(skill?.targetNum)>1;
  const decay=aoe ? 0.33333 : 1;
  const roll=()=>Math.floor(random()*1000);
  function drop(kind,value,id){
    const offset=(pveBPFlights.length%7-3)*13;
    pveBPFlights.push({kind,value,id,x:a.target.x,y:a.target.y-50,landX:a.target.x+offset,landY:a.target.y-12,at:clock});
  }
  for(const [id,value,count,chance] of a.target.attackDrop??[]){
    const levels=battle.dropLimits?.[id]?.battleTypeLimit;
    if(mdhFrozenPieceR4(id)||!levels||!DB.item_base[id]||!(chance>0)||roll()>chance*1000*decay)continue;
    const limit=levels.find(([ruleType])=>ruleType===0||ruleType===type)?.[1]??Infinity;
    for(let n=0;n<count;n++){
      const total=(battle.generatedDrops[id]||0)+value;
      if(total>limit)break;
      battle.generatedDrops[id]=total;
      drop(id===1?'coin':id===11?'food':'item',value,id);
    }
  }
  if(roll()<=400*decay)drop('heart',1);
  const count=a.u.mdhPvpRageV32?0:pveBPDropCount(type,aoe,roll());
  for(let n=0;n<count;n++)drop('bp',1);
}
function pveBPFinishCollections(battle,random=Math.random){
  if(!pveBPFlights.length)return false;
  const team=units.filter(u=>u.side===0&&u.hp>0);
  if(!team.length){pveBPFlights=[];return false;}
  for(const drop of pveBPFlights){
    if(drop.due!=null)continue;
    if(drop.kind==='heart'||drop.kind==='bp'){
      const eligible=team.filter(u=>drop.kind==='heart'?u.hp<u.max:u.bpMax!=null&&u.bpMax!==999&&!u.isBeast);
      const candidates=eligible.length?eligible:team;
      drop.target=candidates[Math.floor(random()*candidates.length)];
    }
    drop.collectAt=clock+Math.floor(random()*20)*.3;
    const seconds=drop.kind==='heart' ? 0.56 : 0.66;
    drop.due=drop.collectAt+Math.ceil((seconds+Math.floor(random()*65)/100)*30);
  }
  pveBPFlights=pveBPFlights.filter(drop=>{
    if(clock<drop.due)return true;
    const target=drop.target;
    if(drop.kind==='heart'&&target){
      mdhChangeHp(target,Math.max(0,Math.trunc(mdhRecovery(target)*.2))*drop.value);
    }else if(drop.kind==='bp'&&target&&target.hp>0){if(!target.mdhPvpRageV32)pveBPAdd(target,drop.value);}
    else if(drop.id!=null)battle.collectedDrops[drop.id]=(battle.collectedDrops[drop.id]||0)+drop.value;
    return false;
  });
  return pveBPFlights.length>0;
}
const pveDropItemArt=new Map();
function pveBPDrawFlights(){
  for(const p of pveBPFlights){
    if(fight53?.mdhTyVoNpcV32&&p.kind==='bp')continue; // Arena: no flying Nộ particles; leave collection rules unchanged.
    const age=Math.max(0,clock-p.at),landing=Math.min(1,age/27);
    const collect=p.due==null?0:Math.max(0,Math.min(1,(clock-p.collectAt)/(p.due-p.collectAt)));
    const originX=p.x+(p.landX-p.x)*landing,originY=p.y+(p.landY-p.y)*landing-38*Math.sin(Math.PI*landing);
    const tx=p.target?.x??(p.kind==='coin'?95:p.kind==='food'?262:430),ty=p.target?p.target.y-50:21;
    const x=originX+(tx-originX)*collect,y=originY+(ty-originY)*collect;
    const frames=pveDropSprites[p.kind];
    let sprite=frames?.[Math.floor(age/3)%frames.length];
    if(!sprite&&ITEMICONS[p.id]){
      if(!pveDropItemArt.has(p.id)){const image=new Image();image.src=ITEMICONS[p.id];pveDropItemArt.set(p.id,image);}
      sprite=pveDropItemArt.get(p.id);
    }
    if(sprite?.naturalWidth){const scale=Math.min(1,36/Math.max(sprite.naturalWidth,sprite.naturalHeight));const w=scale*sprite.naturalWidth,h=scale*sprite.naturalHeight;ctx.drawImage(sprite,x-w/2,y-h/2,w,h);}
  }
}

// BP effects in buff_base: buffType 1 / effectType 20; and silence (3/3).
// Original client receives AddBuff events from the battle runtime. In this sequential offline
// engine, resolve once at the end of a cast; keep duration in rounds, not per animation frame.
function pveBPBuffTargets(team,source,target,code,random=Math.random){
  const living=team.filter(u=>u.hp>0), allies=living.filter(u=>u.side===source.side), enemies=living.filter(u=>u.side!==source.side);
  if(code===1)return source.hp>0?[source]:[];
  if(code===2)return allies;
  if(code===3)return target&&target.hp>0&&target.side!==source.side?[target]:[];
  if(code===4)return enemies;
  const pool=code>=41&&code<=45?enemies.slice():code>=51&&code<=56?allies.slice():[];
  const n=code%10, out=[];
  while(out.length<n&&pool.length)out.push(pool.splice(Math.floor(random()*pool.length),1)[0]);
  return out;
}
function pveBPApplySkillBuffs(action,team,skill,buffs,random=Math.random){
  if(mdhRedConfigV32(action.u,skill,action.m))return 0;
  if(!skill||skill.effectType>100||skill.buffId===9999||action.m!=='burstattack'||action.bpBuffApplied)return 0;
  action.bpBuffApplied=true;
  let applied=0;
  for(const [id,code] of [[skill.buffId,skill.buffTarget],[skill.buff2Id,skill.buff2Target]]){
    const b=buffs[id];if(!b)continue;
    const isBP=b.buffType===1&&b.effectType===20, silence=b.buffType===3&&b.effectType===3;
    if(!isBP&&!silence)continue;
    for(const u of pveBPBuffTargets(team,action.u,action.target,Number(code),random)){
      // Ordinary PvE monsters do not use the hero BP table. Leave their scripted/simulated cadence alone.
      if(u.bpMax==null||mdhSealedV32(u))continue;
      if(silence&&(u.combatBuffs||[]).some(v=>v.type===1&&v.effect===21))continue;
      if(silence){u.bpSilence=Math.max(u.bpSilence||0,Number(b.rounds)||1);applied++;continue;}
      const entries=u.bpBuffs||(u.bpBuffs=[]), key=String(id)+':'+action.u.side+':'+action.u.i;
      const entry={key,value:Number(b.effectValue)||0,rounds:Math.max(1,Number(b.rounds)||1)};
      const at=entries.findIndex(v=>v.key===key);if(at<0)entries.push(entry);else entries[at]=entry;
      // Lua AddBuff tn=4 registers but does not invoke ExecuteRestoreBPBuff immediately.
      const amount=entries.reduce((sum,v)=>sum+v.value,0);
      if(Number(code)!==4)pveBPAdd(u,!u.mdhPvpRageV32&&u.side&&amount>0?1:amount);
      applied++;
    }
  }
  return applied;
}
function pveBPTickRound(team){mdhRageUnlockRoundV32(team,round);for(const u of team){if(u.bpMax==null)continue;u.bpSilence=Math.max(0,(u.bpSilence||0)-1);if(u.bpBuffs){for(const b of u.bpBuffs)if(b.rounds>0&&b.key.startsWith('6241:'))pveBPAdd(u,b.value);u.bpBuffs=u.bpBuffs.filter(v=>--v.rounds>0);}}}
function installPveBPHooks(){
  const previousNext=next, previousUpdate=update;
  next=function(){
    const battle=mdhBattleDropState();
    if(battle&&(!alive(1).length||!queue.some(u=>u.side===0&&u.hp>0))&&pveBPFinishCollections(battle))return;
    if(battle&&alive(0).length&&alive(1).length&&!queue.length&&round>1)pveBPTickRound(units);
    return previousNext();
  };
  update=function(){
    const action=active,frame=action?.f,battle=mdhBattleDropState();
    previousUpdate();
    if(battle&&action&&action.f!==frame){
      mdhActionAudio(action,action.f);
      queueCuongSkillFx(action,action.f);
    }
    if(battle&&action&&active!==action&&action.u.hp>0){
      mdhBalanceFinishV32(action);
      if(action.u.mdhPvpRageV32)mdhPvpNormalRageV32(action);
      else if(battle.practice&&action.u.side===1&&action.m==='attack')pveBPAdd(action.u,5);
      pveBPApplySkillBuffs(action,units,resolveSkill71(action.u,action.m),buffs71);
      mdhApplyCast(action);
    }
  };
}

// MDH_CAN_BANG_49_DO_R1_BP: scoped rage-buff values; no change to cadence/roster validation.
(function(){const prev=pveBPApplySkillBuffs;pveBPApplySkillBuffs=function(a,team,s,buffs){const q=a?.m==='burstattack'&&!a.u?.isBeast?mdhBalance49RowR1(G12.card_base[a.u?.cardId],s):null;return mdhBalance49ScopeR1(q,()=>prev.apply(this,arguments));};})();


// MDH_CAN_BANG_53_CAM_R1_BP — keep original BP timing and target selection.
(function(){const prev=pveBPApplySkillBuffs;pveBPApplySkillBuffs=function(a,team,s,buffs){const q=mdhCamBalanceUnitR1(a?.u,s,a?.m);return mdhCamBalanceScopeR1(q,()=>prev.apply(this,arguments),buffs);};})();


// MDH_CAN_BANG_67_TIM_R1_BP — keep original BP timing and target selection.
(function(){const prev=pveBPApplySkillBuffs;pveBPApplySkillBuffs=function(a,team,s,buffs){const q=mdhTimBalanceUnitR1(a?.u,s,a?.m);return mdhTimBalanceScopeR1(q,()=>prev.apply(this,arguments),buffs);};})();


// MDH_R3A_BP — forced friendly attacks are not a normal buff/rage cast.
(function(){const cast=pveBPApplySkillBuffs;pveBPApplySkillBuffs=function(a){if(mdhR3Active&&a?.mdhR3FriendlyFire)return 0;return cast.apply(this,arguments);};})();

