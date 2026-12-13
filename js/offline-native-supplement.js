'use strict';

const supplementBack={label:'Trở về',action:()=>back54()};
const serverUnavailable='Cần kết nối máy chủ';
const mainCorner='png/ui/windows/HomeWindow/corner_base.png';

function supplementWindow(host,name,{hide=[],show=[],controls={},words={},images,root,header=false}={}){
  const view=playerXml(name,host,{
    localAnchors:true,
    root,
    visible:node=>hide.includes(node.id)||node.getAttribute('src')===mainCorner?false:show.includes(node.id)?true:undefined,
    bind:bindXmlDev({BackButton:supplementBack,OnGoBackButtonPressed:supplementBack,
      OnPressBackButton:supplementBack,CloseClickedFunction:supplementBack,...controls}),
    text:node=>words[node.id]||'',
    images
  });
  view.layer.querySelectorAll('button[aria-disabled=true]').forEach(button=>{button.disabled=true;});
  view.wantsHeader=header;
  return view;
}

function supplementText(view,id,text){
  const node=view.node(id);
  if(!node)return;
  if(node.tagName==='BUTTON'){
    nativeLabel(node,text,0,0,parseFloat(node.style.width),parseFloat(node.style.height),22);
  }else node.textContent=text;
}

function supplementNotice(parent,text,x,y,w=520){
  const label=nativeLabel(parent,text,x,y,w,49,23);
  label.setAttribute('role','status');
  return label;
}

function supplementButton(parent,label,art,x,y,w,h,action){
  const button=placeDev(imageButtonDev(parent,label,art,action),x,y,w,h);
  button.disabled=!action;
  nativeLabel(button,label,2,0,w-4,h,23);
  return button;
}

function supplementItem(parent,id,quantity,x,y,frame=nativeFrameDir+'item_bg.png'){
  nativeArt(parent,frame,x,y,83,83);
  nativeArt(parent,ITEMICONS[id],x+5,y+5,73,73);
  nativeLabel(parent,'×'+f12(quantity),x+34,y+56,46,22,19);
}

function nativeOverlay(xml,options){
  const dialog=el('dialog',null,document.body);
  dialog.className='native-xml-dialog';
  const close=()=>dialog.close();
  const view=supplementWindow(dialog,xml,options(close));
  dialog.addEventListener('close',()=>{view.dispose();dialog.remove();},{once:true});
  dialog.showModal();
  return {view,close};
}

function nativeNotice(title,message,confirm){
  const {view}=nativeOverlay('ShowMessageWindow',close=>({
    words:{Title:title,MessageInfo:message},
    hide:confirm?[]:['CancleButton'],
    controls:{
      OKButton:{label:confirm?'Đồng ý':'Đóng',action:()=>{close();confirm?.();}},
      CancleButton:{label:'Hủy',action:close}
    }
  }));
  supplementText(view,'OKButton',confirm?'Đồng ý':'Đóng');
  supplementText(view,'CancleButton','Hủy');
  // ConfigViewScale uses a 120 px message minimum and 130 px button area.
  const messageHeight=Math.max(120,(message.split('\n').length+Math.floor(message.length/32))*28+40);
  const height=57+messageHeight+130+18;
  placeDev(view.node('BgView'),0,(960-height)/2,640,height);
  placeDev(view.node('CenterFrame'),70.5,57,499,messageHeight+130);
  placeDev(view.node('BottomFrame'),70.5,height-18,499,18);
  placeDev(view.node('MessageInfo'),100,77,440,messageHeight);
  placeDev(view.node('OKButton'),confirm?149:245,height-100,151,72);
  if(confirm)placeDev(view.node('CancleButton'),340,height-100,151,72);
}

function nativeRewards(title,rewards,{hideNames=false}={}){
  const {view}=nativeOverlay('ShowRewardsWindow',close=>({
    hide:['TitleIcon'],
    words:{Title:title},
    controls:{CloseButton:{label:'Đóng',action:close}}
  }));
  supplementText(view,'CloseButton','Đóng');
  const rows=Object.values(rewards).filter(r=>!mdhFrozenPieceR4(r.id));
  const rowPitch=hideNames?92:110;
  const rowsHeight=Math.ceil(rows.length/5)*rowPitch;
  const visibleHeight=Math.min(rowsHeight,490);
  const height=57+visibleHeight+130+18, top=(960-height)/2;
  const rewardsList=placeDev(view.node('RewardsList'),37,top+80,566,visibleHeight);
  placeDev(view.node('BgView'),0,top,640,height);
  placeDev(view.node('CenterFrame'),70.5,57,499,visibleHeight+130);
  placeDev(view.node('BottomFrame'),70.5,height-20,499,18);
  placeDev(view.node('CloseButton'),172.5,top+108+visibleHeight,295,69);
  const list=nativeList(rewardsList,rowsHeight);
  list.style.minHeight=visibleHeight+'px';
  rows.forEach(({id,value},i)=>{
    const x=(566-(Math.min(rows.length,5)*88))/2+i%5*88,y=Math.floor(i/5)*rowPitch;
    const mdhGreenR2=Number(id)<0&&typeof mdhGiangHoHeroR2==='function'?mdhGiangHoHeroR2(id):null;
    if(mdhGreenR2){nativeArt(list,nativeFrameDir+'green_bg.png',x,y,83,83);nativeArt(list,'png/role/'+mdhGreenR2[5]+'/portrait/3.png',x+5,y+5,73,73);nativeArt(list,nativeFrameDir+'green_frame.png',x,y,83,83);nativeLabel(list,'×'+f12(value),x+34,y+56,46,22,19);}else supplementItem(list,id,value,x,y,'png/ui/generalBackground/reward_item_background.png');
    if(!hideNames){
      const label=nativeLabel(list,mdhGreenR2?.[6]||DB.item_base[id]?.name,x,y+84,83,26,15);
      label.style.lineHeight='1';
    } // MDH_REWARD_ICON_ONLY_R1
  });
}

function nativeShopQuantity(id,onBought){
  const offer=getOffer73(id);
  if(offer.reason){nativeNotice(offer.item.name,offer.reason);return;}
  const hide=[...xmlNodes19('ShopWindow')[0].children]
    .map(node=>node.id).filter(id=>id&&id!=='CheckBuyNumView');
  const {view,close}=nativeOverlay('ShopWindow',close=>({
    hide:[...hide,'SlideBtn'],
    words:{Info1:offer.item.name,BuyNumTitle:'Số lượng',CostNumTitle:'Giá',
      OkLabel:'Mua',CancleLabel:'Hủy',MaxButtonLabel:'Tối đa'},
    controls:{
      OkButton:{label:'Mua',action:purchase},
      CancleButton:{label:'Hủy',action:close},
      MaxButton:{label:'Tối đa',action:()=>{slider.value=slider.max;draw();}}
    }
  }));
  const panel=view.node('CheckBuyNumView');
  const bg=view.node('SlideBgC'), thumb=view.node('SlideItem'), strip=view.node('SlideStripC');
  const slider=el('input',null,panel);
  slider.type='range';
  slider.className='native-quantity-range';
  slider.setAttribute('aria-label','Số lượng mua');
  slider.min='1';slider.max=String(offer.max);slider.value='1';
  placeDev(slider,parseFloat(bg.style.left),parseFloat(bg.style.top)-13,parseFloat(bg.style.width),64);
  const status=supplementNotice(panel,'',47,578,546);
  placeDev(view.node('CostNum'),463,420,78,38);
  placeDev(view.node('CostIcon'),548,414,40,40);
  slider.oninput=draw;
  function draw(){
    const quantity=Number(slider.value);
    const fraction=offer.max===1?0:(quantity-1)/(offer.max-1);
    const width=parseFloat(bg.style.width)*fraction;
    strip.style.width=width+'px';
    thumb.style.left=(parseFloat(bg.style.left)+width-27.5)+'px';
    view.node('BuyNum').textContent=f12(quantity);
    view.node('CostNum').textContent=f12(offer.price*quantity);
  }
  function purchase(){
    const quantity=Number(slider.value);
    try{
      const rewards=purchase73(id,quantity,offer.price);
      close();
      onBought();
      nativeRewards('Mua thành công',rewards||{[id]:{id,value:quantity}});
    }catch(error){status.textContent=error.message;}
  }
  draw();
}

function nativeFate(position){
  const hero=heroRecord87(readFormation87().slots[position-1]);
  const links=teamLinks93.index[hero[3]]?.indexID||[];
  const items=(teamLinks93.special[hero[0]]||[]).map(([id])=>id).filter(Boolean);
  const rows=relationship93(position);
  const {view}=nativeOverlay('FateInfoWindow',close=>({
    controls:{CloseButton:{label:'Đóng',action:close}}
  }));
  const list=nativeList(view.node('InfoList'),Math.max(750,rows.length*172));
  if(!rows.length)supplementNotice(list,'Chưa có duyên',55,275);
  rows.forEach((row,i)=>{
    const y=i*172,art='png/ui/windows/HeroFullInfoWindow/';
    nativeArt(list,art+(row.active?'band_green.png':'band_grey.png'),2,y,630,34);
    nativeArt(list,art+'word_yuan.png',7,y+1,33,32);
    nativeLabel(list,row.title,48,y+6,195,22,20);
    nativeLabel(list,row.effects.map(([type,value])=>effectText93(type,value)).join(' · '),247,y+6,375,22,19);
    let x=42;
    function icon(name,src){
      nativeArt(list,art+'header_background.png',x,y+40,83,83);
      nativeArt(list,src,x+6,y+46,72,72);
      const label=nativeLabel(list,name,x-9,y+124,101,34,15);
      label.style.textAlign='center';
      x+=105;
    }
    icon(hero[6],'png/role/'+hero[5]+'/portrait/3.png');
    if(i<links.length){
      for(const cid of teamLinks93.pair[links[i]].co_cid){
        const book=heroBook99.find(entry=>entry.cid===cid);
        icon(teamLinks93.spare[cid]?.name,book?.art);
      }
    }else{
      const id=items[i-links.length];
      icon(DB.item_base[id]?.name,ITEMICONS[id]);
    }
  });
}

