'use strict';
// Original Lua formulas, adapted to the sequential offline battle loop. Not the original server/engine.
const mdhAutoOrder=[1,0,2,3,5,4];
// Actual damage, scoped to the current fight (including all waves). Never used to grant rewards.
function mdhRecordActualDamage(u,t,amount){if(fight53?.mdhTyVoNpcV32&&!fight53.mdhPvpMainActivity&&u&&!u.isBeast&&t&&!t.isBeast&&[0,1].includes(u.side)&&u.side!==t.side&&Number.isInteger(u.i)&&u.i>=0&&u.i<5&&Number.isFinite(amount)&&amount>0){const sides=fight53.mdhArenaDamageR2||(fight53.mdhArenaDamageR2=[{},{}]);sides[u.side][u.i]=(sides[u.side][u.i]||0)+amount;}if(!fight53||u.side!==0||t.side!==1||!(amount>0))return;const stats=fight53.mdhDamageBySlot||(fight53.mdhDamageBySlot={});const key=String(u.i);const row=stats[key]||(stats[key]={name:u.displayName||u.hero,element:u.element||0,damage:0});row.damage+=amount;}
function mdhForcedAttackTarget(u,team,random=Math.random){const charm=mdhStatus(u,7),confusion=mdhStatus(u,8);if(!charm&&!confusion)return null;const ally=team.filter(t=>t!==u&&t.hp>0&&t.side===u.side),enemy=team.filter(t=>t.hp>0&&t.side!==u.side);let pool=(charm||random()<.5)?ally:enemy;if(!pool.length)return [];if(charm){const hatred=t=>Number(t.hatred??t.InitHatred??0)||0;const max=Math.max(...pool.map(hatred));pool=pool.filter(t=>hatred(t)===max);}return mdhSample(pool,1,random);}

