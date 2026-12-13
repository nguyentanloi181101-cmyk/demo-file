'use strict';

const nativeFeatureViews={
  mdhRelicWearOriginal:renderMdhRelicWear20261205,
  home:renderOriginalHome, mdhNewbieR1:mdhNewbieViewR1, mdhEventOnlineV32:host=>mdhEventOnlineRefV32(host), mdhEventLegacyOnlineV32:host=>mdhEventRulesV32(host,'checkin'), mdhEventFreeV32:host=>mdhEventFreeV32(host), mdhAltarRankRefV32:host=>mdhAltarRankRefV32(host), mdhEventExchangeV32:host=>mdhEventRulesV32(host,'exchange'), mdhEventPotV32:host=>mdhEventRefPreviewV32(host,true), mdhEventTreasureV32:host=>mdhEventRefPreviewV32(host,false), partnerPickerOriginal:renderPartnerPickerOriginal, heroDemoOriginal:renderOriginalHeroDemo, heroManageDev:renderHeroManagerOriginal, growthSelectDev:host=>renderRosterOriginal(host,true),
  ...Object.fromEntries(Object.entries({pickStarDev:"martial96",pickTrainingDev:"heroTrainingNative",pickAdvanceDev:"advance92",pickSkillDev:"heroSkillNative",pickAwakeDev:"heroAwakeNative",pickInternalDev:"heroPracticeNative"}).map(([key,mode])=>[key,host=>renderRosterOriginal(host,mode)])), bag:renderBagXmlOriginal, formation87:renderOriginalFormation,
  heroes:renderRosterOriginal, roster74:renderRosterOriginal, heroInfoNative:renderHeroInfoOriginal,
  jiangHuJiNative:renderNovelOriginal,
  heroBook99:host=>renderBookOriginal(host,'heroBook99'),
  itemBook101:host=>renderBookOriginal(host,'itemBook101'),
  relicBookDev:host=>renderBookOriginal(host,'relicBookDev'), summon:renderSummonOriginal,
  equipment88:renderEquipmentOriginal, shop14:renderShopXmlOriginal, pve:host=>mdhAltarScreenRefV32(host), quest14:renderDailyXmlOriginal, daily72:renderDailyXmlOriginal, activities54:renderEncounterOriginal,
  relic:host=>renderAccessoryXmlOriginal(host,'treasure'), pet:host=>renderAccessoryXmlOriginal(host,'beast'), pet14:renderPetOriginal, petProfile94:renderPetOriginal,
  shards74:host=>renderPiecesOriginal(host,true), shards82:host=>renderPiecesOriginal(host,false), setup54:renderSettingsOriginal, renameV22:renderRenameV22,
  ...supplementFeatureViews,
  exchangeEventsNative:host=>drawOfflineSupplement(host,'exchangeEventsNative'),
  mystery73:host=>drawOfflineSupplement(host,'mystery73'),
  gift54:renderOfflineGift,
  mail54:host=>drawOfflineRewardWindow(host,'mail54'),
  achievement104:host=>drawOfflineRewardWindow(host,'achievement104'),
  vipWeekDev:drawVipWeekOffline,
  soulShopDev:drawSoulShopOffline,
  weekly54:drawWeeklyRewardOffline
};
const playerScreens = new Set([...Object.keys(nativeFeatureViews),'mail54','friends54',...Object.keys(nativeWindows)]);
let usePlayerXmlDev = true;
const xmlBlueprints = new Map();
let mountedPlayerLayers = [];
let bagModeDev = 'items';
let menuPageDev = 0;
let playerHeaderDev;

function playerXml(name, host, options = {}) {
  if (!xmlBlueprints.has(name)) xmlBlueprints.set(name, xmlNodes19(name));
  const roots=xmlBlueprints.get(name);
  const root=options.root?roots.findIndex(node=>node.id===options.root):0;
  const visible=node=>node.getAttribute('src')==='png/ui/windows/HomeWindow/corner_base.png'?
    false:options.visible?.(node);
  const view = renderPlayerXml(name, host, root, '', {...options, visible, roots});
  if (!view) throw new Error('Không tìm thấy bố cục ' + name);
  if(options.tracked!==false)mountedPlayerLayers.push(view);
  view.node = id => view.layer.querySelector('[data-xml-id="' + id + '"]');
  // MDH-V20-PVE-BACK-HOME: bind the two actual XML back buttons, not history54.
  if(name==='BattleMainWindow'||name==='WeeklyActivityBattleWindow'){
    const back=view.node('BackButton');
    if(back?.matches('button[data-xml-callback="OnGoBackButtonPressed"]')){
      back.onclick=event=>{
        event.preventDefault();event.stopPropagation();
        section53=mission53=null;openPage('home');
      };
    }
  }
  return view;
}

function routeButtonDev(label, key) {
  return {label, action:() => openPage(key)};
}

// MDH_V20_STORAGE_CARDS_UI: only the hero-storage confirmation, original transaction unchanged.
const mdhV20StorageDialogBefore=storageDialog81;
storageDialog81=function(kind){
  if(kind!=='cards')return mdhV20StorageDialogBefore(kind);
  const quote=storageQuote81(kind),title='Mở rộng kho Võ Hiệp';
  const usage='Đang dùng '+f12(storageUse81(kind))+' / '+f12(quote.capacity)+' ô';
  if(quote.done)return nativeNotice(title,usage+'\nĐã mở rộng tối đa.');
  const detail=usage+'\nMở thêm '+quote.extra+' ô → '+f12(quote.capacity+quote.extra)+' ô\nChi phí: '+f12(quote.cost)+' Vàng';
  if((saved.bag[21]||0)<quote.cost)return nativeNotice(title,detail+'\nKhông đủ Vàng.');
  const uid=typeof gameCloud==='undefined'?null:gameCloud.uid?.();
  return nativeNotice(title,detail,()=>{
    try{
      if(uid!==(typeof gameCloud==='undefined'?null:gameCloud.uid?.()))throw Error('Tài khoản đã đổi.');
      const capacity=expandStorage81(kind,quote.level,quote.cost);
      const parent=pane.querySelector('[data-storage81="'+kind+'"]');
      if(parent)parent.textContent=storageSpecs81[kind].label+' '+storageUse81(kind)+' / '+capacity;
      if(typeof repaintPlayerHeader==='function')repaintPlayerHeader();
      nativeNotice(title,'Đã mở rộng lên '+f12(capacity)+' ô.');
    }catch(error){nativeNotice(title,error.message);}
  });
};

function bindXmlDev(entries) {
  return node => entries[node.id] || entries[node.getAttribute('onClick')];
}

function imageButtonDev(host, label, path, action) {
  const button = btn('', action, host);
  button.className = 'player-art-button';
  button.setAttribute('aria-label', label);
  button.title = label;
  if (path) {
    const image = image16(path, button);
    image.loading = 'eager';
  }
  return button;
}

function placeDev(node, left, top, width, height) {
  Object.assign(node.style, {
    left:left+'px', top:top+'px', width:width+'px', height:height+'px'
  });
  return node;
}

function repaintPlayerHeader() {
  if (!playerHeaderDev?.layer.isConnected) return;
  const state = headerState55();
  const values = {
    UserLevel:'Cấp ' + level53(state).level,
    UserName:mdhPlayerNameDisplayV22(),
    SilverAmountTxt:f12(saved.bag[1] || 0),
    SoulAmountTxt:f12(saved.bag[11] || 0),
    YuanBaoAmountTxt:f12(saved.bag[21] || 0),
    EnergyStatusTxt:state.energy + '/' + energyCap53
  };
  for (const [id,value] of Object.entries(values)) {
    const label = playerHeaderDev.node(id);
    if (label) label.textContent = value;
  }
  const lv=level53(state),next=levelRows53.find(row=>row.level>lv.level);const ratio=next?Math.max(0,Math.min(1,(state.xp-lv.xp)/(next.xp-lv.xp))):1;
  const bar=playerHeaderDev.node('ExpProgressBar');if(bar){bar.hidden=false;const length=Math.round(596*ratio);const nodes=['LeftPart','CenterPart','RightPart'].map(id=>playerHeaderDev.node(id));
  const widths=length<12?[length,0,0]:[7,length-12,5],lefts=[0,7,Math.max(0,length-5)];
  // V22R2: align the fill with the painted track in the current header artwork (640 px logical coordinates).
  Object.assign(bar.style,{left:'22px',top:'44px',width:'596px',height:'11px',overflow:'hidden',transform:'none',pointerEvents:'none'});nodes.forEach((n,i)=>{if(n){n.hidden=widths[i]<=0;Object.assign(n.style,{left:lefts[i]+'px',top:'0px',width:widths[i]+'px',height:'11px',objectFit:'fill',maxWidth:'none',maxHeight:'none',margin:'0',padding:'0',border:'0',transform:'none'});}});bar.setAttribute('role','progressbar');bar.setAttribute('aria-valuenow',String(Math.floor(ratio*100)));bar.setAttribute('aria-valuemin','0');bar.setAttribute('aria-valuemax','100');}
  const vip=playerHeaderDev.node('VIPLevelIcon');if(vip){const n=typeof activeVipOffline==='function'?Number(activeVipOffline()):0;vip.hidden=!(n>=1&&n<=18);if(!vip.hidden){const path='png/arena/v'+n+'.png';if(vip.getAttribute('src')!==path)vip.src=path;vip.alt='VIP '+n;vip.title='VIP '+n;}}
  const energy = playerHeaderDev.node('EnergyStatus');
  if (energy) {
    energy.setAttribute('aria-label', 'Thể lực ' + values.EnergyStatusTxt);
    const fill=energy.querySelector('[data-mdh-energy-fill]');if(fill)fill.style.clipPath='inset(0 '+(100-100*Math.max(0,Math.min(1,state.energy/energyCap53)))+'% 0 0)';
  }
  const label = playerHeaderDev.node('EnergyValue');
  if (label) label.textContent = values.EnergyStatusTxt;
  if(typeof mdhTeamRating20261205==='function'){try{const n=playerHeaderDev.node('FightingNum');if(n)mdhRatingDigits20261205(n,mdhTeamRating20261205(),9999999,116);}catch(error){console.warn('MDH rating:',error.message);}}
}

function renderPlayerHeader(host) {
  const hidden = new Set(['PKTitleIcon','ArenaTitle','PKEnergyAmountTxt','PKIcon',
    'EnergyRestoreStatus']);
  const fields = {
    UserName:mdhPlayerNameDisplayV22(), UserLevel:'Cấp '+daily72Level(),
    SilverAmountTxt:f12(saved.bag[1] || 0), SoulAmountTxt:f12(saved.bag[11] || 0),
    YuanBaoAmountTxt:f12(saved.bag[21] || 0)
  };
  const header = playerXml('Header', host, {
    visible:node=>hidden.has(node.id)?false:undefined,
    text:node=>fields[node.id]??''
  });
  const energy = header.node('EnergyStatus');
  if (energy) {
    // Original Header.xml uses a separate fill texture and a mask. The mask is not a visible image.
    for(const id of ['FilterView','CurrentEnergyTxt','BuyEnergyButton']){const node=energy.querySelector('[data-xml-id="'+id+'"]');if(node)node.style.display='none';}
    const fill=nativeArt(energy,'png/ui/modules/Header/energy_status_filter.png',5.5,4,158,18);fill.dataset.mdhEnergyFill='1';Object.assign(fill.style,{zIndex:'2',objectFit:'fill',pointerEvents:'none'});
    const buy=btn('',showBuyEnergy84,energy);buy.className='player-energy-hit';buy.setAttribute('aria-label','Mua thể lực');Object.assign(buy.style,{background:'transparent',border:'0',boxShadow:'none',padding:'0',zIndex:'4'});
    const label = el('span',null,energy);label.dataset.xmlId = 'EnergyValue';label.className = 'player-energy';Object.assign(label.style,{zIndex:'3',fontWeight:'bold',textShadow:'0 1px 2px #000,1px 0 #000,-1px 0 #000',pointerEvents:'none'});
  }
  playerHeaderDev = header;
  repaintPlayerHeader();
}

function updateEncounterDockBadge(counts=encounterActionCounts()){
  const badge=pane.querySelector('.player-dock .encounter-count');
  if(!badge)return;
  const total=counts[2]+counts[4]+counts[6];
  badge.hidden=!total;
  badge.textContent=String(total);
}

function renderPlayerDock(host,key=page) {
  const bindings = {
    Home:routeButtonDev('Đại sảnh','home'), Heros:routeButtonDev('Võ hiệp','heroManageDev'),
    CallHero:routeButtonDev('Chiêu mộ','summon'), Activity:routeButtonDev('Kỳ ngộ','activities54'),
    Shop:routeButtonDev('Cửa hàng','shop14'), Alliance:routeButtonDev('Bang hội','guild14'),
    Config:routeButtonDev('Cài đặt','setup54')
  };
  const dock=playerXml('Dock',host,{
    bind:bindXmlDev(bindings),
    visible:node=>{
      const assigned = ({home:'Home',heroManageDev:'Heros',heroes:'Heros',heroBook99:'Heros',roster74:'Heros',formation87:'Heros',summon:'CallHero',activities54:'Activity',shop14:'Shop',guild14:'Alliance'})[key] || (/^(pick|growthSelect|heroInfo|heroTraining|heroSkill|heroAwake|heroPractice|swallow|martial|advance)/.test(key)?'Heros':undefined);
      if (node.id==='HomeSelected') return assigned==='Home';
      if (node.id==='HomeUnselected') return assigned!=='Home';
      if (node.id==='HomeUnselected'||node.id==='HeroActionsView'||node.id==='NewFriendMsgIcon'||node.id.startsWith('Config')) return false;
      if (/Unselected$/i.test(node.id)) return node.id.toLowerCase()!==String(assigned).toLowerCase()+'unselected';
      if (/Selected$/i.test(node.id)) return node.id.toLowerCase()===String(assigned).toLowerCase()+'selected';
      if (/RedPointView$/i.test(node.id)) return node.id==='ActivityRedPointView';
    }
  });
  const activity=dock.node('ActivityRedPointView');
  if(activity){
    const badge=nativeLabel(activity,'',74,0,31,26,18);
    badge.classList.add('encounter-count');
    updateEncounterDockBadge();
  }
}

function openHomeHeroDev(index){const serial=readFormation87().slots[index],row=heroRecord87(serial);if(row)showOriginalHero(G12.card_base[row[0]],row[5],serial);else openPage('formation87');}