let cultivationSerial=0, nativeBeastTrainingId=0, nativeBeastTrainingIndex=null;
function cultivationHero(){
  const stored=heroRecord87(cultivationSerial);
  if(stored&&!experienceCards87.has(stored[0]))return stored;
  cultivationSerial=(saved.roster74||[]).map((_,i)=>i+1).filter(i=>{const row=heroRecord87(i);return row&&!experienceCards87.has(row[0]);}).sort(mdhSortHeroesQuality)[0]||0;/* MDH_V20_HERO_ORDER_1 */
  return heroRecord87(cultivationSerial);
}

function stepCultivationHero(delta,key){const choices=(saved.roster74||[]).map((_,i)=>i+1).filter(i=>{const row=heroRecord87(i);return row&&!experienceCards87.has(row[0]);}).sort(mdhSortHeroesQuality);if(!choices.length)return;cultivationSerial=choices[(choices.indexOf(cultivationSerial)+delta+choices.length)%choices.length];openPage(key);}

function openCultivation(card,serial=0){
  if(!serial||effectiveHeroCard(serial)?.cid!==card?.cid)return;
  cultivationSerial=serial;
  const playerLevel=daily72Level();
  const options=[
    ['UpgradeHeroButton','Tăng sao','martial96','requireLevelUpgradeStar'],
    ['HeroTrainingButton','Bồi dưỡng','heroTrainingNative','requireLevelTraining'],
    ['HeroBreakThroughButton','Đột phá','advance92','requireLevelBreakthrough'],
    ['UpgradeSkillButton','Kỹ năng','heroSkillNative','requireLevelUpgradeSkill'],
    ['PracticeInternalButton','Nội công','heroPracticeNative','cardKungfuRequireLevel']
  ];
  const {view}=nativeOverlay('MessageLayer',close=>{
    const words={},controls={
      CloseImproveButtonViewButton:{label:'Đóng',action:close},
      ImproveHeroButton:{label:'Đóng bảng phát triển',action:close}
    };
    const hide=[];
    if(playerLevel<Number(DB.global_setting.cardKungfuRequireShowLevel?.value))hide.push('PracticeInternalButtonView','PracticeInternalButtonLockTf');
    for(const [id,label,key,requirement] of options){
      const level=Number(DB.global_setting[requirement]?.value);
      if(playerLevel<level){
        words[id+'LockTf']='Cấp '+level;
        controls[id]={label:label+' · Cấp '+level};
      }else{
        hide.push(id+'LockTf');
        controls[id]={label,action:()=>{close();openPage(key);}};
      }
    }
    return {root:'MainView',show:['BGMask','CloseImproveButtonViewButton','ImproveButtonView','ImproveHeroButton'],hide,words,controls};
  });
  view.layer.closest('dialog').setAttribute('aria-label','Phát triển '+card.name);
}