function mdhNPCStats(id){const c=mdhNPCOriginal[id]||{};return {mdhEnemyType:MDH_SIX_NPC_RESIST_20261205[String(id)]?.[0],mdhResistRate:MDH_SIX_NPC_RESIST_20261205[String(id)]?.[1]||[],attackDrop:c.attackDrop,npcChance:c.chance,npcTurn:0,npcMoves:[],recovery:Number(c.resume)||0,crit:(Number(c.critRate)||0)*10,critDmg:1.5+(Number(c.critAddtion)||0)/100,antiCrit:(Number(c.agCritical)||0)*10,hitRate:Number.isFinite(c.hitPoint)?c.hitPoint/1000:undefined,missRate:Number.isFinite(c.sideStep)?c.sideStep/1000:undefined,absDamage:Number(c.absDamage)||0,dmgReduce:(Number(c.dmgReduce)||0)/100,dmgAdd:(Number(c.dmgAdd)||0)/100,element:c.elementAttr||0};}
// V32 PvP-only formation validation. HeroType: 1 tank, 2 attack, 3 support, 4 heal, 5 skill.
function mdhPvpLimitErrorsV32(cards){
 const errors=[];
 for(const card of cards){
  const type=Number(card?.HeroType);
  if(!card||![1,2,3,4,5].includes(type)){if(!errors.length)errors.push('Không xác định được hệ võ hiệp của đội hình.');continue;}
  if(mdhFrozenCardR4(card))errors.push('Võ hiệp đang đóng băng: '+card.name);
 }
 return errors;
}
// Keep existing NPC ranking pool stable; this legacy filter is ONLY for NPC generation.
function mdhPvpLegacyBotEligibleR4(cards){const count={1:0,3:0,4:0};for(const card of cards){const type=Number(card?.HeroType);if(!card||![1,2,3,4,5].includes(type)||mdhFrozenCardR4(card))return false;if(Object.hasOwn(count,type)&&++count[type]>1)return false;}return true;}
function mdhPvpRequireV32(cards,side=''){
 const errors=mdhPvpLimitErrorsV32(cards);
 if(errors.length)throw Error((side?side+':\n':'')+errors.join('\n'));
}
function mdhPvpBothV32(attack,defense){
 const messages=[];
 for(const [label,cards] of [['Đội tấn công',attack],['Đội phòng thủ',defense]]){const errors=mdhPvpLimitErrorsV32(cards);if(errors.length)messages.push(label+':\n'+errors.join('\n'));}
 if(messages.length)throw Error(messages.join('\n'));
}
function startMdhPracticeBattle(){
 const battle={mission:{type:7},practice:true,generatedDrops:{},collectedDrops:{}};
 const lineup=units.filter(u=>!u.isBeast).map(u=>{
  const card=G12.card_base[stat(u.hero).id]??Object.values(G12.card_base).find(row=>row.resID===u.hero);
  if(!card)throw Error('Thiếu dữ liệu Nộ của '+u.hero+'.');
  return {u,card};
 });
 try{mdhPvpBothV32(lineup.filter(x=>!x.u.isBeast&&x.u.side===0).map(x=>x.card),lineup.filter(x=>!x.u.isBeast&&x.u.side===1).map(x=>x.card));}catch(e){if(typeof alert==='function')alert(e.message);throw e;}
 pveBPAuto=true;pveBPFlights=[];cuongSkillCues=[];mdhFocus=null;mdhWaiting=null;
 for(const {u,card} of lineup){
  Object.assign(u,pveBPInit(card,u.side),{practiceBattle:battle,cardId:card.id,speed:card.speed,recovery:card.resume,
   skillOverride:{attack:DB.skill_base[card.skillId],burstattack:DB.skill_base[card.bigSkillId]},
   noUlt:!DB.skill_base[card.bigSkillId]});
 }
 $('go').click();
}
function mdhNPCMoves(pattern,turn,random=Math.random){if(!Array.isArray(pattern)||!pattern.length)return [1];const row=pattern[turn%pattern.length];if(!Array.isArray(row))return [1];const forced=[],weighted=[];let total=0;for(const v of row){if(!Number.isInteger(v)||v<0)continue;const type=Math.floor(v/1000),weight=v%1000;if(!weight)forced.push(type);else{total+=weight;weighted.push([type,total]);}}if(total){const roll=random()*total;const pair=weighted.find(v=>roll<v[1]);if(pair)forced.push(pair[0]);}return forced;}
let mdhFocus=null,mdhWaiting=null;
function mdhAutoUnlocked(){return true;} // MDH_PVE_DROP_R1: treo may mo tu cap 1.
function mdhBuff(u,type){return (u.combatBuffs||[]).reduce((sum,b)=>{if(b.type!==1||b.effect!==type||b.mdhR3BPassive&&mdhR3BSealed(u))return sum;if(!b.mdhPurpleRatio)return sum+b.value;const base=({7:(Number(u.crit)||0)/10,8:(Number(u.critDmg)||1.5)*100,15:(Number(u.hitRate)||0)*1000,16:(Number(u.missRate)||0)*1000,17:(Number(u.antiCrit)||0)/10})[type]||0;return sum+base*b.value;},0);}
// Phong an is distinct from silence: it blocks incoming effects, not actions.
function mdhSealedV32(u){return false;} // R3B: seal no longer blocks HP, rage or ordinary incoming buffs; see mdhR3BSealed.
// V32: quality-specific caster receive-rage lock. Round is the next round number while acting.
function mdhRageLockedV32(u){return G12.card_base[u?.cardId]?.cid==='bac_cai_ma'&&Number.isInteger(u?.mdhRageLockUntilV32);}
function mdhRageUnlockRoundV32(team,nextRound){for(const u of team)if(mdhRageLockedV32(u)&&nextRound>=u.mdhRageLockUntilV32)delete u.mdhRageLockUntilV32;}
function mdhRageLockCastV32(a,q,s=null){if(a.mdhRageLockAppliedV32||a.m!=='burstattack'||a.u.hp<=0||a.u.isBeast)return;
 const c=G12.card_base[a.u.cardId];if(c?.cid!=='bac_cai_ma'||!mdhBalanceCardV32(c))return;
 const grade=mdhBalanceGradeV32(c);if(grade!=='red'&&grade!=='orange'&&grade!=='purple')return;
 let effects=q?.effects;
 if(!effects&&s){
  // Original skills: only the three control types implemented by the actual cast paths.
  const raw=[s.buffId,s.buff2Id].map(id=>typeof buffs71!=='undefined'?buffs71[id]:null).filter(b=>b?.buffType===3&&[3,4,7].includes(b.effectType)).map(b=>({type:3,effect:b.effectType,rounds:Math.max(1,Number(b.rounds)||1)}));
  const custom=mdhSixRule20261205(s);
  effects=custom?[...custom.effects,...raw.filter(e=>e.effect===3)]:raw;
 }
 const n=mdhCasterLockRoundsV32(grade,effects);if(!n)return;
 a.mdhRageLockAppliedV32=true;const end=round+n-1;a.u.mdhRageLockUntilV32=Math.max(a.u.mdhRageLockUntilV32??0,end);
}
function mdhStatus(u,type){return (u.combatBuffs||[]).some(b=>b.type===3&&b.effect===type);}
function mdhSpeed(u){return mdhR3Has(u,8931)?0:Math.max(0,u.speed*(1+mdhBuff(u,13)));}
// PvP only: use the effective speed of both teams, re-sort only heroes still waiting.
function mdhPvpSpeedModeV32(f=fight53,team=units){return !!(f?.mdhTyVoNpcV32||f?.mdhSpecial?.id===6001||(!f&&team.some(u=>u.practiceBattle?.practice===true)));}
function mdhPvpSpeedQueueV32(q){
 const heroes=q.filter(u=>!u.isBeast).sort((a,b)=>(mdhSpeed(b)||0)-(mdhSpeed(a)||0));let i=0;
 // Preserve existing beast turn slots; equal speeds retain the existing stable order.
 return q.map(u=>u.isBeast?u:heroes[i++]);
}
function mdhSample(pool,n,random=Math.random){const arr=pool.slice(),out=[];while(arr.length&&out.length<n)out.push(arr.splice(Math.min(arr.length-1,Math.floor(random()*arr.length)),1)[0]);return out;}
function mdhSkillTargets(u,skill,team,focus=null,random=Math.random){
 const red=mdhRedConfigV32(u,skill,'burstattack');if(red)return mdhRedTargetsV32(u,red,team,random,focus);
 const ally=team.filter(v=>v.hp>0&&v.side===u.side), enemy=team.filter(v=>v.hp>0&&v.side!==u.side), code=Number(skill?.targetNum)||1;
 const friendly=skill?.effectType===2||skill?.effectType===3;
 if(code===6)return friendly?ally:enemy;
 if(code===1)return friendly?[u]:focus&&enemy.includes(focus)?[focus]:mdhSample(enemy,1,random);
 if(code>=41&&code<=45){const pool=skill?.effectType===2?ally:enemy;const selected=!friendly&&pool.includes(focus)?[focus]:[];return selected.concat(mdhSample(pool.filter(v=>!selected.includes(v)),code-40-selected.length,random));}
 if(code>=51&&code<=56)return mdhSample(ally,code-50,random);
 const extremum={61:[ally,'hp',-1],62:[ally,'hp',1],63:[ally,'crit',-1],64:[ally,'crit',1],71:[ally,'atk',-1],72:[ally,'hp',1],73:[enemy,'atk',-1],74:[enemy,'hp',1],75:[ally,'speed',-1],76:[ally,'speed',1],77:[enemy,'speed',-1],78:[enemy,'speed',1],81:[enemy,'hp',-1],82:[enemy,'hp',1],83:[enemy,'crit',-1],84:[enemy,'crit',1]}[code];
 if(extremum){const [pool,key,dir]=extremum;return pool.slice().sort((a,b)=>dir*((a[key]||0)-(b[key]||0))).slice(0,1);}
 return mdhSample(friendly?ally:enemy,Math.max(1,Math.min(6,code)),random);
}
function mdhDamage(u,t,skill,weight=1,critical=1){
 const atk=Math.max(0,(u.atk+mdhBuff(u,2))*(1+mdhBuff(u,10)))*Math.max(0,Number(skill.effectValue)||0),def=Math.max(0,(t.def+mdhBuff(t,3))*(1+mdhBuff(t,11)));
 const rawReduce=(t.dmgReduce||0)+mdhBuff(t,19)/100,redBlock=(t.combatBuffs||[]).some(b=>b.mdhRedKey&&b.type===1&&b.effect===19),reduce=Math.min(1,redBlock?Math.max(0,rawReduce):rawReduce),add=(u.dmgAdd||0)+mdhBuff(u,22)/100;
 // New red Phá Giáp = absolute damage, not defense subtraction. Apply the new flat bonus once per complete cast, distributed by hit weights.
 const redFlat=(u.combatBuffs||[]).reduce((n,b)=>n+(b.mdhRedKey&&b.type===1&&b.effect===18?b.value:0),0), redPct=mdhBuff(u,8918);
 const baseFlat=(u.absDamage||0)+mdhBuff(u,18)-redFlat;
 const flat=redFlat||redPct?Math.max(0,(baseFlat+redFlat*weight)*(1+redPct)):baseFlat;
 return Math.max(0,Math.round(Math.max(atk-def,.05*atk)*weight*critical*(1-reduce+add)+flat));
}
function mdhRecovery(u){return ((u.recovery||0)+mdhBuff(u,4))*(1+mdhBuff(u,12))+(u.recoveryExtra||0);}
function mdhHealAmount(u,skill){return Math.max(0,Math.trunc(mdhRecovery(u)*(Number(skill.effectValue)||0)));}
function mdhChangeHp(u,delta,visual=null){if(u.hp<=0||(delta>0&&(mdhSealedV32(u)||mdhR3Has(u,8933))))return;delta=mdhR3BPreventDeath(u,delta);const old=u.hp;u.hp=Math.max(0,Math.min(u.max,u.hp+delta));if(u.hp===old)return;const amount=u.hp-old;const h=globalThis.MDHOriginalHitVisual,foot=(u.roleData||heroes[u.hero])?.d?.Actions?.standby?.DryFrames?.[0]?.[4]||100;floats.push(h?h.makeNumber(u.x-15,u.y-foot*.83/2,visual?.shown??Math.abs(amount),amount>0,!!visual?.critical):{x:u.x,y:u.y-90,n:Math.abs(amount),heal:amount>0,life:24});if(amount<0){u.flash=5;hitTimes65.set(u,clock);if(!u.hp){mdhR3BEndLinks(u);const pose=combatPose57(u);if(pose)ghosts65.set(u,{pose,at:clock,direction:facing65(u)});mdhSoundEffect(31);}}}
function mdhBattleCommand(u,mode){if(!fight53||!u||u.side||u.hp<=0||result||active?.u===u||!queue.includes(u))return false;if(mode==='burstattack'&&!pveBPReady(u))return false;u.command=mode;u.ultRequested=mode==='burstattack';painted60=null;return true;}
// ArenaBattle.lua: WinOrLose and CheckLivingOurTeamNum/EnemyNum (slots 0..4).
// R9B: only Ty Vo changes to 20 rounds; other PvP modes stay at 10.
const MDH_ARENA_ROUND_LIMIT_R9B=20;
// Local NPC arena: user's 10-round cap, legacy Arena raw remaining HP tiebreak.
function mdhArenaOutcome10V33(team,timeout=false){
 const heroes=team.filter(u=>!u.isBeast&&Number.isInteger(u.i)&&u.i>=0&&u.i<5);
 const hp=side=>heroes.filter(u=>u.side===side).reduce((n,u)=>n+Math.max(0,Number(u.hp)||0),0);
 const own=hp(0),enemy=hp(1);
 if(timeout)return own>enemy?'CHIẾN THẮNG':'THẤT BẠI';
 if(enemy<=0)return 'CHIẾN THẮNG';
 if(own<=0)return 'THẤT BẠI';
 return null;
}
function mdhArenaFinish10V33(outcome){result=outcome;running=false;mdhWaiting=null;queue=[];log(result);}
function mdhBattleNext(){
 const arena10=!!fight53?.mdhTyVoNpcV32;
 if(arena10){const outcome=mdhArenaOutcome10V33(units);if(outcome){mdhArenaFinish10V33(outcome);return;}}
 const ours=alive(0),enemies=alive(1);if(!ours.length||!enemies.length){result=ours.length?'CHIẾN THẮNG':'THẤT BẠI';running=false;mdhWaiting=null;log(result);return;}
 if(!queue.length){if(round>999){running=false;result="THẤT BẠI";mdhWaiting=null;log("Hết giới hạn vòng chiến đấu offline.");return;}if(round>1){mdhRageUnlockRoundV32(units,round);for(const u of units){if(u.hp<=0)continue;const hp=mdhBuff(u,14),percent=Math.max(-.5,mdhBuff(u,23));if(hp)mdhChangeHp(u,Math.trunc(hp>0?hp*(u.recovery||0):hp*u.hp));if(percent)mdhChangeHp(u,Math.trunc(percent*u.max));u.combatBuffs=(u.combatBuffs||[]).filter(b=>--b.rounds>0);mdhRedSyncHpV32(u);}}
 // Existing end-of-round HP/buff tick above runs exactly once before this check.
 if(arena10){const outcome=mdhArenaOutcome10V33(units,round>(fight53.mdhPvpMainActivity?10:MDH_ARENA_ROUND_LIMIT_R9B));if(outcome){mdhArenaFinish10V33(outcome);return;}}
 if(!alive(0).length||!alive(1).length)return;
 queue=units.filter(u=>u.hp>0).sort((a,b)=>a.side-b.side||(a.side===0?mdhAutoOrder.indexOf(a.i)-mdhAutoOrder.indexOf(b.i):a.i-b.i));log('Vòng '+round++);}
 while(queue.length&&(!units.includes(queue[0])||queue[0].hp<=0))queue.shift();
 const pvpSpeed=mdhPvpSpeedModeV32();if(pvpSpeed)queue=mdhPvpSpeedQueueV32(queue.filter(v=>units.includes(v)&&v.hp>0));
 if(!pvpSpeed&&!pveBPAuto&&queue[0]?.side===0){const selected=queue.findIndex(v=>v.side===0&&v.command&&v.hp>0);if(selected>0)queue.unshift(queue.splice(selected,1)[0]);}
 const u=queue[0];if(!u)return;
 if(mdhStatus(u,4)||mdhStatus(u,5)){queue.shift();u.command=null;u.ultRequested=false;mdhWaiting=null;log((u.displayName||u.hero)+' bị khống chế');return;}
 if(!u.side&&!pveBPAuto&&!u.command&&!(mdhR3Active&&(mdhStatus(u,7)||mdhStatus(u,8)))){mdhWaiting=u;return;}
 queue.shift();mdhWaiting=null;
 const oldRage=u.rage, customCharm=mdhSixCharmed20261205(u), forced=mdhForcedAttackTarget(u,units);
 let m;if(u.side&&u.bpMax==null){if(!u.npcMoves?.length)u.npcMoves=mdhNPCMoves(u.npcChance,u.npcTurn++);const type=u.npcMoves.shift();if(u.npcMoves.length)queue.unshift(u);if(![1,2].includes(type)){log((u.displayName||u.hero)+' · hành động NPC '+(type??'trống')+' (chưa hỗ trợ nếu đặc biệt)');return;}m=type===2&&!u.noUlt&&!mdhStatus(u,3)?'burstattack':'attack';}else if(!u.side&&u.command){m=u.command==='burstattack'&&pveBPReady(u)?'burstattack':'attack';if(m==='burstattack'&&u.bpMax!==999)u.rage=0;u.ultRequested=false;}else m=pveBPAction(u);
 u.command=null;
 let redirected=false,targets=null,mdhR3FriendlyFire=false,mdhR3Forced=null;
 if(mdhR3Active&&(mdhStatus(u,7)||mdhStatus(u,8))){
  const charm=mdhStatus(u,7),allies=units.some(t=>t!==u&&!t.isBeast&&t.hp>0&&t.side===u.side);
  const friendly=charm||(allies&&Math.random()<.5);
  mdhR3Forced=charm?'charm':'confuse';mdhR3FriendlyFire=friendly;redirected=friendly;
  if(charm){m=resolveSkill71(u,'burstattack')&&!u.noUlt?'burstattack':'attack';u.rage=oldRage;}
  else if(u.bpMax!=null){m=!u.noUlt&&!u.bpSilence&&!mdhStatus(u,3)&&u.bpMax>0&&oldRage>=u.bpMax?'burstattack':'attack';u.rage=m==='burstattack'&&u.bpMax!==999?0:oldRage;}
  targets=mdhR3ForcedTargets(u,resolveSkill71(u,m),units,friendly);if(!targets.length)return;
 }else if(customCharm){
  const ult=resolveSkill71(u,'burstattack');const canUlt=!!ult&&ult.effectType===1&&Number(ult.effectValue)>0&&!u.noUlt&&!mdhStatus(u,3)&&(u.bpMax==null?m==='burstattack':!u.bpSilence&&oldRage>=u.bpMax&&u.bpMax>0);
  if(canUlt){m='burstattack';if(u.bpMax===999)u.rage=999;else if(u.bpMax!=null)u.rage=0;const other=units.filter(t=>t!==u);targets=mdhSkillTargets({...u,side:1-u.side},ult,other,null);redirected=true;}
  else{if(m==='burstattack')u.rage=oldRage;m='attack';targets=forced||[];redirected=true;}
  if(!targets.length)return;
 }else if(forced!==null){if(m==='burstattack')u.rage=oldRage;m='attack';if(!forced.length)return;targets=forced;}
 const sk=resolveSkill71(u,m);targets??=mdhSkillTargets(u,sk,units,u.side||mdhSixRule20261205(sk)?.cid==='mo_nan_di'?null:mdhFocus);
 const target=targets[0]||(u.side?ours:enemies)[0];if(!target)return;
 active={u,target,m,f:0,mdhTargets:targets,mdhHitIndex:0,mdhCharmed:redirected,mdhR3FriendlyFire,mdhR3Forced,mdhR3OriginalRage:oldRage};if(!mdhR3FriendlyFire)mdhRageLockCastV32(active,mdhRedConfigV32(u,sk,m),sk);log((u.displayName||u.hero)+' · '+(m==='attack'?'Đánh thường':(sk?.name||'Tuyệt kỹ')));
}
// General V32 balance, separate from the old per-hero overrides.
const mdhBalanceUltBaseV32={5:{purple:[.8,1.2],orange:[1,1.7],red:[1.2,2.2]},2:{purple:[1.2,2],orange:[1.8,3],red:[2.5,4]}};
function mdhBalanceSkillCardV32(u){if(!u||u.isBeast||u.cardId==null)return null;const c=G12.card_base[u.cardId];return c?.cid==='bac_cai_ma'&&mdhBalanceCardV32(c)?c:null;}
function mdhBalanceTargetCountV32(code){code=Number(code);if(code===6)return 6;if(code>=41&&code<=45)return code-40;if(code>=51&&code<=56)return code-50;if([61,62,63,64,71,72,73,74,75,76,77,78,81,82,83,84].includes(code))return 1;return [1,2,3,4,5].includes(code)?code:null;}
function mdhBalanceCoefV32(c,s,m){if(m==='attack')return 1;const type=Number(c.HeroType);if([1,3,4].includes(type))return 0;const base=mdhBalanceUltBaseV32[type]?.[mdhBalanceGradeV32(c)],count=mdhBalanceTargetCountV32(s.targetNum),factor=({1:2.5,2:2,3:1.5,6:1})[count],lv=Number(s.level),original=Number(s.effectValue)||0;if(!base||!factor||![1,2,3,4].includes(lv))return original;return Math.min(original,base[c.starLevel>=6?1:0]*factor*([.7,.8,.9,1][lv-1]));}
function mdhBalanceWeightsV32(s,count,even){if(even)return Array.from({length:count},()=>1/count);const ws=Array.isArray(s.batterWeight)?s.batterWeight.map(Number).filter(x=>Number.isFinite(x)&&x>0):[],sum=ws.reduce((a,b)=>a+b,0);return sum?ws.map(w=>w/sum):Array.from({length:Math.max(1,count)},()=>1/Math.max(1,count));}
function mdhBalancePlanV32(a,c,s){const events=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m]?.Event||[],ma=c.cid==='bac_cai_ma',nan=mdhSixRule20261205(s)?.cid==='mo_nan_di'&&a.m==='burstattack';let cues=0;for(const e of events){const tokens=String(e||'').split(';');if(ma){if(tokens.some(t=>/^1:/.test(t)))cues++;}else if(!nan||tokens.some(t=>/^1:/.test(t)))cues+=tokens.filter(t=>/^[12]:/.test(t)).length;}
 const n=a.m==='burstattack'?({red:8,orange:6,purple:4})[mdhBalanceGradeV32(c)]:null;
 // Lam/Lục ult retains existing timing/weights. Support zero damage still applies for all qualities.
 if(a.m==='burstattack'&&!n&&![1,3,4].includes(Number(c.HeroType)))return null;
 const weights=mdhBalanceWeightsV32(s,n||cues,!!n),coef=mdhRedConfigV32(a.u,s,a.m)?.coef??mdhBalanceCoefV32(c,s,a.m);
 return {cues,weights,skill:{...s,effectValue:coef},cue:0,done:0};}