// V32-EVENT-HOME: UI only; reuse the existing validated event transactions.
const mdhEventOriginalIconsV32={'Quà Free':'qua_free.png','Quà Online':'load_activity_btn.png','Đổi':'exchange_activity_btn.png','Đập Rượu':'hitPot_activity_btn.png','Rút Thẻ':'luckDarw_activity_btn.png'};
const mdhEventHomeEntriesV32=[
 ['Quà Free','png/ui/windows/OpenServiceActivitysWindow/FirstPay/reward_icon.png','mdhEventFreeV32'],
 ['Quà Online','png/ui/windows/ActivitysWindow/LevelRewards/reach_icon.png','mdhEventOnlineV32'],
 ['Đổi','png/ui/windows/ActivitysWindow/activity_2.png','mdhEventExchangeV32'],
 ['Đập Rượu','png/ui/windows/HitPotWindow/hammer_icon.png','mdhEventPotV32'],
 ['Rút Thẻ','png/ui/windows/TreasureHuntWindow/treasure_preview.png','mdhEventTreasureV32'],
];
function mdhEventHomeOpenV32(){
 if(document.querySelector('dialog[data-mdh-event-v32]'))return;
 const dialog=document.createElement('dialog');dialog.dataset.mdhEventV32='1';dialog.setAttribute('aria-label','Sự kiện');
 const width=Math.max(240,Math.min(pane.getBoundingClientRect().width||640,640));
 Object.assign(dialog.style,{width:width+'px',maxWidth:'100vw',maxHeight:'90dvh',padding:'0',border:'0',margin:'auto',background:'transparent',color:'#fff2bd',overflow:'auto',boxShadow:'none'});
 const shade=document.createElement('style');shade.textContent='dialog[data-mdh-event-v32]::backdrop{background:rgba(0,0,0,.62)}';dialog.append(shade);
 const panel=document.createElement('div');Object.assign(panel.style,{position:'relative',padding:'3% 2% 4%',background:'#0c0b08 url("png/ui/windows/MessageLayer/activity_button_view_background.png") center/100% 100% no-repeat',borderTop:'2px solid #d5c19b',borderBottom:'2px solid #d5c19b',textAlign:'center'});dialog.append(panel);
 const title=document.createElement('div');title.textContent='Sự kiện';Object.assign(title.style,{fontWeight:'bold',fontSize:'clamp(19px, 5vw, 30px)',color:'#fce777',textShadow:'0 2px 2px #000',background:'linear-gradient(90deg,transparent,#807021,transparent)',margin:'0 12% 3%'});panel.append(title);
 const close=document.createElement('button');close.type='button';close.textContent='×';close.setAttribute('aria-label','Đóng sự kiện');Object.assign(close.style,{position:'absolute',right:'2%',top:'2%',background:'transparent',border:'0',color:'#fff',fontSize:'24px',padding:'0 5px'});close.onclick=()=>dialog.close();panel.append(close);
 const grid=document.createElement('div');Object.assign(grid.style,{display:'grid',gridTemplateColumns:'repeat(5,minmax(0,1fr))',gap:'6px 2px'});panel.append(grid);
 reloadOfflineConfig();
 for(const [label,art,route,note] of mdhEventHomeEntriesV32){
  const b=document.createElement('button');b.type='button';b.setAttribute('aria-label',label+(note?' — chưa mở':''));Object.assign(b.style,{position:'relative',display:'flex',flexDirection:'column',alignItems:'center',justifyContent:'flex-start',minWidth:'0',padding:'2px',border:'0',background:'transparent',color:'#ffe6a0',fontSize:'clamp(11px,2.7vw,19px)',fontWeight:'bold',lineHeight:'1.15',textShadow:'0 2px 2px #000'});
  const img=document.createElement('img');img.alt='';Object.assign(img.style,{width:'85%',aspectRatio:'1',objectFit:'contain',pointerEvents:'none'});const original=mdhEventOriginalIconsV32[label];let fallback=!original;img.onerror=()=>{if(!fallback){fallback=true;img.src=art;}else img.style.visibility='hidden';};img.src=original?'png/ui/windows/HomeWindow/'+original:art;b.append(img);
  // MDH_ICON_MAP_R1: original event PNG already includes its label.
  const mode=route==='mdhEventOnlineV32'?'checkin':route==='mdhEventExchangeV32'?'exchange':null;
  const state=mdhEventReadLiveV32();const check=mdhCheckinReadV32();const count=route==='mdhEventOnlineV32'&&!mdhCheckinActiveAdminV32()?Math.max(0,check.days.length-check.claimed.length):mode?validOfflineRules(mode).filter(r=>!offlineQuote(r).reason).length:route==='mdhEventFreeV32'?Number(state.free<10&&!mdhEventFreeWaitV32(state)):route==='mdhEventPotV32'?8-state.hammerUsed+state.bought:route==='mdhEventTreasureV32'?5-state.dig:0;
  if(count){const badge=document.createElement('span');badge.textContent=String(count);Object.assign(badge.style,{position:'absolute',right:'2%',top:'0',background:'#ba3925',color:'white',border:'1px solid #fff',borderRadius:'20px',padding:'1px 5px',fontSize:'12px'});b.append(badge);}
  if(note)b.title=note;
  b.onclick=()=>{dialog.close();if(route)openPage(route);else nativeNotice(label,note+' Không có giao dịch nào được thực hiện.');};grid.append(b);
 }
 dialog.addEventListener('click',e=>{if(e.target===dialog)dialog.close();});dialog.addEventListener('close',()=>dialog.remove(),{once:true});document.body.append(dialog);dialog.showModal();
}
function mdhEventRulesV32(host,mode){
 reloadOfflineConfig();const online=mode==='checkin',key=online?'mdhEventOnlineV32':'mdhEventExchangeV32';
 const v=supplementWindow(host,'ExchangeGoodsWindow',{header:true,hide:['CheckBuyNumView','BottomItemPanel','BottomEquipPanel','CheckExchangeNumView','RewardListView','Title'],words:{DescriptionInfo:online?'Quà Online':'Đổi Thưởng'},controls:{BackButton:routeButtonDev('Trở về','home')}});v.wantsDock=true;
 const root=v.layer;
 if(online){const bg=nativeArt(root,'png/ui/windows/MessageLayer/continious_login_background.png',16,244,608,552);if(bg)bg.style.pointerEvents='none';}
 const headline=nativeLabel(root,online?'Đăng nhập nhận quà':'Đổi vật phẩm sự kiện',35,252,570,38,25);headline.style.color=online?'#77e7df':'#ffe3a0';
 const area=placeDev(el('div',null,root),38,300,564,480);Object.assign(area.style,{position:'absolute',overflowY:'auto',overflowX:'hidden',touchAction:'pan-y',overscrollBehavior:'contain',display:'flex',flexDirection:'column',gap:'6px',padding:'3px',boxSizing:'border-box'});area.tabIndex=0;
 const rules=validOfflineRules(mode).filter(r=>!online||!r.id.startsWith('event-online-'));if(!rules.length){const n=el('div',gameOfflineConfigError||'Chưa có sự kiện được cấu hình.',area);Object.assign(n.style,{padding:'18px',background:'#302719dd',textAlign:'center',fontSize:'21px'});return v;}
 const formatTime=s=>new Date(s).toLocaleDateString('vi-VN',{timeZone:'Asia/Ho_Chi_Minh'});
 const tile=(parent,item,cost)=>{const box=el('div',null,parent);Object.assign(box.style,{position:'relative',flex:'0 0 73px',height:'77px',background:'#453a2c url("png/ui/frames/item_bg.png") center/100% 100% no-repeat',border:'1px solid #a99472',borderRadius:'5px',overflow:'hidden'});const art=ITEMICONS[item.id];if(art){const im=el('img',null,box);im.src=art;im.alt=DB.item_base[item.id]?.name||'';Object.assign(im.style,{width:'100%',height:'100%',objectFit:'contain'});}const n=el('span',cost?f12(saved.bag[item.id]||0)+'/'+f12(item.amount):'×'+f12(item.amount),box);Object.assign(n.style,{position:'absolute',bottom:'0',left:'0',right:'0',textAlign:'center',fontSize:'16px',fontWeight:'bold',color:cost&&(saved.bag[item.id]||0)<item.amount?'#ff6c57':'#fff',background:'#0006'});box.title=DB.item_base[item.id]?.name||'';};
 for(const rule of rules){const quote=offlineQuote(rule),row=el('section',null,area);Object.assign(row.style,{flex:'0 0 auto',padding:'6px',border:'2px solid #b5a568',borderRadius:'5px',background:online?'linear-gradient(#b58b40,#58401f)':'linear-gradient(#79a94b,#234e2b)',color:'#fff',fontSize:'19px'});
  const name=el('div',rule.name,row);name.style.fontWeight='bold';
  if(rule.start||rule.end){const date=el('div',[rule.start?formatTime(rule.start):'',rule.end?formatTime(rule.end):''].filter(Boolean).join(' – '),row);Object.assign(date.style,{fontSize:'16px',color:'#c0fbf3'});}
  const line=el('div',null,row);Object.assign(line.style,{display:'flex',alignItems:'center',gap:'5px',marginTop:'5px'});
  const items=el('div',null,line);Object.assign(items.style,{flex:'1',minWidth:'0',display:'flex',flexWrap:'wrap',gap:'4px'});
  for(const item of rule.cost)tile(items,item,true);
  if(rule.cost.length){const arrow=el('span','→',items);arrow.style.alignSelf='center';}
  if(rule.outcomes.length===1){for(const item of rule.outcomes[0].items)tile(items,item,false);}else el('span','Xem các phần thưởng và tỷ lệ',items);
  const action=el('button',online?'Nhận':'Đổi',line);action.type='button';action.disabled=Boolean(quote.reason);Object.assign(action.style,{flex:'0 0 90px',height:'63px',background:'#458d35 url("png/ui/generalButtons/green_empty_btn.png") center/100% 100% no-repeat',color:'#fff',fontSize:'22px',border:'1px solid #6e6843',borderRadius:'8px',opacity:quote.reason?'.65':'1'});action.onclick=()=>openOfflineRule(rule,()=>openPage(key));
  if(quote.reason){const status=el('div',quote.reason,row);Object.assign(status.style,{fontSize:'16px',color:'#ffedac',marginTop:'3px'});}
 }
 return v;
}
function mdhEventPreviewV32(host,pot){
 const v=supplementWindow(host,pot?'HitPotWindow':'TreasureHuntWindow',{header:true,hide:pot?['RuleInfoView','ParticleFX']:['OneDigCostView','TenDigCostView','CountDown'],words:pot?{Timelabel:'Chưa có lịch sự kiện',Countlabel:'—',hintlabel:'Búa'}:{DescriptionInfo:'Rút Thưởng',FreeHint:'Chưa mở'},controls:{BackButton:routeButtonDev('Trở về','home'),...(pot?{RuleButton:{label:'Quy tắc',action:()=>nativeNotice('Đập Rượu','Chưa có bảng hũ, búa, tỷ lệ và phần thưởng.')}}:{PreviewButton:{label:'Bảo vật',action:()=>nativeNotice('Rút Thưởng','Chưa có bảng phần thưởng được xác nhận.')}})}});v.wantsDock=true;
 for(const b of v.layer.querySelectorAll('button'))if(!['BackButton','RuleButton','PreviewButton'].includes(b.dataset.xmlId)){b.disabled=true;b.setAttribute('aria-disabled','true');}
 const n=nativeLabel(v.layer,pot?'Chưa có dữ liệu hũ rượu và phần thưởng.':'Chưa có cấu hình lượt đào và phần thưởng.',50,390,540,95,24);Object.assign(n.style,{background:'#000a',borderRadius:'8px',whiteSpace:'normal',color:'#ffe6a0'});
 return v;
}