function renderCultivationOriginal(host,key){
  if(key==='beastLab95'||key==='beastBreakNative')return mdhV12BeastScreen(host,key);
  const names={
    advance92:'HeroBreakthroughWindow', martial96:'UpgradeHeroWindow',heroTrainingNative:'HeroTrainingWindow',
    heroSkillNative:'SkillUpgradeWindow',heroPracticeNative:'HeroPracticeInternalWindow',heroAwakeNative:'HeroAwakenWindow',
    swallowNative:'SwallowHeroWindow',beastLab95:'CLeverAnimalUpgradeWindow',beastBreakNative:'AnimalBreakThrough'
  };
  const row=cultivationHero();
  const hero=row&&G12.card_base[row[0]];
  const track={martial96:'hero-star',swallowNative:'hero-level',heroTrainingNative:'hero-training',
    heroSkillNative:'hero-skill',beastLab95:'beast-level',beastBreakNative:'beast-break',
    heroAwakeNative:'hero-awake',heroPracticeNative:'hero-internal'}[key];
  const target=track?.startsWith('beast-')?{id:nativeBeastTrainingId,index:nativeBeastTrainingIndex}:
    row?{id:cultivationSerial,card:row[0]}:null;
  const growth=key!=='swallowNative'&&track&&cultivationGrowthControl(track,target,key);
  const growthStatus=growth?.reason||(growth?.current!=null?'Mốc hiện tại '+growth.current:'Chưa có cấu hình Admin cho chức năng này');
  const skillRank=saved.offlineCultivation?.['hero-skill:'+cultivationSerial]||1;
  const skill=key==='heroSkillNative'&&row?arts96.skills[skillChain96(row[0])[skillRank-1]]:null;
  const quote=key==='advance92'&&row?advanceQuote92(cultivationSerial):null;
  const required=Object.values(quote?.next?.requireItems||{});
  const material=required[0];
  const portrait=row?'png/role/'+row[5]+'/portrait/3.png':null;
  const level=saved.offlineCultivation?.['hero-level:'+cultivationSerial]||1;
  const stats=key==='swallowNative'&&hero?heroGrowthStats(cultivationSerial,hero):hero;
  const words={
    LevelValue:String(level),LevelTitle:'Lv.',HPTitle:'HP',HPValue:stats?f12(stats.hp):'—',DamageTitle:'Công',DamageValue:stats?f12(stats.attack):'—',DefenseTitle:'Thủ',DefenseValue:stats?f12(stats.defense):'—',RecoverTitle:'Hồi',RecoverValue:stats?f12(stats.resume):'—',SwallowBtnLabel:'',HighEXPAdded:'',
    DescriptionInfo:{swallowNative:'Tăng cấp',advance92:'Đột phá',martial96:'Thăng sao',heroSkillNative:'Tuyệt kỹ'}[key]||labels[key],
    NameLabel:hero?.name,NewNameLabel:hero?.name,
    SkillName:skill?.[0],CurSkillInfo:skill?.[3],CurLevel:skill?'Cấp '+skill[1]:'',
    HPLabel:hero?'Sinh lực —':'',AttackLabel:hero?'Công —':'',DefLabel:hero?'Thủ —':'',
    DefenseLabel:hero?'Thủ —':'',RecoverLabel:hero?'Hồi phục —':'',SpeedLabel:hero?'Tốc độ —':'',
    AdvancePercentHint:quote?'Đột phá '+quote.current+' → '+(quote.next?.advLevel??quote.current):'',
    NeedMaterialLabel:material?'Nguyên liệu':'',MaterialNameLabel:DB.item_base[material?.id]?.name,
    MaterialCountLabel:material?f12(saved.bag[material.id]||0)+' / '+f12(material.value):'',
    HintLabel:quote?.reason||(key==='advance92'&&!hero?'Chưa có võ hiệp.':''),
    CommonTrainingLabel:'Thường',SeniorTrainingLabel:'Cao cấp',
    TrainingHint:key==='heroTrainingNative'?growthStatus:'',
    ItemName:DB.item_base[nativeBeastTrainingId]?.name,
    LevelHintLabel:key==='martial96'?growthStatus:'',
    ReachLimitLabel:'',Name:hero?.name
  };
  const view=supplementWindow(host,names[key],{
    header:!['heroPracticeNative'].includes(key),
    show:key==='heroPracticeNative'?['StudyView']:key==='heroAwakeNative'&&growth?['AwakeInfoView']:[],
    hide:['ResultView','TrainingHundred','SaveHintLabel','CancleBtn','FeiSheng','FeiShengSkill',
      'FXVIEWLEFT','FXVIEWRIGHT','SiillTip','LevelUpEffectView','EffectView','RulePanelView',
      'QuickSelectedView','AttrInfoView','BreakThroughView','ReachLimitView',
      ...(!growth?['AwakeInfoView']:[]),
      ...(key==='heroPracticeNative'?['StarOn1','StarOn2','StarOn3','ProgressLeft','ProgressCenter','ProgressRight','ProgressLight']:[]),
      ...(key==='heroTrainingNative'?['SeniorMark']:[]),
      ...(key==='heroTrainingNative'?['SaveBtn']:[]),
      ...(key==='swallowNative'?['NoCardsView','HighPriceView','HighLevelTitle','HighLevelReached']:[])],
    words,
    images:node=>key==='beastLab95'||key==='beastBreakNative'?
      ['ItemImage','ItemIcon','AnimalIcon'].includes(node.id)?ITEMICONS[nativeBeastTrainingId]:null:
      /^(HeroIcon|NewHeroIcon)$/.test(node.id)?portrait:node.id==='MaterialIcon'?ITEMICONS[material?.id]:null,
    controls:{
      UpButton:{label:'Võ hiệp trước',action:()=>stepCultivationHero(-1,key)},DownButton:{label:'Võ hiệp sau',action:()=>stepCultivationHero(1,key)},
      ...(key==='swallowNative'?{HighSwallowButton:{label:'Tăng cấp',action:()=>{}}}:{}),
      TrainingButton:routeButtonDev('Bồi dưỡng','heroTrainingNative'),
      AdvanceButton:routeButtonDev('Đột phá','advance92'),
      ...(growth?.action?{[({martial96:'UpgradeButton',swallowNative:'HighSwallowButton',heroTrainingNative:'TrainingOne',
        heroSkillNative:'Btn',beastLab95:'UpgradeBtn',beastBreakNative:'BreakThroughButton',
        heroAwakeNative:'LevelUpBtn',heroPracticeNative:'StudyButton'})[key]]:growth}:{}),
      ...(quote&&!quote.reason?{SaveBtn:{label:'Đột phá',action:()=>nativeNotice('Đột phá',required.map(({id,value})=>
        DB.item_base[id].name+' ×'+f12(value)).join('\n'),()=>{
          try{advanceHero92(cultivationSerial,quote.current);openPage('advance92');}
          catch(error){nativeNotice('Đột phá',error.message);}
        })}}:{})
    }
  });
  const namesByButton={SaveBtn:'Đột phá',TrainingButton:'Bồi dưỡng',AdvanceButton:'Đột phá',
    TrainingOne:'Bồi dưỡng',TrainingTen:'Bồi dưỡng ×10',UpgradeButton:'Thăng sao',
    Btn:'Nâng cấp',LevelUpBtn:'Thức tỉnh',StudyButton:'Tu luyện',Rule:'Quy tắc',HelpButton:'Trợ giúp',
    BreakThroughButton:'Đột phá',HighSwallowButton:'Tăng cấp'};
  for(const [id,label] of Object.entries(namesByButton))supplementText(view,id,label);
  for(const id of ['NameLabel','NewNameLabel']){
    const label=view.node(id);
    if(!label)continue;
    const width=key==='advance92'?174:220;
    const x=parseFloat(label.style.left)-(key==='advance92'?(width-parseFloat(label.style.width))/2:0);
    placeDev(label,x,parseFloat(label.style.top),width,24);
    label.style.fontSize='21px';
    label.style.whiteSpace='nowrap';
  }
  if(['martial96','heroSkillNative','swallowNative','heroPracticeNative'].includes(key)&&hero){
    const slot=view.node(key==='martial96'?'LeftHeroStage':key==='heroPracticeNative'?'HeroView':'HeroContainer');
    if(slot)nativeArt(slot,portrait,0,0,105,105);
  }
  const heroPickerRoute={martial96:'pickStarDev',heroTrainingNative:'pickTrainingDev',advance92:'pickAdvanceDev',heroSkillNative:'pickSkillDev',heroAwakeNative:'pickAwakeDev',heroPracticeNative:'pickInternalDev',swallowNative:'growthSelectDev'}[key];
  if(hero&&heroPickerRoute&&key!=='swallowNative'){
    supplementButton(view.layer,'Chọn võ hiệp khác','png/ui/generalButtons/blue_normal_btn.png',365,167,230,60,()=>openPage(heroPickerRoute));
    const quick=supplementNotice(view.layer,'Võ hiệp hiện tại: '+(hero.name||'')+' · Lv.'+level+' · Sao '+(saved.offlineCultivation?.['hero-star:'+cultivationSerial]||hero.starLevel||0),35,696,560);
    quick.style.fontSize='18px';
  }
  if(key==='swallowNative'&&hero){
    const quality=['red','orange','purple','blue','green'][bookRank99(hero.talent)];
    const panel=view.node('RightPart');
    for(const [id,path] of [['HeroIconBG',nativeFrameDir+quality+'_bg.png'],['HeroIcon',portrait],['HeroFrameIcon',nativeFrameDir+quality+'_frame.png']]){const n=panel?.querySelector('[data-xml-id="'+id+'"]');if(n){n.src=path;n.hidden=false;n.style.opacity='1';}}
    const heroIcon=panel?.querySelector('[data-xml-id=HeroIcon]');if(!heroIcon&&panel)originalCard(panel,hero,portrait,50,113);
    if(panel){nativeLabel(panel,hero.name,35,82,565,34,23);}
    const title=view.node('DescriptionInfo');if(title){title.style.width='240px';title.style.whiteSpace='nowrap';title.style.fontSize='28px';}
    for(const id of ['HPTitle','DamageTitle','DefenseTitle','RecoverTitle']){const n=view.node(id);if(n){n.style.width='64px';n.style.whiteSpace='nowrap';}}
    for(const id of ['HPValue','DamageValue','DefenseValue','RecoverValue']){const n=view.node(id);if(n){n.style.left=(parseFloat(n.style.left)+42)+'px';n.style.width='115px';n.style.whiteSpace='nowrap';}}
    const list=view.node('HeroList')?.querySelector('.v23inner'),high=view.node('HighSwallowButton');
    const targetSerial=cultivationSerial,selected=new Set(),expected={profile:saved,snapshot:swallowSnapshotDev()};
    const candidates=(saved.roster74||[]).map((_,i)=>i+1).filter(n=>greenFeedEligible(n,targetSerial)).sort((a,b)=>swallowCardDev(b).sortId-swallowCardDev(a).sortId||swallowXPDev(a)-swallowXPDev(b));
    const summary=nativeLabel(view.layer,'',25,688,590,58,21);summary.style.whiteSpace='normal';summary.hidden=true;summary.style.setProperty('display','none','important');
    if(list){const viewport=view.node('HeroList');viewport.style.height='300px';viewport.style.scrollbarWidth='none';}
    const marks=new Map();let busy=false;
    function refresh(){try{
      const q=greenFeedQuote(targetSerial,[...selected]);summary.textContent=selected.size+' võ hiệp · +'+f12(q.gain)+' EXP · '+f12(q.cost)+' Gạo\nCấp '+q.level+' → '+q.next+(q.reason?' · '+q.reason:'');
      const exp=view.node('HighEXPAdded');if(exp){exp.hidden=false;exp.textContent=q.gain?'+'+f12(q.gain):f12(q.xp);}
      const start=growthXP76[q.level]?.xp??0,end=growthXP76[q.level+1]?.xp??start;
      for(const [id,value] of [['ExpProgressBar',q.xp],['BlueProgressBar',q.xp+q.gain]]){const bar=view.node(id);if(bar)bar.style.width=(end>start?230*Math.max(0,Math.min(1,(value-start)/(end-start))):230)+'px';}
      if(high)high.disabled=busy||!!q.reason||!q.credited;for(const [n,mark] of marks)mark.hidden=!selected.has(n);
    }catch(e){summary.textContent=e.message;if(high)high.disabled=true;}}
    if(list){list.replaceChildren();list.style.height=Math.max(300,40+Math.ceil(candidates.length/5)*110)+'px';nativeLabel(list,'Chọn võ hiệp làm nguyên liệu',0,0,575,34,21);
      candidates.forEach((n,i)=>{const r=heroRecord87(n),c=swallowCardDev(n),x=5+i%5*113,y=40+Math.floor(i/5)*110;originalCard(list,c,'png/role/'+r[5]+'/portrait/3.png',x,y,()=>{if(busy)return;if(selected.has(n))selected.delete(n);else{if(greenFeedQuote(targetSerial,[...selected]).next>=greenFeedQuote(targetSerial,[]).cap){nativeNotice('Tăng cấp','Đã chọn đủ EXP đạt giới hạn cấp.');return;}selected.add(n);}refresh();});const mark=nativeLabel(list,'✓',x+66,y+4,35,32,28);mark.style.color='#afff59';mark.style.pointerEvents='none';marks.set(n,mark);});
      if(!candidates.length)nativeLabel(list,'Không có võ hiệp đủ điều kiện làm nguyên liệu',0,65,575,60,22);
    }
    if(high){high.onclick=event=>{event.preventDefault();event.stopImmediatePropagation();if(busy)return;try{const chosen=[...selected],q=greenFeedQuote(targetSerial,chosen);if(q.reason)throw Error(q.reason);if(!q.credited)return;void (async()=>{if(busy)return;busy=true;refresh();try{const run=()=>applyGreenFeed(targetSerial,chosen,expected);const result=await (navigator.locks?navigator.locks.request('mdh-offline-profile',run):Promise.resolve().then(run));cultivationSerial=result.serial;openPage('swallowNative');}catch(e){nativeNotice('Tăng cấp',e.message);}finally{busy=false;refresh();}})();}catch(e){nativeNotice('Tăng cấp',e.message);}};}
    refresh();
    // MDH-BOOK-DETAIL-20261205: Tăng cấp giữ mũi tên đổi tướng gốc; bỏ nút thêm.
    view.wantsDock=true;
  }
  if(!['advance92','heroTrainingNative','martial96','swallowNative'].includes(key))supplementNotice(view.layer,growthStatus,60,key==='swallowNative'?818:751);
  return view;
}