function mdhBalanceHitAllowedV32(u,t){return t.hp>0&&u.hp>0&&!(daily72Level()>=15&&Number.isFinite(u.hitRate)&&Number.isFinite(t.missRate)&&Math.random()>=Math.max(0,Math.min(1,u.hitRate-t.missRate+(mdhBuff(u,15)-mdhBuff(t,16))/1000)));}
function mdhBalanceStrikeV32(a,t,s,w){const u=a.u,level=daily72Level();const critical=level>=10&&Math.random()*10000<Math.max(0,(u.crit||0)-(t.antiCrit||0)+mdhBuff(u,7)*10-mdhBuff(t,17)*10)?Math.max(1,(u.critDmg||1.5)+mdhBuff(u,8)/100):1;
 const amount=mdhDamage(u,t,s,w,critical),before=t.hp;if(mdhR3BShouldRoute(a,t)){mdhR3BStrike(a,t,amount,critical);return;}mdhChangeHp(t,-amount,{critical:critical>1,shown:amount});mdhRecordActualDamage(u,t,Math.max(0,before-t.hp));if(u.side!==t.side&&u.hp>0){const rebound=Math.max(0,mdhBuff(t,24));if(rebound){const hp=u.hp;mdhChangeHp(u,-Math.round(amount*rebound));mdhRecordActualDamage(t,u,Math.max(0,hp-u.hp));}}if(amount>0){if(mdhStatus(t,5))t.combatBuffs=t.combatBuffs.filter(b=>!(b.type===3&&b.effect===5));fx.push({type:'hit',x:t.x,y:t.y-50,life:10,max:10});if(critical>1)mdhSoundEffect(2);}}
function mdhBalanceProcessV32(a,p,end,oldSkill,dropCue){const start=p.done;if(mdhR3Has(a.u,8932)){if(start>=1){p.done=p.weights.length;return;}end=Math.min(end,1);}p.done=end;for(const t of a.mdhTargets||[a.target]){if(!t||t.hp<=0||a.u.hp<=0)continue;let first=null;for(let i=start;i<end&&p.skill.effectValue>0;i++){if(t.hp<=0||a.u.hp<=0)break;const hit=mdhBalanceHitAllowedV32(a.u,t);if(first===null)first=hit;if(hit)mdhBalanceStrikeV32(a,t,p.skill,p.weights[i]);} // Existing Nộ/drop roll remains at most once per original eligible cue, not once per new logical hit.
 if(dropCue&&(first===true||(first===null&&mdhBalanceHitAllowedV32(a.u,t))))mdhR3BDrop(a,t,oldSkill);}}
