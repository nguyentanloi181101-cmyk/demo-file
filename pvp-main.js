// MDH_PVP_MAIN_OFFLINE_20261208: offline NPC activities in the existing profile. No server routes.
(function(){
'use strict';
const KEY='mdhPvpOfflineV33', HOLD=28800000, DAY=t=>mdhV10Day(t), rates=[0,10,5,3,1], channels=[1,2,2,3,3,4,4,4];
const mines=Object.fromEntries(Array.from({length:40},(_,i)=>[101+i,[Math.min(4,Math.floor(i/8)+1),channels[i%8]]]));
// Last 8 sample entries are level 4 (same as the Lua example).
const shop={1:[11,100,1000,10],2:[21,100,2000,5]}, milestones=[[2500,5003,300],[3000,5004,20]];
const nat=(n,max=1e12)=>Number.isSafeInteger(n)&&n>=0&&n<=max, fail=s=>{throw Error(s);}, clone=v=>JSON.parse(JSON.stringify(v)), uid=()=>gameCloud.uid?.();
const validDay=d=>typeof d==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(d)&&Number.isFinite(Date.parse(d));
const defaults=()=>({v:1,day:DAY(Date.now()),fort:{points:0,held:[],attempts:{},exchanged:{},history:[]},ring:{score:0,wins:0,cycle:0,cleared:[false,false,false],refreshAt:0,claimed:[],history:[]}});
function clean(s){
 if(!s||s.v!==1||!validDay(s.day)||!s.fort||!s.ring)fail('Dữ liệu PvP offline không hợp lệ.');
 const f=s.fort,r=s.ring;const goodTeam=t=>Array.isArray(t)&&t.length>=1&&t.length<=5&&new Set(t).size===t.length&&t.every(n=>nat(n)&&n>0);
 if(!nat(f.points)||!Array.isArray(f.held)||f.held.length>3||new Set(f.held.map(h=>h.id)).size!==f.held.length||f.held.some(h=>!mines[h.id]||!nat(h.start,8640000000000000)||!goodTeam(h.team))||new Set(f.held.flatMap(h=>h.team)).size!==f.held.flatMap(h=>h.team).length)fail('Cứ điểm lưu không hợp lệ.');
 for(const [k,v] of Object.entries(f.attempts||{}))if(!/^\d+$/.test(k)||!v||!nat(v.bought,2)||!nat(v.used,2+v.bought))fail('Lượt cứ điểm không hợp lệ.');
 for(const [k,v] of Object.entries(f.exchanged||{}))if(!shop[k]||!nat(v,shop[k][3]))fail('Lượt đổi không hợp lệ.');
 if(!Array.isArray(f.history)||f.history.length>50||f.history.some(h=>!mines[h.id]||!['take','release','expired','lose'].includes(h.kind)||!nat(h.at,8640000000000000)||!nat(h.points,288000)))fail('Chiến báo cứ điểm không hợp lệ.');
 if(!nat(r.score)||!nat(r.wins,100000)||!nat(r.cycle,100000)||!nat(r.refreshAt,8640000000000000)||!Array.isArray(r.cleared)||r.cleared.length!==3||!r.cleared.every(x=>typeof x==='boolean')||!Array.isArray(r.claimed)||new Set(r.claimed).size!==r.claimed.length||r.claimed.some(n=>!milestones.some(m=>m[0]===n))||!Array.isArray(r.history)||r.history.length>30||r.history.some(h=>!nat(h.at,8640000000000000)||typeof h.win!=='boolean'||!nat(h.points)))fail('Lôi đài lưu không hợp lệ.');
 if(!f.attempts||!f.exchanged||Array.isArray(f.attempts)||Array.isArray(f.exchanged))fail('Dữ liệu lượt không hợp lệ.');
 if(s.pending!==undefined){const p=s.pending;if(!p||typeof p.token!=='string'||p.token.length>100||!['ring','fort'].includes(p.kind)||!nat(p.at,8640000000000000)||(p.kind==='ring'?(!nat(p.slot,2)||p.cycle!==r.cycle):(!mines[p.id]||!goodTeam(p.team))))fail('Trận đang dở không hợp lệ.');}
 return clone(s);
}
keepField74(KEY,clean);
function read(now=Date.now()){const s=saved[KEY]?clean(saved[KEY]):defaults();if(s.day>DAY(now))fail('Ngày hệ thống bị lùi.');if(s.day!==DAY(now)){s.day=DAY(now);s.fort.attempts={};s.ring.wins=0;}return s;}
function bagCount(b,id){const n=Number(b[id]||0);if(!nat(n))fail('Túi đồ không hợp lệ.');return n;}
function delta(b,id,n){if(!DB.item_base[id]||!Number.isSafeInteger(n))fail('Vật phẩm không hợp lệ.');if(n>0)return offlineRewardBag(b,[{id,amount:n}]);const v=bagCount(b,id)+n;if(v<0)fail('Không đủ '+DB.item_base[id].name);return {...b,[id]:v};}
function commit(s,b=saved.bag){mdhV10Commit({[KEY]:clean(s),bag:b});}
function checkLevel(n){if(daily72Level()<n)fail('Mở ở cấp '+n+'.');}
function log(s,kind,id,points,now){s.fort.history.unshift({kind,id,points,at:now});s.fort.history=s.fort.history.slice(0,50);}
const accrued=(h,now)=>Math.floor(Math.max(0,Math.min(HOLD,now-h.start))/1000)*rates[mines[h.id][0]];
function expire(s,b,now){for(const h of s.fort.held.filter(h=>now-h.start>=HOLD)){const n=accrued(h,now);s.fort.points+=n;log(s,'expired',h.id,n,now);}s.fort.held=s.fort.held.filter(h=>now-h.start<HOLD);return b;}
const roster=()=>saved.roster74||[];const active=()=>readFormation87().slots.slice(0,Math.min(5,level53(profile53(saved.pve53)).cardLimit)).filter(Boolean);
function validateTeam(s,team){if(!Array.isArray(team)||!team.length||team.length>5||new Set(team).size!==team.length||team.some(i=>!Number.isInteger(i)||i<1||i>roster().length))fail('Chọn 1–5 võ hiệp hợp lệ.');mdhPvpRequireV32(team.map(effectiveHeroCardSafe));const pieces=team.map(i=>roster()[i-1]);if(new Set(pieces).size!==pieces.length||s.fort.held.some(h=>h.team.some(i=>pieces.includes(i))))fail('Võ hiệp đang giữ cứ điểm.');for(const i of pieces){const a=s.fort.attempts[i]||{used:0,bought:0};if(a.used>=2+a.bought)fail('Võ hiệp đã hết lượt.');}return pieces;}
function effectiveHeroCardSafe(i){return effectiveHeroCard(i);}
function useTeam(s,pieces){for(const i of pieces){const a=s.fort.attempts[i]||{used:0,bought:0};s.fort.attempts[i]={...a,used:a.used+1};}}
const ringCost=n=>n<10?1:n-8, ringPoints=[10,20,30]; // offline NPC values, not original live season catalog
function bots(){const a=globalThis.mdhPvpMainNpcSource?.bots||[];if(a.length<3)fail('Không đủ NPC hợp lệ.');return a;}
function botAt(cycle,slot){const a=bots(),n=a.length,lv=daily72Level();const sorted=a.slice().sort((x,y)=>Math.abs((x.levels[0]||1)-lv)-Math.abs((y.levels[0]||1)-lv)||x.battlePoint-y.battlePoint||x.id-y.id);const band=Math.min(30,n);return sorted[(cycle*3+slot)%band];}
const occupied=id=>mines[id][0]<=2; // offline: gold/diamond NPC; silver/copper vacant
async function startFight(route,b,status,onStart){
 if(loading53||fight53||busy||!ready||page!==route)fail('Trình chiến đấu chưa sẵn sàng.');
 const owner=uid(),formation=JSON.stringify(readFormation87());loading53=true;
 try{const source=globalThis.mdhPvpMainNpcSource;if(!source)fail('Thiếu bộ tải NPC.');const cards=active().map(effectiveHeroCardSafe);if(!cards.length)fail('Chọn đội hình trước.');mdhPvpRequireV32(cards);const src=G12.map_guanqia[10009];if(!src?.bgPic)fail('Thiếu nền trận.');const mission={name:(route==='ringNative'?'Lôi Đài':'Cứ Điểm')+' · '+b.name,type:7,bgPic:src.bgPic,bgm:src.bgm,rewards:{},firstRewards:{},subMissions:[]};
 status.textContent='Đang tải trận NPC…';const [team,rivals,background]=await settleAssets55([prepareOwnedCampaignTeam(Math.min(5,level53(profile53(saved.pve53)).cardLimit)),Promise.all(b.formation.map((cid,i)=>source.npcUnit(cid,b.levels[i],i,Number(b.mod)||1))),arenaBackdrop(mission)]);
 if(page!==route||!status.isConnected||uid()!==owner||formation!==JSON.stringify(readFormation87()))fail('Đội hình hoặc tài khoản đã đổi.');mdhPvpBothV32(team.filter(u=>!u.isBeast).map(u=>G12.card_base[u.cardId]),rivals.map(u=>G12.card_base[u.cardId]));for(const u of team)if(!u.isBeast)Object.assign(u,pveBPInit(G12.card_base[u.cardId],0));
 const token=String(Date.now())+'-'+Math.random().toString(36).slice(2),tag=await mdhV10Locked(()=>{if(uid()!==owner||page!==route||formation!==JSON.stringify(readFormation87()))fail('Phiên trận đã đổi.');return onStart(token);});
 fight53={mission,enemies:[rivals],wave:0,settled:false,dropLimits:{},generatedDrops:{},collectedDrops:{},mdhTyVoNpcV32:{offlineActivity:true},mdhPvpMainActivity:{...tag,token,owner,route},mdhArenaDisplayV32:{enemyName:b.name,enemyPower:b.battlePoint,enemyVip:b.vipLevel,ownName:mdhPlayerNameDisplayV22(),ownPower:null,ownVip:null}};
 savedBackground53=$('bg').value;$('bg').value=background;reset();units=[...team,...rivals];pveBPFlights=[];mdhFocus=null;mdhWaiting=null;cuongSkillCues=[];openPage('pve-battle53');$('wave53').textContent=mission.name;showStats();$('go').click();
 }catch(e){if(fight53?.mdhPvpMainActivity){exitCampaignBattle53();openPage(route);}throw e;}finally{loading53=false;}
}
function assertIdle(s){if(fight53||loading53)fail('Đang có trận đấu.');if(s.pending){delete s.pending;}} // abandoned battle has already paid; no award
function ringRefresh(){checkLevel(28);return mdhV10Locked(()=>{const now=Date.now(),s=read(now);assertIdle(s);const r=s.ring;if(r.cleared.every(Boolean)){if(now<r.refreshAt+300000)fail('Chờ đủ 5 phút.');}else if(r.refreshAt&&now<r.refreshAt+300000)fail('Chờ đủ 5 phút.');let b=saved.bag;if(!r.cleared.every(Boolean))b=delta(b,2021,-1);r.cycle++;r.cleared=[false,false,false];r.refreshAt=now;commit(s,b);});}
function ringClaim(need){checkLevel(28);return mdhV10Locked(()=>{const s=read();assertIdle(s);const m=milestones.find(x=>x[0]===need);if(!m||s.ring.score<need||s.ring.claimed.includes(need))fail('Chưa đủ điểm hoặc đã nhận.');const b=delta(saved.bag,m[1],m[2]);s.ring.claimed.push(need);commit(s,b);});}
function ringFight(slot,status){checkLevel(28);const initial=read(),cycle=initial.ring.cycle,b=botAt(cycle,slot);if(initial.ring.cleared[slot])fail('Đã thắng đối thủ này.');return startFight('ringNative',b,status,token=>{checkLevel(28);const s=read();if(s.ring.cycle!==cycle||s.ring.cleared[slot])fail('Đối thủ đã đổi.');const bag=delta(saved.bag,2021,-ringCost(s.ring.wins));s.pending={kind:'ring',slot,cycle,token,at:Date.now()};commit(s,bag);return {kind:'ring'};});}
function fortView(){const now=Date.now(),s=read(now);return {level:daily72Level(),roster:roster().slice(),held:s.fort.held.map(h=>({...h,points:accrued(h,now),expired:now-h.start>=HOLD,remaining:Math.max(0,HOLD-(now-h.start))})),points:s.fort.points,attempts:s.fort.attempts,exchanged:s.fort.exchanged,history:s.fort.history};}
async function fortAct(action,fields,status){checkLevel(35);if(action==='fortressTake'&&occupied(fields.mineId)){
 const id=fields.mineId,team=fields.team;if(JSON.stringify([...team].sort((a,b)=>a-b))!==JSON.stringify(active().sort((a,b)=>a-b)))fail('Mỏ có NPC: chọn đúng đội hình đang xuất chiến (Đội ngũ).');const b=botAt(id,0);await startFight('fortressNative',b,status,token=>{const now=Date.now(),s=read(now),bag=expire(s,saved.bag,now);if(s.fort.held.length>=3||s.fort.held.some(h=>h.id===id))fail('Không thể chiếm thêm.');const pieces=validateTeam(s,team);useTeam(s,pieces);s.pending={kind:'fort',id,team:pieces,token,at:now};commit(s,bag);return {kind:'fort'};});return;}
 return mdhV10Locked(()=>{const now=Date.now(),s=read(now);assertIdle(s);const f=s.fort;let b=expire(s,saved.bag,now);const id=fields.mineId;
 switch(action){case 'fortressCollectExpired':break;
 case 'fortressTake':{if(!mines[id]||f.held.length>=3||f.held.some(h=>h.id===id))fail('Không thể chiếm thêm.');const pieces=validateTeam(s,fields.team);useTeam(s,pieces);f.held.push({id,start:now,team:pieces});log(s,'take',id,0,now);break;}
 case 'fortressRelease':{const i=f.held.findIndex(h=>h.id===id);if(i<0)fail('Cứ điểm không còn giữ.');const n=Math.floor(accrued(f.held[i],now)*.8);f.points+=n;f.held.splice(i,1);log(s,'release',id,n,now);break;}
 case 'fortressBuyAttempt':{const i=fields.serial,p=roster()[i-1],card=effectiveHeroCardSafe(i);if(!p||!card||![1,2,3,4,5].includes(Number(card.HeroType))||f.held.some(h=>h.team.includes(p)))fail('Võ hiệp không hợp lệ.');const a=f.attempts[p]||{used:0,bought:0};if(a.bought>=2||a.used<2+a.bought)fail('Chưa hết lượt hoặc đã mua tối đa.');b=delta(b,21,-(a.bought+1)*1000);f.attempts[p]={...a,bought:a.bought+1};break;}
 case 'fortressExchange':{const x=shop[fields.rewardId],n=f.exchanged[fields.rewardId]||0;if(!x||n>=x[3])fail('Đã hết lượt đổi.');if(f.points<x[2])fail('Không đủ Tài Nguyên Cứ Điểm.');f.points-=x[2];b=delta(b,x[0],x[1]);f.exchanged[fields.rewardId]=n+1;break;}
 default:fail('Thao tác không hợp lệ.');}commit(s,b);});}
const oldSettle=settleBattle53;settleBattle53=function(f){if(!f?.mdhPvpMainActivity)return oldSettle(f);if(f.settled||!result)return;const t=f.mdhPvpMainActivity,host=$('end53');if(!host)return;let msg='';try{if(t.owner!==uid())fail('Tài khoản đã đổi.');const s=read(),p=s.pending;if(!p||p.token!==t.token||p.kind!==t.kind)fail('Trận không còn hợp lệ.');const won=result==='CHIẾN THẮNG',now=Date.now();let b=saved.bag;if(p.kind==='ring'){const r=s.ring;if(r.cycle!==p.cycle||r.cleared[p.slot])fail('Đối thủ đã đổi.');let points=0;if(won){r.cleared[p.slot]=true;r.wins++;points=ringPoints[p.slot];if(r.cleared.every(Boolean)){points+=Math.floor(ringPoints.reduce((a,b)=>a+b,0)*.3);r.refreshAt=now;}r.score+=points;}r.history.unshift({at:now,win:won,points});r.history=r.history.slice(0,30);msg='Điểm Lôi Đài +'+points+' · Tổng '+r.score;}else{b=expire(s,b,now);if(won){if(s.fort.held.length>=3||s.fort.held.some(h=>h.id===p.id||h.team.some(i=>p.team.includes(i))))fail('Cứ điểm hoặc đội hình đã đổi.');s.fort.held.push({id:p.id,start:now,team:p.team});log(s,'take',p.id,0,now);msg='Đã chiếm cứ điểm #'+p.id;}else{log(s,'lose',p.id,0,now);msg='Khiêu chiến thất bại.';}}delete s.pending;commit(s,b);}catch(e){msg='Không tính thưởng: '+e.message;}f.settled=true;f.mdhPvpMainMessage=msg;host.replaceChildren();el('h3',result,host);el('p',msg,host);};
const oldResult=showCampaignNativeResult;showCampaignNativeResult=function(f){if(!f?.mdhPvpMainActivity)return oldResult(f);const st=campaignNative;if(!st||st.ended||!f.settled)return;st.ended=true;const p=el('section',null,st.screen);p.className='mdh-battle-result';Object.assign(p.style,{position:'absolute',inset:'0',zIndex:100,background:'#211d19ee',color:'#fff1d6',display:'flex',flexDirection:'column',alignItems:'center',justifyContent:'center',gap:'24px',padding:'20px',textAlign:'center'});const im=campaignArt(p,result==='CHIẾN THẮNG'?'png/arena/win.png':'png/arena/lose.png','');Object.assign(im.style,{width:'75%',height:'auto',objectFit:'contain'});el('h2',result,p);el('p',f.mdhPvpMainMessage,p);mdhV10Btn(p,'Trở về',()=>openPage(f.mdhPvpMainActivity.route));};

function ringUI(host){
  const view=supplementWindow(host,'RingFightingWindow',{root:'MainView',header:true,
    hide:['RingFightView','RingFightPlayerView','RewardView','RuleView','PointRankingView','RuleButton']});
  view.wantsDock=true;
  const root=view.layer, art='png/ui/windows/RingFightWindow/', buttons='png/ui/generalButtons/';
  const layer=placeDev(el('section',null,root),0,177,640,650);
  Object.assign(layer.style,{position:'absolute',zIndex:'5',overflow:'hidden',color:'#fff',textShadow:'0 2px 2px #222'});
  const box=(p,x,y,w,h,style={})=>{const n=placeDev(el('div',null,p),x,y,w,h);Object.assign(n.style,{position:'absolute',boxSizing:'border-box',...style});return n;};
  const image=(p,path,x,y,w,h)=>{const n=nativeArt(p,path,x,y,w,h);if(n)Object.assign(n.style,{position:'absolute',objectFit:'fill',pointerEvents:'none'});return n;};
  const txt=(p,value,x,y,w,h,size=24,align='left',color='#fff')=>{const n=nativeLabel(p,value,x,y,w,h,size);Object.assign(n.style,{position:'absolute',display:'flex',alignItems:'center',justifyContent:align==='center'?'center':align==='right'?'flex-end':'flex-start',textAlign:align,color,fontWeight:'normal',lineHeight:'1.18',textShadow:'0 2px 2px #222',whiteSpace:'normal',boxSizing:'border-box',pointerEvents:'none'});return n;};
  const button=(p,title,file,x,y,w,h,action,baked=false)=>{
    const b=placeDev(imageButtonDev(p,title,buttons+file,action||(()=>{})),x,y,w,h);
    Object.assign(b.style,{position:'absolute',border:'0',background:'transparent',boxShadow:'none',padding:'0',margin:'0',opacity:action?'1':'.65'});
    b.disabled=!action;if(!baked)txt(b,title,0,0,w,h,24,'center');return b;
  };
  const tickets=()=>{const v=Number(saved.bag?.[2021]||0);return Number.isSafeInteger(v)&&v>=0?v:0;};
  const item=(p,id,count,x,y,size=78)=>{image(p,'png/ui/frames/item_bg.png',x,y,size,size);if(id&&ITEMICONS[id])image(p,ITEMICONS[id],x+5,y+5,size-10,size-10);else txt(p,'?',x,y,size,size,28,'center','#e7d6a9');if(count!=null)txt(p,String(count),x,y+size-26,size-5,25,22,'right');};
  const note=(p,s,x,y,w,h)=>txt(p,s,x,y,w,h,19,'center','#f8df9a');
  function clear(){layer.replaceChildren();}
  let waiting=false;async function run(fn){if(waiting)return;waiting=true;try{await fn();if(layer.isConnected&&page==='ringNative')opponents();}catch(e){nativeNotice('Lôi Đài',e.message);}finally{waiting=false;}}
  function back(fn){button(layer,'Trở về','back_btn.png',5,5,94,72,fn,true);}
  function lobby(){
    clear();back(()=>back54());
    image(layer,art+'RewardBg.png',52,90,536,224);
    txt(layer,'Độc Bộ Võ Lâm',72,94,493,36,27,'left','#ffec64');
    txt(layer,'Thưởng tích điểm',80,142,310,37,25);
    item(layer,5004,20,83,201,78);
    button(layer,'Tham gia','blue_small_btn.png',422,163,112,56,()=>{try{checkLevel(28);opponents();}catch(e){nativeNotice('Lôi Đài',e.message);}});
    txt(layer,'Mùa chơi offline',174,248,390,45,22,'right','#ffec64');
    note(layer,'Đấu NPC · dùng Anh Hùng Thiếp trong túi.',65,326,510,54);
  }
  function opponents(){
    clear();back(lobby);let s;try{s=read();bots();}catch(e){note(layer,e.message,20,100,600,80);return;}const r=s.ring;
    if(r.cleared.every(Boolean)&&Date.now()>=r.refreshAt+300000&&!waiting){void run(ringRefresh);return;}
    txt(layer,'Độc Bộ Võ Lâm',140,8,291,31,24);
    txt(layer,'Điểm: '+f12(r.score),140,40,280,31,24);
    button(layer,'Top 10','blue_small_btn.png',442,5,93,69,ranking);
    button(layer,'Thưởng','blue_small_btn.png',542,5,93,69,rewards);
    for(let i=0;i<3;i++){
      const y=84+i*155,b=botAt(r.cycle,i);const done=r.cleared[i];
      image(layer,art+'cellBg.png',46,y,548,141);
      txt(layer,(done?'Đã thắng · ':'')+b.name,57,y+2,519,30,24);
      image(layer,'png/ui/frames/item_bg.png',53,y+35,100,100);const c=G12.card_base[b.formation[0]];if(c?.resID){const im=image(layer,'png/role/'+c.resID+'/portrait/1.png',58,y+40,90,90);im?.addEventListener('error',()=>im.remove(),{once:true});}
      txt(layer,'Điểm thưởng thắng: +'+ringPoints[i],192,y+43,240,40,23);
      txt(layer,'Lực chiến: '+f12(b.battlePoint),192,y+85,240,36,23);
      const buttonFight=placeDev(imageButtonDev(layer,'Khiêu Chiến',art+'btn_tiaozhan.png',()=>run(()=>ringFight(i,status))),416,y+39,91,91);buttonFight.disabled=done||tickets()<ringCost(r.wins);
      Object.assign(buttonFight.style,{position:'absolute',background:'transparent',border:'0',boxShadow:'none',padding:'0',opacity:done?'.5':'1'});
      image(layer,'png/item/material/yingxiongtie.png',514,y+101,32,32);
      txt(layer,'×'+ringCost(r.wins),549,y+98,38,35,22,'right');
    }
    image(layer,art+'ewaijifengb.png',47,549,546,47);
    txt(layer,'Thắng 3 đối thủ: thêm '+Math.floor(ringPoints.reduce((a,b)=>a+b,0)*.3)+' điểm',10,550,620,43,23,'center');
    image(layer,'png/item/material/yingxiongtie.png',15,602,48,48);
    txt(layer,'×'+f12(tickets()),65,601,112,45,24);
    txt(layer,'Làm mới cần',169,601,144,45,22);
    image(layer,'png/item/material/yingxiongtie.png',315,602,42,42);
    txt(layer,r.cleared.every(Boolean)?'×0':'×1',358,601,52,45,24);
    button(layer,r.cleared.every(Boolean)?'Vòng mới':'Làm Mới','blue_empty_btn.png',476,582,150,69,()=>run(ringRefresh));
    const status=note(layer,r.refreshAt&&Date.now()<r.refreshAt+300000?'Hồi làm mới: '+Math.ceil((r.refreshAt+300000-Date.now())/1000)+' giây':'Đấu NPC offline',0,523,640,28);
  }
  function rewards(){
    clear();back(opponents);
    image(layer,art+'RewardBg.png',52,101,536,499);
    const s=read();txt(layer,'Điểm: '+f12(s.ring.score),66,146,493,49,25);
    const list=box(layer,54,202,532,364,{overflowY:'auto',overflowX:'hidden',scrollbarWidth:'none'});
    const inner=box(list,0,0,532,6*125,{position:'relative'});
    // Exact six threshold/quantity pairs visible in the user's reference; only confirmed item IDs rendered.
    const rows=[[3000,5004,20],[2500,5003,300]];
    rows.forEach(([points,id,count],i)=>{
      const y=i*125;item(inner,id,count,40,y+6,78);
      txt(inner,'Điểm thưởng cần: '+points,137,y+2,248,58,23);
      const got=s.ring.claimed.includes(points);button(inner,got?'Đã nhận':'Nhận','blue_small_btn.png',377,y+15,110,55,!got&&s.ring.score>=points?()=>run(()=>ringClaim(points)):null);
    });
    note(layer,'Hai mốc đã xác định được vật phẩm.',55,567,530,32);
  }
  function ranking(){
    const shade=box(layer,0,0,640,650,{background:'#0009',zIndex:'10'});
    image(shade,art+'ringRankingBg.png',15,8,610,628);
    txt(shade,'Hạng Lôi Đài',37,16,566,50,32,'center','#ffed60');
    button(shade,'Đóng','close_btn.png',578,0,58,54,()=>shade.remove(),true);
    note(shade,'Điểm cá nhân: '+f12(read().ring.score)+'',42,100,556,65);
    txt(shade,'Chơi offline: chưa có xếp hạng nhiều người hoặc thư máy chủ.',32,563,576,62,22,'left');
  }
  lobby();return view;
}

function fortUI(host){
  const view=supplementWindow(host,'Fortress',{root:'MainWindow',header:true,hide:['RightPart','LeftPart']});
  const art='png/ui/windows/Fortress/', gen='png/ui/generalButtons/';
  const root=placeDev(el('section',null,view.layer),0,143,640,817);
  Object.assign(root.style,{position:'absolute',overflow:'hidden',zIndex:'8',color:'white',textShadow:'0 2px 2px #222'});
  const types=['','diamond','gold','silver','copper'], names=['','Kim cương','Vàng','Bạc','Đồng'];
  let channel=1, snapshot=null, waiting=false;
  const api={read:async()=>fortView(),act:async(action,fields)=>fortAct(action,fields,root.querySelector('[data-mdh-fort-status]')||root)};
  const fmt=n=>f12(Number(n)||0), held=id=>snapshot?.held.find(h=>h.id===id), allowed=()=>snapshot?.level>=35&&!waiting;
  const heroName=serial=>heroRecord87(serial)?.[6]||('Võ hiệp '+serial);
  const clock=ms=>[Math.floor(ms/3600000),Math.floor(ms/60000)%60,Math.floor(ms/1000)%60].map(n=>String(n).padStart(2,'0')).join(':');
  async function reload(){if(!api)return;try{snapshot=await api.read();if(root.isConnected)draw();}catch(e){if(root.isConnected)status(root,'Không tải được Cứ Điểm: '+e.message,20,143,600,38);}}
  async function act(action,fields={}){if(waiting||!api)return;waiting=true;try{await api.act(action,fields);if(page!=='fortressNative')return;snapshot=await api.read();waiting=false;if(root.isConnected)draw();}catch(e){if(root.isConnected)nativeNotice('Cứ điểm',String(e.message||e));}finally{waiting=false;}}

  function box(p,x,y,w,h,style={}){const n=placeDev(el('div',null,p),x,y,w,h);Object.assign(n.style,{position:'absolute',boxSizing:'border-box',...style});return n;}
  function image(p,path,x,y,w,h){const n=nativeArt(p,path,x,y,w,h);if(n)Object.assign(n.style,{position:'absolute',objectFit:'fill',pointerEvents:'none'});return n;}
  function label(p,t,x,y,w,h,size=22,color='#fff',align='center'){const n=nativeLabel(p,t,x,y,w,h,size);Object.assign(n.style,{position:'absolute',display:'flex',alignItems:'center',justifyContent:align==='left'?'flex-start':'center',textAlign:align,color,whiteSpace:'normal',lineHeight:'1.15',pointerEvents:'none'});return n;}
  function button(p,t,path,x,y,w,h,fn,baked=false){const b=placeDev(imageButtonDev(p,t,path,fn||(()=>{})),x,y,w,h);Object.assign(b.style,{position:'absolute',border:'0',background:'transparent',padding:'0',margin:'0',opacity:fn?'1':'.6'});b.disabled=!fn;if(!baked)label(b,t,0,0,w,h,21);return b;}
  function scroll(p,x,y,w,h,innerH){const v=box(p,x,y,w,h,{overflowY:'auto',overflowX:'hidden',touchAction:'pan-y'});return box(v,0,0,w,innerH,{position:'relative'});}
  function modal(title,titleArt,w=538,h=628){const shade=box(root,0,0,640,817,{background:'#000b',zIndex:'10'});const panel=box(shade,(640-w)/2,Math.max(12,(817-h)/2-40),w,h);image(panel,art+'change_area/bg.png',0,0,w,h);image(panel,art+'change_area/titlebg.png',10,12,w-20,89);if(titleArt)image(panel,art+titleArt,(w-186)/2,40,186,37);else label(panel,title,40,20,w-80,75,30,'#ffe475');button(panel,'Đóng',art+'change_area/close.png',w-61,0,61,88,()=>shade.remove(),true);return panel;}
  function status(p,t,x,y,w,h){label(p,t,x,y,w,h,19,'#ffe0a1');}
  function rules(){const p=modal('Quy tắc',null,483,680);const a=scroll(p,20,110,443,525,500);const list=['Chiếm mỏ thành công nhận điểm Tài nguyên, dùng đổi vật phẩm.','Tối đa 3 cứ điểm cùng lúc; khai thác tối đa 8 giờ.','Nếu bị chiếm, nhận lại 80% điểm.','Mỗi võ hiệp 4 lượt/ngày: 2 miễn phí, 2 mua thêm; làm mới 5h sáng.','Mỗi kênh có 4 cấp: kim cương, vàng, bạc, đồng.'];list.forEach((t,i)=>label(a,(i+1)+'. '+t,12,i*100,415,94,23,'#fff','left'));}
  function areas(){const p=modal('Chọn kênh','change_area/chonkenh.png');for(let i=1;i<=4;i++)button(p,'Kênh '+i,art+'change_area/cross_rank_tab_color.png',14+((i-1)%2)*257,125+Math.floor((i-1)/2)*70,253,69,()=>{channel=i;draw();});status(p,'4 kênh từ cấu hình mẫu Lua.',26,300,486,90);}
  function owned(){const p=modal('Cứ điểm sở hữu','info/xemmo.png');if(!snapshot){status(p,'Chưa tải được hồ sơ.',28,135,482,100);return;}
    if(!snapshot.held.length)status(p,'Chưa chiếm cứ điểm nào.',28,135,482,100);
    snapshot.held.forEach((h,i)=>{const y=120+i*128,t=mines[h.id][0];image(p,art+'cu_diem/icon/'+types[t]+'.png',15,y,286,105);label(p,names[t]+' #'+h.id,76,y+5,202,28,18,'#ffe475');label(p,fmt(h.points)+' điểm · '+clock(h.remaining),72,y+42,210,52,17);button(p,h.expired?'Nhận':'Từ bỏ',gen+'blue_normal_btn.png',322,y+20,186,58,allowed()?()=>act(h.expired?'fortressCollectExpired':'fortressRelease',h.expired?{}:{mineId:h.id}):null);});
    status(p,'Thời gian cập nhật khi mở lại. Từ bỏ nhận 80%; hết 8 giờ nhận đủ điểm theo luật offline.',25,520,488,72);}

  function history(){const p=modal('Chiến báo','history/chienbao.png');if(!snapshot?.history.length){status(p,'Chưa có chiến báo.',30,145,478,70);return;}const a=scroll(p,20,115,498,460,snapshot.history.length*76);snapshot.history.forEach((h,i)=>label(a,(h.kind==='take'?'Chiếm':h.kind==='release'?'Từ bỏ':h.kind==='lose'?'Thua':'Hết giờ')+' #'+h.id+' · '+fmt(h.points)+' điểm · '+new Date(h.at).toLocaleTimeString('vi-VN'),8,i*76,480,70,19,'#fff','left'));}

  function shop(){const p=modal('Đổi tài nguyên','reward/doitainguyen.png',624,707);image(p,art+'reward/taskBg.png',0,90,624,600);label(p,'Tài nguyên: '+(snapshot?fmt(snapshot.points):'—')+' · danh mục mẫu Lua',25,100,574,48,20,'#ffe0a1');const a=scroll(p,26,155,572,440,270);[[1,11,'Gạo',100,1000,10],[2,21,'Vàng',100,2000,5]].forEach(([rid,id,name,qty,cost,limit],i)=>{const y=i*134,n=snapshot?.exchanged[rid]||0;image(a,art+'reward/itembg.png',0,y,572,126);image(a,'png/ui/frames/item_bg.png',25,y+13,85,85);if(ITEMICONS[id])image(a,ITEMICONS[id],30,y+18,75,75);image(a,art+'reward/bg0.png',120,y+2,176,51);label(a,name,120,y+2,176,51);label(a,'Số lượng: '+qty,140,y+50,265,30,20,'#fff','left');label(a,'Tài nguyên: '+cost,140,y+80,265,30,20,'#fff','left');label(a,'Còn: '+(limit-n),420,y+10,132,32,18);const ok=allowed()&&snapshot.points>=cost&&n<limit;button(a,'Đổi',gen+'blue_small_btn.png',460,y+55,93,58,ok?()=>act('fortressExchange',{rewardId:rid}):null);});status(p,'Đổi điểm vào túi đồ hiện tại · danh mục mẫu Lua.',25,605,574,64);}

  function detail(id){const [type]=mines[id];const p=modal('Chiếm cứ điểm','battle/khieuchien.png',600,700);image(p,art+'cu_diem/icon/'+types[type]+'.png',150,110,300,105);label(p,names[type]+' · #'+id,230,120,215,42,21,'#ffe475');label(p,'Mức mẫu: '+rates[type]+' điểm/giây · tối đa 8 giờ',30,225,540,50,21);const existing=held(id);if(!snapshot||existing){status(p,existing?'Bạn đang trấn giữ cứ điểm này.':'Chưa tải được hồ sơ.',20,305,560,100);return;}
    label(p,(occupied(id)?'NPC trấn giữ · Chọn đúng Đội ngũ':'Cứ điểm trống · Chọn 1–5 võ hiệp'),20,280,560,42,22);const a=scroll(p,22,327,556,220,Math.max(220,(snapshot.roster||[]).length*58));const selected=new Set();const busyPieces=new Set(snapshot.held.filter(h=>!h.expired).flatMap(h=>h.team));
    (snapshot.roster||[]).map((piece,i)=>({piece,serial:i+1})).sort((a,b)=>typeof mdhSortHeroesQuality==='function'?mdhSortHeroesQuality(a.serial,b.serial):a.serial-b.serial).forEach(({piece,serial},i)=>{const y=i*58,q=snapshot.attempts[piece]||{used:0,bought:0};const locked=busyPieces.has(piece),left=2+q.bought-q.used;label(a,heroName(serial)+' · '+(locked?'Đang giữ':left+' lượt'),0,y,325,56,18,'#fff','left');let b=button(a,'Chọn',gen+'blue_small_btn.png',332,y,96,55,allowed()&&!locked&&left>0?()=>{if(selected.has(serial))selected.delete(serial);else if(selected.size<5)selected.add(serial);b.style.filter=selected.has(serial)?'brightness(1.65)':'none';count.textContent='Đã chọn '+selected.size+'/5';}:null);if(!locked&&left<=0&&q.bought<2)button(a,'Mua '+((q.bought+1)*1000),gen+'blue_small_btn.png',430,y,120,55,allowed()?()=>act('fortressBuyAttempt',{serial}):null);});
    const count=label(p,'Đã chọn 0/5',25,550,550,36,20);status(p,'Đội hợp lệ: tối đa 1 Đỡ đòn, 1 Hỗ trợ, 1 Trị liệu.',25,583,550,38);button(p,occupied(id)?'Khiêu chiến':'Chiếm',gen+'blue_normal_btn.png',205,625,190,60,allowed()?()=>{if(!selected.size){nativeNotice('Cứ điểm','Chọn ít nhất một võ hiệp.');return;}act('fortressTake',{mineId:id,team:[...selected]});}:null);}

  function draw(){root.replaceChildren();image(root,art+'backgrounds/thien_ngoai.png',0,0,640,817);button(root,'Trở về',gen+'back_btn.png',3,23,94,72,()=>back54(),true);image(root,art+'header/title_bg.png',166,13,307,63);label(root,'Kênh '+channel,176,13,237,63,24);button(root,'Đổi kênh',art+'header/icon_doi_khu.png',391,25,46,39,areas,true);button(root,'Quy tắc',art+'header/btn_rule.png',569,30,51,51,rules,true);image(root,art+'cu_diem/status/fightpower_bg.png',160,85,319,59);label(root,'Cứ điểm: '+(snapshot?snapshot.held.length:'—')+' / 3',175,87,218,50,22);button(root,'Xem cứ điểm',art+'cu_diem/status/gongcheng_chakan.png',393,92,44,44,owned,true);if(snapshot?.held.some(h=>h.expired))button(root,'Thu hoạch',gen+'blue_small_btn.png',481,88,145,55,()=>act('fortressCollectExpired'));const statLabel=label(root,snapshot?'OFFLINE · '+(snapshot.level<35?'Cần cấp 35':'Cấu hình mẫu Lua'):'Đang tải hồ sơ…',12,143,616,36,19,'#ffe0a1');statLabel.dataset.mdhFortStatus='1';const ids=Object.keys(mines).map(Number).filter(id=>mines[id][1]===channel).sort((a,b)=>mines[a][0]-mines[b][0]||a-b);const list=scroll(root,0,184,640,411,Math.ceil(ids.length/2)*125+20);ids.forEach((id,i)=>{const x=30+i%2*305,y=20+Math.floor(i/2)*125,t=mines[id][0];button(list,names[t]+' #'+id,art+'cu_diem/icon/'+types[t]+'.png',x,y,300,105,()=>detail(id),true);label(list,names[t]+' #'+id,x+90,y+12,150,40,18,'#ffe475');label(list,held(id)?(held(id).expired?'Hết thời gian':'Đang trấn giữ'):(snapshot?(occupied(id)?'NPC trấn giữ':'Cứ điểm trống'):'Đang tải'),x+90,y+47,150,48,16);});image(root,art+'footer_menu/board.png',0,596,640,69);image(root,art+'footer_menu/NhanTaiNguyen.png',10,601,146,24);image(root,art+'footer_menu/mineral.png',10,622,40,40);label(root,snapshot?fmt(snapshot.points):'—',54,620,130,42,22);button(root,'Đổi tài nguyên',art+'footer_menu/redeem.png',205,591,230,88,shop,true);button(root,'Chiến báo',art+'footer_menu/chienbao.png',530,596,90,69,history,true);}
  draw();reload();return view;
}

nativeFeatureViews.ringNative=ringUI;nativeFeatureViews.fortressNative=fortUI;
})();