// V32 reference screens. No screenshot reward is granted without an approved rule.
const mdhOnlineDayFieldV32='mdhEventOnlineDaysV32';
const mdhOnlineRulePatternV32=/^event-online-([a-z0-9_-]+)-d([1-7])$/;
function mdhOnlineDayKeyV32(now=Date.now()){return new Date(now+2*3600000).toISOString().slice(0,10);}
function mdhOnlineCleanV32(raw){
 if(!raw||typeof raw!=='object'||Array.isArray(raw)||Object.keys(raw).length>200)throw Error('Lịch đăng nhập sự kiện không hợp lệ.');
 const result={};for(const [key,dates] of Object.entries(raw)){
  if(!/^[a-z0-9_-]{1,40}\|\d{4}-\d{2}-\d{2}T[^|]+\|\d{4}-\d{2}-\d{2}T[^|]+$/.test(key)||!Array.isArray(dates)||dates.length>7||new Set(dates).size!==dates.length||dates.some(x=>typeof x!=='string'||!/^\d{4}-\d{2}-\d{2}$/.test(x)))throw Error('Lịch đăng nhập sự kiện không hợp lệ.');
  result[key]=dates.slice().sort();
 }return result;
}
keepField74(mdhOnlineDayFieldV32,mdhOnlineCleanV32);
function mdhOnlineGroupsV32(){
 const groups=new Map();for(const r of validOfflineRules('checkin')){
  const m=mdhOnlineRulePatternV32.exec(r.id);if(!m||!r.start||!r.end||r.total!==1||r.daily!==1||r.cost.length||r.outcomes.length!==1)continue;
  if(!groups.has(m[1]))groups.set(m[1],[]);groups.get(m[1]).push({r,n:Number(m[2])});
 }
 return [...groups].flatMap(([id,rows])=>{
  const {start,end}=rows[0].r;
  if(rows.length!==7||new Set(rows.map(x=>x.n)).size!==7||!rows.every(x=>x.r.start===start&&x.r.end===end)||Date.parse(end)-Date.parse(start)>7*86400000||Date.parse(end)-Date.parse(start)<6*86400000)return [];
  return [{key:id+'|'+start+'|'+end,start,end,rows:rows.sort((a,b)=>a.n-b.n)}];
 });
}
const mdhOnlineQuotePreviousV32=offlineQuote;
offlineQuote=function(rule,now=Date.now()){
 const quote=mdhOnlineQuotePreviousV32(rule,now);if(!rule.id.startsWith('event-online-'))return quote;
 const group=mdhOnlineGroupsV32().find(g=>g.rows.some(x=>x.r.id===rule.id));
 const n=group?.rows.find(x=>x.r.id===rule.id)?.n;
 if(!group)return {...quote,reason:'Thiếu bộ 7 mốc đăng nhập hợp lệ.'};
 if(quote.total>=1)return {...quote,reason:'Đã nhận'};
 if(quote.reason)return quote;
 if(!gameCloud.uid?.()||profileWriteBlocked55)return {...quote,reason:'Cần đăng nhập.'};
 const count=saved[mdhOnlineDayFieldV32]?.[group.key]?.length||0;
 return count<n?{...quote,reason:'Chưa đủ '+n+' ngày'}:quote;
};
// V32: recurring seven-day check-in, 05:00 Vietnam. Preserve separately configured Admin campaigns.
const mdhCheckinDefaultFieldV32='mdhEventCheckinDailyV32';
const mdhCheckinRewardsV32=[[[11,100000],[61,3000],[2015,2],[5006,3],[69010,5]],[[1,100000],[61,3000],[2015,2],[5006,3],[69010,5]],[[1,100000],[61,3000],[2015,5],[5006,3],[69010,5]],[[61,3000],[2015,5],[5006,3],[50260,5],[69010,5]],[[1,100000],[61,3000],[2015,2],[5006,3],[69010,5]],[[61,3000],[2015,2],[5006,3],[50036,1],[69010,5]],[[2015,2],[5004,20],[50105,5],[50212,5],[50260,15]]];
function mdhCheckinWeekV32(now=Date.now()){const d=new Date(mdhOnlineDayKeyV32(now)+'T00:00:00Z');d.setUTCDate(d.getUTCDate()-(d.getUTCDay()+6)%7);return d.toISOString().slice(0,10);}
function mdhCheckinCleanV32(v){const date=x=>typeof x==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(x);if(!v||!date(v.week)||!Array.isArray(v.days)||v.days.length>7||new Set(v.days).size!==v.days.length||v.days.some(x=>!date(x)||mdhCheckinWeekV32(Date.parse(x+'T05:00:00+07:00'))!==v.week)||!Array.isArray(v.claimed)||new Set(v.claimed).size!==v.claimed.length||v.claimed.some(x=>!Number.isInteger(x)||x<1||x>v.days.length))throw Error('Dữ liệu điểm danh không hợp lệ.');return {week:v.week,days:v.days.slice().sort(),claimed:v.claimed.slice().sort((a,b)=>a-b)};}
keepField74(mdhCheckinDefaultFieldV32,mdhCheckinCleanV32);
function mdhCheckinReadV32(now=Date.now()){const week=mdhCheckinWeekV32(now),old=saved[mdhCheckinDefaultFieldV32];return old&&old.week>=week?mdhCheckinCleanV32(old):{week,days:[],claimed:[]};}
function mdhCheckinActiveAdminV32(now=Date.now()){return mdhOnlineGroupsV32().find(g=>now>=Date.parse(g.start)&&now<Date.parse(g.end));}
function mdhCheckinAssertLocalV32(){const local=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;if(local&&JSON.stringify(local[mdhCheckinDefaultFieldV32]||null)!==JSON.stringify(saved[mdhCheckinDefaultFieldV32]||null))throw Error('Hồ sơ điểm danh đã đổi ở tab khác. Tải lại game.');}
function mdhCheckinRecordV32(now){mdhCheckinAssertLocalV32();const state=mdhCheckinReadV32(now),day=mdhOnlineDayKeyV32(now);if(state.week!==mdhCheckinWeekV32(now)||state.days.includes(day))return false;state.days.push(day);mdhV10Commit({[mdhCheckinDefaultFieldV32]:mdhCheckinCleanV32(state)});return true;}
async function mdhCheckinClaimV32(n,week){const uid=gameCloud.uid?.();if(!uid)throw Error('Cần đăng nhập.');return mdhV10Locked(()=>{if(profileWriteBlocked55||gameCloud.uid?.()!==uid)throw Error('Hồ sơ chưa sẵn sàng.');mdhCheckinAssertLocalV32();const now=Date.now(),v=mdhCheckinReadV32(now);if(mdhCheckinActiveAdminV32(now)||week!==v.week||v.week!==mdhCheckinWeekV32(now)||!v.days.includes(mdhOnlineDayKeyV32(now))||!Number.isInteger(n)||n<1||n>v.days.length||v.claimed.includes(n))throw Error('Mốc điểm danh không còn hợp lệ.');const rewards=mdhCheckinRewardsV32[n-1];if(rewards.some(([id])=>!DB.item_base[id]))throw Error('Thiếu dữ liệu quà.');const bag=offlineRewardBag(saved.bag,rewards.map(([id,amount])=>({id,amount})));v.claimed.push(n);mdhV10Commit({bag,[mdhCheckinDefaultFieldV32]:mdhCheckinCleanV32(v)});return rewards;});}
let mdhOnlineRecordingV32=false;
async function mdhOnlineRecordV32(){
 if(mdhOnlineRecordingV32||profileWriteBlocked55||!gameCloud.uid?.()||!navigator.onLine)return false;
 const uid=gameCloud.uid();mdhOnlineRecordingV32=true;
 try{return await mdhV10Locked(()=>{
  if(profileWriteBlocked55||gameCloud.uid()!==uid)return false;
  reloadOfflineConfig();const now=Date.now(),day=mdhOnlineDayKeyV32(now),old=saved[mdhOnlineDayFieldV32]||{},next={...old};let changed=false;
  for(const g of mdhOnlineGroupsV32())if(now>=Date.parse(g.start)&&now<Date.parse(g.end)){
   const dates=next[g.key]||[];if(dates.length<7&&!dates.includes(day)){next[g.key]=[...dates,day].sort();changed=true;}
  }
  if(!changed){return !mdhCheckinActiveAdminV32(now)&&mdhCheckinRecordV32(now);}
  const persisted=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;if(persisted&&JSON.stringify(persisted[mdhOnlineDayFieldV32]||{})!==JSON.stringify(old))throw Error('Hồ sơ đã đổi, tải lại để ghi ngày.');
  mdhV10Commit({[mdhOnlineDayFieldV32]:mdhOnlineCleanV32(next)});return true;
 });}catch(e){console.warn('Quà Online V32:',e.message);return false;}finally{mdhOnlineRecordingV32=false;}
}
function mdhRefTileV32(parent,id,amount,x,y,size=78,unknown='?'){
 const bg=nativeArt(parent,'png/ui/generalBackground/reward_item_background.png',x,y,size,size);if(bg)bg.style.objectFit='fill';
 if(id&&ITEMICONS[id]){const im=nativeArt(parent,ITEMICONS[id],x+4,y+4,size-8,size-8);im.style.objectFit='contain';im.title=DB.item_base[id]?.name||String(id);}
 else nativeLabel(parent,unknown,x+3,y+4,size-6,size-26,14).style.whiteSpace='normal';
 if(amount!=null){const t=nativeLabel(parent,'×'+f12(amount),x+2,y+size-25,size-5,23,17);t.style.textAlign='right';}
}
function mdhRefTextV32(parent,text,x,y,w,h,size=20){const t=nativeLabel(parent,text,x,y,w,h,size);Object.assign(t.style,{whiteSpace:'normal',overflowWrap:'anywhere',lineHeight:'1.18',color:'#fff3dc'});return t;}
function mdhRefFrameV32(parent,x,y,w,h,bg){const n=placeDev(el('div',null,parent),x,y,w,h);Object.assign(n.style,{position:'absolute',background:bg,border:'2px solid #b59b66',borderRadius:'5px',boxSizing:'border-box'});return n;}
// V32 event transactions. Marked rewards use the player-approved 1% rate.
// Common rewards share remaining odds; pot rewards are uniform. Hammer price unchanged.
const mdhEventLiveFieldV32='mdhEventLiveV32';
const mdhEventHammerPriceV32=10;
function mdhHammerPriceV32(s,n=1){const price=10*2**s.buyRounds*n;if(!Number.isSafeInteger(price))throw Error('Giá vượt giới hạn số nguyên.');return price;}
const mdhEventPoolsLiveV32=Object.freeze({free:[[21,50],[21,2000],[4203,1],[4203,3],[4298,5],[4299,1],[50036,1],[50238,1]],pot:[[1,500],[11,500],[21,50],[4298,1],[5003,100],[5004,1]],dig:[[21,100],[4304,1],[4299,5],[50036,1],[5003,1],[4202,1],[4203,1],[4298,10],[4299,2],[21,30],[1,500],[11,500],[4304,3],[69010,1],[50238,1]]});
// Legacy rewards remain valid in already-opened pots; never use this list for new draws.
const mdhEventLegacyPotsV32=[[4298,1],[4298,5],[4298,10],[4299,1],[5003,1],[1,500],[11,500]];
// Each marked reward is exactly 1% per draw; remaining probability split equally.
const mdhEventRareKeysV32={free:new Set(['21:2000','4298:50','4299:5','50036:1','50238:1']),dig:new Set(['4304:1','4299:5','50036:1','4298:10','4299:2','4304:3','50238:1'])};
// MDH_LUCKY_FREE_R1
function mdhEventWeightsV32(kind,pool){
 if(kind==='free'){const expected=[[21,50],[21,2000],[4203,1],[4203,3],[4298,5],[4299,1],[50036,1],[50238,1]],w=[979998,979998,979998,979998,40000,40000,4,4];if(JSON.stringify(pool)!==JSON.stringify(expected))throw Error('Danh sach qua may man khong hop le.');return w.map(weight=>({weight}));}

 const rare=mdhEventRareKeysV32[kind];if(!rare)return pool.map(()=>({weight:1}));
 const isRare=([id,n])=>rare.has(id+':'+n),r=pool.filter(isRare).length,c=pool.length-r;
 if(r!==rare.size||c<1)throw Error('Danh sách tỷ lệ sự kiện không hợp lệ.');
 return pool.map(item=>({weight:isRare(item)?c:100-r}));
}
function mdhEventDayLiveV32(now=Date.now()){return new Date(now+7200000).toISOString().slice(0,10);}
function mdhEventCleanLiveV32(v){
 const i=(n,max)=>Number.isSafeInteger(n)&&n>=0&&n<=max;
 if(!v||!/^\d{4}-\d{2}-\d{2}$/.test(v.day)||!i(v.free,10)||!i(v.dig,5)||!i(v.hammerUsed,1000000)||!i(v.bought,1000000)||v.hammerUsed>8+v.bought||!Array.isArray(v.pots)||v.pots.length!==12||v.pots.some(x=>x!==null&&(!Array.isArray(x)||x.length!==2||![...mdhEventPoolsLiveV32.pot,...mdhEventLegacyPotsV32].some(y=>y[0]===x[0]&&y[1]===x[1]))))throw Error('Lịch sử sự kiện không hợp lệ.');
 if(v.buyRounds!=null&&(!Number.isSafeInteger(v.buyRounds)||v.buyRounds<0||v.buyRounds>v.bought))throw Error('Lịch sử mua búa không hợp lệ.');
 if(v.freeLastAt!=null&&(!Number.isSafeInteger(v.freeLastAt)||v.freeLastAt<0))throw Error('Thời gian nhận quà không hợp lệ.');
 return {day:v.day,free:v.free,freeLastAt:v.freeLastAt||0,dig:v.dig,hammerUsed:v.hammerUsed,bought:v.bought,buyRounds:Number.isSafeInteger(v.buyRounds)&&v.buyRounds>=0?v.buyRounds:0,pots:v.pots.map(x=>x&&x.slice())};
}
keepField74(mdhEventLiveFieldV32,mdhEventCleanLiveV32);
function mdhEventReadLiveV32(now=Date.now()){
 const day=mdhEventDayLiveV32(now),old=saved[mdhEventLiveFieldV32];
 if(old&&old.day>=day)return mdhEventCleanLiveV32(old);
 const carried=old?Math.max(0,old.bought-Math.max(0,old.hammerUsed-8)):0;
 return {day,free:0,freeLastAt:old?.freeLastAt||0,dig:0,hammerUsed:0,bought:carried,buyRounds:0,pots:Array(12).fill(null)};
}
function mdhEventFreeWaitV32(state,now=Date.now()){return state.freeLastAt?Math.max(0,state.freeLastAt+600000-now):0;}
// MDH_RUT_THE_R2: group weights, independent of number of heroes.
function mdhDigGroupsR2(cards){
 const groups=[15,16].map(grade=>[...new Set(Object.values(cards).filter(c=>Number(c.starLevel)===1&&Number(c.talent)===grade&&Number(c.breakPieceId)>0&&(c.HeroShowType===undefined||Number(c.HeroShowType)===1)).map(c=>Number(c.breakPieceId)))].sort((a,b)=>a-b));
 if(groups.some(g=>!g.length)||groups[0].some(id=>groups[1].includes(id)))throw Error('Danh mục mảnh Cam/Đỏ không hợp lệ.');
 const [cam,red]=groups;
 // MDH_DIG_ODDS_R5: weights scaled by 100; each shard=1, circled yellow=0.01.
 const common=[[21,50,2],[5003,1,1],[4202,1,1],[4203,1,1],[1,500,1],[11,500,1],[69010,1,1],[4298,1,1]];
 const rare=[4304,4299,4300,50036,50238];
 const entries=[...common.map(([id,n,w])=>({id,n,weight:100000*w})),...rare.map(id=>({id,n:1,weight:1})),...cam.map(id=>({id,n:1,weight:100})),...red.map(id=>({id,n:1,weight:100}))];
 if(!entries.every(e=>Number.isSafeInteger(e.weight)&&e.weight>0)||entries.reduce((s,e)=>s+e.weight,0)>=2**32)throw Error('Trọng số rút thẻ không hợp lệ.');
 return entries;
}