function mdhBalanceGetPlanV32(a,s){if(Object.hasOwn(a,'mdhBalanceV32'))return a.mdhBalanceV32;const nine=mdhNineSkillR1(a.u,s,a.m);if(nine){const ev=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m]?.Event||[];const cues=ev.reduce((n,e)=>n+String(e||'').split(';').filter(v=>/^[12]:/.test(v)).length,0);return a.mdhBalanceV32={cues,weights:nine.weights.map(w=>w/100),skill:{...s,effectValue:nine.coef},cue:0,done:0};}const c=mdhBalanceSkillCardV32(a.u);return a.mdhBalanceV32=c&&s?.effectType===1&&Number(s.effectValue)>0?mdhBalancePlanV32(a,c,s):null;}
function mdhBalanceFinishV32(a){const s=resolveSkill71(a.u,a.m),p=mdhBalanceGetPlanV32(a,s);if(p&&p.done<p.weights.length&&a.u.hp>0)mdhBalanceProcessV32(a,p,p.weights.length,s,false);}
function mdhBattleHit(a){
 const sk=resolveSkill71(a.u,a.m);if(!sk||sk.effectType!==1||!(sk.effectValue>0))return;
 const rule=mdhSixRule20261205(sk);if(rule?.cid==='mo_nan_di'&&a.m==='burstattack'){const ev=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m]?.Event?.[a.f-1]||'';if(!String(ev).split(';').some(e=>e.startsWith('1:')))return;}
 const p=mdhBalanceGetPlanV32(a,sk);if(p){const cue=p.cue++,oldWeights=sk.batterWeight||[],oldEligible=!oldWeights.length||Number(oldWeights[cue])>0;const end=Math.floor(Math.min(p.cues,cue+1)*p.weights.length/Math.max(1,p.cues));mdhBalanceProcessV32(a,p,end,sk,oldEligible);return;}
 const idx=a.mdhHitIndex++, weights=sk.batterWeight||[], eventCount=a.mdhEventCount??(a.mdhEventCount=(a.u.roleData||heroes[a.u.hero]).t[a.m].Event.reduce((n,e)=>n+String(e||'').split(';').filter(x=>/^[12]:/.test(x)).length,0));
 const w=weights.length?Number(weights[idx]??-1)/100:1/Math.max(1,eventCount);if(!(w>0))return;
 if(mdhR3Has(a.u,8932)){if(a.mdhR3HitDone)return;a.mdhR3HitDone=true;}
 for(const t of a.mdhTargets||[a.target]){if(t.hp<=0||a.u.hp<=0)continue;
 const u=a.u, level=daily72Level();if(level>=15&&Number.isFinite(u.hitRate)&&Number.isFinite(t.missRate)&&Math.random()>=Math.max(0,Math.min(1,u.hitRate-t.missRate+(mdhBuff(u,15)-mdhBuff(t,16))/1000)))continue;
 const critical=level>=10&&Math.random()*10000<Math.max(0,(u.crit||0)-(t.antiCrit||0)+mdhBuff(u,7)*10-mdhBuff(t,17)*10)?Math.max(1,(u.critDmg||1.5)+mdhBuff(u,8)/100):1;
 const amount=mdhDamage(u,t,sk,w,critical),mdhHpBefore=t.hp;if(mdhR3BShouldRoute(a,t)){mdhR3BStrike(a,t,amount,critical);mdhR3BDrop(a,t,sk);continue;}mdhChangeHp(t,-amount,{critical:critical>1,shown:amount});mdhRecordActualDamage(u,t,Math.max(0,mdhHpBefore-t.hp));if(u.side!==t.side&&u.hp>0){const rebound=Math.max(0,mdhBuff(t,24));if(rebound){const before=u.hp;mdhChangeHp(u,-Math.round(amount*rebound));mdhRecordActualDamage(t,u,Math.max(0,before-u.hp));}}pveBPOnHit({...a,target:t},sk);if(amount>0){if(mdhStatus(t,5))t.combatBuffs=t.combatBuffs.filter(b=>!(b.type===3&&b.effect===5));fx.push({type:'hit',x:t.x,y:t.y-50,life:10,max:10});if(critical>1)mdhSoundEffect(2);}
 }
}
function mdhApplyCast(a){const s=resolveSkill71(a.u,a.m);if(!s||a.u.hp<=0)return;
 const red=mdhRedConfigV32(a.u,s,a.m);if(red)return mdhRedCastV32(a,red,units);
 mdhRageLockCastV32(a,null,s);
 if(s.effectType===2){const amt=mdhHealAmount(a.u,s);for(const t of a.mdhTargets||[])mdhChangeHp(t,amt);if(amt)mdhSoundEffect(21);}
 if(a.m!=='burstattack')return;
 const custom=mdhSixRule20261205(s);if(custom){mdhSixApply20261205(a,custom);return;}
 if(typeof mdhGSCleanseIds!=='undefined'&&mdhGSCleanseIds.has(Number(s.id))){
   for(const u of pveBPBuffTargets(units,a.u,a.target,53)){u.combatBuffs=(u.combatBuffs||[]).filter(b=>b.type!==3&&b.type!==2&&!(b.type===1&&b.value<0));u.bpSilence=0;u.bpBuffs=(u.bpBuffs||[]).filter(b=>b.value>=0);}
 }

 for(const [id,code] of [[s.buffId,s.buffTarget],[s.buff2Id,s.buff2Target]]){const b=buffs71[id];if(!b||![1,3].includes(b.buffType)||b.effectType===20&&b.buffType===1)continue;
 // Implement only confirmed attribute effects, stun/sleep. Unknown status IDs remain explicitly unsupported.
 if(!(b.buffType===1&&[2,3,4,7,8,9,10,11,12,13,14,15,16,17,18,19,21,22,23,24].includes(b.effectType)||b.buffType===3&&[3,4,5,7,8].includes(b.effectType)))continue;
 for(const u of pveBPBuffTargets(units,a.u,a.target,Number(code))){if(mdhSealedV32(u))continue;if(b.buffType===3&&(u.combatBuffs||[]).some(v=>v.type===1&&v.effect===21))continue;if(b.buffType===3&&b.effectType===3&&u.bpMax!=null)continue;const list=u.combatBuffs||(u.combatBuffs=[]);if(b.buffType===1&&b.effectType===21){for(let j=list.length-1;j>=0;j--)if(list[j].type===3&&(list[j].effect>=1&&list[j].effect<=5||mdhR3Abnormal(list[j])))list.splice(j,1);u.bpSilence=0;}const entry={id,source:a.u,type:b.buffType,effect:b.effectType,value:Number(b.effectValue)||0,rounds:Math.max(1,Number(b.rounds)||1)};const i=list.findIndex(e=>e.id===id&&e.source===a.u);if(i>=0)list[i]=entry;else list.push(entry);}
 }
}
function mdhFocusAt(x,y){const enemy=alive(1).map(u=>({u,d:Math.hypot(u.x-x,u.y-45-y)})).sort((a,b)=>a.d-b.d)[0];mdhFocus=enemy&&enemy.d<90?enemy.u:null;painted60=null;}
function mdhDrawTarget(){if(!fight53||!mdhFocus||mdhFocus.hp<=0||!units.includes(mdhFocus))return;ctx.save();ctx.strokeStyle='#fff1b4';ctx.lineWidth=2;ctx.beginPath();ctx.ellipse(mdhFocus.x,mdhFocus.y,35,10,0,0,Math.PI*2);ctx.stroke();ctx.restore();}

// If the PC has a newer original resource table, try the exact requested key, never another hero.
let mdhLocalRolePromise=null;
async function mdhEnsureRoleData(role,timeline){
 if(ownedBattleRoles[role]&&ownedBattleTimelines[timeline])return;
 if(!mdhLocalRolePromise)mdhLocalRolePromise=(async()=>{
  const result={};
  for(const key of ['role_res_table','ear_table']){
   try{const parts=await Promise.all(['idx','pak'].map(async ext=>{const r=await fetch('data/config/'+key+'.'+ext);if(!r.ok)throw Error('Missing table');return r.arrayBuffer();}));result[key]=parseRecords(...parts);}catch{result[key]={};}
  }
  return result;
 })();
 const tables=await mdhLocalRolePromise;
 if(!ownedBattleRoles[role]&&tables.role_res_table[role]?.Actions)ownedBattleRoles[role]=tables.role_res_table[role];
 if(!ownedBattleTimelines[timeline]&&tables.ear_table[timeline]?.attack)ownedBattleTimelines[timeline]=tables.ear_table[timeline];
}