function renderVipOriginal(host){
  const currentVip=activeVipOffline();
  let nativeVipPage=Math.max(0,vipRows85.findIndex(row=>row.level===currentVip));
  const view=supplementWindow(host,'VipWindow',{
    header:true,
    hide:['VipStrip','LeftVipView','RightVipView','Billboard','TopUpButton'],
    words:{DescriptionInfo:'VIP',VipInfoLabel:'VIP '+currentVip,VipPointLabel:'Cấp '+daily72Level()},
    controls:{
      OnLeftBtnClicked:{label:'Bậc trước',action:()=>step(-1)},
      OnRightBtnClicked:{label:'Bậc tiếp theo',action:()=>step(1)}
    }
  });
  const list=view.node('VipPagesView');
  function step(amount){
    nativeVipPage=Math.min(vipRows85.length-1,Math.max(0,nativeVipPage+amount));
    draw();
  }
  function draw(){
    list.replaceChildren();
    const rank=vipRows85[nativeVipPage];
    nativeLabel(list,'Đặc quyền VIP '+rank.level,40,17,432,33,30);
    rank.lines.forEach((line,i)=>{
      const label=nativeLabel(list,line,40,55+i*30,430,30,20);
      label.style.placeItems='center start';
    });
    nativeLabel(list,'Quà VIP '+rank.level,180,365,160,33,30);
    const rewards=Object.values(rank.rewards).sort((a,b)=>a.id-b.id);
    const x=(512-(rewards.length+1)*90)/2-20;
    rewards.forEach(({id,value},i)=>supplementItem(list,id,value,x+i*90,400));
    const row=D14.item_shop[rank.box];
    const offer=row&&fixedOffer73(row)?getOffer73(rank.box):null;
    if(offer?.price!=null){
      nativeArt(list,'png/item/resource/Yuan_bao_01_small.png',x+rewards.length*90+11,415,22,22);
      nativeLabel(list,f12(offer.price),x+rewards.length*90+33,412,102,28,22);
    }
    supplementButton(list,'Mua quà','png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png',107,490,297,72,
      offer&&!offer.reason?()=>nativeNotice('Quà VIP '+rank.level,offer.item.name+' · '+f12(offer.price)+' Vàng',()=>{
        try{
          const rewards=purchase73(rank.box,1,offer.price);
          draw();
          nativeRewards('Quà VIP',rewards||{[rank.box]:{id:rank.box,value:1}});
        }
        catch(error){nativeNotice('Quà VIP',error.message);}
      }):undefined);
    if(!offer||offer.reason)supplementNotice(list,offer?.reason||serverUnavailable,26,564,460);
    view.node('LeftBtn').disabled=nativeVipPage===0;
    view.node('RightBtn').disabled=nativeVipPage===vipRows85.length-1;
  }
  draw();
  if(adminGrowthRule('vipweek'))supplementButton(view.layer,'Quà VIP tuần',
    'png/ui/generalButtons/blue_normal_btn.png',240,850,160,66,()=>openPage('vipWeekDev'));
  return view;
}

function nativeList(node,height){
  const scroll=node.querySelector('.v23inner');
  if(scroll){scroll.style.height=height+'px';return scroll;}
  const viewport=el('div',null,node);
  viewport.className='native-scroll supplement-scroll';
  viewport.tabIndex=0;
  const inner=el('div',null,viewport);
  inner.className='native-scroll-inner';
  inner.style.height=height+'px';
  return inner;
}

function renderExchangeOriginal(host){
  const view=supplementWindow(host,'ExchangeItemsWindow',{
    header:true,
    hide:['CheckBuyNumView'],words:{Title:'',DescriptionInfo:'Đổi Tỷ Võ',Des:'Điểm Tỷ Võ cần dữ liệu máy chủ'}
  });
  const list=nativeList(view.node('RewardListView'),arenaExchange104.length*115);
  arenaExchange104.forEach((row,i)=>{
    const y=i*115;
    nativeArt(list,'png/ui/windows/TaskWindow/bg_normal.png',34,y,571,109);
    Object.values(row.items).forEach(({id,value},j)=>{
      supplementItem(list,id,value,49+90*j,y+13,'png/ui/generalBackground/reward_item_background.png');
      nativeLabel(list,DB.item_base[id]?.name,138,y+13,230,36,23);
    });
    nativeLabel(list,f12(row.point)+' điểm · Cấp '+row.requiredLv,138,y+56,230,32,20);
    supplementButton(list,'Đổi','png/ui/generalButtons/green_small_btn.png',417,y+20,93,69);
  });
  return view;
}

const pvpEntries=[
  ['crossServerNative','Liên máy chủ','SelectArenaBattleWindow/CrossServerPKWindow.png','crossServerArenaRequiredLevel'],
  ['ringNative','Lôi đài','EliteBattleWindow/activity_chapter_ring.png','RingTaskRequireLevel'],
  ['arenaLobbyNative','Tỷ Võ','SelectArenaBattleWindow/ArenaBattle.png','requireLevelArena'],
  ['guildCastleNative','Công thành chiến','SelectArenaBattleWindow/AllianceCrossServerCastlePKWindow.png','CityBattleRequirPlayerLevel'],
  ['banPickNative','Cấm chọn','SelectArenaBattleWindow/BanPickPvp.png','banpickRequireLevel'],
  ['fortressNative','Cứ điểm','Fortress/banner.png','MineBattleUnlockLevel'],
  ['wulinNative','Võ Lâm Luận Kiếm','Wulinlunjian/banner.png','WuLinLunJianUnlockLevel']
];

function renderPvpOriginal(host){
  const view=supplementWindow(host,'SelectArenaBattleWindow',{
    hide:['SkyBuffIconView','RulePanelView','SkyBuffView'],words:{TitleLabel:'Đấu trường'}
  });
  const list=nativeList(view.node('ArenaList'),pvpEntries.length*156+20);
  list.parentElement.setAttribute('aria-label','Các chế độ đấu');
  pvpEntries.forEach(([route,label,art,required],i)=>{
    const y=i*156+20;
    const button=placeDev(imageButtonDev(list,label,'png/ui/windows/'+art,()=>openPage(route)),0,y,577,156);
    const level=Number(DB.global_setting[required]?.value);
    if(level>daily72Level()){
      button.style.filter='brightness(.55)';
      nativeLabel(list,'Mở ở cấp '+level,325,y+15,223,30,20);
    }
  });
  return view;
}

let mdhGuildPreview=false;
let guildTabNative='1';
let guildPanelNative='main';
let guildMessageNative='Application';
const guildWords={
  TitleLabel:'Bang hội',TopBtnLabel1:'Bang hội',TopBtnLabel2:'Thành viên',TopBtnLabel3:'Tin nhắn',
  GangNoticeTitle:'Cáo thị',GangPostTitle:'Chức vụ',GangContribTitle:'Cống hiến',GangExpTitle:'EXP bang',
  GangSkillTitle:'Kỹ năng',GangNameTitle:'Tên bang',GangNameLabel:'Xem trước giao diện',GangIconLabel:'Huy hiệu',
  JoinConditionTitle:'Điều kiện gia nhập',NoticeTitle:'Cáo thị',MemberTitle:'Thành viên',MembersLabel:'Thành viên',
  LeaveBtnLabel:'Rời bang',EditorBtnLabel:'Quản trị',ShopBtnLabel:'Tiệm bang',SkillBtnLabel:'Kỹ năng',
  ConstructionBtnLabel:'Xây dựng',RankBtnLabel:'Xếp hạng',AddContribBtnLabel:'Cống hiến',AddEnergeBtnLabel:'Thể lực',
  ChangeNameBtnLabel:'Đổi tên',ChangeIconBtnLabel:'Đổi',ChangeConditionBtnLabel:'Sửa',
  SaveGangInfoBtnLabel:'Lưu',ApplicationBtnLabel:'Đơn xin',JoinCleanBtnLabel:'Xóa đơn',
  ContribMsgBtnLabel:'Cống hiến',InternalMsgBtnLabel:'Nội bộ',BattleMsgBtnLabel:'Chiến sự',
  NoOneApplicationLabel:''
};

function renderGuildManagement(host){
  if(!mdhGuildPreview)return renderGuildJoin(host);
  function redraw(tab,panel='main'){
    guildTabNative=tab;guildPanelNative=panel;openPage('guild14');
  }
  const panels={
    GangMainView:guildTabNative==='1',
    GangMainSubView:guildPanelNative==='main',
    GangMainEditorView:guildPanelNative==='editor',
    AllianceRankView:guildPanelNative==='rank',
    MembersView:guildTabNative==='2',
    AllianceMsgView:guildTabNative==='3',
    ApplicationView:guildMessageNative==='Application'
  };
  for(let i=1;i<=3;i++)panels['TopBtnOnImg'+i]=String(i)===guildTabNative;
  for(const mode of ['Application','ContribMsg','InternalMsg','BattleMsg']){
    panels[mode+'OnBtn']=mode===guildMessageNative;
    panels[mode+'Btn']=mode!==guildMessageNative;
  }
  const entry=(label,action)=>({label,action});
  const view=supplementWindow(host,'AllianceHallWindow',{
    hide:['DisbandBtn','DisbandBtnLabel','LeaveBtn','LeaveBtnLabel',...Object.keys(panels).filter(key=>!panels[key])],
    show:Object.keys(panels).filter(key=>panels[key]),
    words:{...guildWords,TitleLabel:'Bang hội · Xem trước',MemberLabel:'—',LevelLabel:'—'},
    controls:{
      '1':entry('Bang hội',()=>redraw('1')),'2':entry('Thành viên',()=>redraw('2')),'3':entry('Tin nhắn',()=>redraw('3')),
      EditorBtn:entry('Quản trị',()=>redraw('1','editor')),
      RankBtn:entry('Xếp hạng',()=>redraw('1','rank')),
      BackButton:entry('Trở về',()=>{if(guildTabNative==='1'&&guildPanelNative!=='main'){redraw('1');return;}mdhGuildPreview=false;openPage('guild14');}),
      ShopBtn:routeButtonDev('Tiệm bang','guildShopDev'),SkillBtn:routeButtonDev('Kỹ năng','guildSkillsNative'),
      ConstructionBtn:routeButtonDev('Xây dựng','guildCastleNative'),
      ...Object.fromEntries(['Application','ContribMsg','InternalMsg','BattleMsg'].map(mode=>
        [mode+'Btn',entry(guildWords[mode+'BtnLabel'],()=>{guildMessageNative=mode;redraw('3');})]))
    }
  });
  const panel=view.node('GangMainSubView');
  if(panel){
    supplementNotice(panel,'Giao diện xem trước · Chưa có dữ liệu bang hội',35,452,402);
  }else if(guildTabNative!=='3'||guildMessageNative!=='Application'){
    const target=view.node('GangMainEditorView')||view.node('AllianceRankView')||view.node('MembersSubView')||view.node('AllianceMsgView');
    if(target)supplementNotice(target,serverUnavailable,30,guildTabNative==='3'?266:366,guildTabNative==='3'?388:550);
  }
  view.layer.querySelectorAll('input,textarea').forEach(editor=>{editor.disabled=true;editor.value='';});
  for(const id of ['GangContribTitle','GangExpTitle','MemberTitle']){
    const label=view.node(id);
    if(label){label.style.whiteSpace='nowrap';label.style.fontSize='19px';label.style.overflow='visible';}
  }
  if(guildTabNative==='3'&&guildMessageNative==='Application'){
    const application=view.node('ApplicationView');
    if(application)supplementNotice(application,serverUnavailable,20,250,375);
  }
  view.wantsDock=true;
  return view;
}