function mdhEventPoolLiveV32(kind){if(kind==='dig'){const rows=mdhDigGroupsR2(G12.card_base);if(rows.some(e=>!DB.item_base[e.id]||!ITEMICONS[e.id]))throw Error('Thiếu dữ liệu mảnh hoặc vật phẩm rút thẻ; chưa trừ lượt.');return rows.map(e=>[e.id,e.n]);}const pool=mdhEventPoolsLiveV32[kind].filter(([id])=>DB.item_base[id]&&ITEMICONS[id]);if(!pool.length)throw Error('Thiếu dữ liệu phần thưởng.');return pool;}
function mdhEventPickLiveV32(kind){if(kind==='dig'){const rows=mdhDigGroupsR2(G12.card_base);if(rows.some(e=>!DB.item_base[e.id]||!ITEMICONS[e.id]))throw Error('Thiếu dữ liệu phần thưởng; chưa trừ lượt hoặc vàng.');const e=rows[chooseOfflineOutcome(rows)];return [e.id,e.n];}const pool=mdhEventPoolLiveV32(kind);if(pool.length!==mdhEventPoolsLiveV32[kind].length)throw Error('Thiếu dữ liệu phần thưởng; chưa trừ lượt hoặc vàng.');return pool[chooseOfflineOutcome(mdhEventWeightsV32(kind,pool))].slice();}
async function mdhEventActLiveV32(kind,index,expectedDay,expectedRounds){
 return mdhV10Locked(()=>{
  if(profileWriteBlocked55)throw Error('Hồ sơ chưa được nạp an toàn.');
  const now=Date.now(),state=mdhEventReadLiveV32(now),bag={...saved.bag};
  if(state.day!==mdhEventDayLiveV32(now)||state.day!==expectedDay)throw Error('Ngày sự kiện đã đổi. Mở lại màn hình.');
  let rewards=[];
  const pay=n=>{if(!Number.isSafeInteger(bag[21])||bag[21]<n)throw Error('Không đủ Vàng.');bag[21]-=n;};
  if(kind==='free'){const local=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;if(local&&JSON.stringify(local[mdhEventLiveFieldV32]||null)!==JSON.stringify(saved[mdhEventLiveFieldV32]||null))throw Error('Hồ sơ sự kiện đã đổi ở tab khác. Tải lại game.');if(state.free>=10)throw Error('Hết lượt miễn phí.');const wait=mdhEventFreeWaitV32(state,now);if(wait>0)throw Error('Còn '+Math.ceil(wait/1000)+' giây mới nhận được quà.');state.free++;state.freeLastAt=now;rewards=[mdhEventPickLiveV32('free')];}
  else if(kind==='buy'){if(state.buyRounds!==expectedRounds)throw Error('Giá mua đã đổi, mở lại màn hình.');if(8+state.bought-state.hammerUsed>0)throw Error('Hãy dùng hết búa hiện có.');if(!Number.isInteger(index)||index<1||index>4||state.bought+index>1000000)throw Error('Chọn 1–4 búa.');pay(mdhHammerPriceV32(state,index));state.bought+=index;state.buyRounds++;}
  else if(kind==='pot'){if(!Number.isInteger(index)||index<0||index>=12||state.pots[index])throw Error('Hũ đã mở hoặc không hợp lệ.');if(8+state.bought-state.hammerUsed<=0)throw Error('Hết búa. Hãy mua thêm.');state.hammerUsed++;rewards=[mdhEventPickLiveV32('pot')];state.pots[index]=rewards[0].slice();}
  else if(kind==='refresh'){state.pots=Array(12).fill(null);}
  else if(kind==='dig'){if(state.dig>=5)throw Error('Hết lượt đào miễn phí.');state.dig++;rewards=[mdhEventPickLiveV32('dig')];}
  else if(kind==='dig10'){pay(500);rewards=Array.from({length:10},()=>mdhEventPickLiveV32('dig'));}
  else throw Error('Giao dịch không hợp lệ.');
  const nextBag=offlineRewardBag(bag,rewards.map(([id,amount])=>({id,amount})));
  mdhV10Commit({bag:nextBag,[mdhEventLiveFieldV32]:mdhEventCleanLiveV32(state)});return rewards;
 });
}
function mdhEventRewardPanelV32(title,rewards){
 // MDH-UI-20261208: reuse original ShowRewardsWindow XML and existing reward renderer.
 return nativeRewards(title,rewards.map(([id,value])=>({id,value})));
}
function mdhEventRewardsLiveV32(rewards){if(!rewards.length)return;const counts=new Map();for(const [id,n] of rewards)counts.set(id,(counts.get(id)||0)+n);mdhEventRewardPanelV32('Nhận thưởng',[...counts]);}
function mdhEventRunnerLiveV32(route,state){let busy=false;return async(kind,index,visual)=>{if(busy||page!==route)return;busy=true;try{const rewards=await mdhEventActLiveV32(kind,index,state.day,state.buyRounds);mdhV10Flush();if(kind==='pot'&&visual?.grid?.isConnected&&page===route){await mdhPotStrikeV32(visual);if(!visual.grid.isConnected)return;}if(page===route){openPage(route);mdhEventRewardsLiveV32(rewards);}}catch(e){nativeNotice('Sự kiện',e.message);}finally{busy=false;}};}
// Visual only: play after the existing inventory transaction succeeds.
async function mdhPotStrikeV32({grid,im,x,y}){
 if(!grid.isConnected||!im)return;
 const hammer=nativeArt(grid,'png/ui/windows/HitPotWindow/hammer_icon.png',x+24,y-48,104,104);
 if(!hammer)return;
 Object.assign(hammer.style,{zIndex:'30',pointerEvents:'none',transformOrigin:'72% 78%',filter:'drop-shadow(0 3px 2px #321a0c)'});
 const fragments=[];const flash=placeDev(el('div',null,grid),x+18,y+8,80,80);Object.assign(flash.style,{position:'absolute',zIndex:'29',pointerEvents:'none',borderRadius:'50%',background:'radial-gradient(circle,#fff6b9 0%,#ffbf4d88 26%,transparent 67%)',opacity:'0'});
 try{
  if(typeof hammer.animate!=='function'){await new Promise(r=>setTimeout(r,180));return;}
  const a=hammer.animate([{transform:'translate(28px,-24px) rotate(55deg)',opacity:0},{transform:'translate(28px,-24px) rotate(55deg)',opacity:1,offset:.22},{transform:'translate(25px,-3px) rotate(-40deg)',opacity:1,offset:.48},{transform:'translate(-12px,8px) rotate(8deg)',opacity:0}],{duration:760,easing:'ease-in-out',fill:'forwards'});
  im.animate([{transform:'none',opacity:1},{transform:'none',opacity:1,offset:.43},{transform:'translate(-5px,2px) rotate(-9deg)',opacity:1,offset:.51},{transform:'translate(5px,5px) rotate(8deg)',opacity:.8,offset:.65},{transform:'scale(.65) translateY(14px)',opacity:0}],{duration:760,fill:'forwards'});
  for(const [clip,dx,dy,rot] of [['polygon(0 0,55% 0,42% 50%,0 83%)',-31,21,-35],['polygon(55% 0,100% 0,100% 85%,42% 50%)',30,24,38],['polygon(0 83%,42% 50%,100% 85%,100% 100%,0 100%)',0,29,12]]){const piece=im.cloneNode(false);Object.assign(piece.style,{clipPath:clip,zIndex:'28',pointerEvents:'none',opacity:'0'});grid.append(piece);fragments.push(piece);piece.animate([{opacity:0,transform:'none'},{opacity:0,offset:.48},{opacity:1,transform:'none',offset:.49},{opacity:0,transform:`translate(${dx}px,${dy}px) rotate(${rot}deg)`}],{duration:760,fill:'forwards'});}
  flash.animate([{opacity:0,transform:'scale(.4)'},{opacity:0,offset:.42},{opacity:1,transform:'scale(1)',offset:.51},{opacity:0,transform:'scale(1.8)'}],{duration:760,fill:'forwards'});
  await a.finished.catch(()=>{});
 }catch(e){console.warn('Animation đập hũ:',e);}finally{hammer.remove();flash.remove();for(const piece of fragments)piece.remove();}
}
function mdhEventArtFallbackV32(im,fallback){if(im&&fallback){im.addEventListener('error',()=>{if(!im.src.endsWith('/'+fallback)){im.hidden=false;im.style.visibility='visible';im.src=fallback;}},{once:true});}return im;}

function mdhEventFreeV32(host){
 const state=mdhEventReadLiveV32(),route='mdhEventFreeV32',run=mdhEventRunnerLiveV32(route,state);
 const v=supplementWindow(host,'ActivityRewardedVideoAds',{header:true,hide:['Title0','Title1','Title1Number','CountDownDesc','CountDown','GetRewardPayButtonSkipCoin','ItemGrid','GetRewardPayButton','GetRewardFreeButton'],controls:{BackButton:routeButtonDev('Trở về','home')}});v.wantsDock=true;
 const p=v.layer;Object.assign(mdhRefTextV32(p,'NHẬN QUÀ MAY MẮN',52,214,536,48,32).style,{color:'#ffda48',fontWeight:'900',textShadow:'0 2px 2px #702400,1px 0 #ffe596'});
 const title=mdhRefTextV32(p,'Nhận quà ngẫu nhiên, còn '+(10-state.free)+'/10 lần',40,270,560,37,25);title.style.fontWeight='bold';
 mdhEventPoolLiveV32('free').forEach(([id,n],i)=>mdhRefTileV32(p,id,n,91+i%4*116,318+Math.floor(i/4)*124,84));
 const b=mdhV11ArtBtn(p,'Nhận miễn phí',204,573,232,72,()=>run('free'));const timer=mdhRefTextV32(p,'',60,654,520,38,22);
 let interval;const update=()=>{if(!p.isConnected||page!==route){if(interval)clearInterval(interval);return;}const now=Date.now(),s=mdhEventReadLiveV32(now),wait=mdhEventFreeWaitV32(s,now),sec=Math.ceil(wait/1000);title.textContent='Nhận quà ngẫu nhiên, còn '+(10-s.free)+'/10 lần';b.disabled=s.day!==state.day||s.free>=10||wait>0;timer.textContent=s.day!==state.day?'Ngày mới – mở lại màn hình':s.free>=10?'Hết lượt hôm nay · Làm mới 05:00':wait?'Lượt tiếp theo: '+String(Math.floor(sec/60)).padStart(2,'0')+':'+String(sec%60).padStart(2,'0'):'Có thể nhận miễn phí';};
 update();interval=setInterval(update,1000);return v;
}
function mdhEventOnlineRefV32(host){
 reloadOfflineConfig();const now=Date.now(),group=mdhCheckinActiveAdminV32(now),state=mdhCheckinReadV32(now),uid=gameCloud.uid?.();
 const legacy=validOfflineRules('checkin').filter(r=>!r.id.startsWith('event-online-'));
 const v=supplementWindow(host,'ExchangeGoodsWindow',{header:true,hide:['Bg','Des','CheckBuyNumView','BottomItemPanel','BottomEquipPanel','CheckExchangeNumView','RewardListView','Title','DescriptionInfo'],controls:{BackButton:routeButtonDev('Trở về','home')}});v.wantsDock=true;
 const p=v.layer;const frame=mdhRefFrameV32(p,13,224,614,570,'radial-gradient(ellipse at 42% 16%,#fff0a2 0%,#fbd455 32%,#d79a26 72%,#b57a1b 100%)');Object.assign(frame.style,{border:'8px ridge #ba904b',boxShadow:'inset 0 0 14px #75450e,0 2px 4px #33230d',pointerEvents:'none'});
 const original=nativeArt(p,'png/ui/windows/MessageLayer/continious_login_background.png',20,231,600,556);if(original){Object.assign(original.style,{objectFit:'fill',pointerEvents:'none',opacity:'1'});original.addEventListener('error',()=>original.remove(),{once:true});}
 const banner=mdhRefFrameV32(p,190,208,260,49,'linear-gradient(#8d5510,#ffdc60 22%,#d99b23 73%,#ffe576)');Object.assign(banner.style,{border:'3px ridge #b88a35',boxShadow:'0 2px 5px #56350d'});
 mdhRefTextV32(p,'Quà Online',190,208,260,49,28);
 const title=mdhRefTextV32(p,'Đăng nhập nhận quà',52,265,536,38,26);Object.assign(title.style,{color:'#28b9b9',fontWeight:'bold',textShadow:'0 1px 1px #4a632c,1px 0 #4a632c'});
 const fmt=x=>new Date(x).toLocaleDateString('vi-VN',{timeZone:'Asia/Ho_Chi_Minh',day:'numeric',month:'numeric'});const end=new Date(Date.parse(state.week+'T05:00:00+07:00')+7*86400000-5*3600000-1);
 mdhRefTextV32(p,group?fmt(group.start)+' – '+fmt(new Date(Date.parse(group.end)-1)):fmt(state.week+'T05:00:00+07:00')+' – '+fmt(end),60,307,520,35,22);
 const area=placeDev(el('div',null,p),45,361,550,421);Object.assign(area.style,{position:'absolute',overflowY:'auto',overflowX:'hidden',touchAction:'pan-y',boxSizing:'border-box',scrollbarWidth:'none',padding:'1px'});
 const count=group?(saved[mdhOnlineDayFieldV32]?.[group.key]?.length||0):state.days.length;
 for(let i=0;i<7;i++){
  const n=i+1,r=group?.rows[i]?.r,q=r?offlineQuote(r):null,claimed=group?!!q?.total:state.claimed.includes(n),eligible=!!uid&&!profileWriteBlocked55&&!claimed&&(group?!!r&&!q.reason:count>=n&&state.days.includes(mdhOnlineDayKeyV32(now)));
  const row=el('div',null,area);Object.assign(row.style,{position:'relative',height:'124px',marginBottom:'3px',border:'3px ridge #d3b168',boxSizing:'border-box',background:'linear-gradient(135deg,#be9858,#8a6736 46%,#5d482b 100%)',borderRadius:'3px',boxShadow:'inset 0 0 7px #f2d38a'});
  const rowArt=nativeArt(row,'png/ui/windows/MessageLayer/reward_item_background.png',0,0,544,118);if(rowArt){Object.assign(rowArt.style,{pointerEvents:'none',objectFit:'fill'});rowArt.addEventListener('error',()=>rowArt.remove(),{once:true});}
  const t=mdhRefTextV32(row,'',7,0,530,28,21);Object.assign(t.style,{display:'flex',justifyContent:'start',gap:'4px',whiteSpace:'nowrap'});t.append(document.createTextNode('Tích lũy '));const day=el('span',n+' ngày',t);day.style.color='#5fe0db';t.append(document.createTextNode(' nhận: '));const val=el('span',count+'/'+n,t);val.style.color=count>=n?'#8eff8d':'#ff9b86';
  const items=r?r.outcomes[0].items.map(x=>[x.id,x.amount]):mdhCheckinRewardsV32[i];const size=Math.min(85,Math.floor(430/items.length)-1);items.forEach(([id,a],j)=>{const x=3+j*(size+1),y=28;const tile=mdhRefFrameV32(row,x,y,size,size,'linear-gradient(#302217,#625443)');tile.style.border='1px solid #ccb899';const im=ITEMICONS[id]&&nativeArt(row,ITEMICONS[id],x+3,y+3,size-6,size-6);if(im){im.style.objectFit='contain';im.title=DB.item_base[id]?.name||String(id);}else mdhRefTextV32(row,DB.item_base[id]?.name||String(id),x+3,y+8,size-6,size-20,13);const qty=mdhRefTextV32(row,'x'+a,x+2,y+1,size-4,24,18);Object.assign(qty.style,{textAlign:'right',justifyContent:'flex-end',textShadow:'1px 1px 2px #000',whiteSpace:'nowrap'});});
  let busy=false;const claim=async()=>{if(busy)return;busy=true;try{const rewards=await mdhCheckinClaimV32(n,state.week);mdhV10Flush();if(page==='mdhEventOnlineV32'){openPage('mdhEventOnlineV32');mdhEventRewardsLiveV32(rewards);}}catch(e){nativeNotice('Quà Online',e.message);}finally{busy=false;}};
  const b=mdhV11ArtBtn(row,claimed?'Đã nhận':'Nhận',436,32,99,76,eligible?(r?()=>openOfflineRule(r,()=>openPage('mdhEventOnlineV32')):claim):undefined,'png/ui/generalButtons/green_empty_btn.png');b.disabled=!eligible; if(!eligible)b.style.filter='brightness(.55)';
 }
 const back=v.node('BackButton');if(back){p.append(back);placeDev(back,7,151,94,67);Object.assign(back.style,{position:'absolute',zIndex:'30',pointerEvents:'auto'});}
 if(legacy.length){const b=mdhV11ArtBtn(p,'Quà khác',487,265,113,37,()=>openPage('mdhEventLegacyOnlineV32'));b.style.zIndex='3';}
 if(uid)void mdhOnlineRecordV32().then(changed=>{if(changed&&p.isConnected&&page==='mdhEventOnlineV32')openPage('mdhEventOnlineV32');});
 return v;
}
function mdhTreasurePreviewRefV32(){nativeRewards('Bảo Vật',mdhEventPoolLiveV32('dig').map(([id,value])=>({id,value})),{hideNames:true});} // MDH_DIG_PREVIEW_R1
function mdhHammerBuyV32(state,run){try{
 // Use the original ShopWindow quantity panel; only the existing event transaction buys hammers.
 const hide=[...xmlNodes19('ShopWindow')[0].children].map(node=>node.id).filter(id=>id&&id!=='CheckBuyNumView');
 let slider,submitted=false;
 const {view,close}=nativeOverlay('ShopWindow',close=>({hide:[...hide,'SlideBtn'],words:{Info1:'Mua búa · '+f12(mdhHammerPriceV32(state))+' Vàng/búa',BuyNumTitle:'Số lượng',CostNumTitle:'Giá',OkLabel:'Mua',CancleLabel:'Hủy',MaxButtonLabel:'Tối đa'},controls:{OkButton:{label:'Mua',action:()=>{if(submitted||!slider)return;submitted=true;const n=Number(slider.value);close();run('buy',n);}},CancleButton:{label:'Hủy',action:close},MaxButton:{label:'Tối đa',action:()=>{slider.value='4';draw();}}}}));
 const panel=view.node('CheckBuyNumView'),bg=view.node('SlideBgC'),thumb=view.node('SlideItem'),strip=view.node('SlideStripC');
 slider=el('input',null,panel);slider.type='range';slider.className='native-quantity-range';slider.setAttribute('aria-label','Số lượng búa');slider.min='1';slider.max='4';slider.step='1';slider.value='4';
 placeDev(slider,parseFloat(bg.style.left),parseFloat(bg.style.top)-13,parseFloat(bg.style.width),64);
 placeDev(view.node('CostNum'),463,420,78,38);placeDev(view.node('CostIcon'),548,414,40,40);
 function draw(){const n=Number(slider.value),width=parseFloat(bg.style.width)*(n-1)/3;strip.style.width=width+'px';thumb.style.left=(parseFloat(bg.style.left)+width-27.5)+'px';view.node('BuyNum').textContent=f12(n);view.node('CostNum').textContent=f12(mdhHammerPriceV32(state,n));}
 slider.oninput=draw;draw();
 }catch(e){nativeNotice('Mua búa',e.message);}}
