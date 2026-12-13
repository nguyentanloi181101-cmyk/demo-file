'use strict';
// Local sweep: original SelectBattleWindow.lua gates and costs; fixed configured mission rewards only.
(function(){
  // PvE only: 05:00 Vietnam (UTC+7) reset. Keep all existing stars, claims and energy timestamps.
  function pveDayV20(now){const d=new Date(now+2*3600000);return [d.getUTCFullYear(),d.getUTCMonth()+1,d.getUTCDate()].join('-');}
  const oldProfile=profile53;
  profile53=function(value,now=Date.now()){
    const day=pveDayV20(now),legacy=day53(now);
    // Legacy migration: retain the day's existing counts if local midnight has already rolled over.
    const same=value?.day===day||(value?.dayClock!=='vn05'&&value?.day===legacy);
    const validDay=typeof value?.day==='string'&&/^\d{4}-\d{1,2}-\d{1,2}$/.test(value.day);
    const adapted=validDay&&same?{...value,day:legacy}:validDay&&value.day===legacy?{...value,day:'2000-1-1'}:value;
    const state=oldProfile(adapted,now);
    state.day=day;state.dayClock='vn05';
    const count=same?value?.sweepUsed??0:0;
    if(!Number.isSafeInteger(count)||count<0||count>100000)throw Error('Số lượt càn quét không hợp lệ.');
    state.sweepUsed=count;
    return state;
  };
  const freeByVip=[0,30,35,40,45,50,55,60,65,70,75,80,90,120,150,200,250,300,350];
  const setting=(key,fallback)=>Number(DB.global_setting?.[key]?.value??fallback);
  function visible(stage,state){return [1,2,3].includes(Number(stage.type))&&level53(state).level>=setting('batchMissionRequiredLevel',5)&&state.stars[stage.id]===3;}
  function quote(stage,state){
    const vip=Number(activeVipOffline()),free=Math.max(0,(freeByVip[vip]||0)-state.sweepUsed);
    const price=free>0?0:setting('batchMissionCost',5);
    const remaining=Math.max(0,stage.attackLimit-(state.winsToday[stage.id]||0));
    const required=setting('requireVipBatchMission',1);
    let reason=!visible(stage,state)?'Cần đạt 3 sao và cấp '+setting('batchMissionRequiredLevel',5):vip<required?'Yêu cầu VIP '+required:missionLock53(stage,state);
    const heroSpace=mdhGiangHoStageR2(stage)?Math.floor(Math.max(0,storageCapacity81('cards')-storageUse81('cards'))/3):10;
    const max=Math.max(0,Math.min(10,remaining,free>0?free:10,stage.energy>0?Math.floor(state.energy/stage.energy):10,price>0?Math.floor((saved.bag[21]||0)/price):10,heroSpace));
    if(!reason&&!remaining)reason='Đã hết lượt hôm nay.';
    if(!reason&&state.energy<stage.energy)reason='Không đủ thể lực.';
    if(!reason&&price>0&&(saved.bag[21]||0)<price)reason='Không đủ Vàng.';
    if(!reason&&storageUse81('cards')>=storageCapacity81('cards'))reason='Kho võ hiệp đã đầy.';
    if(!reason&&storageUse81('bag')>=storageCapacity81('bag'))reason='Túi đồ đã đầy.';
    if(!reason&&heroSpace<1)reason='Cần ít nhất 3 ô võ hiệp trống để càn quét.';
    if(!reason&&!max)reason='Không còn lượt hợp lệ.';
    return {free,price,remaining,max,reason};
  }
  function commitSweep(state,bag,count,tower=false){
    const old=saved.daily72;
    const daily=daily72Read(),level=daily72Level();let changed=false;
    for(const task of daily72Tasks){
      const id=String(task.id);
      if(!daily72Live.has(task.conditionType)||!(task.conditionType===112||tower&&task.conditionType===114)||task.conditionParam!==0||daily.done.includes(id)||level<task.requireLevel)continue;
      daily.progress[id]=Math.min(task.conditionValue,(daily.progress[id]||0)+count);
      if(daily.progress[id]>=task.conditionValue)daily.done.push(id);changed=true;
    }
    if(changed)saved.daily72=daily;
    try{saveCampaign53(state,bag);}catch(e){if(changed){if(old===undefined)delete saved.daily72;else saved.daily72=old;}throw e;}
  }
  function execute(stage,count,expectedPrice){
    if(fight53||loading53||page!=='pve')throw Error('Không thể càn quét trong chiến đấu.');
    const state=profile53(saved.pve53),q=quote(stage,state);
    if(q.reason)throw Error(q.reason);
    if(!Number.isSafeInteger(count)||count<1||count>q.max||q.price!==expectedPrice)throw Error('Số lượt hoặc giá đã thay đổi. Mở lại càn quét.');
    const bag={...saved.bag},rewards={};
    const oldLevel=level53(state).level;
    state.energy-=count*stage.energy;
    if(q.price>0)bag[21]=(bag[21]||0)-count*q.price;
    else state.sweepUsed+=count;
    state.winsToday[stage.id]=(state.winsToday[stage.id]||0)+count;
    const allRewards={};
    for(const {id,value} of Object.values(stage.rewards||{}))allRewards[id]={id,value:value*count};
    for(const {id,value} of Object.values(mdhMissionRareRewards(stage,count)))allRewards[id]={id,value:(allRewards[id]?.value||0)+value};
    Object.assign(allRewards,mdhGiangHoRollR2(stage,count));
    const mdhGreenRosterR2=mdhGiangHoRosterR2(allRewards);
    for(const {id,value:total,hero} of Object.values(allRewards)){
      if(hero===true){rewards[id]={id,value:total,hero:true};continue;}
      if(!Object.hasOwn(DB.item_base,id)||!Number.isSafeInteger(total)||total<0)throw Error('Dữ liệu thưởng không hợp lệ: '+id);
      rewards[id]={id,value:total};
      if(id===31){state.xp+=total;if(!Number.isSafeInteger(state.xp))throw Error('EXP vượt giới hạn.');}
      else{bag[id]=(bag[id]||0)+total;if(!Number.isSafeInteger(bag[id]))throw Error('Vật phẩm vượt giới hạn.');}
    }
    if(bagSlots73(bag)>storageCapacity81('bag'))throw Error('Không đủ ô túi cho phần thưởng.');
    state.energy+=(level53(state).level-oldLevel)*energyPerLevel53;
    mdhGiangHoCommitR2(mdhGreenRosterR2,()=>commitSweep(state,bag,count));
    return rewards;
  }
  let processing=false;
  // MDH-ORIGINAL-DIALOG-20261205-V3
  const sweepArt='png/ui/windows/SelectBattleWindow/';
  const messageArt='png/ui/generalBackground/';
  const generalArt='png/ui/generalButtons/';
  const setImp=(node,props)=>{for(const [key,val] of Object.entries(props))node.style.setProperty(key,val,'important');};
  let dialogSaved=null;
  function restoreDialog(){if(dialogSaved){const {node,style}=dialogSaved;if(style===null)node.removeAttribute('style');else node.setAttribute('style',style);dialogSaved=null;}}
  function compactDialog(host,kind){
    if(!dialogSaved)dialogSaved={node:modal16,style:modal16.getAttribute('style')};
    const sweep=kind==='sweep';
    const width=sweep?'min(490px,calc(100vw - 24px),calc(104.25dvh - 26px))':'min(499px,calc(100vw - 24px))';
    setImp(modal16,{position:'fixed',inset:'0',margin:'auto',width,'max-width':'none','min-width':'0',height:'fit-content','min-height':'0','max-height':'calc(100dvh - 24px)',display:'block',padding:'0',border:'0','border-radius':'0',background:'transparent',overflow:'visible','box-shadow':'none',transform:'none'});
    const head=modal16.querySelector('.modalHead16');if(head)setImp(head,{display:'none'});
    setImp(host,{position:'relative',display:'block',width:'100%',height:'auto','min-height':'0','max-height':'calc(100dvh - 24px)',padding:'0',margin:'0',border:'0','border-radius':'0',background:'transparent',overflow:'visible',flex:'none','box-sizing':'border-box'});
    return host;
  }
  function artButton(button,path,label){
    button.textContent=label;button.type='button';button.setAttribute('aria-label',label);
    setImp(button,{'background-image':`url("${path}")`,'background-size':'100% 100%','background-repeat':'no-repeat','background-position':'center','background-color':'transparent',border:'0','border-radius':'0',padding:'0',margin:'0',color:'#fff6d9','font-weight':'700','text-shadow':'0 1px 3px #000,0 1px 2px #000','min-width':'0','min-height':'0','box-shadow':'none'});
    // The original sweep buttons are text images. Keep readable fallback if image is missing.
    if(path.includes('btn_complete_now')||path.includes('btn_saodang_pay')||path.includes('close_btn')){const image=new Image();image.onerror=()=>{if(button.isConnected)button.style.setProperty('background-color','#654625','important');};image.onload=()=>{if(button.isConnected)button.style.setProperty('color','transparent','important');if(button.isConnected)button.style.setProperty('text-shadow','none','important');};image.src=path;}
    return button;
  }
  function messagePanel(host,bodyText,actions){
    compactDialog(host,'message');host.replaceChildren();
    const frame=el('div',null,host);frame.className='mdh-original-message';
    const top=el('div',null,frame);top.className='mdh-message-top';el('strong','Thông báo',top);
    const center=el('div',null,frame);center.className='mdh-message-center';
    el('p',bodyText,center);const row=el('div',null,center);row.className='mdh-message-buttons';
    for(const a of actions){artButton(a.button,generalArt+a.art,a.label);row.append(a.button);}
    const bottom=el('div',null,frame);bottom.className='mdh-message-bottom';
  }
  const previousPopup=popup16;
  popup16=function(title){
    restoreDialog();const host=previousPopup(title);
    if(title==='Tạm dừng'){
      queueMicrotask(()=>{if(!modal16.open||!host.isConnected)return;const buttons=[...host.querySelectorAll('button')];const stay=buttons.find(b=>['Ở lại','Tiếp tục'].includes(b.textContent.trim())),leave=buttons.find(b=>b.textContent.trim()==='Rời trận');if(stay&&leave)messagePanel(host,'Bạn có muốn rời trận không?',[{button:leave,art:'ok_btn.png',label:'Rời trận'},{button:stay,art:'cancle_btn.png',label:'Ở lại'}]);});
    }else if(title.startsWith('Càn quét thành công')){
      queueMicrotask(()=>{if(!modal16.open||!host.isConnected)return;compactDialog(host,'message');const head=modal16.querySelector('.modalHead16');if(head)setImp(head,{display:'flex',background:'#453723'});setImp(host,{background:'#2c241a',padding:'16px',overflow:'auto','max-height':'70dvh'});});
    }
    return host;
  };
  modal16.addEventListener('close',()=>{if(!modal16.open)restoreDialog();});
  const originalDialogStyle=el('style',null,document.head);
  originalDialogStyle.textContent=`
.mdh-original-message{width:100%;color:#fff1d5;text-align:center;font-family:inherit;filter:drop-shadow(0 5px 10px #0008)}
.mdh-original-message .mdh-message-top{height:57px;display:grid;place-items:center;background:#463422 url('png/ui/generalBackground/reward_message_top.png') center/100% 100% no-repeat;color:#fff1d5;font-size:22px;padding:0 8px}.mdh-message-top strong{display:grid;place-items:center;width:97%;height:43px;background:url('png/ui/generalBackground/message_title_bg.png') center/100% 100% no-repeat}
.mdh-original-message .mdh-message-center{background:#382e24 url('png/ui/generalBackground/reward_message_center.png') center/100% 100%;padding:15px 16px 17px}
.mdh-original-message .mdh-message-center p{font-size:19px;line-height:1.4;margin:10px 0 22px;color:#fff1d5}
.mdh-original-message .mdh-message-buttons{display:flex;justify-content:center;gap:clamp(12px,5vw,39px)}
.mdh-original-message .mdh-message-buttons button{width:36%;max-width:151px;aspect-ratio:151/72;height:auto;font-size:clamp(14px,3.8vw,22px);background-color:#654625!important}
.mdh-original-message .mdh-message-bottom{height:18px;background:#463422 url('png/ui/generalBackground/reward_message_bottom.png') center/100% 100% no-repeat}
.mdh-original-sweep{position:relative;width:100%;aspect-ratio:490/470;container-type:inline-size;background:#392d20 url('png/ui/windows/SelectBattleWindow/saodang_panel_background.png') center/100% 100% no-repeat;border-radius:12px;box-shadow:0 4px 16px #0009;color:#fff0d3;overflow:hidden;font-family:inherit;text-shadow:0 1px 2px #000}
.mdh-original-sweep>*{position:absolute;box-sizing:border-box;margin:0!important;min-width:0;min-height:0;line-height:1.2}
.mdh-original-sweep .mdh-os-title{left:17.35%;top:13.83%;width:65.3%;height:15.96%;display:grid;place-items:center;text-align:center;font-size:4.9cqw;overflow-wrap:anywhere}
.mdh-original-sweep .mdh-os-number{left:8%;top:32.98%;width:84%;height:10%;display:flex;align-items:center;justify-content:center;gap:3cqw;font-size:6.12cqw}
.mdh-original-sweep .mdh-os-number strong{font-size:8.16cqw;color:#ffe2a1}
.mdh-original-sweep input.mdh-os-range[type=range]{appearance:none!important;-webkit-appearance:none!important;left:6.73%;top:42.55%;width:86.73%!important;height:18.72%!important;max-width:none!important;min-width:0!important;background:transparent url('png/ui/windows/SelectBattleWindow/slide_strip.png') center/100% 27.27% no-repeat!important;border:0!important;padding:0!important;cursor:pointer;box-shadow:none!important}
.mdh-original-sweep input.mdh-os-range::-webkit-slider-runnable-track{height:100%;background:transparent;border:none}
.mdh-original-sweep input.mdh-os-range::-webkit-slider-thumb{-webkit-appearance:none;appearance:none;width:17.76cqw;height:17.96cqw;border:0;background:transparent url('png/ui/windows/SelectBattleWindow/saodang_slide_item.png') center/contain no-repeat;cursor:grab;filter:drop-shadow(0 0 2px #e7b94c)}
.mdh-original-sweep input.mdh-os-range::-moz-range-track{height:100%;background:transparent;border:0}
.mdh-original-sweep input.mdh-os-range::-moz-range-thumb{width:17.76cqw;height:17.96cqw;border:0;background:transparent url('png/ui/windows/SelectBattleWindow/saodang_slide_item.png') center/contain no-repeat;cursor:grab}
.mdh-original-sweep input.mdh-os-range.mdh-no-track[type=range]{background:linear-gradient(#a4874c,#5d4220) center/100% 25% no-repeat!important}.mdh-original-sweep input.mdh-os-range.mdh-no-thumb::-webkit-slider-thumb{background:#d0aa52;border:2px solid #f1d18c;border-radius:50%;width:10cqw;height:10cqw}.mdh-original-sweep input.mdh-os-range.mdh-no-thumb::-moz-range-thumb{background:#d0aa52;border:2px solid #f1d18c;border-radius:50%;width:10cqw;height:10cqw}
.mdh-original-sweep .mdh-os-energy,.mdh-original-sweep .mdh-os-free{top:63.83%;height:8.1%;display:flex;align-items:center;font-size:4.1cqw;white-space:nowrap}
.mdh-original-sweep .mdh-os-energy{left:6.12%;width:41%;gap:1.5cqw}.mdh-original-sweep .mdh-os-energy strong{font-size:6.1cqw;color:#ff7770}
.mdh-original-sweep .mdh-os-free{left:47%;width:47%;justify-content:flex-end}
.mdh-original-sweep .mdh-os-confirm{left:25.51%;top:79.79%;width:48.98%;height:14.68%;font-size:4.5cqw}
.mdh-original-sweep .mdh-os-close{right:1%;top:6.38%;width:11.84%;height:11.7%;font-size:5cqw}
.mdh-original-sweep .mdh-os-status{left:5%;top:72%;width:90%;height:7%;text-align:center;font-size:3.3cqw;color:#ffd4b0;overflow:auto}
`;

  function openSweep(stage){
    const q=quote(stage,profile53(saved.pve53));
    const host=popup16('Càn quét · '+stage.name);
    if(q.reason){const close=btn('Đóng',()=>modal16.close(),host);messagePanel(host,q.reason,[{button:close,art:'ok_btn.png',label:'Đóng'}]);return;}
    compactDialog(host,'sweep');
    const panel=el('div',null,host);panel.className='mdh-original-sweep';
    el('div',stage.name,panel).className='mdh-os-title';
    const count=el('div',null,panel);count.className='mdh-os-number';el('span','Càn quét',count);const counter=el('strong','',count);el('span','lần',count);
    const range=el('input',null,panel);range.className='mdh-os-range';range.type='range';range.min='1';range.max=String(q.max);range.step='1';range.value=String(q.max);range.setAttribute('aria-label','Số lần càn quét');
    for(const [file,cls] of [['slide_strip.png','mdh-no-track'],['saodang_slide_item.png','mdh-no-thumb']]){const image=new Image();image.onerror=()=>range.classList.add(cls);image.src=sweepArt+file;}
    const energy=el('div',null,panel);energy.className='mdh-os-energy';el('span','Thể lực:',energy);const cost=el('strong','',energy);
    const free=el('div','Miễn phí còn '+q.free+' lượt',panel);free.className='mdh-os-free';
    const status=el('div','',panel);status.className='mdh-os-status';status.setAttribute('aria-live','polite');
    const close=btn('×',()=>modal16.close(),panel);close.className='mdh-os-close';artButton(close,generalArt+'close_btn.png','×');close.setAttribute('aria-label','Đóng');
    const confirm=btn('Hoàn thành ngay',async()=>{
      if(processing)return;processing=true;confirm.disabled=true;
      try{
        const n=Number(range.value),run=()=>execute(stage,n,q.price);
        const rewards=await (navigator.locks?navigator.locks.request('mdh-offline-profile',run):Promise.resolve().then(run));
        modal16.close();openPage('pve');
        nativeRewards('Càn quét thành công · '+n+' lần',rewards); // MDH_SWEEP_REWARDS_R1
      }catch(error){status.textContent=error.message;confirm.disabled=false;}
      finally{processing=false;}
    },panel);
    confirm.className='mdh-os-confirm';artButton(confirm,sweepArt+(q.price?'btn_saodang_pay.png':'btn_complete_now.png'),q.price?'Càn quét':'Hoàn thành ngay');
    let gold=null;if(q.price){gold=el('span','',panel);gold.style.cssText='position:absolute;left:28%;top:84%;width:19%;height:7%;font-size:4cqw;pointer-events:none;text-align:center;color:#fff1cb;';}
    function update(){const n=Number(range.value);counter.textContent=String(n);cost.textContent=String(n*stage.energy);if(gold){gold.textContent=n*q.price+' vàng';confirm.setAttribute('aria-label','Càn quét, '+n*q.price+' vàng');}}
    range.addEventListener('input',update);update();
  }

  // Danh Tướng Lầu: original section 4003, SelectBattleWindow.lua / mission_activity_batch.json.
  const towerDiffV20=[0,0,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,2,2,3,3,3,3,3,3,3,3,3,3,4,4,4,4,4,4,4,4,4,4,4,5,5,5,5,6,6,6,6,6,6,6,6,6,6,6,7,7,7,7,7,7,7,7,7,7,8,8,8,8,8,8,8,8,8,9,9,9,9,9,9,10,10,10,10,10,10,10,10,10,10];
  function towerGateV20(state){return Number(activeVipOffline())>=setting('requireVipBatchActivityMission',5)||level53(state).level>=setting('PVEBattleSaodangRequiredLevel',999);}
  function towerRowsV20(){return (sections53[4003]?.missions||[]).map(id=>missions53[id]).filter(m=>m&&Number(m.type)===4&&campaignIds53.has(Number(m.id)));}
  function towerMaxV20(rows,state){const floor=rows.reduce((n,m,i)=>state.stars[m.id]>0?i+1:n,0);const diff=towerDiffV20[floor-1]||0;return floor>diff?floor-diff:floor;}
  function towerReasonV20(stage,index,max,state){
    if(!towerGateV20(state))return 'Cần VIP '+setting('requireVipBatchActivityMission',5)+' hoặc cấp '+setting('PVEBattleSaodangRequiredLevel',999);
    if(!state.stars[stage.id])return 'Chưa vượt tầng';
    if(index+1>max)return 'Chưa đủ khoảng cách tầng để quét';
    return battleLock53(stage,state);
  }
  function executeTowerV20(ids){
    if(fight53||loading53||page!=='pve'||Number(section53)!==4003)throw Error('Không ở Danh Tướng Lầu.');
    if(!Array.isArray(ids)||!ids.length||ids.length>10||new Set(ids).size!==ids.length)throw Error('Chọn 1–10 tầng khác nhau.');
    const state=profile53(saved.pve53),rows=towerRowsV20(),max=towerMaxV20(rows,state),bag={...saved.bag},rewards={};
    if(storageUse81('cards')>=storageCapacity81('cards')||storageUse81('bag')>=storageCapacity81('bag'))throw Error('Kho võ hiệp hoặc túi đồ đã đầy.');
    const selected=ids.map(id=>{const i=rows.findIndex(m=>Number(m.id)===Number(id));if(i<0)throw Error('Tầng không hợp lệ.');const stage=rows[i],reason=towerReasonV20(stage,i,max,state);if(reason)throw Error(stage.name+': '+reason);return stage;});
    const energy=selected.reduce((n,m)=>n+m.energy,0);if(state.energy<energy)throw Error('Không đủ thể lực.');
    const oldLevel=level53(state).level;state.energy-=energy;
    for(const m of selected){state.winsToday[m.id]=(state.winsToday[m.id]||0)+1;
      for(const {id,value} of Object.values(m.rewards||{})){if(!DB.item_base[id]||!Number.isSafeInteger(value)||value<0)throw Error('Thưởng không hợp lệ #'+id);rewards[id]={id,value:(rewards[id]?.value||0)+value};}}
    for(const {id,value} of Object.values(rewards)){
      if(id===31)state.xp+=value;else bag[id]=(bag[id]||0)+value;
      if(!Number.isSafeInteger(id===31?state.xp:bag[id]))throw Error('Số thưởng vượt giới hạn.');}
    if(bagSlots73(bag)>storageCapacity81('bag'))throw Error('Không đủ ô túi cho phần thưởng.');
    state.energy+=(level53(state).level-oldLevel)*energyPerLevel53;
    commitSweep(state,bag,selected.length,true);return rewards;
  }
  function openTowerSweepV20(){
    const state=profile53(saved.pve53),rows=towerRowsV20(),max=towerMaxV20(rows,state);
    const host=popup16('Càn quét Danh Tướng Lầu');
    if(!towerGateV20(state)){const close=btn('Đóng',()=>modal16.close(),host);messagePanel(host,'Cần VIP '+setting('requireVipBatchActivityMission',5)+' hoặc cấp '+setting('PVEBattleSaodangRequiredLevel',999),[{button:close,art:'ok_btn.png',label:'Đóng'}]);return;}
    if(!rows.some((m,i)=>!towerReasonV20(m,i,max,state))){const close=btn('Đóng',()=>modal16.close(),host);messagePanel(host,'Không có tầng đủ điều kiện càn quét.',[{button:close,art:'ok_btn.png',label:'Đóng'}]);return;}
    compactDialog(host,'message');host.replaceChildren();
    const frame=el('div',null,host);frame.className='mdh-original-message';
    const top=el('div',null,frame);top.className='mdh-message-top';el('strong','Danh Tướng Lầu',top);
    const center=el('div',null,frame);center.className='mdh-message-center';
    Object.assign(center.style,{maxHeight:'min(65dvh,520px)',overflowY:'auto'});
    const picked=new Set();let pg=0;
    const nav=el('div',null,center);Object.assign(nav.style,{display:'flex',justifyContent:'space-between',alignItems:'center',gap:'4px'});
    const back=btn('‹',()=>{pg--;draw();},nav),pageLabel=el('span','',nav),forward=btn('›',()=>{pg++;draw();},nav);
    const list=el('div',null,center);Object.assign(list.style,{display:'grid',gridTemplateColumns:'repeat(2,minmax(0,1fr))',gap:'5px',margin:'10px 0',textAlign:'left'});
    const all=btn('Chọn tầng hợp lệ trong trang',()=>{for(const m of rows.slice(pg*10,pg*10+10)){const i=rows.indexOf(m);if(picked.size<10&&!towerReasonV20(m,i,max,state))picked.add(m.id);}draw();},center);
    const note=el('div','',center);note.setAttribute('role','status');const error=el('div','',center);error.setAttribute('role','alert');error.style.color='#ffb9a4';
    const controls=el('div',null,center);controls.className='mdh-message-buttons';controls.style.marginTop='8px';
    const close=btn('Đóng',()=>modal16.close(),controls);artButton(close,generalArt+'cancle_btn.png','Đóng');
    const go=btn('Càn quét',async()=>{if(processing)return;processing=true;go.disabled=true;try{const run=()=>executeTowerV20([...picked]);const rewards=await(navigator.locks?navigator.locks.request('mdh-offline-profile',run):Promise.resolve().then(run));modal16.close();openPage('pve');const resultHost=popup16('Càn quét thành công · '+picked.size+' tầng');resultHost.classList.add('mdh-sweep-box');rewardList53(resultHost,rewards);btn('Đóng',()=>modal16.close(),resultHost);}catch(e){error.textContent=e.message;go.disabled=false;}finally{processing=false;}},controls);artButton(go,generalArt+'ok_btn.png','Càn quét');
    const bottom=el('div',null,frame);bottom.className='mdh-message-bottom';
    function update(){const n=picked.size,cost=rows.filter(m=>picked.has(m.id)).reduce((sum,m)=>sum+m.energy,0);note.textContent=n+'/10 tầng · '+cost+' thể lực · Không cần vé';go.disabled=!n||cost>state.energy;}
    function draw(){list.replaceChildren();back.disabled=pg===0;forward.disabled=(pg+1)*10>=rows.length;pageLabel.textContent=(pg+1)+'/'+Math.ceil(rows.length/10);for(const [j,m] of rows.slice(pg*10,pg*10+10).entries()){
      const reason=towerReasonV20(m,pg*10+j,max,state),label=el('label',null,list);Object.assign(label.style,{display:'flex',alignItems:'center',gap:'5px',padding:'5px',border:'1px solid #856f4f',borderRadius:'4px',fontSize:'14px',opacity:reason?'.55':'1'});
      const box=el('input',null,label);box.type='checkbox';box.checked=picked.has(m.id);box.disabled=!!reason;box.addEventListener('change',()=>{if(box.checked){if(picked.size>=10){box.checked=false;error.textContent='Chỉ chọn tối đa 10 tầng.';return;}picked.add(m.id);}else picked.delete(m.id);error.textContent='';update();});el('span',m.name+' · '+(state.stars[m.id]||0)+'★'+(reason?' · '+reason:''),label);}
      update();}
    draw();
  }
  // Restore the original XML button slot (SaodangView at x370, y23) only in Danh Tướng Lầu.
  const previousStageViewV20=renderStagesOriginal;
  renderStagesOriginal=function(host){const view=previousStageViewV20(host);if(Number(section53)===4003){const right=view?.node('RightPart');if(right){const b=placeDev(imageButtonDev(right,'Càn quét Danh Tướng Lầu',sweepArt+'btn_hero_saodang.png',openTowerSweepV20),370,23,85,86);b.style.zIndex='8';b.setAttribute('aria-label','Càn quét Danh Tướng Lầu');if(!towerGateV20(profile53(saved.pve53)))b.style.opacity='.55';}}return view;};

  window.mdhSweepStageButton=function(list,stage,state,x,y){
    if(!visible(stage,state))return;
    const q=quote(stage,state);
    if(!q.remaining)return;
    const b=placeDev(imageButtonDev(list,'Càn quét',stageArt53+(q.reason?'btn_saodng_disable.png':'btn_saodang.png'),event=>{event.stopPropagation();openSweep(stage);}),x+470,y+54,98,92);
    b.classList.add('mdh-sweep-stage-art');
    b.style.zIndex='8';b.setAttribute('aria-label','Càn quét '+stage.name);b.title=q.reason||'Càn quét';
  };
  const css=el('style',null,document.head);css.textContent=`.modal16:has(.mdh-compact-pause){height:auto!important;min-height:0!important;max-height:calc(100dvh - 26px)!important;width:min(380px,90vw)!important}.modal16:has(.mdh-compact-pause) .modalHead16 button{display:none!important}.modal16 .mdh-compact-pause{height:auto!important;min-height:0!important;flex:0 0 auto!important;display:flex;justify-content:center;gap:14px;padding:20px!important}.mdh-compact-pause button{min-width:105px}.mdh-battle-speed .mdh-battle-button-label{font-weight:bold;white-space:nowrap}.modal16:has(.mdh-sweep-box){height:auto!important;min-height:0!important;max-height:90dvh!important}.mdh-sweep-box{height:auto!important;min-height:0!important;flex:0 1 auto!important;overflow:auto!important}.mdh-sweep-box input[type=range]{width:100%}.mdh-sweep-box small{display:block;line-height:1.5}
.mdh-sweep-stage-art{padding:0!important;background:transparent!important;border:0!important;box-shadow:none!important}.mdh-sweep-stage-art img{object-fit:contain!important;width:100%!important;height:100%!important}
body.player-xml-active dialog:has(.mdh-sweep-box){width:min(430px,92vw)!important;max-width:92vw!important;max-height:90dvh!important;overflow:auto!important;height:auto!important;min-height:0!important;border:2px solid #bca16c!important;border-radius:12px!important;background:#2d241b!important}
body.player-xml-active .mdh-sweep-box{background:linear-gradient(180deg,#3f3223,#201d19)!important;padding:16px!important;color:#fff0cb;display:grid;gap:12px;box-sizing:border-box}
.mdh-sweep-box p{margin:0;line-height:1.45}.mdh-sweep-quota{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}.mdh-sweep-quota>div{background:#161c19;border:1px solid #88744c;border-radius:8px;padding:10px;text-align:center}.mdh-sweep-quota strong{display:block;margin-top:4px;color:#f5d58e;font-size:18px}.mdh-sweep-picker{background:#1b201b;border:1px solid #88744c;padding:12px;border-radius:8px;text-align:center;display:grid;gap:10px}.mdh-sweep-stepper{display:grid;grid-template-columns:46px 1fr 46px;align-items:center;gap:8px}.mdh-sweep-stepper strong{font-size:23px;color:#ffe5a3}.mdh-sweep-box .mdh-sweep-stepper button,.mdh-sweep-box .mdh-sweep-confirm{border:1px solid #c7ad6c!important;border-radius:8px!important;background:linear-gradient(#527733,#284218)!important;color:#fff8da!important;font-weight:bold;min-height:42px;padding:8px}.mdh-sweep-stepper button:disabled{opacity:.4}.mdh-sweep-box input[type=range]{padding:0;accent-color:#d4ad58}.mdh-sweep-cost{text-align:center;padding:10px;border-block:1px solid #756347;color:#f6d792}.mdh-sweep-box>small{font-size:12px;color:#d8cbb3}.mdh-sweep-box .mdh-sweep-confirm{width:100%;font-size:17px}
`;
})();