let guildJoinTab='1';
function renderGuildJoin(host){
  const select=tab=>{guildJoinTab=tab;openPage(page==='guild14'?'guild14':'guildCreateDev');};
  const visibility={
    JoinGangView:guildJoinTab==='1',JoinGangSubView:false,JoinGangSubView2:true,
    SearchGangView:guildJoinTab==='2',SearchGangSuccessView:false,SearchGangFailedView:false,
    CreateGangView:guildJoinTab==='3'
  };
  for(let i=1;i<=3;i++)visibility['TopBtnOnImg'+i]=guildJoinTab===String(i);
  const view=supplementWindow(host,'AllianceCreateWindow',{
    hide:Object.keys(visibility).filter(key=>!visibility[key]),show:Object.keys(visibility).filter(key=>visibility[key]),
    words:{...guildWords,TopBtnLabel1:'Gia nhập',TopBtnLabel2:'Tìm bang',TopBtnLabel3:'Tạo bang',
      NoticeLabel:'Chưa có dữ liệu bang hội',NoticeLabel2:'',CreateGangLabel:'Tạo bang',SearchGangLabel:'Tìm',CreateCostTitle:'Chi phí',CreateCostLabel:String(DB.global_setting.createAllianceCost?.value??300),GangNameLabel:'Tên bang',GangIconLabel:'Huy hiệu',JoinConditionTitle:'Điều kiện',JoinConditionLabel:'Chưa chọn',EditorDefaultLabel:''},
    controls:{
      '1':{label:'Gia nhập',action:()=>select('1')},'2':{label:'Tìm bang',action:()=>select('2')},
      '3':{label:'Tạo bang',action:()=>select('3')},QuickLinkCreateAlliance:{label:'Tạo bang',action:()=>select('3')},BackButton:{label:'Trở về',action:()=>{mdhGuildPreview=false;back54();}}
    }
  });
  view.layer.querySelectorAll('input,textarea').forEach(editor=>{editor.disabled=true;editor.value='';});
  const panel=view.node('RightPart');if(panel){if(guildJoinTab!=='1')supplementNotice(panel,'Chưa kết nối dữ liệu bang hội',35,585,570);supplementButton(panel,'Xem giao diện bang','png/ui/generalButtons/green_empty_btn.png',180,650,280,58,()=>{mdhGuildPreview=true;guildTabNative='1';guildPanelNative='main';openPage('guild14');});}
  view.wantsDock=true;return view;
}

const auxiliaryWindows={
  arenaLobbyNative:{xml:'Arena',root:'UIMainFrame',show:['Challenge','ArenaHistoryEntry'],
    hide:['RankingListView','CurrentRepu','ArenaHistoryUnread'],
    controls:{RankList:['Xếp hạng','arenaRankDev'],OfficialStage:['Đổi điểm Tỷ Võ','rewardExchange104'],
      ArenaHistory:['Lịch sử đấu','arenaHistoryNative']},words:{Title:'Tỷ Võ'},
    buttons:{RankList:'Xếp hạng',OfficialStage:'Thưởng'}},
  arenaHistoryNative:{xml:'Arena',root:'ArenaHistory',controls:{close:null}},
  crossServerNative:{xml:'CrossServerPKWindow',root:'MainWindow',hide:['Affirmance','ArenaHistoryUnread'],
    controls:{RankList:['Xếp hạng','arenaRankDev'],HistoryBtn:['Lịch sử đấu','arenaHistoryNative']},words:{Title:'Liên máy chủ'}},
  ringNative:{xml:'RingFightingWindow',show:['RingFightView'],hide:['RingFightPlayerView','RewardView','RuleView','PointRankingView']},
  banPickNative:{xml:'BanPickWindow',hide:['PlayerRankIcon']},
  fortressNative:{xml:'Fortress'},
  wulinNative:{xml:'WulinlunjianWindow',root:'UIMainFrameBeginSeason',show:['Main'],hide:['TeamInfo','TimeToNextPhase']},
  guildSkillsNative:{xml:'AllianceLearnSkillWindow'},
  guildCastleNative:{xml:'AllianceCastleWindow'},
  friendListDev:{xml:'FriendListWindow',words:{DescriptionInfo:'Hảo hữu'}},
  friendSearchDev:{xml:'FriendSearchWindow',hide:['DetailInfoView'],
    words:{DescriptionInfo:'Tìm bạn',SearchNameInfo:'Tên',SearchIDInfo:'Tài khoản'}},
  friendMessageDev:{xml:'FriendMessageWindow',words:{DescriptionInfo:'Tin nhắn'}},
  enemyListDev:{xml:'EnemyListWindow',words:{DescriptionInfo:'Đối thủ'}},
  flowerRankNative:{xml:'FlowerRankingListView',words:{DescriptionInfo:'Xếp hạng tặng hoa'},hide:['RuleView','selfInfoWindow']},
  vipWeekDev:{xml:'VipWeeklyGifts',words:{DescriptionInfo:'Quà VIP hằng tuần'}},
  achievement104:{xml:'TaskWindow',words:{DescriptionInfo:'Thành tựu'}},
  guildShopDev:{xml:'AllianceShopWindow',words:{TitleLabel:'Tiệm bang'}},
  exchangeEventsNative:{xml:'ExchangeGoodsWindow',words:{DescriptionInfo:'Đổi sự kiện'}}
};

// MDH_RING_ORIGINAL_UI_20261208: UI only; no season, opponent, reward or transaction is invented.
function mdhRingOriginalView20261208(host){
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
  function back(fn){button(layer,'Trở về','back_btn.png',5,5,94,72,fn,true);}
  function lobby(){
    clear();back(()=>back54());
    image(layer,art+'RewardBg.png',52,90,536,224);
    txt(layer,'Độc Bộ Võ Lâm',72,94,493,36,27,'left','#ffec64');
    txt(layer,'Thưởng Mùa Giải',80,142,310,37,25);
    item(layer,null,null,83,201,78);
    button(layer,'Tham gia','blue_small_btn.png',422,163,112,56,opponents);
    txt(layer,'Thời gian đóng: chưa có dữ liệu',174,248,390,45,22,'right','#ffec64');
    note(layer,'Chưa kết nối mùa giải Lôi Đài. Tham gia để xem giao diện.',65,326,510,54);
  }
  function opponents(){
    clear();back(lobby);
    txt(layer,'Độc Bộ Võ Lâm',140,8,291,31,24);
    txt(layer,'Điểm: —',140,40,280,31,24);
    button(layer,'Top 10','blue_small_btn.png',442,5,93,69,ranking);
    button(layer,'Thưởng','blue_small_btn.png',542,5,93,69,rewards);
    for(let i=0;i<3;i++){
      const y=84+i*155;
      image(layer,art+'cellBg.png',46,y,548,141);
      txt(layer,'Chưa có đối thủ',57,y+2,519,30,24);
      item(layer,null,null,53,y+35,100);
      txt(layer,'Điểm thưởng thắng: —',192,y+43,240,40,23);
      txt(layer,'Lực chiến: —',192,y+85,240,36,23);
      const b=placeDev(imageButtonDev(layer,'Khiêu Chiến',art+'btn_tiaozhan.png',()=>{}),416,y+39,91,91);b.disabled=true;
      Object.assign(b.style,{position:'absolute',background:'transparent',border:'0',boxShadow:'none',padding:'0',opacity:'.6'});
      image(layer,'png/item/material/yingxiongtie.png',514,y+101,32,32);
      txt(layer,'×—',549,y+98,38,35,22,'right');
    }
    image(layer,art+'ewaijifengb.png',47,549,546,47);
    txt(layer,'Chiến thắng 3 đối thủ vòng này nhận thêm điểm',10,550,620,43,23,'center');
    image(layer,'png/item/material/yingxiongtie.png',15,602,48,48);
    txt(layer,'×'+f12(tickets()),65,601,112,45,24);
    txt(layer,'Làm mới cần',169,601,144,45,22);
    image(layer,'png/item/material/yingxiongtie.png',315,602,42,42);
    txt(layer,'×1',358,601,52,45,24);
    button(layer,'Làm Mới','blue_empty_btn.png',476,582,150,69,null);
    note(layer,'Chưa kết nối dữ liệu thi đấu',0,523,640,28);
  }
  function rewards(){
    clear();back(opponents);
    image(layer,art+'RewardBg.png',52,101,536,499);
    txt(layer,'Điểm: —',66,146,493,49,25);
    const list=box(layer,54,202,532,364,{overflowY:'auto',overflowX:'hidden',scrollbarWidth:'none'});
    const inner=box(list,0,0,532,6*125,{position:'relative'});
    // Exact six threshold/quantity pairs visible in the user's reference; only confirmed item IDs rendered.
    const rows=[[8000,null,1],[5000,null,5],[3500,null,1],[3200,null,15000],[3000,5004,20],[2500,5003,300]];
    rows.forEach(([points,id,count],i)=>{
      const y=i*125;item(inner,id,count,40,y+6,78);
      txt(inner,'Điểm thưởng cần: '+points,137,y+2,248,58,23);
      button(inner,'Nhận','blue_small_btn.png',377,y+15,110,55,null);
    });
    note(layer,'Mốc tham khảo từ ảnh gốc · chưa kích hoạt phát thưởng',55,567,530,32);
  }
  function ranking(){
    const shade=box(layer,0,0,640,650,{background:'#0009',zIndex:'10'});
    image(shade,art+'ringRankingBg.png',15,8,610,628);
    txt(shade,'Hạng Lôi Đài',37,16,566,50,32,'center','#ffed60');
    button(shade,'Đóng','close_btn.png',578,0,58,54,()=>shade.remove(),true);
    note(shade,'Chưa có bảng xếp hạng mùa giải.',42,100,556,65);
    txt(shade,'Bảng điểm làm mới mỗi giờ. Thưởng xếp hạng gửi qua thư theo lịch mùa giải.',32,563,576,62,22,'left');
  }
  lobby();return view;
}