function mdhEventRefPreviewV32(host,pot){
 const route=pot?'mdhEventPotV32':'mdhEventTreasureV32',state=mdhEventReadLiveV32(),run=mdhEventRunnerLiveV32(route,state),hammers=8+state.bought-state.hammerUsed;
 const v=supplementWindow(host,pot?'HitPotWindow':'TreasureHuntWindow',{header:true,hide:pot?['RuleInfoView','RuleButton','ParticleFX','StoryInfo']:['OneDigCostView','TenDigCostView','CountDown','Des','FBAdsDigView'],words:pot?{Timelabel:'Làm mới lúc 05:00',Countlabel:String(hammers),hintlabel:'Búa'}:{DescriptionInfo:'Rút Thưởng',FreeHint:'Miễn phí: '+(5-state.dig)+'/5'},controls:{BackButton:routeButtonDev('Trở về','home'),...(pot?{RefreshButton:{label:'Làm mới',action:()=>nativeNotice('Làm mới','Thay mới 12 hũ, không cấp thêm búa?',()=>run('refresh'))},BuyButton:{label:'Mua búa',action:()=>mdhHammerBuyV32(state,run)}}:{PreviewButton:{label:'Bảo vật',action:mdhTreasurePreviewRefV32},OneDigButton:{label:'Đào 1 lần',action:()=>run('dig')},TenDigButton:{label:'Đào 10 lần',action:()=>nativeNotice('Đào 10 lần','Tiêu hao 500 Vàng?',()=>run('dig10'))}})}});v.wantsDock=true;
 const p=v.layer;
 if(pot){
  const rule=v.node('RuleButton');if(rule)rule.remove();const rulePanel=v.node('RuleInfoView');if(rulePanel)rulePanel.remove();
  mdhRefTextV32(p,'Đập hũ rượu tìm Võ hiệp thần bí.\nMục tiêu: Linh Phách',68,259,500,90,23);
  const grid=v.node('PotView');if(grid){placeDev(grid,75,225,490,330);grid.replaceChildren();for(let i=0;i<12;i++){const x=(i%4)*122,y=Math.floor(i/4)*110,opened=state.pots[i];
   nativeArt(grid,'png/ui/windows/HitPotWindow/pot_base.png',x+9,y+79,101,20);
   const im=nativeArt(grid,opened?ITEMICONS[opened[0]]:'png/ui/windows/HitPotWindow/pot.png',x+12,y,96,92);if(im){im.style.objectFit='contain';if(!opened){im.addEventListener('error',()=>{if(im.dataset.fallback)return;im.dataset.fallback='1';im.hidden=false;im.style.visibility='visible';im.style.clipPath='ellipse(39% 43% at 50% 50%)';im.src=ITEMICONS[8282];},{once:true});}}
   if(opened)nativeLabel(grid,'×'+opened[1],x+12,y+62,96,25,19);
   const hit=placeDev(imageButtonDev(grid,opened?'Hũ đã mở':'Đập hũ '+(i+1),null,()=>run('pot',i,{grid,im,x,y})),x,y,120,106);hit.disabled=!!opened||hammers<=0;
  }}
  const buy=v.node('BuyButton');if(buy)buy.disabled=hammers>0;
  const hammer=v.node('Countlabel');if(hammer){hammer.style.fontSize='27px';hammer.style.whiteSpace='nowrap';} 
 }else{
  const ad=v.node('FBAdsDigView');if(ad)ad.remove();const title=v.node('DescriptionInfo');if(title){placeDev(title,112,31,300,48);Object.assign(title.style,{whiteSpace:'nowrap',overflow:'visible',fontSize:'30px',justifyContent:'flex-start'});}const dig=v.node('DigView');if(dig){placeDev(dig,155,480,330,172);}
  const one=v.node('OneDigButton');if(one)one.disabled=state.dig>=5;const hint=v.node('FreeHint');if(hint){placeDev(hint,-5,126,145,35);hint.style.whiteSpace='nowrap';}
  if(dig){nativeArt(dig,ITEMICONS[21],210,127,31,31);mdhRefTextV32(dig,'500',242,125,78,35,24);}
  mdhRefTextV32(p,'Làm mới 05:00',45,250,550,32,23);
 }
 return v;
}
// 04:30 Vietnam = UTC+7 minus 4h30; one fixed settlement per board/day.
function mdhRankDayLiveV32(now=Date.now()){return new Date(now+9000000).toISOString().slice(0,10);}
function mdhRankCutoffLiveV32(day){return Date.parse(day+'T04:30:00+07:00');}
function mdhRankRewardLiveV32(rank){return rank>=1&&rank<=20?Math.max(1,6-rank):0;}
function mdhRankCodeLiveV32(board,day,rank){return 'rank-'+board+'-'+day+'-'+String(rank).padStart(2,'0');}
async function mdhDailyRankPopupV32(board){
 const body=popup16(board==='tower'?'Xếp Hạng Danh Tướng Lầu':'Xếp Hạng Thần Đàn'),status=el('p','Đang tải bảng hạng…',body),list=el('div',null,body);Object.assign(list.style,{maxHeight:'50vh',overflowY:'auto'});
 const day=mdhRankDayLiveV32(),uid=gameCloud.uid?.();if(!uid){status.textContent='Cần đăng nhập Firebase.';return;}
 try{
  const api=await gameCloud.open(),admin=await api.admin(uid).catch(()=>false);if(typeof api.readDailyPveRankV32!=='function')throw Error('Thiếu bản vá Firebase xếp hạng.');
  const snapshot=await api.readDailyPveRankV32(board,day);if(!body.isConnected)return;
  if(!snapshot){status.textContent='Kỳ '+day+' (04:30 VN) chưa được Admin chốt. Không tự phát thưởng.';}
  else{status.textContent='Kỳ '+day+' · Chốt '+new Date(snapshot.createdAt.toMillis()).toLocaleString('vi-VN',{timeZone:'Asia/Ho_Chi_Minh'})+' · Tầng/ải cao nhất trước.';
   for(const [i,r] of snapshot.rows.entries()){const n=mdhRankRewardLiveV32(i+1);const row=el('div',null,list);Object.assign(row.style,{padding:'8px',borderBottom:'1px solid #a28a60',display:'flex',justifyContent:'space-between',gap:'5px'});el('span','Hạng '+(i+1)+' · '+r.name+(r.uid===uid?' (Bạn)':''),row);el('strong',r.score+(board==='tower'?' tầng':' ải')+(n?' · '+n+' Thần Đan':''),row);if(n&&r.uid===uid){const code=mdhRankCodeLiveV32(board,day,i+1);el('p','Giftcode sau khi Admin phát: '+code,list);}}
  }
  if(admin){if(!snapshot)btn('Admin: chốt bảng hạng kỳ này',()=>nativeNotice('Chốt bảng hạng','Lấy tiến độ đã công bố vào lúc chốt (không phải lịch tự động). Không thể sửa bảng đã chốt.',async()=>{try{await api.settleDailyPveRankV32(board,day,mdhRankCutoffLiveV32(day));mdhDailyRankPopupV32(board);}catch(e){nativeNotice('Xếp hạng',e.message);}}),body);
   else btn('Admin: tạo Giftcode Top 20',()=>nativeNotice('Thưởng xếp hạng','Tạo mã một lần cho từng UID trong Top 20, không cấp trực tiếp.',async()=>{try{const result=await api.issueDailyRankCodesV32(board,day);nativeNotice('Thưởng xếp hạng','Đã tạo/đã tồn tại hợp lệ: '+result+' mã.');}catch(e){nativeNotice('Thưởng xếp hạng',e.message);}}),body);}
  if(!snapshot){const d=await api.listPveRanksV32(board);if(!body.isConnected)return;el('p','Bảng tạm thời (chưa chốt):',list);for(const [i,r] of d.rows.entries())el('p',(i+1)+'. '+r.name+' — '+r.score,list);}
 }catch(e){if(body.isConnected)status.textContent='Chưa tải được: '+e.message;}
}

