'use strict';
// V17 additive, scoped to new Ma skill IDs. Original renderer and other heroes remain in place.
(function(){
 const data=MDHMaV17, rules=data.rules, isMa=u=>!!u&&(data.ids.includes(Number(u.cardId))||Object.hasOwn(data.roles,u.hero));
 const isLock=b=>b?.mdhMaKey==='lock'&&b.rounds>0;
 const locked=u=>(u.combatBuffs||[]).some(isLock);
 const positive=b=>b?.type===1&&(Number(b.value)>0||b.effect===21);
 const eligible=u=>u&&u.hp>0&&!u.isBeast;
 function put(target,source,key,effect,value,type,id){
   if(!eligible(target)||mdhSealedV32(target))return false;
   const entry={id,source,type,effect,value,rounds:1,mdhMaKey:key};
   if(positive(entry)&&locked(target))return false;
   const list=target.combatBuffs||(target.combatBuffs=[]),i=list.findIndex(b=>b.mdhMaKey===key&&b.source===source);
   if(i<0)list.push(entry);else list[i]=entry;return true;
 }
 function self(a,q){if(a.mdhMaSelfApplied)return;a.mdhMaSelfApplied=true;const id=q.high?890211:890201;put(a.u,a.u,'attack',10,q.attack,1,id);put(a.u,a.u,'pierce',8901,q.pierce,1,id+1);}
 function effects(a,q,team){if(a.mdhMaEffectsApplied)return;a.mdhMaEffectsApplied=true;self(a,q);const id=q.high?890211:890201;
   const targets=[...new Set((a.mdhTargets||team.filter(t=>t.side!==a.u.side)).filter(t=>eligible(t)&&t.side!==a.u.side))];
   for(const t of targets){put(t,a.u,'recovery',12,q.recovery,1,id+2);put(t,a.u,'block',8902,q.block,1,id+3);}
   const ordered=targets.slice().sort((x,y)=>(Number(y.max)||0)-(Number(x.max)||0)||(Number(x.i)||0)-(Number(y.i)||0));
   for(const t of ordered.slice(0,q.locks))put(t,a.u,'lock',8903,0,3,id+4);
 }
 function matches(a,b){return a.id===b.id&&a.source===b.source&&a.mdhMaKey===b.mdhMaKey&&a.mdhSixKey===b.mdhSixKey;}
 // Restore only beneficial additions/refreshes attempted while locked; retain existing buffs and unrelated removals.
 function guarded(team,fn){const states=team.filter(locked).map(u=>({u,combat:(u.combatBuffs||[]).map(b=>({...b})),bp:(u.bpBuffs||[]).map(b=>({...b})),rage:u.rage}));
   try{return fn();}finally{for(const {u,combat,bp,rage} of states){
     u.combatBuffs=(u.combatBuffs||[]).flatMap(b=>!positive(b)?[b]:(combat.find(old=>positive(old)&&matches(old,b))?[combat.find(old=>positive(old)&&matches(old,b))]:[]));
     let changed=false;u.bpBuffs=(u.bpBuffs||[]).flatMap(b=>{if(!(b.value>0))return [b];const old=bp.find(x=>x.key===b.key&&x.value>0);if(!old||old.value!==b.value||old.rounds!==b.rounds)changed=true;return old?[old]:[];});if(changed&&Number.isFinite(rage))u.rage=u.bpMax===999?999:rage;
   }}
 }
 // Clone FX 263/114 records under separate IDs and texture keys, never overwrite the shared bank.
 const bank=globalThis.MDHAllFXBank,names=globalThis.MDHAllFXNames,tex=globalThis.MDHNativeCuongTextures;
 if(bank&&names&&tex){for(const [id,x] of Object.entries(data.fx)){
   if(Object.hasOwn(names,id)||Object.hasOwn(bank,x.record.name))throw Error('Ma FX ID collision '+id);
   for(const [key,path] of Object.entries(x.textures))if(!Object.hasOwn(tex,key))tex[key]=path.startsWith('particles/')?path:tex[path]||('particles/'+path.split('/').pop());
   bank[x.record.name]=x.record;names[id]=x.record.name;
 }}
 // Real battle hit timing uses the existing engine. Weights sum exactly to 100% before individual hit rounding/critical/dodge.
 const baseHit=mdhBattleHit;
 mdhBattleHit=function(a){if(!isMa(a.u))return baseHit.apply(this,arguments);const sk=resolveSkill71(a.u,a.m),q=rules[String(sk?.id)],event=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m]?.Event?.[a.f-1];
   if(!String(event||'').split(';').some(e=>/^1:/.test(e)))return;
   if(a.m==='burstattack'&&q&&!mdhRedConfigV32(a.u,sk,a.m))self(a,q);
   // Event type 2 is a particle cue, not another strike for this new hero. Avoid duplicate damage at the same frame.
   if(a.mdhMaLastHit===a.f)return;a.mdhMaLastHit=a.f;return baseHit.apply(this,arguments);
 };
 const baseDamage=mdhDamage;
 mdhDamage=function(u,t,s,w=1,critical=1){const q=rules[String(s?.id)];if(mdhRedCardV32(G12.card_base[u.cardId])||(!q&&!isMa(u)))return baseDamage.apply(this,arguments);
   const pierce=(u.combatBuffs||[]).reduce((n,b)=>n+(b.mdhMaKey==='pierce'&&b.rounds>0?Number(b.value)||0:0),0);
   // Provisional offline interpretation: points of armor penetration reduce effective defense, floor 0.
   const factor=Math.max(0,1+mdhBuff(t,11));const target=pierce&&factor>0?{...t,def:Math.max(-mdhBuff(t,3),(Number(t.def)||0)-pierce/factor)}:t;
   // Flat damage must be distributed over the seven hits as well, not multiplied sevenfold.
   const source=q?{...u,absDamage:(Number(u.absDamage)||0)*w,combatBuffs:(u.combatBuffs||[]).map(b=>b.type===1&&b.effect===18?{...b,value:b.value*w}:b)}:u;
   return baseDamage.call(this,source,target,s,w,critical);
 };
 const baseCast=mdhApplyCast;
 mdhApplyCast=function(a){const q=rules[String(resolveSkill71(a.u,a.m)?.id)];if(isMa(a.u)&&a.m==='burstattack'&&q&&!mdhRedConfigV32(a.u,resolveSkill71(a.u,a.m),a.m)){if(a.u.hp>0)effects(a,q,units);return;}
   try{return guarded(units,()=>baseCast.apply(this,arguments));}finally{for(const t of units)mdhRedSyncHpV32(t);}
 };
 const baseBP=pveBPApplySkillBuffs;
 pveBPApplySkillBuffs=function(a,team){return guarded(team,()=>baseBP.apply(this,arguments));};
 const baseNext=mdhBattleNext;
 mdhBattleNext=function(){for(const u of units)if(isMa(u)&&u.hp>0&&u.bpMax===999)u.rage=999;return baseNext.apply(this,arguments);};
 // Audio from supplied original sound events, namespaced for Ma. For unsupplied events keep the original sound table.
 const baseAudio=mdhActionAudio, audioMap={2:'mx05_critical',4:'mx07_fire2',5:'mx08_fire3',9:'mx12_tree1'};
 mdhActionAudio=function(a,frame){if(!isMa(a.u))return baseAudio.apply(this,arguments);if(frame===1&&a.m==='burstattack')mdhSoundEffect(22);
   const ev=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m]?.Event?.[frame-1];for(const e of String(ev||'').split(';')){const m=/^4:(\d+)$/.exec(e);if(!m)continue;const file=audioMap[m[1]];if(file)mdhAudioPlay('audio/bac-cai-ma/'+file+'.ogg');else mdhSoundEffect(Number(m[1]));}
 };
 // Public diagnostics for the local test only; no profile, network, summon or backend mutation.
 globalThis.MDHMaV17Diagnostics={registered:true,cid:'bac_cai_ma',ids:data.ids.slice(),piece:data.piece,fxIds:Object.keys(data.fx).map(Number),blockDamageFormula:'pending',armorFormula:'offline provisional',fxNativeVerified:false};
 globalThis.MDHMaV17TestAPI={isMa,locked,put,self,effects,guarded};
})();
