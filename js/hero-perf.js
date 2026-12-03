/* Bounded, battle-only image warmup; no gameplay changes. */
window.HBNPerf=(()=>{
 const jobs=new Map(), queue=[], running=new Set();let active=0,epoch=0,token=null;
 const extra = {"au-co":["heros/au-co/05-au-co.mp3","heros/au-co/au-co-idle.webp","heros/au-co/au-co-ult.webp","heros/au-co/au-co.webp","heros/au-co/bup-sen.webp","heros/au-co/hoa-no-sheet.webp"],"bac-cai":["heros/bac-cai/13-bac-cai.mp3","heros/bac-cai/bac-cai-idle.webp","heros/bac-cai/bac-cai-ult.webp","heros/bac-cai/bac-cai.webp"],"bach-cam":["heros/bach-cam/22-bach-cam.mp3","heros/bach-cam/bach-cam-body.webp","heros/bach-cam/bach-cam-idle.webp","heros/bach-cam/bach-cam-ult.webp"],"bach-cot-tinh":["heros/bach-cot-tinh/bach-cot-tinh-body.webp","heros/bach-cot-tinh/bach-cot-tinh-idle.webp","heros/bach-cot-tinh/bach-cot-tinh-ult.mp3","heros/bach-cot-tinh/bach-cot-tinh-ult.webp"],"bat-gioi":["heros/bat-gioi/bat-gioi-body.webp","heros/bat-gioi/bat-gioi-idle.webp","heros/bat-gioi/bat-gioi-ult.mp3","heros/bat-gioi/bat-gioi-ult.webp"],"diem-la-vuong":["heros/diem-la-vuong/diem-la-vuong-body.webp","heros/diem-la-vuong/diem-la-vuong-fx.webp","heros/diem-la-vuong/diem-la-vuong-idle.webp","heros/diem-la-vuong/diem-la-vuong-lenh-bai.webp","heros/diem-la-vuong/diem-la-vuong-ult.mp3","heros/diem-la-vuong/diem-la-vuong-ult.webp"],"dong-phuong-bat-bai":["heros/dong-phuong-bat-bai/dong-phuong-bat-bai-atk.mp3","heros/dong-phuong-bat-bai/dong-phuong-bat-bai-body.webp","heros/dong-phuong-bat-bai/dong-phuong-bat-bai-fx.webp","heros/dong-phuong-bat-bai/dong-phuong-bat-bai-idle.webp","heros/dong-phuong-bat-bai/dong-phuong-bat-bai-ult.mp3","heros/dong-phuong-bat-bai/dong-phuong-bat-bai-ult.webp"],"dong-phuong-co-nuong":["heros/dong-phuong-co-nuong/09-dong-phuong-co-nuong.mp3","heros/dong-phuong-co-nuong/dong-phuong-clone.webp","heros/dong-phuong-co-nuong/dong-phuong-co-nuong-body.webp","heros/dong-phuong-co-nuong/dong-phuong-idle.webp","heros/dong-phuong-co-nuong/dong-phuong-ult.webp"],"dong-ta":["heros/dong-ta/14-dong-ta.mp3","heros/dong-ta/dong-ta-idle.webp","heros/dong-ta/dong-ta-ult.webp","heros/dong-ta/dong-ta.webp"],"duong-qua":["heros/duong-qua/duong-qua-atk.mp3","heros/duong-qua/duong-qua-atk.webp","heros/duong-qua/duong-qua-body.webp","heros/duong-qua/duong-qua-idle.webp","heros/duong-qua/duong-qua-ult.mp3","heros/duong-qua/duong-qua-ult.webp"],"duong-tang":["heros/duong-tang/duong-tang-body.webp","heros/duong-tang/duong-tang-idle.webp","heros/duong-tang/duong-tang-ult.mp3","heros/duong-tang/duong-tang-ult.webp"],"duong-tien":["heros/duong-tien/duong-tien-body.webp","heros/duong-tien/duong-tien-idle.webp","heros/duong-tien/duong-tien-ult.mp3","heros/duong-tien/duong-tien-ult.webp"],"hai-cong-chua":["heros/hai-cong-chua/hai-cong-chua-body.webp","heros/hai-cong-chua/hai-cong-chua-explode.mp3","heros/hai-cong-chua/hai-cong-chua-idle.webp","heros/hai-cong-chua/hai-cong-chua-ult.mp3","heros/hai-cong-chua/hai-cong-chua-ult.webp"],"hang-nga":["heros/hang-nga/hang-nga-body.webp","heros/hang-nga/hang-nga-idle.webp","heros/hang-nga/hang-nga-ult.webp"],"hoa-de":["heros/hoa-de/hoa-de-body.webp","heros/hoa-de/hoa-de-idle.webp","heros/hoa-de/hoa-de-ult.mp3","heros/hoa-de/hoa-de-ult.webp"],"hoa-man-lau":["heros/hoa-man-lau/06-hoa-man-lau.mp3","heros/hoa-man-lau/hoa-man-lau-body.webp","heros/hoa-man-lau/hoa-man-lau-idle.webp","heros/hoa-man-lau/hoa-man-lau-quat.webp","heros/hoa-man-lau/hoa-man-lau-ult.webp"],"linda":["heros/linda/linda-body.webp","heros/linda/linda-gach.webp","heros/linda/linda-idle.webp","heros/linda/linda-ult.mp3","heros/linda/linda-ult.webp"],"linh-cam-chuy":["heros/linh-cam-chuy/01-linh-cam-chuy.mp3","heros/linh-cam-chuy/linh-cam-chuy-atk.webp","heros/linh-cam-chuy/linh-cam-chuy-body.webp","heros/linh-cam-chuy/linh-cam-chuy-idle.webp","heros/linh-cam-chuy/linh-cam-chuy.webp"],"linh-cam-co":["heros/linh-cam-co/01-linh-cam-co.mp3","heros/linh-cam-co/linh-cam-co-atk.webp","heros/linh-cam-co/linh-cam-co-body.webp","heros/linh-cam-co/linh-cam-co-idle.webp","heros/linh-cam-co/linh-cam-co.webp"],"linh-cam-cung":["heros/linh-cam-cung/01-linh-cam-cung.mp3","heros/linh-cam-cung/linh-cam-cung-atk.webp","heros/linh-cam-cung/linh-cam-cung-body.webp","heros/linh-cam-cung/linh-cam-cung-idle.webp","heros/linh-cam-cung/linh-cam-cung.webp"],"linh-cam-dao":["heros/linh-cam-dao/01-linh-cam-dao.mp3","heros/linh-cam-dao/linh-cam-dao-atk.webp","heros/linh-cam-dao/linh-cam-dao-body.webp","heros/linh-cam-dao/linh-cam-dao-idle.webp","heros/linh-cam-dao/linh-cam-dao.webp"],"linh-cam-kiem":["heros/linh-cam-kiem/01-linh-cam-kiem.mp3","heros/linh-cam-kiem/linh-cam-kiem-atk.webp","heros/linh-cam-kiem/linh-cam-kiem-body.webp","heros/linh-cam-kiem/linh-cam-kiem-idle.webp","heros/linh-cam-kiem/linh-cam-kiem.webp"],"linh-cam-thuong":["heros/linh-cam-thuong/01-linh-cam-thuong.mp3","heros/linh-cam-thuong/linh-cam-thuong-atk.webp","heros/linh-cam-thuong/linh-cam-thuong-body.webp","heros/linh-cam-thuong/linh-cam-thuong-idle.webp","heros/linh-cam-thuong/linh-cam-thuong.webp"],"linh-danh-thue":["heros/linh-danh-thue/linh-danh-thue-body.webp","heros/linh-danh-thue/linh-danh-thue-bom.webp","heros/linh-danh-thue/linh-danh-thue-idle.webp","heros/linh-danh-thue/linh-danh-thue-may-bay.webp","heros/linh-danh-thue/linh-danh-thue-ult.mp3","heros/linh-danh-thue/linh-danh-thue-ult.webp"],"linh-lung":["heros/linh-lung/linh-lung-body.webp","heros/linh-lung/linh-lung-idle.webp","heros/linh-lung/linh-lung-tower.webp","heros/linh-lung/linh-lung-ult.mp3","heros/linh-lung/linh-lung-ult.webp"],"ma-ton":["heros/ma-ton/ma-ton-body.webp","heros/ma-ton/ma-ton-idle.webp"],"moc-que-anh":["heros/moc-que-anh/20-moc-que-anh.mp3","heros/moc-que-anh/moc-que-anh-body.webp","heros/moc-que-anh/moc-que-anh-idle.webp","heros/moc-que-anh/moc-que-anh-ult.webp"],"na-tra":["heros/na-tra/na-tra-body.webp","heros/na-tra/na-tra-idle.webp","heros/na-tra/na-tra-ult.mp3","heros/na-tra/na-tra-ult.webp","heros/na-tra/na-tra-wheel.webp"],"nam-de":["heros/nam-de/16-nam-de.mp3","heros/nam-de/nam-de-idle.webp","heros/nam-de/nam-de.webp"],"ngo-khong":["heros/ngo-khong/ton-ngo-khong-gay.webp"],"pham-dao":["heros/pham-dao/07-pham-dao.mp3","heros/pham-dao/pham-dao-body.webp","heros/pham-dao/pham-dao-idle.webp","heros/pham-dao/pham-dao-ult.webp"],"phong-thanh-duong":["heros/phong-thanh-duong/phong-thanh-duong-hit.mp3","heros/phong-thanh-duong/phong-thanh-duong-idle.webp","heros/phong-thanh-duong/phong-thanh-duong-ult.mp3","heros/phong-thanh-duong/phong-thanh-duong-ult.webp","heros/phong-thanh-duong/phong-thanh-duong.webp"],"quan-am":["heros/quan-am/quan-am-body.webp","heros/quan-am/quan-am-idle.webp","heros/quan-am/quan-am-ult.mp3","heros/quan-am/quan-am-ult.webp"],"sa-tang":["heros/sa-tang/sa-tang-body.webp","heros/sa-tang/sa-tang-idle.webp","heros/sa-tang/sa-tang-ult.mp3","heros/sa-tang/sa-tang-ult.webp"],"son-tinh":["heros/son-tinh/son-tinh-fx.webp","heros/son-tinh/son-tinh-idle.webp","heros/son-tinh/son-tinh-ult.mp3","heros/son-tinh/son-tinh-ult.webp","heros/son-tinh/son-tinh.webp"],"ta-de":["heros/ta-de/00-ta-de.mp3","heros/ta-de/ta-de-body.webp","heros/ta-de/ta-de-idle.webp"],"tay-doc":["heros/tay-doc/15-tay-doc.mp3","heros/tay-doc/tay-doc-idle.webp","heros/tay-doc/tay-doc-toad3d.webp","heros/tay-doc/tay-doc-ult.webp","heros/tay-doc/tay-doc.webp"],"tay-mon-xuy-tuyet":["heros/tay-mon-xuy-tuyet/tay-mon-xuy-tuyet-body.webp","heros/tay-mon-xuy-tuyet/tay-mon-xuy-tuyet-idle.webp","heros/tay-mon-xuy-tuyet/tay-mon-xuy-tuyet-ult.webp"],"thai-thuong-lao-quan":["heros/thai-thuong-lao-quan/thai-thuong-lao-quan-body.webp","heros/thai-thuong-lao-quan/thai-thuong-lao-quan-dinh.webp","heros/thai-thuong-lao-quan/thai-thuong-lao-quan-idle.webp","heros/thai-thuong-lao-quan/thai-thuong-lao-quan-ult.mp3","heros/thai-thuong-lao-quan/thai-thuong-lao-quan-ult.webp"],"than-ho-rung":["heros/than-ho-rung/21-than-ho-rung.mp3","heros/than-ho-rung/than-ho-rung-arrow.webp","heros/than-ho-rung/than-ho-rung-body.webp","heros/than-ho-rung/than-ho-rung-idle.webp","heros/than-ho-rung/than-ho-rung-ult.webp"],"thiet-phien":["heros/thiet-phien/thiet-phien-body.webp","heros/thiet-phien/thiet-phien-tornado.webp","heros/thiet-phien/thiet-phien-ult.mp3","heros/thiet-phien/thiet-phien-ult.webp"],"thuy-long":["heros/thuy-long/08-thuy-long.mp3","heros/thuy-long/thuy-long-body.webp","heros/thuy-long/thuy-long-idle.webp","heros/thuy-long/thuy-long-ult.webp"],"thuy-tinh":["heros/thuy-tinh/thuy-tinh-idle.webp","heros/thuy-tinh/thuy-tinh-ult.mp3","heros/thuy-tinh/thuy-tinh.webp"],"tieu-long-nu":["heros/tieu-long-nu/tieu-long-nu-atk.mp3","heros/tieu-long-nu/tieu-long-nu-body.webp","heros/tieu-long-nu/tieu-long-nu-fx.webp","heros/tieu-long-nu/tieu-long-nu-idle.webp","heros/tieu-long-nu/tieu-long-nu-ult.mp3","heros/tieu-long-nu/tieu-long-nu-ult.webp"],"tieu-yeu":["heros/tieu-yeu/10-tieu-yeu.mp3","heros/tieu-yeu/tieu-yeu-body.webp","heros/tieu-yeu/tieu-yeu-idle.webp","heros/tieu-yeu/tieu-yeu-ult.webp"],"trieu-man":["heros/trieu-man/trieu-man-sword.webp"],"truong-tam-phong":["heros/truong-tam-phong/04-truong-tam-phong.mp3","heros/truong-tam-phong/truong-tam-phong-bagua-spin.webp","heros/truong-tam-phong/truong-tam-phong-body.webp","heros/truong-tam-phong/truong-tam-phong-idle.webp","heros/truong-tam-phong/truong-tam-phong-storm-spin.webp","heros/truong-tam-phong/truong-tam-phong-ult.webp"],"vuong-trung-duong":["heros/vuong-trung-duong/17-vuong-trung-duong.mp3","heros/vuong-trung-duong/vuong-trung-duong-idle.webp","heros/vuong-trung-duong/vuong-trung-duong.webp"]};
 const keyOf = u => u.split('?')[0].split('#')[0];
 function urls(id){
   const m=(window.HERO_META||[]).find(m=>m.id===id);
   const soldier=typeof LC_DEFS!=='undefined' ? LC_DEFS.find(d=>d.key===id) : null;
   const slug=m?.slug || (soldier?'linh-cam-'+soldier.slug:null);
   const a=Object.keys(m?.sprites||{}).map(k=>SEQ[k]?.src).filter(Boolean);
   if(soldier) a.push(SEQ[id+'Idle']?.src,SEQ[id+'Atk']?.src);
   if(m){ if(m.body)a.push('heros/'+slug+'/'+m.body); if(m.audio)a.push('heros/'+slug+'/'+m.audio); }
   const seen=new Map(); for(const u of [...a,...(extra[slug]||[])]) if(u&&!seen.has(keyOf(u)))seen.set(keyOf(u),u);
   return [...seen.values()];
 }
 // Current roster first. Future waves warm bytes only, one job at a time.
 let backgroundActive=0;
 function pump(){while(active<(window.BattleQuality?.concurrency() || 3)&&queue.length){
   queue.sort((a,b)=>a.priority-b.priority);
   const ix=queue.findIndex(j=>j.priority<2||(!document.hidden&&active===0&&!backgroundActive&&window.BattleQuality?.getQuality?.()!=='low'));
   if(ix<0)break;
   const j=queue.splice(ix,1)[0];if(j.epoch!==epoch){j.resolve(false);continue;}active++;j.started=true;
   const bg=j.mode==='fetch';if(bg)backgroundActive++;
   let ended=false, im=null, controller=null, t=null;
   const finish=ok=>{if(ended)return;ended=true;clearTimeout(t);if(im){im.onload=im.onerror=null;}running.delete(cancel);active--;if(bg)backgroundActive--;if(!ok&&jobs.get(j.key)===j)jobs.delete(j.key);j.resolve(ok);pump();};
   const cancel=()=>{if(ended)return;if(im){im.onload=im.onerror=null;im.removeAttribute('src');}controller?.abort();finish(false);};
   running.add(cancel);t=setTimeout(cancel,5000);
   try {
     if(bg||/\.(?:mp3|wav|ogg)(?:[?#]|$)/i.test(j.url)){
       controller=new AbortController();fetch(j.url,{signal:controller.signal}).then(r=>{if(!r.ok)throw Error(r.status);return r.arrayBuffer();}).then(()=>finish(true),()=>finish(false));
     }else{im=new Image();im.decoding='async';im.onload=()=>{if(im.decode)im.decode().then(()=>finish(true),()=>finish(false));else finish(true);};im.onerror=()=>finish(false);im.src=j.url;}
   } catch(e) { finish(false); }
 }}
 function enqueue(url,priority=1,mode='decode',defer=false){
   const key=mode+':'+keyOf(url), old=jobs.get(key);
   if(old){old.priority=Math.min(old.priority,priority);if(!defer)pump();return old.promise;}
   let resolve;const promise=new Promise(r=>resolve=r);const j={url,key,resolve,promise,priority,mode,epoch,started:false};jobs.set(key,j);queue.push(j);if(!defer)pump();return promise;
 }
 let preparation=null, label=null;
 function release(){window.HBNCanvas?.release();window.releaseBattleFxPool?.();if(typeof SkillCutIn!=='undefined')SkillCutIn.release();epoch++;token=null;rosterKey=null;preparation=null;label?.remove();label=null;while(queue.length)queue.shift().resolve(false);for(const cancel of [...running])cancel();jobs.clear();}
 function rosterUrls(){const units=[...waveUnits.heroes,...waveUnits.enemies];const ids=new Set(units.map(u=>u.id));const a=[];for(const id of ids)a.push(...urls(id));return a;}
 let rosterKey=null;
 function warmRoster(){try{if(document.getElementById('battle-overlay')?.style.display==='none')return;if(token!==battleToken){release();token=battleToken;}const k=JSON.stringify([battleToken,...waveUnits.heroes.map(u=>u.id),'enemy',...waveUnits.enemies.map(u=>u.id)]);if(k===rosterKey)return;for(const u of rosterUrls())enqueue(u,1,'decode',true);rosterKey=k;window.HBNCanvas?.warmRoster(k,[...waveUnits.heroes,...waveUnits.enemies]);pump();}catch(e){}}
 async function ready(id,tok){if(tok!==battleToken)return;warmRoster();const wanted=urls(id);const p=wanted.map(url=>enqueue(url,0,'decode',true));pump();let timer;try{await Promise.race([Promise.all(p),new Promise(r=>{timer=setTimeout(r,60);})]);}finally{clearTimeout(timer);}}
 async function prepareBattle(tok, futureIds=[], futureBgs=[]){
   if(tok!==battleToken)return;warmRoster();const gen=epoch;
   const arena=document.getElementById('battle-arena');
   if(label)label.remove();const el=document.createElement('div');label=el;
   el.style.cssText='position:absolute;left:50%;top:43%;transform:translate(-50%,-50%);z-index:999;width:min(100%,450px);pointer-events:none';
   arena?.appendChild(el);
   const valid=()=>tok===battleToken&&gen===epoch&&label===el;
   const sources=rosterUrls();
   const bg=arena?.style.getPropertyValue('--bf-bg')?.match(/url\(["']?([^"')]+)["']?\)/);if(bg)sources.push(bg[1]);
   sources.push('giao-dien/am-thanh-game/normal-attack.mp3','giao-dien/am-thanh-game/go-stone.mp3');
   const pending=[...new Set(sources)].map(url=>enqueue(url,0,'decode',true));pump();
   // Do not block the first fight on assets for all four waves.
   const present=new Set([...waveUnits.heroes,...waveUnits.enemies].map(u=>u.id));
   const future=[...new Set(futureIds)].filter(id=>!present.has(id)).slice(0,5).flatMap(urls);
   const currentKeys=new Set(sources.map(keyOf));
   const futureBg=futureBgs.find(url=>!currentKeys.has(keyOf(url)));
   if(futureBg)future.push(futureBg);
   if(window.BattleQuality?.getQuality?.()!=='low'){
     for(const url of future)if(!currentKeys.has(keyOf(url)))enqueue(url,2,'fetch',true);
     pump();
   }
   const timeout=ms=>new Promise(r=>setTimeout(r,ms));
   try {
     const ready = Promise.race([Promise.all(pending), timeout(6000)]);
     if (typeof BattleCountdown !== 'undefined' && arena) await BattleCountdown.play(el, ready, valid, typeof sfxGet === 'function' ? sfxGet : null);
     else await Promise.all([timeout(2000), ready]);
   }finally{if(label===el){el.remove();label=null;}}
 }
 // Demo has its own exit function; release when its overlay is hidden as well.
 const overlay=document.getElementById('battle-overlay');
 if(overlay && typeof MutationObserver!=='undefined') new MutationObserver(()=>{if(overlay.style.display==='none' && token!==null) release();}).observe(overlay,{attributes:true,attributeFilter:['style']});
 window.addEventListener('battle-quality-change',pump);
 document.addEventListener('visibilitychange',pump);
 return {warmRoster,ready,release,prepareBattle,stats:()=>({active,queued:queue.length,backgroundActive,known:jobs.size})};
})();