// MDH_FORTRESS_ORIGINAL_PREVIEW_20261208: original assets; sample data only, no account writes.
function mdhFortressPreview20261208(host){
  const view=supplementWindow(host,'Fortress',{root:'MainWindow',header:true,hide:['RightPart','LeftPart']});
  const art='png/ui/windows/Fortress/', gen='png/ui/generalButtons/';
  const root=placeDev(el('section',null,view.layer),0,143,640,817);
  Object.assign(root.style,{position:'absolute',overflow:'hidden',zIndex:'8',color:'white',textShadow:'0 2px 2px #222'});
  const mines={"101":[1,1],"102":[1,2],"103":[1,2],"104":[1,3],"105":[1,3],"106":[1,4],"107":[1,4],"108":[1,4],"109":[2,1],"110":[2,2],"111":[2,2],"112":[2,3],"113":[2,3],"114":[2,4],"115":[2,4],"116":[2,4],"117":[3,1],"118":[3,2],"119":[3,2],"120":[3,3],"121":[3,3],"122":[3,4],"123":[3,4],"124":[3,4],"125":[4,1],"126":[4,2],"127":[4,2],"128":[4,3],"129":[4,3],"130":[4,4],"131":[4,4],"132":[4,4],"133":[4,1],"134":[4,2],"135":[4,2],"136":[4,3],"137":[4,3],"138":[4,4],"139":[4,4],"140":[4,4]}, types=['','diamond','gold','silver','copper'], names=['','Kim cương','Vàng','Bạc','Đồng'], rates=[0,10,5,3,1];
  let channel=1;
  function box(p,x,y,w,h,style={}){const n=placeDev(el('div',null,p),x,y,w,h);Object.assign(n.style,{position:'absolute',boxSizing:'border-box',...style});return n;}
  function image(p,path,x,y,w,h){const n=nativeArt(p,path,x,y,w,h);if(n)Object.assign(n.style,{position:'absolute',objectFit:'fill',pointerEvents:'none'});return n;}
  function label(p,t,x,y,w,h,size=22,color='#fff',align='center'){const n=nativeLabel(p,t,x,y,w,h,size);Object.assign(n.style,{position:'absolute',display:'flex',alignItems:'center',justifyContent:align==='left'?'flex-start':'center',textAlign:align,color,whiteSpace:'normal',lineHeight:'1.15',pointerEvents:'none'});return n;}
  function button(p,t,path,x,y,w,h,fn,baked=false){const b=placeDev(imageButtonDev(p,t,path,fn||(()=>{})),x,y,w,h);Object.assign(b.style,{position:'absolute',border:'0',background:'transparent',padding:'0',margin:'0',opacity:fn?'1':'.6'});b.disabled=!fn;if(!baked)label(b,t,0,0,w,h,21);return b;}
  function scroll(p,x,y,w,h,innerH){const v=box(p,x,y,w,h,{overflowY:'auto',overflowX:'hidden',touchAction:'pan-y'});return box(v,0,0,w,innerH,{position:'relative'});}
  function modal(title,titleArt,w=538,h=628){const shade=box(root,0,0,640,817,{background:'#000b',zIndex:'10'});const panel=box(shade,(640-w)/2,Math.max(12,(817-h)/2-40),w,h);image(panel,art+'change_area/bg.png',0,0,w,h);image(panel,art+'change_area/titlebg.png',10,12,w-20,89);if(titleArt)image(panel,art+titleArt,(w-186)/2,40,186,37);else label(panel,title,40,20,w-80,75,30,'#ffe475');button(panel,'Đóng',art+'change_area/close.png',w-61,0,61,88,()=>shade.remove(),true);return panel;}
  function status(p,t,x,y,w,h){label(p,t,x,y,w,h,19,'#ffe0a1');}
  function rules(){const p=modal('Quy tắc',null,483,680);const a=scroll(p,20,110,443,525,500);const list=['Chiếm mỏ thành công nhận điểm Tài nguyên, dùng đổi vật phẩm.','Tối đa 3 cứ điểm cùng lúc; khai thác tối đa 8 giờ.','Nếu bị chiếm, nhận lại 80% điểm.','Mỗi võ hiệp 4 lượt/ngày: 2 miễn phí, 2 mua thêm; làm mới 5h sáng.','Mỗi kênh có 4 cấp: kim cương, vàng, bạc, đồng.'];list.forEach((t,i)=>label(a,(i+1)+'. '+t,12,i*100,415,94,23,'#fff','left'));}
  function areas(){const p=modal('Chọn kênh','change_area/chonkenh.png');for(let i=1;i<=4;i++)button(p,'Kênh mẫu '+i,art+'change_area/cross_rank_tab_color.png',14+((i-1)%2)*257,125+Math.floor((i-1)/2)*70,253,69,()=>{channel=i;draw();});status(p,'4 kênh có mỏ trong ví dụ Lua. Danh sách kênh thật chưa được cung cấp.',26,300,486,90);}
  function owned(){const p=modal('Cứ điểm sở hữu','info/xemmo.png');status(p,'Chưa có dữ liệu cứ điểm của tài khoản. Không thể thu hoạch hoặc từ bỏ khi chưa kết nối.',28,135,482,100);}
  function history(){const p=modal('Chiến báo','history/chienbao.png');status(p,'Chưa có chiến báo từ máy chủ.',30,145,478,70);}
  function shop(){const p=modal('Đổi tài nguyên','reward/doitainguyen.png',624,707);image(p,art+'reward/taskBg.png',0,90,624,600);label(p,'Danh mục mẫu trong chú thích Lua – không giao dịch',25,100,574,48,20,'#ffe0a1');const a=scroll(p,26,155,572,440,270);[[11,'Gạo',100,1000,10],[21,'Vàng',100,2000,5]].forEach(([id,name,qty,cost,limit],i)=>{const y=i*134;image(a,art+'reward/itembg.png',0,y,572,126);image(a,'png/ui/frames/item_bg.png',25,y+13,85,85);if(ITEMICONS[id])image(a,ITEMICONS[id],30,y+18,75,75);image(a,art+'reward/bg0.png',120,y+2,176,51);label(a,name,120,y+2,176,51);label(a,'Số lượng: '+qty,140,y+50,265,30,20,'#fff','left');label(a,'Tài nguyên: '+cost,140,y+80,265,30,20,'#fff','left');label(a,'Giới hạn: '+limit,420,y+10,132,32,18);button(a,'Đổi',art+'reward/buttongray.png',460,y+55,91,42,null);});status(p,'Chưa có rewardConfig thật hoặc số dư máy chủ.',25,605,574,64);}
  function detail(id){const [type]=mines[id];const p=modal('Khiêu chiến','battle/khieuchien.png',600,700);image(p,art+'cu_diem/icon/'+types[type]+'.png',150,110,300,105);label(p,names[type]+' · #'+id,230,120,215,42,21,'#ffe475');label(p,'Mức mẫu: '+rates[type]+' điểm/giây · tối đa 8 giờ',30,225,540,50,21);image(p,art+'battle/team1.png',10,285,580,120);label(p,'Đội hình đối thủ: chưa có dữ liệu',30,292,540,55,23);image(p,art+'battle/team2.png',10,415,580,120);label(p,'Đội hình bản thân',30,418,540,35,23);const slots=readFormation87().slots;slots.forEach((serial,i)=>{const h=serial?heroRecord87(serial):null;image(p,'png/ui/frames/item_bg.png',46+i*103,457,76,76);if(h){label(p,String(h[6]||'Võ hiệp'),47+i*103,459,74,70,16);}});status(p,'Chưa có dữ liệu chủ cứ điểm hoặc giao dịch MineBattle.attackMine.',20,548,560,66);button(p,'Khiêu chiến',gen+'blue_normal_btn.png',205,620,190,60,null);}
  function draw(){root.replaceChildren();image(root,art+'backgrounds/thien_ngoai.png',0,0,640,817);button(root,'Trở về',gen+'back_btn.png',3,23,94,72,()=>back54(),true);image(root,art+'header/title_bg.png',166,13,307,63);label(root,'Kênh mẫu '+channel,176,13,237,63,24);button(root,'Đổi kênh',art+'header/icon_doi_khu.png',391,25,46,39,areas,true);button(root,'Quy tắc',art+'header/btn_rule.png',569,30,51,51,rules,true);image(root,art+'cu_diem/status/fightpower_bg.png',160,85,319,59);label(root,'Cứ điểm: — / 3',175,87,218,50,22);button(root,'Xem cứ điểm',art+'cu_diem/status/gongcheng_chakan.png',393,92,44,44,owned,true);status(root,'XEM THỬ · dữ liệu mẫu Lua, chưa kết nối',12,143,616,36);const ids=Object.keys(mines).map(Number).filter(id=>mines[id][1]===channel).sort((a,b)=>mines[a][0]-mines[b][0]||a-b);const list=scroll(root,0,184,640,411,Math.ceil(ids.length/2)*125+20);ids.forEach((id,i)=>{const x=30+i%2*305,y=20+Math.floor(i/2)*125,t=mines[id][0];button(list,names[t]+' #'+id,art+'cu_diem/icon/'+types[t]+'.png',x,y,300,105,()=>detail(id),true);label(list,names[t]+' #'+id,x+90,y+12,150,40,18,'#ffe475');label(list,'Chưa có chủ sở hữu',x+90,y+47,150,48,16);});image(root,art+'footer_menu/board.png',0,596,640,69);image(root,art+'footer_menu/NhanTaiNguyen.png',10,601,146,24);image(root,art+'footer_menu/mineral.png',10,622,40,40);label(root,'— / giờ',54,620,130,42,22);button(root,'Đổi tài nguyên',art+'footer_menu/redeem.png',205,591,230,88,shop,true);button(root,'Chiến báo',art+'footer_menu/chienbao.png',530,596,90,69,history,true);}
  draw();return view;
}