// MDH SIX HERO CASTS. Keep source IDs for authentic icons. No substitute for unverified armor penetration.
const MDH_SIX_NPC_RESIST_20261205={"156094":[2,[[3,1],[4,1],[5,1]]],"156095":[2,[[3,1],[4,1],[5,1]]],"156096":[3,[[3,1],[4,1],[5,1]]],"156190":[2,[[3,1],[4,1],[5,1]]],"156191":[2,[[3,1],[4,1],[5,1]]],"156192":[3,[[3,1],[4,1],[5,1]]],"156285":[1,[[3,1],[4,1],[5,1]]],"156286":[3,[[3,1],[4,1],[5,1]]],"156287":[3,[[3,1],[4,1],[5,1]]],"156288":[3,[[3,1],[4,1],[5,1]]],"156381":[1,[[3,1],[4,1],[5,1]]],"156382":[2,[[3,1],[4,1],[5,1]]],"156383":[2,[[3,1],[4,1],[5,1]]],"156384":[3,[[3,1],[4,1],[5,1]]],"156476":[1,[[3,1],[4,1],[5,1]]],"156477":[1,[[3,1],[4,1],[5,1]]],"156478":[3,[[3,1],[4,1],[5,1]]],"156479":[3,[[3,1],[4,1],[5,1]]],"156480":[3,[[3,1],[4,1],[5,1]]],"156573":[1,[[3,1],[4,1],[5,1]]],"156574":[3,[[3,1],[4,1],[5,1]]],"156575":[3,[[3,1],[4,1],[5,1]]],"156576":[3,[[3,1],[4,1],[5,1]]],"156669":[1,[[3,1],[4,1],[5,1]]],"156670":[3,[[3,1],[4,1],[5,1]]],"156671":[3,[[3,1],[4,1],[5,1]]],"156672":[3,[[3,1],[4,1],[5,1]]],"156764":[1,[[3,1],[4,1],[5,1]]],"156765":[3,[[3,1],[4,1],[5,1]]],"156766":[3,[[3,1],[4,1],[5,1]]],"156767":[3,[[3,1],[4,1],[5,1]]],"156768":[3,[[3,1],[4,1],[5,1]]],"156860":[3,[[3,1],[4,1],[5,1]]],"156861":[3,[[3,1],[4,1],[5,1]]],"156862":[3,[[3,1],[4,1],[5,1]]],"156863":[3,[[3,1],[4,1],[5,1]]],"156864":[3,[[3,1],[4,1],[5,1]]],"156958":[2,[[3,1],[4,1],[5,1]]],"156959":[2,[[3,1],[4,1],[5,1]]],"156960":[3,[[3,1],[4,1],[5,1]]],"157054":[2,[[3,1],[4,1],[5,1]]],"157055":[2,[[3,1],[4,1],[5,1]]],"157056":[3,[[3,1],[4,1],[5,1]]],"157149":[1,[[3,1],[4,1],[5,1]]],"157150":[2,[[3,1],[4,1],[5,1]]],"157151":[3,[[3,1],[4,1],[5,1]]],"157152":[3,[[3,1],[4,1],[5,1]]],"157246":[2,[[3,1],[4,1],[5,1]]],"157247":[2,[[3,1],[4,1],[5,1]]],"157248":[3,[[3,1],[4,1],[5,1]]],"157340":[1,[[3,1],[4,1],[5,1]]],"157341":[1,[[3,1],[4,1],[5,1]]],"157342":[2,[[3,1],[4,1],[5,1]]],"157343":[3,[[3,1],[4,1],[5,1]]],"157344":[3,[[3,1],[4,1],[5,1]]],"157436":[1,[[3,1],[4,1],[5,1]]],"157437":[1,[[3,1],[4,1],[5,1]]],"157438":[3,[[3,1],[4,1],[5,1]]],"157439":[3,[[3,1],[4,1],[5,1]]],"157440":[3,[[3,1],[4,1],[5,1]]],"157533":[1,[[3,1],[4,1],[5,1]]],"157534":[2,[[3,1],[4,1],[5,1]]],"157535":[2,[[3,1],[4,1],[5,1]]],"157536":[3,[[3,1],[4,1],[5,1]]],"157628":[1,[[3,1],[4,1],[5,1]]],"157629":[1,[[3,1],[4,1],[5,1]]],"157630":[3,[[3,1],[4,1],[5,1]]],"157631":[3,[[3,1],[4,1],[5,1]]],"157632":[3,[[3,1],[4,1],[5,1]]],"157724":[1,[[3,1],[4,1],[5,1]]],"157725":[3,[[3,1],[4,1],[5,1]]],"157726":[3,[[3,1],[4,1],[5,1]]],"157727":[3,[[3,1],[4,1],[5,1]]],"157728":[3,[[3,1],[4,1],[5,1]]],"8209":[3,[[3,1],[4,1],[5,1]]],"8210":[1,[[3,1],[4,1],[5,1]]],"8211":[1,[[3,1],[4,1],[5,1]]],"8212":[1,[[3,1],[4,1],[5,1]]],"8213":[1,[[3,1],[4,1],[5,1]]],"8214":[1,[[3,1],[4,1],[5,1]]],"8215":[3,[[3,1],[4,1],[5,1]]],"8216":[1,[[3,1],[4,1],[5,1]]],"8217":[1,[[3,1],[4,1],[5,1]]],"8218":[1,[[3,1],[4,1],[5,1]]],"8219":[1,[[3,1],[4,1],[5,1]]],"8220":[1,[[3,1],[4,1],[5,1]]],"8221":[3,[[3,1],[4,1],[5,1]]],"8222":[1,[[3,1],[4,1],[5,1]]],"8223":[1,[[3,1],[4,1],[5,1]]],"8224":[1,[[3,1],[4,1],[5,1]]],"8225":[1,[[3,1],[4,1],[5,1]]],"8226":[1,[[3,1],[4,1],[5,1]]],"50001":[4,[]],"50002":[4,[]],"50003":[4,[]],"50004":[4,[]],"50005":[4,[]],"50006":[4,[]],"50007":[4,[]],"50008":[4,[]],"50009":[4,[]],"50010":[4,[]],"50011":[4,[]],"50012":[4,[]],"50013":[4,[]],"50014":[4,[]],"50015":[4,[]],"50016":[4,[]],"50017":[4,[]],"50018":[4,[]],"50101":[61,[[3,1],[4,1],[5,1]]],"50102":[63,[[3,1],[4,1],[5,1]]],"50103":[63,[[3,1],[4,1],[5,1]]],"50104":[63,[[3,1],[4,1],[5,1]]],"50105":[61,[[3,1],[4,1],[5,1]]],"50106":[63,[[3,1],[4,1],[5,1]]],"50107":[63,[[3,1],[4,1],[5,1]]],"50108":[63,[[3,1],[4,1],[5,1]]],"50109":[61,[[3,1],[4,1],[5,1]]],"50110":[63,[[3,1],[4,1],[5,1]]],"50111":[63,[[3,1],[4,1],[5,1]]],"50112":[63,[[3,1],[4,1],[5,1]]],"50113":[61,[[3,1],[4,1],[5,1]]],"50114":[63,[[3,1],[4,1],[5,1]]],"50115":[63,[[3,1],[4,1],[5,1]]],"50116":[63,[[3,1],[4,1],[5,1]]],"50117":[61,[[3,1],[4,1],[5,1]]],"50118":[63,[[3,1],[4,1],[5,1]]]};
function mdhSixRule20261205(s){return typeof MDH_SIX_RULES_20261205==='undefined'?null:MDH_SIX_RULES_20261205[String(s?.id)]||null;}
function mdhSixAtk20261205(u){return Math.max(0,((Number(u.atk)||0)+mdhBuff(u,2))*(1+mdhBuff(u,10)));}
function mdhSixTargets20261205(a,scope,team=units,random=Math.random){
 const src=a.u,all=team.filter(x=>x.hp>0),ally=all.filter(x=>x.side===src.side),enemy=all.filter(x=>x.side!==src.side);
 const targets=a.mdhCharmed?ally.filter(x=>x!==src):enemy;
 if(scope==='self')return src.hp>0?[src]:[];if(scope==='ally')return ally;if(scope==='enemy')return targets;
 if(scope==='highAttack2')return targets.slice().sort((x,y)=>mdhSixAtk20261205(y)-mdhSixAtk20261205(x)||x.i-y.i).slice(0,2);
 const match=/^(ally|enemy)([1-6])$/.exec(scope);return match?mdhSample(match[1]==='ally'?ally:targets,Number(match[2]),random):[];
}
function mdhSixStatusResisted20261205(t,effect,random=Math.random){
 if((t.combatBuffs||[]).some(b=>b.type===1&&b.effect===21))return true;
 if(t.side===1&&t.mdhEnemyType===4)return true;
 return t.side===1&&(t.mdhResistRate||[]).some(r=>Number(r[0])===effect&&random()<Math.max(0,Math.min(1,Number(r[1])||0)));
}
function mdhSixCleanse20261205(t){t.combatBuffs=(t.combatBuffs||[]).filter(b=>b.type!==2&&!(b.type===1&&b.value<0)&&!mdhR3Abnormal(b));t.bpSilence=0;t.bpBuffs=(t.bpBuffs||[]).filter(b=>b.value>=0);}
function mdhSixApply20261205(a,q,random=Math.random){
 if(a.mdhSixApplied)return;a.mdhSixApplied=true;
 for(const e of q.effects){if(e.pending)continue;
  for(const t of mdhSixTargets20261205(a,e.scope,units,random)){
   if(e.key==='rage-reduce'){if(mdhSealedV32(t))continue;if(t.bpMax===999)t.rage=999;else if(t.bpMax!=null)pveBPAdd(t,e.amount);else if(Number.isFinite(t.rage))t.rage=Math.max(0,t.rage+e.amount);continue;}
   if(e.key==='cleanse'){mdhSixCleanse20261205(t);continue;}
   if(mdhSealedV32(t))continue;
   if(e.type===3&&mdhSixStatusResisted20261205(t,e.effect,random))continue;
   if(e.type===1&&e.value<0&&t.side===1&&t.mdhEnemyType===4)continue;
   if(e.effect===21&&e.type===1){t.combatBuffs=(t.combatBuffs||[]).filter(b=>!(b.type===3&&(b.effect>=1&&b.effect<=5||mdhR3Abnormal(b))));t.bpSilence=0;}
   const list=t.combatBuffs||(t.combatBuffs=[]),key=q.cid+':'+e.key;
   const b={id:e.id,source:a.u,type:e.type,effect:e.effect,value:e.value,rounds:e.rounds,mdhSixKey:key};
   const idx=list.findIndex(v=>v.mdhSixKey===key&&v.source===a.u);if(idx<0)list.push(b);else list[idx]=b;
  }
 }
}
function mdhSixCharmed20261205(u){return (u.combatBuffs||[]).some(b=>b.type===3&&b.effect===7&&b.mdhSixKey==='mo_xi_du:charm');}