function mdhAltarRankRefV32(host){
 const names=['Fire','Water','Thunder','Light','Dark'];let chosen=mdhAltarElementV32(mdhAltarShiftDayV32(mdhRankDayLiveV32(),-1)),seq=0;
 const v=supplementWindow(host,'ElementBattleRankWindow',{header:true,hide:['Title','ListContainer','SelectedTag1','SelectedTag2','SelectedTag3','SelectedTag4','SelectedTag5'],words:{Title:''},controls:{BackButton:{label:'Trở về',action:()=>{section53=5001;mission53=null;openPage('pve');}},...Object.fromEntries(names.map((name,i)=>['Element'+name+'Button',{label:mdhAltarNamesV32[i],action:()=>load(i)}]))}});v.wantsDock=false;
 const p=v.layer;mdhRefTextV32(p,'Bảng Xếp Hạng Thần Đàn',115,162,516,75,29);
 const area=placeDev(el('div',null,p),36,393,568,482);Object.assign(area.style,{position:'absolute',overflowY:'auto',overflowX:'hidden',scrollbarWidth:'none',touchAction:'pan-y'});
 const status=mdhRefTextV32(p,'Đang tải…',38,879,564,42,17);
 let dateLabel=null,tag=null,adminBtn=null;
 function lastDay(i){const base=mdhAltarShiftDayV32(mdhRankDayLiveV32(),-1);return mdhAltarShiftDayV32(base,-((mdhAltarElementV32(base)-i+5)%5));}
 function drawRows(rows,uid){area.replaceChildren();for(const [i,r] of rows.entries()){
  const rank=i+1,n=mdhRankRewardLiveV32(rank),row=el('div',null,area);Object.assign(row.style,{position:'relative',height:'103px',marginBottom:'6px',background:'linear-gradient(#9e8a64,#62513b)',border:'3px double #e0cda1',borderRadius:'6px',boxSizing:'border-box',boxShadow:'inset 0 0 6px #1b140b'});
  const name=mdhRefTextV32(row,'Hạng '+rank+'    '+String(r.name||'Thiếu hiệp')+(r.uid===uid?' (Bạn)':''),13,7,431,41,24);Object.assign(name.style,{justifyContent:'start',whiteSpace:'nowrap',overflow:'hidden'});
  mdhRefTextV32(row,'✓ Tầng: '+r.score,13,49,218,36,23).style.justifyContent='start';mdhRefTextV32(row,'★ Sao: '+r.stars,225,49,205,36,22).style.justifyContent='start';
  if(n){mdhRefFrameV32(row,448,14,80,74,'linear-gradient(#4c3425,#8e7755)');nativeArt(row,ITEMICONS[5004],452,18,70,64);mdhRefTextV32(row,'×'+n,480,11,48,28,20);}
 }}
 async function load(i){chosen=i;const ticket=++seq,day=lastDay(i);area.replaceChildren();status.textContent='Đang tải…';dateLabel?.remove();tag?.remove();adminBtn?.remove();adminBtn=null;
  const bar=v.node('ElementBar')||p,icon=v.node('Element'+names[i]);const ix=icon?parseFloat(icon.style.left):i*86,iy=icon?parseFloat(icon.style.top):7;
  tag=nativeArt(bar,'png/ui/windows/ElementBattleRankWindow/tag_selected.png',(Number.isFinite(ix)?ix:i*86)-5,(Number.isFinite(iy)?iy:7)-7,97,120);if(tag)tag.style.pointerEvents='none';
  dateLabel=mdhRefTextV32(bar,day,(Number.isFinite(ix)?ix:i*86)-12,-23,110,26,20);dateLabel.style.pointerEvents='none';
  try{const uid=gameCloud.uid?.();if(!uid)throw Error('Đăng nhập Firebase trước.');const api=await gameCloud.open();if(!api.readAltarDayV32)throw Error('Thiếu cập nhật Firebase Thần Đàn.');const snapshot=await api.readAltarDayV32(day);const rows=snapshot?.rows||await api.listAltarDayV32(day);const admin=await api.admin(uid).catch(()=>false);if(ticket!==seq||!p.isConnected||uid!==gameCloud.uid())return;
   drawRows(rows,uid);status.textContent=snapshot?'Đã chốt · Thưởng Top 20 qua Giftcode.':rows.length?'Kết quả 04:30 · Chờ Admin chốt.':'Chưa có chiến tích được ghi nhận.';
   if(snapshot){const rank=rows.findIndex(r=>r.uid===uid)+1;if(mdhRankRewardLiveV32(rank))status.textContent='Giftcode: '+mdhRankCodeLiveV32('altar',snapshot.day,rank);}
   if(admin){adminBtn=mdhV11ArtBtn(p,snapshot?'Phát thưởng':'Chốt hạng',420,925,178,32,async()=>{try{if(snapshot)await api.issueDailyRankCodesV32('altar',snapshot.day);else await api.settleAltarDayV32(day,await api.listAltarDayV32(day));await load(i);}catch(e){nativeNotice('Thần Đàn',e.message);}});}
  }catch(e){if(ticket===seq&&p.isConnected)status.textContent='Chưa tải được: '+e.message;}
 }void load(chosen);return v;
}
function mdhAltarScreenRefV32(host){
 const v=renderCampaignOriginal(host);if(Number(section53)===4003){
 const home=v.node?.('BackToHomeButton');const old=[...v.layer.querySelectorAll('button')].filter(b=>b!==home&&b.getAttribute('aria-label')==='Xếp hạng');old.forEach(b=>b.remove());
 if(home){const x=parseFloat(home.style.left),y=parseFloat(home.style.top),w=parseFloat(home.style.width)||151,h=parseFloat(home.style.height)||72;home.hidden=true;home.style.display='none';mdhV11ArtBtn(home.parentNode,'Xếp Hạng',Number.isFinite(x)?x:476,Number.isFinite(y)?y:33,w,h,()=>mdhDailyRankPopupV32('tower'));}
 return v;
 }if(Number(section53)!==5001)return v;
 const p=v.layer;const old=[...p.querySelectorAll('button')].filter(b=>['Xếp hạng','Trang chủ'].includes(b.getAttribute('aria-label')));old.forEach(b=>b.remove());
 mdhV11ArtBtn(p,'Xếp Hạng',470,174,159,58,()=>openPage('mdhAltarRankRefV32'));
 // Keep existing challenge and reward controls; add the current formation above the existing record panels.
 for(let i=0;i<5;i++){const serial=readFormation87().slots[i],row=heroRecord87(serial),card=row&&G12.card_base[row[0]],x=55+i*108;if(!card)continue;const quality=['red','orange','purple','blue','green'][bookRank99(card.talent)];nativeArt(p,nativeFrameDir+quality+'_bg.png',x,471,92,87);heroPortrait(nativeArt(p,'png/role/'+card.resID+'/portrait/3.png',x+4,475,84,79),card.resID,3);nativeArt(p,nativeFrameDir+quality+'_frame.png',x,471,92,87);drawHeroStars(p,card,x,538,92);}
 const state=mdhSpecialPveV20.read()[5001],daily=saved.mdhAltarDailyV32?.[state.day],element=mdhAltarNamesV32[mdhAltarElementV32(state.day)];
 const text=[...p.querySelectorAll('.native-label')];for(const n of text){const y=parseFloat(n.style.top);if(y===329){n.textContent=element+' Thần Đàn';n.style.color=['#ff8866','#68d7ff','#ffe074','#fff2c0','#d78aff'][mdhAltarElementV32(state.day)];}if(y===385){/* MDH_THAN_DAN_GOC_R1 */n.textContent='Hệ '+element+' · Sát thương +400% · Đỡ đòn 80%';n.style.fontSize='19px';}if(y===445){n.textContent='Mỗi ngày 1 lượt · Tối đa 400 ải';n.style.top='425px';n.style.height='34px';}if(y===600)n.textContent=n.textContent==='Kỷ lục'?'Đã vượt cao nhất':'Đã vượt hôm nay';if(y===633&&parseFloat(n.style.left)===35)n.textContent=(daily?.score??0)+' ải';if(y===633&&parseFloat(n.style.left)===327)n.textContent=state.best+' ải';}
 mdhRefTextV32(p,'Sao: '+(daily?.stars??0),35,668,278,33,21);mdhRefTextV32(p,'Top 20 · Thần Đan',327,668,278,33,20);

 mdhRefFrameV32(p,21,566,598,31,'linear-gradient(#c69d52,#81551d)');mdhRefTextV32(p,'Chiến Tích',34,566,270,31,23);mdhRefTextV32(p,'Cao Nhất',333,566,270,31,23);
 mdhRefFrameV32(p,21,713,598,35,'linear-gradient(#c69d52,#81551d)');mdhRefTextV32(p,'Phần Thưởng',33,713,574,35,23);
 return v;
}

// MDH_TAN_THU_DAU_CO_R1: independent profile state, original reward assets.
const mdhNewbieRewardsR1=[[[61,20000]],[[81,1500]],[[5003,1500]],[[5004,50]],[[7005,25]],[[5006,150]],[[50036,1]]];
const mdhInvestRowsR1=Object.freeze([[30,3000],[36,5000],[40,7000],[48,9000],[54,11000],[60,15000]]);
const mdhInvestCostR1=15000;
const mdhNewbieFieldR1='mdhNewbieR1',mdhInvestFieldR1='mdhInvestR1';
function mdhNewbieDayR1(now=Date.now()){return new Date(now+2*3600000).toISOString().slice(0,10);}
function mdhDateValidR1(d){return typeof d==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(d)&&Number.isFinite(Date.parse(d+'T00:00:00Z'))&&new Date(Date.parse(d+'T00:00:00Z')).toISOString().slice(0,10)===d;}
function mdhClaimListR1(a,max){if(!Array.isArray(a)||a.length>max||new Set(a).size!==a.length||a.some(n=>!Number.isInteger(n)||n<1||n>max))throw Error('Lịch nhận thưởng không hợp lệ.');return a.slice().sort((x,y)=>x-y);}
function mdhNewbieCleanR1(v){if(!v||!mdhDateValidR1(v.start))throw Error('Dữ liệu Quà tân thủ không hợp lệ.');return {start:v.start,claimed:mdhClaimListR1(v.claimed,7)};}
function mdhInvestCleanR1(v){if(!v||v.purchased!==true)throw Error('Dữ liệu Đầu cơ không hợp lệ.');return {purchased:true,claimed:mdhClaimListR1(v.claimed,6)};}
keepField74(mdhNewbieFieldR1,mdhNewbieCleanR1);
keepField74(mdhInvestFieldR1,mdhInvestCleanR1);
// MDH_DAU_CO_R3: seven-day offer, purchased rewards never expire.
const mdhInvestStartFieldR3='mdhInvestStartR3',mdhInvestDurationR3=7*86400000;
function mdhInvestStartCleanR3(v){if(!Number.isSafeInteger(v)||v<=0)throw Error('Ngày mở Đầu cơ không hợp lệ.');return v;}
keepField74(mdhInvestStartFieldR3,mdhInvestStartCleanR3);
function mdhInvestDeadlineR3(){const start=saved[mdhInvestStartFieldR3];if(Number.isSafeInteger(start)&&start>0)return start+mdhInvestDurationR3;const day=saved[mdhNewbieFieldR1]?.start;return mdhDateValidR1(day)?Date.parse(day+'T00:00:00Z')-2*3600000+mdhInvestDurationR3:null;}
function mdhInvestStatusR3(now=Date.now()){const s=saved[mdhInvestFieldR1];if(s?.purchased===true)return s.claimed.length===mdhInvestRowsR1.length?'done':'active';const deadline=mdhInvestDeadlineR3();return deadline===null?'pending':now>=deadline?'expired':'open';}
function mdhInvestVisibleR3(now=Date.now()){const status=mdhInvestStatusR3(now);return status!=='expired'&&status!=='done';}
function mdhInvestHintR3(now=Date.now()){const status=mdhInvestStatusR3(now);if(status==='active')return 'Đã đầu tư · Nhận theo cấp, không hết hạn';if(status==='pending')return 'Đang kiểm tra hồ sơ';if(status==='done')return 'Đã nhận đủ thưởng';if(status==='expired')return 'Đã hết hạn đầu tư';const total=Math.max(0,Math.ceil((mdhInvestDeadlineR3()-now)/1000)),d=Math.floor(total/86400),h=Math.floor(total%86400/3600),m=Math.floor(total%3600/60),s=total%60;return 'Còn '+d+' ngày '+String(h).padStart(2,'0')+':'+String(m).padStart(2,'0')+':'+String(s).padStart(2,'0')+((saved.bag[21]||0)<mdhInvestCostR1?' · Thiếu vàng':'');}

function mdhBonusReadyR1(){if(profileWriteBlocked55||(usesCloudProfile55()&&!gameCloud.uid?.()))throw Error('Hồ sơ chưa sẵn sàng.');}
function mdhNewbieIndexR1(s,now=Date.now()){return Math.floor((Date.parse(mdhNewbieDayR1(now)+'T00:00:00Z')-Date.parse(s.start+'T00:00:00Z'))/86400000)+1;}
function mdhNewbieStartR1(now=Date.now()){mdhBonusReadyR1();if(saved[mdhNewbieFieldR1])return false;mdhV10Commit({[mdhNewbieFieldR1]:{start:mdhNewbieDayR1(now),claimed:[]},...(saved[mdhInvestStartFieldR3]===undefined?{[mdhInvestStartFieldR3]:mdhInvestStartCleanR3(now)}:{})});return true;}
function mdhNewbieAutoR1(){if(saved[mdhNewbieFieldR1]||typeof mdhV10Locked!=='function')return;void mdhV10Locked(()=>mdhNewbieStartR1()).then(changed=>{if(changed)mdhV10Flush();}).catch(e=>console.debug('Quà tân thủ:',e.message));}
function mdhNewbieClaimR1(day,now=Date.now()){mdhBonusReadyR1();const s=mdhNewbieCleanR1(saved[mdhNewbieFieldR1]);if(day!==mdhNewbieIndexR1(s,now)||day<1||day>7||s.claimed.includes(day))throw Error('Hôm nay không thể nhận mốc này.');const items=mdhNewbieRewardsR1[day-1];if(items.some(([id])=>!DB.item_base[id]))throw Error('Thiếu dữ liệu vật phẩm gốc.');const bag=offlineRewardBag(saved.bag,items.map(([id,amount])=>({id,amount})));s.claimed.push(day);mdhV10Commit({bag,[mdhNewbieFieldR1]:mdhNewbieCleanR1(s)});return items;}
function mdhInvestBuyR1(now=Date.now()){mdhBonusReadyR1();if(saved[mdhInvestFieldR1])throw Error('Đã đầu tư.');if(mdhInvestStatusR3(now)!=='open')throw Error('Đầu cơ đã hết hạn hoặc hồ sơ chưa sẵn sàng.');/* MDH_DAU_CO_R2: no VIP requirement */if((saved.bag[21]||0)<mdhInvestCostR1)throw Error('Không đủ 15.000 vàng.');mdhV10Commit({bag:{...saved.bag,21:saved.bag[21]-mdhInvestCostR1},[mdhInvestFieldR1]:{purchased:true,claimed:[]}});}
function mdhInvestClaimR1(i){mdhBonusReadyR1();if(!Number.isInteger(i)||i<1||i>6||!saved[mdhInvestFieldR1])throw Error('Chưa đầu tư hoặc mốc không hợp lệ.');const s=mdhInvestCleanR1(saved[mdhInvestFieldR1]),[level,amount]=mdhInvestRowsR1[i-1];if(daily72Level()<level||s.claimed.includes(i))throw Error('Chưa đủ cấp hoặc đã nhận.');const bag=offlineRewardBag(saved.bag,[{id:21,amount}]);s.claimed.push(i);mdhV10Commit({bag,[mdhInvestFieldR1]:mdhInvestCleanR1(s)});return [[21,amount]];}
function mdhNewbieViewR1(host){
 const v=supplementWindow(host,'ExchangeGoodsWindow',{header:true,hide:['Bg','Des','CheckBuyNumView','BottomItemPanel','BottomEquipPanel','CheckExchangeNumView','RewardListView','Title','DescriptionInfo'],controls:{BackButton:routeButtonDev('Trở về','home')}});v.wantsDock=true;
 const p=v.layer,area=placeDev(el('div',null,p),65,222,510,614);Object.assign(area.style,{position:'absolute',zIndex:'4'});
 const back=v.node('BackButton');if(back){p.append(back);placeDev(back,7,151,94,67);Object.assign(back.style,{zIndex:'30',pointerEvents:'auto'});}
 let busy=false;
 const draw=()=>{if(!area.isConnected)return;area.replaceChildren();nativeArt(area,'png/ui/windows/OpenServiceActivitysWindow/ContiniousLoginWindow/continious_login_bg.png',0,0,510,614);nativeArt(area,'png/ui/windows/MessageLayer/word_continious_login_title.png',78,15,354,64);mdhRefTextV32(area,'Nhận quà đăng nhập 7 ngày',25,78,460,39,25);
 const s=saved[mdhNewbieFieldR1],day=s?mdhNewbieIndexR1(s):0;
 for(let i=0;i<7;i++){const n=i+1,items=mdhNewbieRewardsR1[i],x=i===6?180:22+(i%3)*158,y=120+Math.floor(i/3)*132;mdhRefTextV32(area,'Ngày '+n,x,y,150,29,24);const size=Math.min(88,Math.floor(142/items.length));items.forEach(([id,num],j)=>mdhRefTileV32(area,id,num,x+(150-items.length*size)/2+j*size,y+31,size));const claimed=s?.claimed.includes(n),past=day>n&&!claimed;if(claimed||past){const t=mdhRefTextV32(area,claimed?'✓ Đã nhận':'Quá hạn',x+8,y+89,134,25,17);Object.assign(t.style,{background:'#28221ded',border:'1px solid #bcaa8b',color:claimed?'#91fa69':'#fff',borderRadius:'4px'});}}
 const available=!!s&&day>=1&&day<=7&&!s.claimed.includes(day)&&!busy;
 const b=mdhV11ArtBtn(area,'Nhận',165,535,180,66,async()=>{if(busy)return;busy=true;b.disabled=true;try{const r=await mdhV10Locked(()=>mdhNewbieClaimR1(day));mdhV10Flush();draw();if(area.isConnected)nativeRewards('Nhận quà tân thủ',r.map(([id,value])=>({id,value})));}catch(e){nativeNotice('Quà tân thủ',e.message);}finally{busy=false;draw();}},'png/ui/generalButtons/green_empty_btn.png');b.disabled=!available;
 if(!s)mdhRefTextV32(area,'Đang kiểm tra hồ sơ',25,501,460,29,18);else if(day>7)mdhRefTextV32(area,'Đã kết thúc 7 ngày',25,501,460,29,18);
 };
 draw();void mdhV10Locked(()=>mdhNewbieStartR1()).then(changed=>{if(changed)mdhV10Flush();draw();}).catch(e=>{if(area.isConnected)nativeNotice('Quà tân thủ',e.message);});return v;
}
function mdhInvestViewR1(field,draw,perform){
 const art=encounterArt75+'WorkingShop/',s=saved[mdhInvestFieldR1],level=daily72Level();
 nativeArt(field,art+'workingShop_bg.png',16,18,608,610);nativeArt(field,art+'workingShop_title.png',166,24,308,66);nativeArt(field,art+'growUp_bg.png',35,92,570,523);
 // MDH_DAU_CO_R2: use title already in original artwork.
 const info=mdhRefTextV32(field,'Đầu tư 15.000 vàng để nhận tích lũy 50.000 vàng.',66,150,508,68,24);info.style.color='#fff4cb';
 nativeArt(field,ITEMICONS[21],297,225,46,46);mdhRefTextV32(field,'15.000',110,225,180,48,30);
 let busy=false;
 const run=fn=>async()=>{if(busy)return;busy=true;await perform(async()=>{try{const result=await mdhV10Locked(fn);mdhV10Flush();if(result?.length)nativeRewards('Nhận thưởng Đầu cơ',result.map(([id,value])=>({id,value})));}finally{busy=false;}});};
 const buy=mdhV11ArtBtn(field,s?'Đã đầu tư':'Đầu tư',355,218,170,62,()=>nativeNotice('Đầu cơ','Xác nhận dùng 15.000 vàng trong game để đầu tư một lần?',run(mdhInvestBuyR1)),'png/ui/generalButtons/yellow_small_btn.png');buy.disabled=mdhInvestStatusR3()!=='open'||(saved.bag[21]||0)<mdhInvestCostR1;
 const hint=mdhRefTextV32(field,mdhInvestHintR3(),55,276,530,32,18);hint.style.color='#82e8ff';hint.dataset.mdhInvestCountdownR3='1';
 mdhInvestRowsR1.forEach(([req,amount],i)=>{const x=44+(i%2)*277,y=315+Math.floor(i/2)*95,claimed=s?.claimed.includes(i+1),eligible=!!s&&!claimed&&level>=req;nativeArt(field,art+'rewards_bg.png',x,y,270,88);nativeArt(field,ITEMICONS[21],x+10,y+11,68,68);mdhRefTextV32(field,'Cấp '+req+' nhận',x+80,y+6,182,32,23);mdhRefTextV32(field,f12(amount)+' vàng',x+80,y+37,182,29,23);const label=mdhRefTextV32(field,claimed?'Đã nhận':eligible?'Bấm nhận':'Chưa đủ điều kiện',x+80,y+64,182,19,15);label.style.color=eligible?'#a3ff7a':'#e8d8b8';if(eligible){const b=placeDev(imageButtonDev(field,'Nhận thưởng cấp '+req,null,run(()=>mdhInvestClaimR1(i+1))),x,y,270,88);b.style.zIndex='4';}});
}

