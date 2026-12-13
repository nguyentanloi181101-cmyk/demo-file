'use strict';

// Slots and controls declared by the original windows. The payload keeps the
// live DOM built by the offline feature, including its listeners and state.
const nativeWindowGroups = {
  campaign: {
    pve: () => section53
      ? {xml:'SelectBattleWindow', slot:'TaskList', hide:['BgMask','ChapterStarStatus','DeleteCheerButton','ChapterName','GoToPVEBattleRankButtonView','SaodangView'], header:false,
         controls:{OnBackToHomeButtonPressed:['Đại sảnh','home']}, caption:[116,6]}
      : {xml:'BattleMainWindow', slot:'MapViewContainer', inset:[0,105,0,48], header:false,
         hide:['ScrollUpButton','ScrollDownButton','WeeklyTaskAttackCountLeftBG'],
         controls:{OnGoToWeeklyActivityBattlWindowPressed:['Ải hằng tuần','weekly54']}, caption:[158,27]},
    weekly54:{xml:'WeeklyActivityBattleWindow', slot:'TaskList', inset:[0,0,10,0], header:false, locked:'Lịch và lượt mở ải cần dữ liệu máy chủ.',
      controls:{GoToMainBattleWindowButton:['Vượt ải','pve']}, caption:[155,22]},
    arena14:{xml:'SelectArenaBattleWindow', slot:'ArenaList', inset:[0,0,10,0], header:false, locked:'Đối thủ và lượt đấu cần dữ liệu máy chủ.',
      links:[['Đổi điểm Tỷ Võ','rewardExchange104']], hide:['SkyBuffIconView','RulePanelView','SkyBuffBtnView','SkyBuffView'], caption:[165,24]},
    arenaRankDev:{xml:'PVEBattleRankWindow', locked:'Bảng xếp hạng cần dữ liệu máy chủ.'}
  },
  heroes: {
    heroes:{xml:'AllHerosWindow',slot:'HeroList',inset:[0,0,0,44], hide:['BottomSellPanel']},
    roster74:{xml:'AllHerosWindow',slot:'HeroList',inset:[0,0,0,36],hide:['BottomSellPanel']},
    heroBook99:{xml:'BookWindow',caption:false,slot:'HeroView/ListView',hide:['Bar','BarBg'],show:['HeroView'],
      controls:{ShowHeroView:['Võ hiệp phổ','heroBook99'],ShowEquipView:['Trang bị','itemBook101'],ShowEquip2View:['Bảo vật','relicBookDev']}},
    itemBook101:{xml:'BookWindow',caption:false,slot:'EquipView/ListView',hide:['Bar','BarBg','HeroView'],show:['EquipView'],
      controls:{ShowHeroView:['Võ hiệp phổ','heroBook99'],ShowEquipView:['Trang bị','itemBook101'],ShowEquip2View:['Bảo vật','relicBookDev']}},
    relicBookDev:{xml:'BookWindow',caption:false,slot:'Equip2View/ListView',hide:['Bar','BarBg','HeroView'],show:['Equip2View'],
      controls:{ShowHeroView:['Võ hiệp phổ','heroBook99'],ShowEquipView:['Trang bị','itemBook101'],ShowEquip2View:['Bảo vật','relicBookDev']}},
    shards74:{xml:'PieceWindow',slot:'ListView',hide:['CheckUseNumView']},
    shards82:{xml:'PieceWindow',slot:'ListView',hide:['CheckUseNumView']},
    summon:{xml:'CallHeroWindow', hide:['CommonCover','HighCover','TenCover','HighCallHint','ItemView','PriceIcon','TipView','ProfileView','Quality','Quality2','Quality3'],
      area:[0,195,640,725], back:[3,149], widgets:['.call-scene74','.call-balance74','.actions16']},
    advance92:{xml:'HeroBreakthroughWindow',area:[17,249,606,675]},
    martial96:{xml:'UpgradeHeroWindow',area:[20,250,600,676],hide:['SiillTip','FXVIEWLEFT','FXVIEWRIGHT']},
    partners93:{xml:'SelectPartnerWindow',area:[5,224,630,704]}
  },
  gear: {
    accessories89:{xml:'TrumpWindow',slot:'ListView',controls:{OnPieceButtonPieces:['Mảnh Bảo vật','shards82']}},
    relic:{xml:'TrumpWindow',slot:'ListView',controls:{OnPieceButtonPieces:['Mảnh Bảo vật','shards82']}},
    pet:{xml:'CleverAnimalWindow',slot:'ListView',controls:{OnPieceButtonPieces:['Mảnh Linh thú','shards82']}},
    beastLab95:{xml:'CLeverAnimalUpgradeWindow',area:[18,245,604,681]},
    petProfile94:{xml:'MythicalAnimalsWindow',header:false,area:[30,241,580,690], hide:['PagingView','PagingTitleView']},
    pet14:{xml:'MythicalAnimalsWindow',header:false,area:[30,241,580,690], hide:['PagingView','PagingTitleView'],
      widgets:['.pet-summary78','.pet-player-links-dev'], links:[['Thần thú','petProfile94']]},
    gem:{xml:'BagWindow',slot:'BagList',hide:['BottomEquipPanel','BottomItemPanel','MaskBg','UseGemNumView','CheckUseNumView','GemBagBtn','PieceBagBtn']},
    magic:{xml:'EquipmentWindow',slot:'HeroContainer',hide:['MainPanel','BottomItemPanel','BigEffectView']},
    forge:{xml:'EquipmentWindow',slot:'HeroContainer',hide:['MainPanel','BottomItemPanel','BigEffectView']},
    jewel:{xml:'BagWindow',slot:'BagList',hide:['BottomEquipPanel','BottomItemPanel','MaskBg','UseGemNumView','CheckUseNumView','GemBagBtn','PieceBagBtn']},
    equip:{xml:'EquipmentWindow',slot:'HeroContainer',hide:['MainPanel','BottomItemPanel','BigEffectView']}
  },
  shop: {
    shop14:{xml:'ShopWindow',header:false,caption:false,slot:'ShopPagesView',inset:[38,0,38,3],
      hide:['BottomEquipPanel','BottomItemPanel','CheckBuyNumView','BuyBtnView','ScrollUpButton','ScrollDownButton','LeftBtn','RightBtn','VipIcon','VipWordView'],
      controls:{OnGoToBagButtonPressed:['Túi đồ','bag'],OnAddYuanbaoBtnClick:['Nạp vàng','rechargeDev']},
      text:{GoldNum:()=>f12(saved.bag[21]||0)},widgets:['.shop73-tabs','.shop73-list']},
    mystery73:{xml:'JuniorMarketWindow',locked:'Danh sách hàng và lượt làm mới cần dữ liệu máy chủ.',
      controls:{OnGoToBagButtonPressed:['Túi đồ','bag']}},
    piece54:{xml:'PieceShopWindow',locked:'Danh sách hàng và lượt mua cần dữ liệu máy chủ.',links:[['Cửa hàng','shop14']]},
    vip85:{xml:'VipWindow',slot:'VipPagesView',controls:{OnTopUpBtnClicked:['Nạp vàng','rechargeDev']},hide:['ScrollUpButton','ScrollDownButton','LeftBtn','RightBtn'],caption:[105,161]},
    rewardExchange104:{xml:'ExchangeItemsWindow',slot:'RewardListView',hide:['CheckBuyNumView'],links:[['Tích Cực','quest14']]},
    rechargeDev:{xml:'RechargeWindow',locked:'Nạp vàng cần xác nhận của máy chủ.'},
    vipWeekDev:{xml:'VipWeeklyGifts',locked:'Quà tuần cần lịch và quyền nhận VIP từ máy chủ.'},
    monthCardDev:{xml:'MonthCardWindow',locked:'Thông tin thẻ tháng và lượt nhận cần máy chủ.'},
    soulShopDev:{xml:'SoulShopWindow',slot:'ItemList',locked:'Cần số dư Võ Hồn và danh sách hàng của máy chủ.'}
  },
  activities: {
    quest14:{xml:'DailyTaskWindow',extend:true,slot:'RightPartListView',hide:['NewPointView','ProgressBg','progress','progressView']},
    daily72:{xml:'DailyTaskWindow',extend:true,slot:'RightPartListView',hide:['NewPointView','ProgressBg','progress','progressView']},
    rewardHub104:{xml:'TaskWindow',slot:'MainWindow/RightPart'},
    achievement104:{xml:'TaskWindow',slot:'MainWindow/RightPart',locked:'Cần dữ liệu thành tựu tài khoản để xem tiến độ và nhận thưởng.',
      links:[['Tích Cực','quest14'],['Nhiệm vụ và phần thưởng','rewardHub104']]},
    activities54:{xml:'ActivitysWindow',slot:'PageViewContainer',header:false, hide:['BgView','ActivitysList','Road','ScrollUpButton','ScrollDownButton'],
      widgets:['.encounter-strip75','.encounter-scene75','.story-panel74 > p[role="status"]','.player-game-links'],back:[3,22],caption:[110,28]},
    elements54:{xml:'FiveElementWindow',locked:'Lịch thi đấu và kết quả Ngũ hành cần dữ liệu máy chủ.'},
    guild14:{xml:'AllianceHallWindow',header:false,caption:[111,68],area:[32,225,576,515],links:[['Tạo bang','guildCreateDev'],['Tiệm bang','guildShopDev']], locked:'Thông tin bang, thành viên và quyền hành động cần dữ liệu máy chủ.'},
    guildCreateDev:{xml:'AllianceCreateWindow',locked:'Máy chủ xác nhận tên và điều kiện tạo bang.'},
    guildShopDev:{xml:'AllianceShopWindow',locked:'Cần số dư và danh sách hàng của bang.'}
  },
  account: {
    setup54:{xml:'SetupWindow',area:[45,670,550,268],
      hide:['OfficialButton','ChangeNameButton','SoundOpenButton','SoundCloseButton','CustomerServiceButton','InviteButton','AchievementsButton','BackLoginButton',
        'PlatformButton','CompleteMessageButton','RegisterNameButton','AntiAddictionButton','PrivacyButton','ClearButton','PhoneRateButton'],
      controls:{NoticeButton:['Thông báo','notice54'],GiftButton:['Quà tặng','gift54']}, buttonLabels:{NoticeButton:'Thông báo',GiftButton:'Quà tặng'},
      widgets:['.actions16 > button']},
    notice54:{xml:'SystemNoticeWindow',slot:'NoticeList',hide:['DetailView','MessageWindow','ScrollUpButton','ScrollDownButton'],header:false,
      locked:'Danh sách thông báo cần dữ liệu máy chủ.',caption:[47,60]},
    gift54:{xml:'GiftWindow',locked:'Mã quà cần được xác thực và cấp vật phẩm từ máy chủ.'},
    friendListDev:{xml:'FriendListWindow',locked:'Danh sách bạn bè cần dữ liệu máy chủ.'},
    friendSearchDev:{xml:'FriendSearchWindow',locked:'Tìm người chơi cần dữ liệu máy chủ.'},
    friendMessageDev:{xml:'FriendMessageWindow',locked:'Tin nhắn cần dữ liệu máy chủ.'},
    enemyListDev:{xml:'EnemyListWindow',locked:'Danh sách đối thủ cần dữ liệu máy chủ.'}
  }
};