// Scoped red skill runtime; no original effects are re-applied for these CIDs.
function mdhRedPoolV32(u,team,friendly){return team.filter(t=>t.hp>0&&!t.isBeast&&(friendly?t.side===u.side:t.side!==u.side));}
function mdhRedTargetsV32(u,q,team,random=Math.random,focus=null){const pool=mdhRedPoolV32(u,team,q.coef===0);if(q.target==='Bản thân')return [u];if(!q.coef||q.target==='Toàn địch')return pool;if(q.target==='1 địch (giữ bộ chọn gốc)')return pool.includes(focus)?[focus]:mdhSample(pool,1,random);
 if(q.target==='1 địch có Công cao nhất')return pool.slice().sort((a,b)=>mdhSixAtk20261205(b)-mdhSixAtk20261205(a)||a.i-b.i).slice(0,1);
 if(q.target==='3 địch có Bạo cao nhất')return pool.slice().sort((a,b)=>((b.crit||0)+mdhBuff(b,7)*10)-((a.crit||0)+mdhBuff(a,7)*10)||a.i-b.i).slice(0,3);
 return mdhSample(pool,Number(q.target[0]),random);
}
function mdhRedSyncHpV32(u){
 // Original HP% buffs: preserve HP proportion on add/remove, adapted to the web max-HP snapshot.
 const originalRatio=(u.combatBuffs||[]).reduce((n,b)=>n+(!b.mdhRedKey&&b.type===1&&b.effect===9&&b.rounds>0&&(!b.mdhR3BPassive||!mdhR3BSealed(u))?Number(b.value)||0:0),0);
 const previous=Number(u.mdhOriginalHpExtra)||0;
 if(previous||originalRatio){const before=Math.max(1,u.max),base=Math.max(1,before-previous-(Number(u.mdhRedHpExtra)||0));const extra=Math.max(1-base,Math.ceil(base*(1+originalRatio))-base);u.mdhOriginalHpExtra=extra;u.max=Math.max(1,before-previous+extra);if(u.hp>0)u.hp=Math.max(1,Math.min(u.max,Math.trunc(u.hp*u.max/before)));}
 const ratio=(u.combatBuffs||[]).reduce((n,b)=>n+(b.mdhRedKey&&b.type===1&&b.effect===9&&b.rounds>0?b.value:0),0);
 const old=Number(u.mdhRedHpExtra)||0;if(!old&&!ratio)return;
 const base=Math.max(1,u.max-old),extra=Math.max(1-base,Math.round(base*ratio));u.mdhRedHpExtra=extra;u.max=base+extra;u.hp=Math.min(u.hp,u.max);
}
function mdhRedLockedV32(t){return (t.combatBuffs||[]).some(b=>b.type===3&&b.effect===8903&&b.rounds>0);}
function mdhRedPositiveV32(b){return b.type===1&&(b.value>0||b.effect===21);}
function mdhRedCastV32(a,q,team,random=Math.random){if(a.mdhRedApplied||a.u.hp<=0)return;a.mdhRedApplied=true;mdhRageLockCastV32(a,q);
 const ally=mdhRedPoolV32(a.u,team,true),enemy=mdhRedPoolV32(a.u,team,false);let cleanseTargets=null;
 function targets(e){if(e.scope==='bản thân')return [a.u];if(e.scope==='đồng đội trừ bản thân')return ally.filter(t=>t!==a.u);const pool=e.scope.includes('đội')?ally:enemy;return e.scope.startsWith('toàn')?pool:mdhSample(pool,Number(e.scope[0]),random);}
 for(const e of q.effects){let selected=targets(e);
  if(e.kind==='heal'){const amount=mdhHealAmount(a.u,{effectValue:e.value/100});for(const t of selected)if(!mdhStatus(t,6))mdhChangeHp(t,amount);if(amount)mdhSoundEffect(21);continue;}
  if(e.kind==='rage'){if(mdhNineSkillR1(a.u,resolveSkill71(a.u,a.m),a.m))selected=mdhSample(ally.filter(t=>t!==a.u),Number(e.scope[0]),random);for(const t of selected)if(t.bpMax!=null)pveBPAdd(t,e.value);continue;}
  if(e.kind==='cleanse_control'){if(e.preferControlled){const controlled=ally.filter(t=>t.bpSilence||(t.combatBuffs||[]).some(b=>mdhR3Abnormal(b)));const n=Number(e.scope[0]);selected=mdhSample(controlled,n,random);selected=selected.concat(mdhSample(ally.filter(t=>!selected.includes(t)),n-selected.length,random));}cleanseTargets=selected;for(const t of selected){t.combatBuffs=(t.combatBuffs||[]).filter(b=>!(mdhR3Abnormal(b)));t.bpSilence=0;}continue;}
  if(e.kind==='dispel_positive'){for(const t of selected){t.combatBuffs=(t.combatBuffs||[]).filter(b=>!mdhRedPositiveV32(b));t.bpBuffs=(t.bpBuffs||[]).filter(b=>b.value<=0);mdhRedSyncHpV32(t);}continue;}
  if(e.kind==='immunity'&&cleanseTargets)selected=cleanseTargets;
  for(const t of selected){if(mdhSealedV32(t))continue;if(e.type===3&&mdhSixStatusResisted20261205(t,e.effect,random))continue;if(e.type===1&&e.value<0&&t.side===1&&t.mdhEnemyType===4)continue;if(mdhRedPositiveV32(e)&&mdhRedLockedV32(t))continue;
   const list=t.combatBuffs||(t.combatBuffs=[]);const key=e.type+':'+e.effect;const entry={id:e.id,source:a.u,type:e.type,effect:e.effect,value:e.value,rounds:e.rounds,mdhRedKey:key};if(e.mdhPurpleRatio)entry.mdhPurpleRatio=true;if(e.effect===8903)entry.mdhMaKey='lock';const idx=list.findIndex(b=>b.source===a.u&&b.mdhRedKey===key);if(idx<0)list.push(entry);else list[idx]=entry;
   if(e.effect===9){
    const beforeMax=t.max,beforeHp=t.hp;
    mdhRedSyncHpV32(t);
    // Dong Ta Cuong: newly granted max-HP also grants proportional temporary HP.
    // No damage or negative float; refresh at the same maximum grants nothing.
    if(G12.card_base[a.u.cardId]?.cid==='mo_dong_xie'&&e.value>0&&t.max>beforeMax&&beforeMax>0&&beforeHp>0){
     t.hp=Math.min(t.max,Math.max(t.hp,Math.round(beforeHp*t.max/beforeMax)));
    }
   }
  }
 }
}

// MDH_CAN_BANG_49_DO_R1_COMBAT: preserve ordinary target selection and existing animation/weights.
(function(){const prev=mdhBalanceCoefV32;mdhBalanceCoefV32=function(c,s,m){const q=m==='burstattack'?mdhBalance49RowR1(c,s):null;return q?q.coef:prev.apply(this,arguments);};
 const lock=mdhRageLockCastV32;mdhRageLockCastV32=function(a,q,s){if(a?.m==='burstattack'&&!a.u?.isBeast&&mdhBalance49RowR1(G12.card_base[a.u?.cardId],s||resolveSkill71(a.u,a.m)))return;return lock.apply(this,arguments);};
 const cast=mdhApplyCast;mdhApplyCast=function(a){const q=a?.m==='burstattack'&&!a.u?.isBeast?mdhBalance49RowR1(G12.card_base[a.u?.cardId],resolveSkill71(a.u,a.m)):null;return mdhBalance49ScopeR1(q,()=>cast.apply(this,arguments));};})();


// MDH_CAN_BANG_53_CAM_R1_COMBAT — battle values scoped by hero CID and skill chain.
(function(){const coef=mdhBalanceCoefV32;mdhBalanceCoefV32=function(c,s,m){const q=m==='burstattack'?mdhCamBalanceRowR1(c,s):null;return q?q.coef:coef.apply(this,arguments);};
 const cast=mdhApplyCast;mdhApplyCast=function(a){const q=a?.m==='burstattack'&&!a.u?.isBeast?mdhCamBalanceUnitR1(a.u,resolveSkill71(a.u,a.m),a.m):null;return mdhCamBalanceScopeR1(q,()=>cast.apply(this,arguments));};
})();