function renderOriginalHome(host) {
  const view = playerXml('HomeWindow',host,{
    visible:node=>['DailyTaskMsgView','MailMsgView','TipIconBg','ChongZhiButtonParticleContainer','M50EventButton'].includes(node.id)?false:undefined,
    bind:bindXmlDev({
      OnDailyTaskClick:routeButtonDev('Tích Cực','quest14'),
      OnMailButtonPressed:routeButtonDev('Thư','mail54'),
      OnChongZhiClick:routeButtonDev('VIP và nạp','vip85'),
      ...Object.fromEntries(Array.from({length:5},(_,i)=>['CharacterButton'+i,{label:'Võ hiệp vị trí '+(i+1),action:()=>openHomeHeroDev(i)}]))
    })
  });
  // Demo is now accessible only from the Đồ Giám tab; retain the separate event button.
  const eventButton=placeDev(imageButtonDev(view.layer,'Sự kiện','png/ui/windows/HomeWindow/special_events1.png',mdhEventHomeOpenV32),220,275,93,95);
  eventButton.dataset.mdhEventHomeV32='1';
  const newbie=placeDev(imageButtonDev(view.layer,'Quà tân thủ','png/ui/windows/HomeWindow/button_continiouse_login_first7.png',()=>openPage('mdhNewbieR1')),326,275,93,95);
  // MDH_ICON_MAP_R1: use original newbie button art only.
  // MDH_ICON_MAP_R1: use original event button art only.
  for(let index=0;index<5;index++){
    const slot=view.node('Character'+index);
    if(slot)drawHomeHeroOriginal(slot,index);
    const container=view.node('CharacterButton'+index);
    if(container){
      const target=imageButtonDev(container,'Võ hiệp vị trí '+(index+1),null,()=>openHomeHeroDev(index));
      target.classList.add('player-full-hit');
      target.disabled=formationLocks87[index]>daily72Level();
    }
  }
  const battleBar = view.node('BattleTypeButtonBar');
  const battles = [
    ['weekly54','Ải hằng tuần','weekly_activity_battle_btn_new.png'],
    ['pve','Vượt ải','main_battle_btn_new.png'],
    ['arena14','Đấu trường','pvp_battle_btn_new.png']
  ];
  battles.forEach(([key,label,src],i)=>{
    placeDev(imageButtonDev(battleBar,label,HOME+src,()=>openPage(key)),50+197*i,0,157,141);
  });
  const entries = hallIcons54.slice(0,12).map(([key,label,src])=>[
    ({team:'formation87',growth:'growthSelectDev',equip:'equipment88',heroes:'heroBook99'})[key] || key,key==='growth'?'Tăng cấp':label,src
  ]);
  const menu = view.node('PageViewContainer');
  const left = imageButtonDev(view.node('ScrollUpButton'),'Menu trước',null,()=>update(-1));
  const right = imageButtonDev(view.node('ScrollDownButton'),'Menu tiếp theo',null,()=>update(1));
  left.classList.add('player-full-hit');
  right.classList.add('player-full-hit');
  function update(delta=0) {
    menuPageDev = Math.max(0,Math.min(Math.ceil(entries.length/5)-1,menuPageDev+delta));
    menu.replaceChildren();
    entries.slice(menuPageDev*5,menuPageDev*5+5).forEach(([key,label,src],i)=>{
      placeDev(imageButtonDev(menu,label,HOME+src,()=>openPage(key)),i*111.75,0,93,95);
    });
    left.disabled = menuPageDev===0;
    right.disabled = menuPageDev*5+5>=entries.length;
  }
  update();
  view.fit = extra=>{
    view.node('BottomButtonBar').style.translate='0 '+extra+'px';
  };
  return view;
}

function renderOriginalFormation(host) {
  let mode = '';
  const toggle = name=>{mode=mode===name?'':name;draw();};
  const view = playerXml('EditTeamWindow',host,{
    visible:node=>node.id==='PartnerInfo'?daily72Level()>=Number(DB.global_setting.ShowPartnerInfoLevel?.value??55):['FateDesView','RuleInfoView','SetLeaderView'].includes(node.id)?false:undefined,
    bind:bindXmlDev({
      OnGoBackButtonPressed:{label:'Quay lại',action:back54},
      OnFateButtonClicked:{label:'Duyên',action:()=>toggle('fate')},
      OnAttriButtonClicked:{label:'Chỉ số',action:()=>toggle('stats')},
      OnPetBtnClicked:{label:'Thần thú',action:()=>mdhV20FormationPetOpen()},
      OnSetLeader:{label:'Chọn đội trưởng',action:()=>chooseLeader()},
      OnCheckRuleInfo:{label:'Quy tắc',action:()=>nativeNotice('Quy tắc hỗ trợ','Chỉ điểm bồi dưỡng của võ hiệp hỗ trợ được cộng vào đội xuất chiến. Mỗi sao tương ứng 10% điểm bồi dưỡng (1–10 sao). Mở từ cấp '+(DB.global_setting.ShowPartnerInfoLevel?.value??55)+'. Hỗ trợ cũng có thể kích hoạt duyên phận.')}
    }),
    text:node=>node.id==='PetButton'?'Thần thú':undefined
  });
  const team = view.node('TeamView');
  const partnerView = view.node('PartnerView');
  const supportOpen=daily72Level()>=Number(DB.global_setting.ShowPartnerInfoLevel?.value??55);
  const banner=view.node('PartnerEffectDes');if(banner){banner.textContent='Có thể kích hoạt duyên phận';placeDev(banner,160,68,460,28);}
  const title=view.node('DescriptionInfo');if(title)title.textContent='Đội Ngũ';
  if(supportOpen){const panel=view.node('PartnerInfo');if(panel){panel.hidden=false;placeDev(panel,0,565,640,160);panel.style.zIndex='2';}
    const bar=view.node('PartnerViewBgView');if(bar)placeDev(bar,0,360,640,203);
    for(const [id,label,x,y] of [['HpTitle','HP',175,59],['AttackTitle','Công',360,59],['DefTitle','Thủ',175,106],['RecTitle','Hồi',360,106]]){const n=view.node(id);if(n){n.textContent=label;placeDev(n,x,y,60,28);}}
    for(const [id,x,y] of [['HpValue',235,59],['AttackValue',420,59],['DefValue',235,106],['RecValue',420,106]]){const n=view.node(id);if(n){placeDev(n,x,y,120,28);Object.assign(n.style,{whiteSpace:'nowrap',fontVariantNumeric:'tabular-nums'});}}
    for(const [id,x,y,w,h] of [['FateButtonView',144,740,151,72],['PartnerInfoView',344,742,151,69]]){const n=view.node(id);if(n)placeDev(n,x,y,w,h);}
  }

  function chooseLeader() {
    const state = readFormation87();
    if(!state.slots.some(Boolean)){nativeNotice('Đội trưởng','Thêm võ hiệp vào đội hình trước.');return;}
    const body = popup16('Đội trưởng');
    for (const [i,serial] of state.slots.entries()) {
      if (!serial) continue;
      btn(heroRecord87(serial)[6], ()=>{
        setLeader87(i+1);
        modal16.close();
        draw();
      },body).disabled=state.leader===i+1;
    }
    // MDH_SHOP_R1: empty formation uses original compact notice above.
  }
  function draw() {
    team.replaceChildren();
    partnerView.replaceChildren();
    if(supportOpen&&typeof mdhPartnerBonus20261205==='function'){const values=mdhPartnerBonus20261205();for(const [id,key] of [['HpValue','hp'],['AttackValue','attack'],['DefValue','defense'],['RecValue','resume']]){const n=view.node(id);if(n){const v=f12(Math.round(values[key]));n.textContent=v;n.style.fontSize=Math.min(24,Math.floor(120/Math.max(1,v.length)*1.6))+'px';}}}
    const state = readFormation87();
    for(const [id,value] of [['FateButton','fate'],['AttributeButton','stats']]){
      view.node(id).setAttribute('aria-pressed',String(mode===value));
      view.node(id+'On').hidden=mode!==value;
      view.node(id+'Free').hidden=mode===value;
    }
    for (const [i,serial] of state.slots.entries()) {
      const record = heroRecord87(serial);
      const lock = daily72Level()<formationLocks87[i];
      const who = 'Vị trí '+(i+1);
      const button = btn('',()=>{
        if (mode==='fate'&&record){
          nativeFate(i+1);
          return;
        }
        selectFormationOriginal(i+1,draw);
      },team);
      button.className = 'player-team-slot';
      button.setAttribute('aria-label',who+(record?' · '+record[6]:''));
      placeDev(button,i*127.5,0,130,273);
      button.disabled=lock;
      drawHomeHeroOriginal(button,i);
      if(!record&&lock)el('span','Cấp '+formationLocks87[i],button);
      if(record && mode){
        const overlay=el('div',null,button);
        overlay.className='player-team-overlay';
        if(mode==='fate'){
          for(const row of relationship93(i+1))el('div',row.title,overlay).classList.toggle('enabled',row.active);
        }else{
          const card=effectiveHeroCard(serial);
          if(card){
            const stats=heroGrowthStats(serial,card);
            for(const [title,key] of [['HP','hp'],['Công','attack'],['Thủ','defense'],['Hồi','resume']]){
              if(Number.isFinite(stats[key]))el('div',title+' '+f12(stats[key]),overlay);
            }
          }
        }
      }
      if (state.leader===i+1) {
        const art = image16(formationArt87+'leader_frame.png',button);
        art.className='player-team-leader';
      }
    }
    const partners = readPartners93();
    // MDH_PARTNER_FRAME_R3: EditTeamWindow.lua original empty/locked frames.
    for (const [i,serial] of partners.slots.entries()) {
      const record=heroRecord87(serial),pos=i+1;
      const box=imageButtonDev(partnerView,'Trợ chiến '+pos,null,()=>selectPartnerOriginal(pos,draw));
      placeDev(box,5+i*105,0,105,105);
      if(record){const card=G12.card_base[record[0]],path='png/role/'+record[5]+'/portrait/3.png';originalCard(box,card,path,0,0);drawHeroStars(box,card,0,87);continue;}
      const row=teamLinks93.partners[pos],eligible=daily72Level()>=row.requireLevel&&activeVipOffline()>=row.requireVipLevel;
      const opened=partners.unlocked.includes(pos);
      const frame=opened?'hero_frame_empty.png':eligible?'unlock_frame.png':'lock_frame.png';
      const art=nativeArt(box,'png/ui/frames/'+frame,0,0,105,105);Object.assign(art.style,{objectFit:'fill',pointerEvents:'none',margin:'0',maxWidth:'none',maxHeight:'none'});
      if(!opened&&!eligible){const hint=daily72Level()<row.requireLevel?'Cấp '+row.requireLevel+' mở':'VIP '+row.requireVipLevel+' mở';const label=nativeLabel(box,hint,0,70,105,20,17);Object.assign(label.style,{pointerEvents:'none',whiteSpace:'nowrap',fontWeight:'600',textShadow:'0 1px 2px #000'});}
    }
  }
  draw();
  // MDH_PVE_DROP_R1: keep original XML button art, center original labels.
  for(const [id,text] of [['FateButton','Duyên'],['AttributeButton','Chỉ Số'],['PetButton','Thần thú']]){
    const button=view.node(id);if(button){const label=el('span',text,button);label.className='player-button-text';
      if(id!=='PetButton')Object.assign(label.style,{display:'grid',placeItems:'center',position:'absolute',inset:'0',fontSize:'30px',fontWeight:'700',lineHeight:'1',textShadow:'0 1px 2px #000',pointerEvents:'none'});
    }
  }
  view.fit = extra=>{
    for (const id of ['FateButtonView','PartnerInfoView']) view.node(id).style.translate='0 '+(supportOpen?0:extra)+'px';
  };
  return view;
}