const nativeWindows = Object.assign({},...Object.values(nativeWindowGroups));
// These windows show the common Dock in their Lua onShow handler.
const dockedWindows = new Set([
  'AllHerosWindow','BookWindow','PieceWindow','CallHeroWindow','HeroBreakthroughWindow','UpgradeHeroWindow',
  'MythicalAnimalsWindow','PieceShopWindow','ExchangeItemsWindow','MonthCardWindow','SoulShopWindow',
  'ActivitysWindow','FiveElementWindow','AllianceHallWindow','AllianceCreateWindow','AllianceShopWindow',
  'SetupWindow','FriendListWindow','FriendSearchWindow','FriendMessageWindow','EnemyListWindow'
]);

const nativeBackCallbacks = new Set([
  'OnGoBackButtonPressed','OnGoBackBtnPressed','OnGoBackBtnPrssed','OnBackButtonPressed','OnBackBtnPressed',
  'GoBack','OnCloseBtnPressed','CloseClickedFunction'
]);

function getNativeWindow(key) {
  const spec = nativeWindows[key];
  return typeof spec==='function'?spec():spec;
}

function prepareNativePayload(key,nodes,spec) {
  const source=document.createElement('div');
  source.append(...nodes);
  for(const element of source.querySelectorAll('.window-nav54,.heading16,.heading6,.back16,.uiNav19')) {
    if (element.matches('.window-nav54')) {
      const tools=el('div',null,source);
      tools.className='player-port-actions';
      for (const button of [...element.querySelectorAll('button')]){
        if (['Mua thể lực','Dược thể lực'].includes(button.textContent.trim()))tools.append(button);
      }
      if (!tools.children.length)tools.remove();
    }
    if (key==='pve'&&element.matches('.heading16')) {
      element.querySelector('h2')?.remove();
      for(const button of element.querySelectorAll('button')) {
        if (/Đại sảnh/i.test(button.textContent)) button.remove();
      }
      continue;
    }
    element.remove();
  }
  for (const button of source.querySelectorAll('button')) {
    if (/^(Bố cục|Xem bố cục|Mở bố cục|Tra cứu|Công cụ nghiên cứu|Tài nguyên và nghiên cứu|Kiểm kê giao diện|‹ Đại sảnh|Về bản V)/i.test(button.textContent.trim())) button.remove();
  }
  for (const element of source.querySelectorAll('.d72-note-box,.shop73-top,.player-legacy-title'))element.remove();
  for (const child of [...source.children]) if (child.matches('h1,h2'))child.remove();

  if (key==='activities54') {
    const strip=source.querySelector('.encounter-strip75');
    const links=el('div',null,source);
    links.className='player-game-links';
    for(const [label,destination] of [['Tích Cực','quest14'],['Ải hằng tuần','weekly54'],['Đấu trường','arena14'],['Thần thú','pet14']])link74(links,label,destination);
    if (strip) strip.dataset.nativeActivityStrip='true';
  }
  if (key==='setup54') {
    for(const control of source.querySelectorAll('.actions16 .art-button54'))control.remove();
    const row = el('div',null,source);
    row.className='actions16';
    btn('Nâng cao',advanced68,row);
    btn(usePlayerXmlDev?'Dùng giao diện V107':'Dùng giao diện XML',()=>{
      usePlayerXmlDev=!usePlayerXmlDev;
      openPage('home');
    },row);
  }
  if (key==='vip85') {
    const actions=el('div',null,source);
    link74(actions,'Quà VIP hằng tuần','vipWeekDev');
    link74(actions,'Thẻ tháng','monthCardDev');
  }
  if (key==='pet14') source.querySelector('.pet-summary78')?.classList.add('player-pet-card');
  if (key==='pve'&&!section53) source.classList.add('player-campaign-map');
  if (spec.widgets) {
    const nodes=[...source.querySelectorAll(spec.widgets.join(','))];
    source.replaceChildren(...nodes.filter(node=>!nodes.some(parent=>parent!==node&&parent.contains(node))));
  }
  return source;
}