function renderAuxiliaryOriginal(host,key){
  if(key==='fortressNative')return mdhFortressPreview20261208(host);
  if(key==='ringNative')return mdhRingOriginalView20261208(host);
  if(key==='guildShopDev')return mdhRenderGuildShop20261205(host);
  const {xml,words,root,buttons,show,hide,controls={}}=auxiliaryWindows[key];
  const view=supplementWindow(host,xml,{
    words,root,show,hide,
    header:['friendListDev','friendSearchDev','friendMessageDev','enemyListDev','flowerRankNative','achievement104',
      'vipWeekDev','guildShopDev','exchangeEventsNative','fortressNative'].includes(key),
    controls:Object.fromEntries(Object.entries(controls).map(([id,spec])=>[id,spec?routeButtonDev(...spec):supplementBack]))
  });
  for(const [id,text] of Object.entries(buttons||{})){
    view.node(id)?.querySelector('.v22buttontext')?.remove();
    supplementText(view,id,text);
  }
  view.layer.querySelectorAll('input,textarea').forEach(editor=>{editor.disabled=true;editor.value='';});
  const backs=[...view.layer.querySelectorAll('[data-xml-id=BackButton]')];
  if(!backs.length&&!view.layer.querySelector('[data-xml-id=close],[data-xml-id=CloseButton]:not(:disabled)')){
    placeDev(imageButtonDev(view.layer,'Trở về','png/ui/generalButtons/back_btn.png',()=>back54()),3,15,94,72);
  }
  const statusY={guildCastleNative:825,friendSearchDev:770,arenaLobbyNative:485,wulinNative:767,ringNative:685};
  const practice=key==='arenaLobbyNative'?adminGrowthRule('practice'):null;
  if(practice){
    const reason=offlineQuote(practice).reason;
    const status=supplementNotice(view.layer,reason||'Luyện tập offline · không tính hạng',60,485);
    const start=mode=>async()=>{
      const current=adminGrowthRule('practice');
      if(!current||offlineQuote(current).reason){status.textContent='Đợt luyện tập đã đóng.';return;}
      const sample=[...defaults10,...Object.keys(LOCAL10).filter(id=>!defaults10.includes(id))].slice(0,12);
      const chosenAll=team10();
      const rivals=mode==='saved'?chosenAll.slice(6,12):sample.slice(6,12);
      openPage('battle');
      if(await applyTeam10([...chosenAll.slice(0,6),...rivals])&&page==='battle'){
        try{startMdhPracticeBattle();}
        catch(error){$('importStatus').textContent=error.message;}
      }
    };
    supplementButton(view.layer,'Đấu đội đã lưu','png/ui/generalButtons/blue_normal_btn.png',67,552,235,70,
      !reason&&Array.isArray(saved.team)?start('saved'):undefined);
    supplementButton(view.layer,'Đấu đội mẫu','png/ui/generalButtons/blue_normal_btn.png',338,552,235,70,
      reason?undefined:start('sample'));
  }else supplementNotice(view.layer,serverUnavailable,60,statusY[key]??422);
  return view;
}

function renderRewardsHubOriginal(host){
  const view=supplementWindow(host,'TaskWindow',{
    header:true,words:{DescriptionInfo:'Nhiệm vụ'}
  });
  const actions=[['Tích Cực','quest14'],['Thành tựu','achievement104'],['Đổi điểm Tỷ Võ','rewardExchange104'],
    ['Đổi vật phẩm sự kiện','exchangeEventsNative']];
  if(adminGrowthRule('soulshop')||adminGrowthRule('treasureshop'))actions.push(['Tiệm Võ Hồn / Tinh Hoa','soulShopDev']);
  const slot=nativeList(view.node('RightPart'),actions.length*115+20);
  actions.forEach(([title,key],i)=>{
    const y=20+i*115;
    nativeArt(slot,'png/ui/windows/TaskWindow/bg_normal.png',34,y,571,109);
    nativeLabel(slot,title,65,y+10,356,86,25);
    supplementButton(slot,'Mở','png/ui/generalButtons/green_small_btn.png',470,y+20,93,69,()=>openPage(key));
  });
  return view;
}

let selectedElementNative=0;
function renderElementsOriginal(host){
  const names=['Hỏa','Thủy','Lôi','Quang','Ám'];
  const view=supplementWindow(host,'FiveElementWindow',{
    header:true,hide:['RuleInfoView'],words:{PracticeLabel:'Tu luyện'},
    controls:Object.fromEntries(names.map((name,i)=>[i+1,{label:name,action:()=>{
      selectedElementNative=i;
      paintTabs();
    }}]))
  });
  function paintTabs(){
    names.forEach((name,i)=>{
      const tab=view.node('item'+(i+1));
      tab.querySelector('[data-xml-id=label]').textContent=name;
      tab.querySelector('[data-xml-id=upBg]').hidden=i===selectedElementNative;
      tab.querySelector('button').setAttribute('aria-pressed',String(i===selectedElementNative));
    });
  }
  paintTabs();
  supplementNotice(view.node('RewardView'),serverUnavailable,60,90);
  return view;
}

Object.assign(labels,{
  heroTrainingNative:'Bồi dưỡng',heroSkillNative:'Nâng tuyệt kỹ',heroPracticeNative:'Tu luyện nội công',
  heroAwakeNative:'Thức tỉnh',swallowNative:'Truyền công',flowerRankNative:'Xếp hạng tặng hoa',
  guildSkillsNative:'Kỹ năng bang',exchangeEventsNative:'Đổi vật phẩm sự kiện',
  arenaHistoryNative:'Lịch sử Tỷ Võ',beastBreakNative:'Đột phá Linh thú',
  ...Object.fromEntries(pvpEntries.map(([key,label])=>[key,label]))
});

// V32: hide payment-only panels on the old recharge screen, but retain back and VIP navigation.
function renderRechargeClosedV32(host){
 return supplementWindow(host,'RechargeWindow',{
   header:true,
   hide:['TopView','RightPart','Billboard','RechargeTipzPannel','PayButton','PayInfoLabel','TWPayInfoHint1','TWPayInfoHint2','SwitchPayTypeButton','PayButton58Play'],
   words:{DescriptionInfo:'Nạp vàng'},
   controls:{OnVipInfoBtnClick:routeButtonDev('Xem VIP','vip85')}
 });
}
const supplementFeatureViews={
  rechargeDev:renderRechargeClosedV32,
  ...Object.fromEntries(['advance92','martial96','heroTrainingNative','heroSkillNative','heroPracticeNative',
    'heroAwakeNative','beastLab95','beastBreakNative','swallowNative'].map(key=>[key,host=>renderCultivationOriginal(host,key)])),
  ...Object.fromEntries(Object.keys(auxiliaryWindows).map(key=>[key,host=>renderAuxiliaryOriginal(host,key)])),
  arena14:renderPvpOriginal,vip85:renderVipOriginal,rewardExchange104:renderExchangeOriginal,
  guild14:renderGuildManagement,guildCreateDev:renderGuildJoin,rewardHub104:renderRewardsHubOriginal,
  elements54:renderElementsOriginal
};