// MDH_CAN_BANG_67_TIM_R1_COMBAT — battle values scoped by hero CID and skill chain.
(function(){const coef=mdhBalanceCoefV32;mdhBalanceCoefV32=function(c,s,m){const q=m==='burstattack'?mdhTimBalanceRowR1(c,s):null;return q?q.coef:coef.apply(this,arguments);};
 const cast=mdhApplyCast;mdhApplyCast=function(a){const q=a?.m==='burstattack'&&!a.u?.isBeast?mdhTimBalanceUnitR1(a.u,resolveSkill71(a.u,a.m),a.m):null;return mdhTimBalanceScopeR1(q,()=>cast.apply(this,arguments));};
})();


// MDH_R3A_COMBAT — no changes to original shared skill/buff tables.
function mdhR3Has(u,code){return !!mdhR3Active&&(u?.combatBuffs||[]).some(b=>b.type===3&&b.effect===code&&b.rounds>0);}
function mdhR3Abnormal(b){return b?.type===3&&[1,2,3,4,5,6,7,8,8903,8904,8931,8932,8933,8934,8935].includes(Number(b.effect));}
function mdhR3Cleanse(u){u.combatBuffs=(u.combatBuffs||[]).filter(b=>!mdhR3Abnormal(b));u.bpSilence=0;}
function mdhR3ForcedTargets(u,s,team,ally,random=Math.random){const pool=team.filter(t=>t!==u&&t.hp>0&&!t.isBeast&&(ally?t.side===u.side:t.side!==u.side));if(!pool.length)return [];if(s?.effectType===1&&Number(s.effectValue)>0){const actor=ally?{...u,side:1-u.side}:u;return mdhSkillTargets(actor,s,[actor,...pool],null,random).filter(t=>pool.includes(t));} // Preserve zero-damage ultimates; no invented damage coefficient.
 return mdhSample(pool,Math.min(pool.length,Number(s?.targetNum)===6?5:Number(s?.targetNum)>=41&&Number(s?.targetNum)<=45?Number(s.targetNum)-40:1),random);}
function mdhR3ApplyExtra(a,team=units,random=Math.random){if(!mdhR3Active||!a||a.m!=='burstattack'||a.u.hp<=0||a.mdhR3ExtraApplied||a.mdhR3FriendlyFire)return 0;const s=resolveSkill71(a.u,a.m),m=mdhR3Meta(a.u,s),extras=[m?.extra,m?.extraSleep].filter(Boolean);if(!extras.length)return 0;a.mdhR3ExtraApplied=true;let count=0;for(const e of extras){const ally=e.kind==='cleanse'||e.kind==='immune',pool=team.filter(t=>t.hp>0&&!t.isBeast&&(ally?t.side===a.u.side:t.side!==a.u.side));if(ally)pool.sort((x,y)=>Number((y.combatBuffs||[]).some(mdhR3Abnormal)||y.bpSilence>0)-Number((x.combatBuffs||[]).some(mdhR3Abnormal)||x.bpSilence>0));const selected=ally?pool.slice(0,e.n):mdhSample(pool,e.n,random);
 for(const t of selected){if(e.kind==='cleanse'){mdhR3Cleanse(t);count++;continue;}const code=mdhR3Codes[e.kind],positive=e.kind==='immune';if(positive){if(mdhRedLockedV32(t))continue;mdhR3Cleanse(t);}else if(mdhSixStatusResisted20261205(t,code,random))continue;
 const ids={7:6258,8:6240,5:534,21:578,8903:890205,8931:990031,8932:990032,8933:990033,8934:990034};const entry={id:ids[code],source:a.u,type:positive?1:3,effect:code,value:positive?1:0,rounds:e.rounds,mdhR3Key:e.kind};if(code===8903)entry.mdhMaKey='lock';const list=t.combatBuffs||(t.combatBuffs=[]),i=list.findIndex(x=>x.source===a.u&&x.mdhR3Key===e.kind);if(i<0)list.push(entry);else list[i]=entry;count++;
 }}return count;}
(function(){const cast=mdhApplyCast;mdhApplyCast=function(a){if(mdhR3Active&&a?.mdhR3FriendlyFire)return;const result=cast.apply(this,arguments);mdhR3ApplyExtra(a);return result;};})();