function renderOfflineWindow(host,key) {
  const mail = key==='mail54';
  const hidden = mail?['DetailView','NoMailView']:['NewMsgIcon'];
  const friendLabels={FriendListButton:'Bạn bè',EnemyListButton:'Đối thủ',SearchFriendButton:'Tìm bạn',
    MessageButton:'Tin nhắn',FlowerRankingButton:'Xếp hạng tặng hoa'};
  const window = playerXml(mail?'MailBoxWindow':'FriendManagerWindow',host,{
    visible:node=>hidden.includes(node.id)?false:undefined,
    text:node=>node.id==='DescriptionInfo'?(mail?'Hộp thư':'Bạn bè'):'',
    bind:bindXmlDev({
      OnGoBackButtonPressed:{label:'Quay lại',action:back54},
      FriendListButton:routeButtonDev('Danh sách bạn bè','friendListDev'),
      SearchFriendButton:routeButtonDev('Tìm bạn','friendSearchDev'),
      MessageButton:routeButtonDev('Tin nhắn','friendMessageDev'),
      EnemyListButton:routeButtonDev('Đối thủ','enemyListDev'),
      FlowerRankingButton:routeButtonDev('Xếp hạng tặng hoa','flowerRankNative')
    })
  });
  if(!mail)for(const [id,label] of Object.entries(friendLabels)){
    const button=window.node(id);
    if(button)nativeLabel(button,label,8,0,177,120,24);
  }
  const hint=el('p',mail?'Chưa có thư':'Tính năng xã hội chưa mở',window.layer);
  hint.className='player-locked-note';
  placeDev(hint,44,mail?400:730,552,54);
  return window;
}

function renderPlayerSceneDev(key) {
  const previous = [...pane.children];
  pane.replaceChildren();
  const scene = el('div',null,pane);
  scene.dataset.nativePage=key;
  scene.className = 'player-scene player-scene-'+key;
  const content = el('section',null,scene);
  content.className = 'player-content';
  content.setAttribute('aria-label',({home:'Đại sảnh',bag:'Túi đồ',formation87:'Đội hình',mail54:'Hộp thư',friends54:'Bạn bè'})[key]??labels[key]??'Cửa sổ trò chơi');
  const layer = nativeFeatureViews[key]?.(content) || (getNativeWindow(key)
    ? renderRegisteredWindow(content,key,previous) : renderOfflineWindow(content,key));
  if(key==='equipment88'||key==='bag')mountedPlayerLayers.push(layer);
  if(layer.fit){
    const fit=()=>{if(scene.clientWidth)layer.fit(Math.max(0,Math.round(scene.clientHeight/scene.clientWidth*640)-960));};
    const observer = new ResizeObserver(fit);
    observer.observe(scene);
    mountedPlayerLayers.push({dispose:()=>observer.disconnect()});
    fit();
  }
  if (layer.wantsHeader!==false) {
    const header = el('div',null,scene);
    header.className = 'player-header';
    renderPlayerHeader(header);
  }
  if (key==='home'||layer.wantsDock) {
    const dock = el('nav',null,scene);
    dock.className = 'player-dock';
    dock.setAttribute('aria-label','Điều hướng chính');
    renderPlayerDock(dock);
  }
}

const originalPlayerRoute = openPage;
Object.assign(labels,{
  mdhNewbieR1:'Quà tân thủ',mdhEventFreeV32:'Quà Free',mdhEventLegacyOnlineV32:'Quà Online khác',mdhAltarRankRefV32:'Bảng Xếp Hạng Thần Đàn',mdhEventOnlineV32:'Quà Online',mdhEventExchangeV32:'Đổi Thưởng',mdhEventPotV32:'Đập Rượu',mdhEventTreasureV32:'Rút Thưởng',
  jiangHuJiNative:'Giang Hồ Ký',
  heroManageDev:'Quản lý Võ Hiệp',pickStarDev:'Tăng sao',pickTrainingDev:'Bồi dưỡng',pickAdvanceDev:'Đột phá',pickSkillDev:'Kỹ năng',pickAwakeDev:'Kinh mạch',pickInternalDev:'Nội công',growthSelectDev:'Chọn võ hiệp tăng cấp',relicBookDev:'Bảo vật phổ',arenaRankDev:'Xếp hạng vượt ải',rechargeDev:'Nạp vàng',
  guildCreateDev:'Tạo bang',guildShopDev:'Tiệm bang',vipWeekDev:'Quà VIP hằng tuần',monthCardDev:'Thẻ tháng',soulShopDev:'Tiệm Võ Hồn',
  friendListDev:'Danh sách bạn bè',friendSearchDev:'Tìm bạn',friendMessageDev:'Tin nhắn',enemyListDev:'Đối thủ'
});
route74('relicBookDev',()=>{
  itemBookPage101();
  [...pane.querySelectorAll('button')].find(button=>button.textContent==='Bảo vật')?.click();
});
// V9: all these routes have the same empty renderer. The final scene painter stays unchanged.
const groupedPlayerKeysV9 = [];
for(const [key,spec] of Object.entries(nativeWindows)){
  if(typeof spec==='object'&&spec.locked)groupedPlayerKeysV9.push(key);
}
groupedPlayerKeysV9.push(...Object.keys(nativeFeatureViews));
routeGroup74(groupedPlayerKeysV9,()=>{});
const batchPlayerRoute=openPage;

function paintPlayerRoute() {
  const enabled = usePlayerXmlDev && playerScreens.has(page);
  document.body.classList.toggle('player-xml-active',enabled);
  if (enabled && pane.firstElementChild?.dataset.nativePage===page) return;
  for (const view of mountedPlayerLayers) view.dispose();
  mountedPlayerLayers = [];
  playerHeaderDev = null;
  if (enabled) renderPlayerSceneDev(page);
}
openPage = function (requested) {
  if(requested==='mdhDailyTowerV20'||requested==='mdhDailyLunV20'){section53=requested==='mdhDailyTowerV20'?4003:6001;mission53=null;requested='pve';}
  if(requested==='mdhDailyTrainV20'||requested==='mdhDailySeniorTrainV20'){heroTrainingModeDev=requested==='mdhDailySeniorTrainV20'?2:1;requested='pickTrainingDev';}
  const alias = {growth:'growthSelectDev',team:'formation87',partners93:'formation87',beast:'beastLab95'};
  const key = usePlayerXmlDev?(alias[requested]||requested):requested;
  const current = page;
  (usePlayerXmlDev?batchPlayerRoute:originalPlayerRoute)(key);
  if (page===current && key!==page) return;
  paintPlayerRoute();
  if(key==='home'&&page==='home'){void mdhOnlineRecordV32();mdhNewbieAutoR1();}
  if (!usePlayerXmlDev&&page==='setup54'&&!pane.querySelector('[data-player-mode]')) {
    btn('Dùng giao diện XML',()=>{usePlayerXmlDev=true;openPage('home')},pane).dataset.playerMode='true';
  }
};
// The campaign and reward claims can redraw their screen without navigating.
const nativePageRedraw = new MutationObserver(paintPlayerRoute);
nativePageRedraw.observe(pane,{childList:true});
const originalPlayerPopup = popup16;
let popupFrameDev;
popup16 = function(title) {
  const body = originalPlayerPopup(title);
  if (!usePlayerXmlDev || !playerScreens.has(page)) return body;
  if (!popupFrameDev) {
    const xml = xmlNodes19('ShowMessageWindow')[0];
    const frame = id=>xml.querySelector('[id="'+id+'"]');
    popupFrameDev = {
      top:frame('TopFrame').getAttribute('src'),
      center:frame('CenterFrame').getAttribute('src'),
      bottom:frame('BottomFrame').getAttribute('src'),
      width:Number(frame('TopFrame').getAttribute('width')),
      height:Number(frame('TopFrame').getAttribute('height'))
    };
  }
  const head=modal16.querySelector('.modalHead16');
  head.style.setProperty('--native-popup-top','url("'+popupFrameDev.top+'")');
  head.style.setProperty('--native-popup-title-ratio',String(popupFrameDev.height/popupFrameDev.width));
  body.style.setProperty('--native-popup-center','url("'+popupFrameDev.center+'")');
  body.style.setProperty('--native-popup-bottom','url("'+popupFrameDev.bottom+'")');
  body.classList.add('player-dialog-payload');
  return body;
};
const originalPlayerHeader = updateHeader54;
updateHeader54 = function () {
  originalPlayerHeader();
  repaintPlayerHeader();
  const gold=pane.querySelector('.player-scene-shop14 [data-xml-id=GoldNum]');
  if(gold)gold.textContent=f12(saved.bag[21]||0);
};

// Only the four affected daily tasks get explicit destinations, instead of the generic openWindow mapping.
const mdhDailyRouteBeforeV20=daily72Route;
daily72Route=function(task){
 const route=task.conditionType===114?['mdhDailyTowerV20','requireLevelSpecialMission']:task.conditionType===123?['mdhDailyLunV20',null,26]:task.conditionType===122?[task.conditionParam===2?'mdhDailySeniorTrainV20':'mdhDailyTrainV20','requireLevelTraining']:null;
 if(!route)return mdhDailyRouteBeforeV20(task);const need=route[2]||Number(DB.global_setting[route[1]]?.value)||1;if(daily72Level()<need)return {ok:false,text:'Mở cấp '+need};return {ok:true,page:route[0]};
};
for(const id of [114,122,123])daily72Live.add(id);
// Recover only same-day completions with stored PvE evidence; no invented old training counts.
const mdhDailyReadBeforeV20=daily72Read;
daily72Read=function(now=Date.now()){
 const d=mdhDailyReadBeforeV20(now),day=new Date(now+2*3600000).toISOString().slice(0,10),normal=x=>String(x||'').split('-').map(Number).join('-');
 if(normal(d.day)!==normal(day))return d;
 const p=saved.pve53,l=saved.mdhSpecialPveV20?.[6001],tower=normal(p?.day)===normal(day)&&sections53[4003]?.missions?.some(id=>(p.winsToday?.[id]||0)>0),lun=l?.day===day&&(l.next>1||l.phase==='ended');
 for(const [condition,ok] of [[114,tower],[123,lun]])if(ok)for(const t of daily72Tasks){const key=String(t.id);if(t.conditionType===condition&&t.conditionParam===0&&t.conditionValue===1&&daily72Level()>=t.requireLevel&&!d.done.includes(key)){d.progress[key]=1;d.done.push(key);}}
 return d;
};
// Compact purchase window using the actual original message-frame and button artwork.
showBuyEnergy84=function(){
 const q=energyQuote84();let action,status;
 const {view,close}=nativeOverlay('ShowMessageWindow',close=>({hide:['BgView','OKButton','CancleButton'],words:{Title:'',MessageInfo:''}}));
 const p=view.layer;const art=(n,x,y,w,h)=>nativeArt(p,'png/ui/generalBackground/'+n,x,y,w,h);const text=(t,x,y,w,h,z=23)=>nativeLabel(p,t,x,y,w,h,z);
 art('reward_message_top.png',70,310,499,57);art('message_title_bg.png',77,325,485,43);text('Mua thể lực',77,326,485,40,29);art('reward_message_center.png',70,367,499,244);art('reward_message_bottom.png',70,611,499,18);
 nativeArt(p,'png/ui/windows/AllianceHallWindow/energy_icon.png',102,380,58,58);text('Thể lực +'+q.gain,162,381,375,54,27);text('Hiện tại: '+q.state.energy+'/'+energyCap53+'   ·   Lượt '+q.count+'/'+energyLimit84,90,441,460,36,21);
 nativeArt(p,'png/item/resource/Yuan_bao_01_small.png',235,478,36,36);text(f12(q.cost)+' Vàng',274,478,130,36,24);
 status=text(q.reason||'Xác nhận mua thêm thể lực?',90,513,460,32,19);status.setAttribute('role','status');
 action=supplementButton(p,'Mua','png/ui/generalButtons/green_small_btn.png',118,548,190,60,()=>{if(action.disabled)return;try{buyEnergy84(q);close();}catch(e){status.textContent=e.message;action.disabled=true;}});action.disabled=!!q.reason;
 supplementButton(p,'Đóng','png/ui/generalButtons/cancle_btn.png',330,548,190,60,close);
};

setVersion81('107 · UI');
document.title = 'Mộng Đại Hiệp · Online';
openPage('home');


// Hide only rule-entry controls throughout game UI, not gameplay rules or configuration.
(function mdhHideRuleControlsV32(){
 const ids=new Set(['buttonrule','displayrule','gotorulewindowbutton','rule','rulebtn','rulebtnlabel','rulebtnon','rulebutton','ruleicon','rulelabel','rulelable','rulesbutton','rulesbuttonbg','searchrulebtn','treasurebowlrulebutton']);
 const normalize=s=>String(s||'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().trim();
 function match(e){const id=String(e.dataset?.xmlId||'').toLowerCase(),cb=String(e.dataset?.xmlCallback||'');const text=[e.getAttribute('aria-label'),e.getAttribute('title'),e.textContent].map(normalize);return ids.has(id)||(/^(?:on)?(?:check|show|open|display|search|goTo|press)?rule(?:info|panel|window)?(?:button|btn)?(?:pressed|click|clicked)?$/i.test(cb))||(e.matches('button,[role="button"]')&&(text.some(t=>t==='quy tac'||t==='luat choi')||Array.from(e.querySelectorAll('img')).some(im=>/\/(?:button_rule|rule_btn|rule_button)(?:_on|_off)?\.png(?:\?.*)?$/i.test(im.getAttribute('src')||''))));}
 function scan(root){if(root.nodeType!==1&&root.nodeType!==9)return;const selector='button,[role="button"],[data-xml-id]';const all=[...(root.matches?.(selector)?[root]:[]),...root.querySelectorAll(selector)];for(const e of all){if(!match(e))continue;e.hidden=true;e.style.setProperty('display','none','important');if(e.matches('button')){e.disabled=true;e.tabIndex=-1;}}}
 scan(document);new MutationObserver(records=>{for(const r of records){if(r.type==='childList'){for(const n of r.addedNodes)scan(n);if(r.target.nodeType===1){const b=r.target.closest?.('button,[role="button"]');if(b)scan(b);}}else if(r.target.nodeType===1)scan(r.target);}}).observe(document.documentElement,{childList:true,subtree:true,attributes:true,attributeFilter:['aria-label','title','data-xml-id','data-xml-callback']});
})();