// BattleMainWindow.xml / UpdateChapterRewardPanelView: 499px frame, two rows, one claim/close button.
rewardsPanel53=function(section){
  if(modal16.open)modal16.close();
  const state=profile53(saved.pve53),status=sectionProgress53(section,state),flags=state.claims[section.id]||0;
  const rows=[{flag:1,title:'Vượt ải',rewards:section.completeReward,eligible:status.complete},{flag:2,title:'Đủ '+status.max+' sao',rewards:section.starReward,eligible:status.complete&&status.stars===status.max}];
  const dialog=el('dialog',null,document.body);dialog.className='mdh-chapter-reward-dialog';
  Object.assign(dialog.style,{border:'0',padding:'0',background:'transparent',width:'min(499px, 94vw)',maxWidth:'94vw',maxHeight:'90vh',color:'#fff',overflow:'auto',margin:'auto'});
  const frame=el('div',null,dialog);Object.assign(frame.style,{position:'relative',padding:'15px 12px 12px',background:'url("png/ui/generalBackground/chapter_complete_reward_panel_background_top.png") top/100% 57px no-repeat,url("png/ui/generalBackground/chapter_complete_reward_panel_background_bottom.png") bottom/100% 18px no-repeat,url("png/ui/generalBackground/chapter_complete_reward_panel_background_mid.png") center/100% 100%',border:'1px solid #b29c72',borderRadius:'9px',boxSizing:'border-box'});
  const bg='png/ui/generalBackground/chapter_complete_reward_';
  const heading=el('div',section.name,frame);Object.assign(heading.style,{background:'url("'+bg+'Show_bg.png") center/100% 100%',textAlign:'center',fontWeight:'bold',fontSize:'22px',padding:'12px 3px'});
  const message=el('div','',frame);message.setAttribute('role','status');
  for(const r of rows){const claimed=Boolean(flags&r.flag),line=el('div',null,frame);Object.assign(line.style,{display:'grid',gridTemplateColumns:'minmax(45px,1fr) minmax(0,5fr) minmax(48px,1.6fr)',alignItems:'center',gap:'5px',minHeight:'110px',padding:'8px 0',borderBottom:'1px solid #ad94744d'});
    const label=el('div',r.title,line);Object.assign(label.style,{fontSize:'15px',textAlign:'center',lineHeight:'1.2'});
    const grid=el('div',null,line);Object.assign(grid.style,{display:'grid',gridTemplateColumns:'repeat('+Math.min(3,Math.max(1,Object.keys(r.rewards||{}).length))+',minmax(0,1fr))',gap:'3px'});
    for(const {id,value} of Object.values(r.rewards||{})){const cell=el('div',null,grid);Object.assign(cell.style,{minWidth:'0',textAlign:'center',fontSize:'12px'});const art=el('div',null,cell);Object.assign(art.style,{position:'relative',aspectRatio:'1',background:'url("png/ui/frames/item_bg.png") center/100% 100%'});const im=image16(ITEMICONS[id],art);Object.assign(im.style,{width:'100%',height:'100%',objectFit:'contain'});const n=el('span','×'+f12(value),art);Object.assign(n.style,{position:'absolute',right:'2px',bottom:'2px',background:'#0009',fontSize:'12px'});el('div',DB.item_base[id]?.name||'#'+id,cell);}
    if(claimed||r.eligible){const mark=image16(mapArt53+'chapter_complete_reward_'+(claimed?'achieved':'achieve')+'.png',line);Object.assign(mark.style,{width:'100%',height:'auto',objectFit:'contain'});}else el('div','Chưa đạt',line).style.textAlign='center';
  }
  const available=rows.filter(r=>r.eligible&&!(flags&r.flag));
  const button=btn(available.length?'Nhận thưởng':'Đóng',()=>{button.disabled=true;try{for(const r of available)claim53(section,r.flag===2);dialog.close();if(available.length){campaignPage53();rewardsPanel53(section);}}catch(e){message.textContent=e.message;button.disabled=false;}},frame);
  Object.assign(button.style,{display:'block',margin:'12px auto 0',width:'min(295px,80%)',height:'60px',border:'0',background:'url("png/ui/generalButtons/light_green_big_btn.png") center/100% 100%',fontSize:'23px',color:'#fff',fontWeight:'bold',textShadow:'0 2px 2px #000'});
  dialog.addEventListener('close',()=>dialog.remove(),{once:true});dialog.showModal();
};

// MDH: original 2-column AllianceShopWindow layout, data from alliance_shop.json.
const mdhAllianceCatalog20261205={"22513":{"buyCountLimitPerTime":1,"countCap":0,"dailyCountCap":2,"itemId":22513,"point":"30","requireLevel":1,"sortId":2,"unlockLevel":1},"22515":{"buyCountLimitPerTime":1,"countCap":0,"dailyCountCap":2,"itemId":22515,"point":"60","requireLevel":1,"sortId":10,"unlockLevel":3},"22517":{"buyCountLimitPerTime":1,"countCap":0,"dailyCountCap":2,"itemId":22517,"point":"120","requireLevel":1,"sortId":13,"unlockLevel":5},"3301":{"buyCountLimitPerTime":10,"countCap":10,"dailyCountCap":0,"itemId":3301,"point":"10","requireLevel":20,"sortId":1,"unlockLevel":2},"4120":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":0,"itemId":4120,"point":"10","requireLevel":1,"sortId":3,"unlockLevel":1},"4201":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4201,"point":"15","requireLevel":1,"sortId":4,"unlockLevel":1},"4202":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4202,"point":"25","requireLevel":1,"sortId":6,"unlockLevel":2},"4203":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4203,"point":"75","requireLevel":1,"sortId":8,"unlockLevel":3},"4211":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4211,"point":"30","requireLevel":1,"sortId":5,"unlockLevel":1},"4212":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4212,"point":"50","requireLevel":1,"sortId":7,"unlockLevel":2},"4213":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":5,"itemId":4213,"point":"150","requireLevel":1,"sortId":9,"unlockLevel":3},"5003":{"buyCountLimitPerTime":10,"countCap":0,"dailyCountCap":0,"itemId":5003,"point":"3","requireLevel":22,"sortId":11,"unlockLevel":2},"5004":{"buyCountLimitPerTime":1,"countCap":0,"dailyCountCap":5,"itemId":5004,"point":"750","requireLevel":23,"sortId":12,"unlockLevel":3},"99011":{"buyCountLimitPerTime":10,"countCap":0,"dailyCountCap":50,"itemId":99011,"point":"10","requireLevel":20,"sortId":14,"unlockLevel":2},"99012":{"buyCountLimitPerTime":10,"countCap":0,"dailyCountCap":30,"itemId":99012,"point":"30","requireLevel":30,"sortId":15,"unlockLevel":3},"99013":{"buyCountLimitPerTime":5,"countCap":0,"dailyCountCap":15,"itemId":99013,"point":"100","requireLevel":40,"sortId":16,"unlockLevel":4}};
function mdhRenderGuildShop20261205(host){
 const view=supplementWindow(host,'AllianceShopWindow',{header:false,hide:['bowlBG','ShopGiftView','ShopGiftContainer','ShopGitContainer','AllianceGitView','PromotLabel'],words:{AllianceNameTf:'Tiệm bang',DetailTf:'Uy tín: '+f12(mdhV10GuildRead()?.honor||0),LevelTf:mdhV10GuildRead()?'Cấp '+mdhV10GuildLevel(mdhV10GuildRead()):'—'}});
 const container=view.node('ShopItemContainer');if(!container)return view;
 const rows=Object.values(mdhAllianceCatalog20261205).sort((a,b)=>a.sortId-b.sortId||a.itemId-b.itemId);
 const list=nativeList(container,Math.ceil(rows.length/2)*124);list.replaceChildren();
 const art='png/ui/windows/AllianceShopWindow/';
 rows.forEach((row,i)=>{const x=i%2*274,y=Math.floor(i/2)*124,item=DB.item_base[row.itemId];
 nativeArt(list,art+'item_background_lock.png',x,y,269,116);
 nativeArt(list,ITEMICONS[row.itemId],x+20,y+20,72,72);
 const name=nativeLabel(list,item?.name||('#'+row.itemId),x+103,y+9,156,38,17);name.style.lineHeight='1.08';
 nativeArt(list,'png/ui/generalButtons/gang_small_btn.png',x+115,y+52,136,48);
 nativeArt(list,'png/ui/windows/AllianceLearnSkillWindow/icon_contribution_small.png',x+119,y+56,34,39);
 nativeLabel(list,f12(Number(row.point)),x+154,y+52,93,48,20);
 const detail='Bang cấp '+row.unlockLevel+' · Cấp '+row.requireLevel+(row.dailyCountCap?' · '+row.dailyCountCap+'/ngày':row.countCap?' · tối đa '+row.countCap:'');
 const label=nativeLabel(list,detail,x+5,y+92,102,21,12);label.title=detail;
 const b=placeDev(imageButtonDev(list,item?.name||'Vật phẩm',null,()=>{const body=popup16(item?.name||'Tiệm bang');el('p',detail,body);el('p','Giá: '+row.point+' uy tín / vật phẩm',body);const reason=mdhV10GuildShopQuote(row);if(reason){el('p',reason,body);return;}const count=el('input',null,body);count.type='number';count.min='1';count.max=String(row.buyCountLimitPerTime);count.value='1';const status=el('p','',body);const buy=btn('Mua',async()=>{buy.disabled=true;try{await mdhV10Locked(()=>mdhV10GuildBuy(row.itemId,count.valueAsNumber));mdhV10Flush();modal16.close();openPage('guildShopDev');}catch(e){status.textContent=e.message;buy.disabled=false;}},body);}),x,y,269,116);b.title=detail;});
 const tag=view.node('TagShop');if(tag){const label=tag.querySelector('[data-xml-id=TagLabel]');if(label)label.textContent='Tiệm bang';}
 for(const id of ['AllianceGiftView','AllianceGit']){const tags=view.layer.querySelectorAll('[data-xml-id="'+id+'"]');for(const t of tags){if(t.closest('[data-xml-id=TagContainer]'))t.hidden=true;}}
 return view;
}