function isNativeWindowNode(node,path) {
  return path.split('/').reverse().every((id,index)=>{
    let ancestor=node;
    for (let i=0;i<index&&ancestor;i++) ancestor=ancestor.parentElement;
    return ancestor?.id===id;
  });
}

function renderRegisteredWindow(host,key,nodes) {
  const spec=getNativeWindow(key);
  const more=Object.fromEntries(Object.entries(spec.controls||{}).map(([callback,[label,target]])=>
    [callback,routeButtonDev(label,target)]));
  const isBack=node=>nativeBackCallbacks.has(node.getAttribute('onClick')) || /^(Back|Close)(Button|Btn)d*$/i.test(node.id);
  let nativeBack=false;
  let payload;
  const view=playerXml(spec.xml,host,{
    visible:node=>{
      if(spec.hide?.some(path=>isNativeWindowNode(node,path)))return false;
      if(spec.show?.some(path=>isNativeWindowNode(node,path)))return true;
      if(spec.slot&&isNativeWindowNode(node,spec.slot))return true;
    },
    bind:node=>{
      const handler=node.getAttribute('onClick');

      if (isBack(node)) {
        if (nativeBack) return;
        nativeBack=true;
        return {label:'Quay lại',action:key==='pve'&&section53?()=>{section53=mission53=null;campaignPage53()}:back54};
      }
      if (handler==='ToCloseMusic'||handler==='ToOpendMusic') {
        return {label:'Nhạc nền',action:async()=>{
          await sound.onclick();
          view.node('MusicCloseButton').hidden=!audio.paused;
          view.node('MusicOpenButton').hidden=audio.paused;
        }};
      }
      return more[node.id]||more[handler];
    },
    text:node=>spec.text?.[node.id]?.() ?? (spec.locked?'':undefined)
  });

  const slot=spec.slot&&Array.from(view.layer.querySelectorAll('[data-xml-id]')).find(element=>{
    const path=spec.slot.split('/');
    if (element.dataset.xmlId!==path.at(-1)) return false;
    if (path.length===1||path[0]==='MainWindow') return true;
    return Boolean(element.parentElement.closest('[data-xml-id="'+path[0]+'"]'));
  });
  const inset=spec.inset||[0,0,0,0];
  let mount=slot;
  if (!mount) {
    const area=spec.area||[27,241,586,687];
    mount=el('div',null,view.layer);
    mount.className='originalNode19 player-window-area';
    placeDev(mount,...area);
  }
  if (slot) {
    slot.classList.add('player-window-slot');
    const [left,top,right,bottom]=inset;
    const originalWidth=parseFloat(slot.style.width), originalHeight=parseFloat(slot.style.height);
    const originalLeft=parseFloat(slot.style.left), originalTop=parseFloat(slot.style.top);
    placeDev(slot,originalLeft+left,originalTop+top,originalWidth-left-right,originalHeight-top-bottom);
  }
  for(const button of view.layer.querySelectorAll('button[aria-disabled=true]'))button.tabIndex=-1;
  mount.replaceChildren();
  mount.classList.add('player-window-scroll');
  mount.tabIndex=0;
  mount.setAttribute('aria-label','Nội dung '+(labels[key]||key));
  if (spec.locked) {
    const width=parseFloat(mount.style.width);
    const status=nativeLabel(mount,spec.locked,18,18,width-36,66,25);
    status.setAttribute('role','status');
    (spec.links||[]).forEach(([label,target],index)=>{
      const link=placeDev(imageButtonDev(mount,label,'png/ui/generalButtons/blue_normal_btn.png',
        ()=>openPage(target)),18+index*168,94,158,62);
      nativeLabel(link,label,5,0,148,62,20);
    });
  } else {
    payload=prepareNativePayload(key,nodes,spec);
    payload.classList.add('player-window-payload');
    mount.append(payload);
    for(const [label,target] of spec.links||[])link74(payload,label,target);
  }
  for(const [id,label] of Object.entries(spec.buttonLabels||{})){
    const node=view.node(id);
    if(node)el('span',label,node).className='player-button-text';
  }
  if(key==='setup54'){
    view.node('MusicCloseButton').hidden=!audio.paused;
    view.node('MusicOpenButton').hidden=audio.paused;
  }

  if (!nativeBack) {
    const box=spec.back||[3,spec.header===false?14:166];
    const button=imageButtonDev(view.layer,'Quay lại','png/ui/generalButtons/back_btn.png',back54);
    placeDev(button,...box,94,72);
  }
  if (spec.caption!==false) {
    const caption=el('h1',({pve:'Vượt ải',daily72:'Tích Cực'})[key]||labels[key]||menu16[key]||key,view.layer);
    caption.className='player-window-caption';
    placeDev(caption,...(spec.caption||[108,169]),385,62);
  }
  view.wantsHeader=spec.header!==false;
  view.wantsDock=dockedWindows.has(spec.xml);
  if(spec.extend)view.fit=extra=>{
    const height=parseFloat(mount.dataset.baseHeight||(mount.dataset.baseHeight=String(parseFloat(mount.style.height))));
    mount.style.height=height+Math.min(extra,480)+'px';
  };
  return view;
}