// MDH_R3B_COMBAT - scoped battle mechanics, no persistent data mutation.
const MDH_R3B_CODES=Object.freeze({seal:8904,taunt:8935,protect:8936,shield:8937,mercy:8938});
function mdhR3BReady(){return typeof mdhR3Active!=='undefined'&&mdhR3Active;}
function mdhR3BEntry(u,code,type){return (u?.combatBuffs||[]).find(b=>b.effect===code&&b.type===type&&b.rounds>0);}
function mdhR3BSealed(u){return mdhR3BReady()&&!!mdhR3BEntry(u,8904,3);}
function mdhR3BVisible(u,b){return b.rounds>0&&(!b.mdhR3BPassive||!mdhR3BSealed(u));}
function mdhR3BPositive(b){return b.type===1&&(b.value>0||b.effect===21);}
function mdhR3BNegative(b){return mdhR3Abnormal(b)||b.type===2||b.type===1&&b.value<0;}
function mdhR3BPut(target,source,kind,rounds){
 if(!target||target.hp<=0||!(rounds>0))return false;
 const positive=['protect','shield','mercy'].includes(kind),code=MDH_R3B_CODES[kind];
 if(!code||positive&&mdhRedLockedV32(target)||!positive&&mdhSixStatusResisted20261205(target,code))return false;
 if(kind==='mercy'&&target.mdhR3BMercyUsed)return false;
 const list=target.combatBuffs||(target.combatBuffs=[]),entry={id:990000+code%1000,source,type:positive?1:3,effect:code,value:positive?1:0,rounds,mdhR3BKind:kind};
 // One active taunt or protector at a time; latest successful cast replaces it. Shield cannot stack.
 const i=list.findIndex(b=>b.effect===code&&b.type===entry.type);
 if(i<0)list.push(entry);else list[i]=entry;
 if(kind==='seal')mdhRedSyncHpV32(target);
 return true;
}
function mdhR3BPreventDeath(u,delta){
 if(!mdhR3BReady()||!(delta<0)||u.hp+delta>0||u.mdhR3BMercyUsed||!mdhR3BEntry(u,8938,1))return delta;
 u.mdhR3BMercyUsed=true;u.combatBuffs=u.combatBuffs.filter(b=>!(b.type===1&&b.effect===8938));return 1-u.hp;
}
function mdhR3BEndLinks(dead){
 if(!mdhR3BReady()||typeof units==='undefined')return;
 for(const t of units){if(t.combatBuffs?.some(b=>b.source===dead&&(b.effect===8935&&b.type===3||b.effect===8936&&b.type===1)))t.combatBuffs=t.combatBuffs.filter(b=>!(b.source===dead&&(b.effect===8935&&b.type===3||b.effect===8936&&b.type===1)));}
}
function mdhR3BResurrect(source,team,ratio){
 if(source.mdhR3BReviveUsed)return false;
 const t=team.filter(v=>v.side===source.side&&!v.isBeast&&v.hp<=0&&!mdhR3Has(v,8934)).sort((x,y)=>x.i-y.i)[0];if(!t)return false;
 // Preserve the pre-existing Phu The ledger and remaining effects; temporary statuses are cleared on revival.
 t.combatBuffs=(t.combatBuffs||[]).filter(b=>b.mdhR3BPassive&&b.rounds>0);t.bpBuffs=[];t.bpSilence=0;mdhRedSyncHpV32(t);
 t.hp=Math.max(1,Math.min(t.max,Math.round(t.max*ratio)));t.rage=t.bpMax===999?999:0;t.flash=0;t.command=null;t.ultRequested=false;
 if(typeof ghosts65!=='undefined')ghosts65.delete(t);if(typeof returning65!=='undefined')returning65.delete(t);
 // No extra action on revival; the next normal round queues this unit.
 if(typeof queue!=='undefined')queue=queue.filter(v=>v!==t);
 source.mdhR3BReviveUsed=true;return true;
}
function mdhR3BSteal(source,team,random=Math.random){
 if(mdhRedLockedV32(source))return false;
 const targets=team.filter(v=>v.side!==source.side&&v.hp>0&&!v.isBeast&&v.combatBuffs?.some(eligible));
 function eligible(b){return b.rounds>0&&mdhR3BPositive(b)&&!b.mdhR3BPassive&&b.effect!==8936&&b.effect!==8938;}
 const t=mdhSample(targets,1,random)[0];if(!t)return false;
 const b=mdhSample(t.combatBuffs.filter(eligible),1,random)[0];if(!b)return false;
 // Do not steal a relational protection or duplicate same-source buffs.
 const list=source.combatBuffs||(source.combatBuffs=[]);if(list.some(x=>x.effect===b.effect&&x.source===b.source&&x.type===b.type))return false;
 t.combatBuffs=t.combatBuffs.filter(x=>x!==b);list.push({...b});
 if(b.effect===21)mdhR3Cleanse(source);
 mdhRedSyncHpV32(t);mdhRedSyncHpV32(source);return true;
}
function mdhR3BSwap(source,team){
 const own=team.filter(v=>v.side===source.side&&v.hp>0&&!v.isBeast).sort((a,b)=>a.i-b.i),foes=team.filter(v=>v.side!==source.side&&v.hp>0&&!v.isBeast).sort((a,b)=>a.i-b.i);
 if(!foes.length)return 0;let n=0;
 for(let i=0;i<own.length;i++){
  const u=own[i],t=foes.find(v=>v.i===u.i)||foes[i%foes.length];
  const list=t.combatBuffs||(t.combatBuffs=[]);
  for(const b of [...(u.combatBuffs||[])]){
   if(!mdhR3BNegative(b)||!(b.rounds>0)||b.mdhR3BPassive)continue;
   if(mdhR3Abnormal(b)&&mdhSixStatusResisted20261205(t,b.effect)||!mdhR3Abnormal(b)&&t.mdhEnemyType===4)continue;
   const entry={...b,source:b.effect===8935?u:source};
   const j=list.findIndex(v=>v.type===entry.type&&v.effect===entry.effect&&v.source===entry.source&&v.id===entry.id);
   if(j>=0){ // Merge identical effects without cloning; keep stronger value and remaining duration.
    const old=list[j];list[j]={...entry,value:Math.min(Number(old.value)||0,Number(entry.value)||0),rounds:Math.max(old.rounds,entry.rounds)};
   }else list.push(entry);
   u.combatBuffs=u.combatBuffs.filter(v=>v!==b);n++;
  }
  if(u.bpSilence>0&&!mdhSixStatusResisted20261205(t,3)){t.bpSilence=Math.max(t.bpSilence||0,u.bpSilence);u.bpSilence=0;n++;}
  if(!t.mdhEnemyType||t.mdhEnemyType!==4){const bp=t.bpBuffs||(t.bpBuffs=[]);for(const b of [...(u.bpBuffs||[])])if(b.value<0&&b.rounds>0){const j=bp.findIndex(v=>v.key===b.key);if(j<0)bp.push({...b});else bp[j]={...b,value:Math.min(b.value,bp[j].value),rounds:Math.max(b.rounds,bp[j].rounds)};u.bpBuffs=u.bpBuffs.filter(v=>v!==b);n++;}}
  mdhRedSyncHpV32(u);mdhRedSyncHpV32(t);
 }
 return n;
}
function mdhR3BTaunter(a,team=units){
 if(a.mdhR3FriendlyFire||a.mdhCharmed)return null;const u=a.u,b=mdhR3BEntry(u,8935,3),valid=t=>t&&t.hp>0&&t.side!==u.side&&team.includes(t);
 if(valid(b?.source))return b.source;
 return team.find(t=>t.isBeast&&valid(t)&&(t.combatBuffs||[]).some(b=>b.id===429&&b.rounds>0))||null;
}
function mdhR3BApplyDamage(a,t,amount,critical=1){
 const u=a.u;if(!(amount>0)||t.hp<=0)return 0;
 // Direct hit only: both normal and absolute damage have already been calculated by mdhDamage.
 const total=mdhR3BEntry(t,8937,1)?Math.round(amount*.4):amount;
 const link=mdhR3BEntry(t,8936,1),p=link?.source,valid=p&&p!==t&&p.hp>0&&p.side===t.side&&units.includes(p);
 const share=valid?Math.floor(total/2):0;
 function hurt(v,n){if(!(n>0)||v.hp<=0)return 0;const before=v.hp;mdhChangeHp(v,-n,{critical:critical>1,shown:n});const loss=Math.max(0,before-v.hp);mdhRecordActualDamage(u,v,loss);if(loss&&mdhStatus(v,5))v.combatBuffs=v.combatBuffs.filter(b=>!(b.type===3&&b.effect===5));if(loss)fx.push({type:'hit',x:v.x,y:v.y-50,life:10,max:10});return loss;}
 const own=hurt(t,total-share),other=share?hurt(p,share):0;
 // Reflect remains a separate damage source (no shield or protection reapplication).
 if(u.side!==t.side&&u.hp>0){const rebound=Math.max(0,mdhBuff(t,24));if(rebound){const hp=u.hp;mdhChangeHp(u,-Math.round((total-share)*rebound));mdhRecordActualDamage(t,u,Math.max(0,hp-u.hp));}}
 const lost=own+other,steal=mdhR3BMeta(u,resolveSkill71(u,a.m));if(a.m==='burstattack'&&!a.mdhR3FriendlyFire&&!a.mdhCharmed&&u.hp>0&&u.side!==t.side&&steal?.kind==='leech'&&lost>0)mdhChangeHp(u,Math.round(lost*steal.ratio));
 if(critical>1)mdhSoundEffect(2);return lost;
}
function mdhR3BStrike(a,t,amount,critical){
 if(!mdhR3BReady())throw Error('R3B requires R3A');
 if(a.mdhR3BBatch?.target){a.mdhR3BBatch.amount+=amount;a.mdhR3BBatch.critical=Math.max(a.mdhR3BBatch.critical,critical);return;}
 return mdhR3BApplyDamage(a,t,amount,critical);
}
function mdhR3BBatch(a,fn){
 if(a.mdhR3BBatch)return fn();const target=mdhR3BTaunter(a);
 if(!target)return fn();const batch={target,amount:0,critical:1};a.mdhR3BBatch=batch;
 try{const r=fn();if(batch.amount>0){mdhR3BApplyDamage(a,target,batch.amount,batch.critical);if(batch.dropSkill)pveBPOnHit({...a,target},batch.dropSkill);}return r;}finally{delete a.mdhR3BBatch;}
}
function mdhR3BExtra(a,team=units,random=Math.random){
 if(!mdhR3BReady()||!a||a.m!=='burstattack'||a.u.hp<=0||a.mdhR3BExtraApplied||a.mdhR3FriendlyFire||a.mdhCharmed)return 0;
 const e=mdhR3BMeta(a.u,resolveSkill71(a.u,a.m));if(!e)return 0;a.mdhR3BExtraApplied=true;
 const u=a.u,ally=team.filter(t=>t.hp>0&&!t.isBeast&&t.side===u.side),enemy=team.filter(t=>t.hp>0&&!t.isBeast&&t.side!==u.side);
 if(e.kind==='revive')return Number(mdhR3BResurrect(u,team,e.ratio));
 if(e.kind==='steal')return Number(mdhR3BSteal(u,team,random));
 if(e.kind==='swap')return mdhR3BSwap(u,team);
 if(e.kind==='leech')return 0;
 if(e.kind==='mercy'||e.kind==='shield')return Number(mdhR3BPut(u,u,e.kind,e.rounds));
 const pool=e.kind==='protect'?ally.filter(t=>t!==u).sort((a,b)=>a.hp/a.max-b.hp/b.max):mdhSample(enemy,e.n,random);
 return pool.slice(0,e.n).reduce((n,t)=>n+Number(mdhR3BPut(t,u,e.kind,e.rounds)),0);
}
// At combat start, actual rolled passive buffs are tagged, sourced from the equipped pet and data tables.
function mdhR3BApplyPetPassives(team,pet,rows,table){
 if(!pet||pet.mdhR3BPassivesApplied)return 0;pet.mdhR3BPassivesApplied=true;let n=0;
 for(const [slot,r] of rows.entries()){
  if(!r||r.effectType!==4)continue;const b=table[r.buffId];if(!b||b.buffType!==1||!Number.isFinite(Number(b.effectValue))||!(b.rounds>0))continue;
  for(const t of team){if(t.side!==pet.side||t.isBeast||t.hp<=0||r.effectTarget!==6&&Number(G12.card_base[t.cardId]?.HeroType)!==Number(r.effectTarget)-10)continue;
   (t.combatBuffs||(t.combatBuffs=[])).push({id:r.buffId,source:pet,type:1,effect:b.effectType,value:Number(b.effectValue),rounds:b.rounds>=9999?9999:Math.max(1,b.rounds-1),mdhR3BPassive:true,mdhR3BSlot:slot});n++;
  }
 }
 for(const t of team)if(t.side===pet.side&&!t.isBeast)mdhRedSyncHpV32(t);
 return n;
}
(function(){const cast=mdhApplyCast;mdhApplyCast=function(a){const r=cast.apply(this,arguments);mdhR3BExtra(a);return r;};})();
function mdhR3BShouldRoute(a,t){const e=mdhR3BMeta(a.u,resolveSkill71(a.u,a.m));return !!(a.mdhR3BBatch?.target||mdhR3BEntry(t,8937,1)||mdhR3BEntry(t,8936,1)||a.m==='burstattack'&&e?.kind==='leech');}
function mdhR3BDrop(a,t,s){if(a.mdhR3BBatch){a.mdhR3BBatch.dropSkill=s;return;}pveBPOnHit({...a,target:t},s);}
(function(){const hit=mdhBattleHit,process=mdhBalanceProcessV32,cleanse=mdhR3Cleanse;
 mdhBattleHit=function(a){return mdhR3BBatch(a,()=>hit.apply(this,arguments));};
 mdhBalanceProcessV32=function(a){return mdhR3BBatch(a,()=>process.apply(this,arguments));};
 mdhR3Cleanse=function(u){const ret=cleanse.apply(this,arguments);mdhRedSyncHpV32(u);return ret;};
})();


// MDH_R3D_SLEEP — existing status 5, additive only.
