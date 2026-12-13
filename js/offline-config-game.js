'use strict';

const offlineLedgerField = 'adminOffline';
function cleanOfflineLedger(value){
  if(!value||typeof value!=='object'||Array.isArray(value)||Object.keys(value).length>1000)throw Error('Lịch sử Admin offline không hợp lệ.');
  const result=Object.create(null);
  for(const [id,entry] of Object.entries(value)){
    if(!OfflineConfig.idPattern.test(id)||!entry||!/^(\d{4})-(\d{2})-(\d{2})$/.test(entry.day)||
       !Number.isSafeInteger(entry.daily)||!Number.isSafeInteger(entry.total)||entry.daily<1||
       entry.daily>entry.total||entry.total>1000000)throw Error('Lượt dùng cấu hình không hợp lệ.');
    result[id]={day:entry.day,daily:entry.daily,total:entry.total};
  }
  return result;
}
keepField74(offlineLedgerField,cleanOfflineLedger);

let gameOfflineConfig = OfflineConfig.empty();
let gameOfflineConfigError = '';

function reloadOfflineConfig(){
  try{
    gameOfflineConfig=OfflineConfig.load(DB.item_base).current;
    gameOfflineConfigError='';
  }catch(error){
    gameOfflineConfig=OfflineConfig.empty();
    gameOfflineConfigError=error.message;
  }
}
reloadOfflineConfig();

function offlineQuote(rule,now=Date.now()){
  const date=new Date(now);
  if(['vipweek','weekly'].includes(rule.mode))date.setUTCDate(date.getUTCDate()-(date.getUTCDay()+6)%7);
  const day=date.toISOString().slice(0,10);
  const current=saved[offlineLedgerField]?.[rule.id];
  const daily=current?.day===day?current.daily:0;
  const total=current?.total||0;
  const bag=saved.bag;
  let reason='';
  if(!rule.enabled||rule.mode==='draft')reason='Chưa bật cấu hình offline.';
  else if(rule.start&&now<Date.parse(rule.start))reason='Chưa đến giờ mở.';
  else if(rule.end&&now>=Date.parse(rule.end))reason='Đã hết thời hạn.';
  else if(daily72Level()<rule.level)reason='Mở ở cấp '+rule.level+'.';
  else if(rule.mode==='vipweek'&&activeVipOffline()<rule.policy.vip)reason='Yêu cầu VIP '+rule.policy.vip+'.';
  else if((rule.daily&&daily>=rule.daily)||(rule.total&&total>=rule.total)||total>=1000000)reason='Đã hết lượt.';
  else if(rule.mode==='achievement'&&offlineClearedStages()<rule.policy.cleared)
    reason='Đã thắng '+offlineClearedStages()+'/'+rule.policy.cleared+' ải.';
  else if(rule.cost.some(({id,amount})=>(bag[id]||0)<amount))reason='Thiếu vật phẩm hoặc số dư.';
  return {day,daily,total,reason};
}

function offlineRewardBag(base,rewards){
  const bag={...base};
  for(const {id,amount} of rewards){
    if(mdhFrozenPieceR4(id))continue;
    const count=(bag[id]||0)+amount;
    if(!Number.isSafeInteger(count))throw Error('Phần thưởng vượt giới hạn số lượng.');
    bag[id]=count;
  }
  const used=bagSlots73(bag);
  if(used>storageCapacity81('bag')&&used>bagSlots73(saved.bag))throw Error('Túi đồ không đủ ô trống.');
  return bag;
}

function chooseOfflineOutcome(outcomes){
  if(outcomes.length===1)return 0;
  const total=outcomes.reduce((sum,row)=>sum+row.weight,0);
  const bound=2**32-2**32%total;
  const sample=new Uint32Array(1);
  do{crypto.getRandomValues(sample);}while(sample[0]>=bound);
  let roll=sample[0]%total;
  return outcomes.findIndex(({weight})=>(roll-=weight)<0);
}

function applyOfflineRule(expected){
  const execute=()=>{
    reloadOfflineConfig();
    if(gameOfflineConfigError)throw Error(gameOfflineConfigError);
    const rule=gameOfflineConfig.rules.find(row=>row.id===expected.id);
    if(!rule||JSON.stringify(rule)!==JSON.stringify(expected))throw Error('Cấu hình đã đổi. Mở lại giao dịch.');
    if(rule.mode==='market'&&!mdhMysteryMarketRuleR3(rule))throw Error('Tiệm Thần Bí không bán vật phẩm sự kiện hoặc vật phẩm chưa xác minh.');
    if(rule.mode==='practice'||rule.mode==='refit')throw Error('Mở chức năng tương ứng để thực hiện.');
    const quote=offlineQuote(rule);
    if(quote.reason)throw Error(quote.reason);
    if(rule.mode==='market'&&!marketInventory().rows.some(row=>row.id===rule.id))
      throw Error('Danh mục đã làm mới. Mở lại cửa hàng.');
    if(rule.mode==='rotation'&&!marketInventory().canRotate)
      throw Error('Không còn món khác để làm mới.');
    const oldBag=saved.bag, oldLedger=saved[offlineLedgerField];
    const stored=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;
    const checked=['bag',offlineLedgerField,...(rule.mode==='achievement'?['pve53']:[]),
      ...(rule.mode==='vipweek'?['adminDelivery','pve53']:[])];
    if(stored&&checked.some(field=>JSON.stringify(stored[field])!==JSON.stringify(saved[field])))
      throw Error('Hồ sơ đã thay đổi. Tải lại trang trước khi giao dịch.');
    const base={...oldBag};
    for(const {id,amount} of rule.cost)base[id]-=amount;
    const outcomes=rule.outcomes.map(row=>({...row,items:row.items.filter(it=>!mdhFrozenPieceR4(it.id))})).filter(row=>row.items.length);
    if(rule.mode!=='rotation'&&!outcomes.length)throw Error('Không còn phần thưởng khả dụng.');
    const prepared=rule.mode==='rotation'?[]:outcomes.map(row=>offlineRewardBag(base,row.items));
    const selected=rule.mode==='rotation'?null:chooseOfflineOutcome(outcomes);
    const reward=selected===null?[]:outcomes[selected].items;
    const nextBag=selected===null?base:prepared[selected];
    const nextLedger=cleanOfflineLedger({...oldLedger,[rule.id]:{
      day:quote.day,daily:quote.daily+1,total:quote.total+1
    }});
    saved.bag=nextBag;
    saved[offlineLedgerField]=nextLedger;
    if(!save()){
      saved.bag=oldBag;
      if(oldLedger===undefined)delete saved[offlineLedgerField];
      else saved[offlineLedgerField]=oldLedger;
      throw Error('Không thể lưu. Túi đồ và số lượt đã được khôi phục.');
    }
    return Object.fromEntries(reward.map(({id,amount})=>[id,{id,value:amount}]));
  };
  if(navigator.locks)return navigator.locks.request('mdh-offline-profile',execute);
  return Promise.resolve().then(execute);
}

function validOfflineRules(mode){
  return gameOfflineConfig.rules.filter(row=>row.mode===mode&&row.enabled&&(mode!=='market'||mdhMysteryMarketRuleR3(row)));
}

function marketInventory(now=Date.now()){
  const active=rule=>(!rule.start||now>=Date.parse(rule.start))&&(!rule.end||now<Date.parse(rule.end));
  const rotation=validOfflineRules('rotation').find(active);
  const pool=validOfflineRules('market');
  if(!rotation)return {rotation,rows:pool,canRotate:false};
  const available=pool.filter(active).sort((a,b)=>a.id.localeCompare(b.id));
  const canRotate=available.length>rotation.policy.slots;
  if(!canRotate)return {rotation,rows:available,canRotate};
  const day=Math.floor(now/86400000);
  const cursor=(day*rotation.policy.slots+offlineQuote(rotation,now).daily)%available.length;
  const rows=Array.from({length:rotation.policy.slots},(_,i)=>available[(cursor+i)%available.length]);
  return {rotation,rows,canRotate};
}

function refreshMarketOffline(rule){
  const cost=rule.cost.map(({id,amount})=>DB.item_base[id].name+' ×'+f12(amount)).join(', ');
  nativeNotice('Làm mới hàng',cost||'Miễn phí',async()=>{
    try{await applyOfflineRule(rule);openPage('mystery73');}
    catch(error){nativeNotice('Làm mới hàng',error.message);}
  });
}

function offlineChestRule(id){
  return validOfflineRules('chest').find(rule=>rule.cost.some(item=>item.id===id&&Object.hasOwn(OfflineConfig.chestKeys,id)));
}

function openOfflineRule(rule,redraw){
  const summary=rule.cost.map(({id,amount})=>DB.item_base[id].name+' ×'+f12(amount)).join(', ');
  const total=rule.outcomes.reduce((sum,row)=>sum+row.weight,0);
  const outcomes=rule.outcomes.map(({items,weight})=>
    items.map(({id,amount})=>DB.item_base[id].name+' ×'+f12(amount)).join(', ')+
    (rule.outcomes.length>1?' ('+new Intl.NumberFormat('vi',{style:'percent',maximumFractionDigits:4}).format(weight/total)+')':''));
  const text=['Cấu hình offline',summary?'Cần '+summary:'Miễn phí',...outcomes].join('\n');
  // Scroll the offer description for larger configured pools.
  const body=popup16(rule.name);
  const details=el('p',text,body);details.style.whiteSpace='pre-line';
  const status=el('p',offlineQuote(rule).reason,body);status.setAttribute('role','status');
  const confirm=btn(['checkin','gift','mail','achievement','vipweek','weekly'].includes(rule.mode)?'Nhận':rule.mode==='chest'?'Mở rương':'Xác nhận',async()=>{
    confirm.disabled=true;
    try{
      const rewards=await applyOfflineRule(rule);
      modal16.close();
      redraw();
      nativeRewards(rule.name,rewards);
    }catch(error){status.textContent=error.message;confirm.disabled=false;}
  },body);
  confirm.disabled=Boolean(status.textContent);
}

function drawOfflineRules(host,mode,redraw,{x=35,y=0,width=570,height=445,inner,start=0}={}){
  const rules=mode==='market'?marketInventory().rows:validOfflineRules(mode);
  if(!rules.length)return false;
  let list=inner;
  if(!list){
    const area=placeDev(el('div',null,host),x,y,width,height);
    area.className='native-scroll';
    area.tabIndex=0;area.setAttribute('aria-label',OfflineConfig.modes[mode].label);
    list=el('div',null,area);list.className='native-scroll-inner';
  }
  list.style.height=(start+115*rules.length)+'px';
  rules.forEach((rule,i)=>{
    const y=start+i*115,quote=offlineQuote(rule),left=inner?x:0;
    const result=rule.outcomes[0].items[0];
    nativeArt(list,'png/ui/windows/TaskWindow/bg_normal.png',left,y,width,109);
    supplementItem(list,result.id,result.amount,left+13,y+13);
    const title=nativeLabel(list,rule.name,left+109,y+12,width-224,36,22);
    title.style.placeItems='center start';
    const detail=nativeLabel(list,quote.reason||'Cấu hình offline',left+109,y+52,width-224,42,19);
    detail.style.placeItems='center start';
    supplementButton(list,['checkin','mail','achievement','vipweek','weekly'].includes(mode)?'Nhận':['market','soulshop','treasureshop'].includes(mode)?'Mua':'Đổi',
      'png/ui/generalButtons/green_small_btn.png',left+width-105,y+20,93,69,
      quote.reason?undefined:()=>openOfflineRule(rule,redraw));
  });
  return true;
}

function offlineClearedStages(){
  return Object.values(saved.pve53?.stars||{}).filter(stars=>stars>0).length;
}

function drawOfflineRewardWindow(host,key){
  reloadOfflineConfig();
  const mail=key==='mail54',mode=mail?'mail':'achievement';
  const view=supplementWindow(host,mail?'MailBoxWindow':'TaskWindow',{
    header:true,hide:['DetailView','NoMailView','GetAllRewardsButton'],
    words:{DescriptionInfo:mail?'Thư':'Thành tựu'}
  });
  const slot=view.node(mail?'MailList':'RightPart');
  const start=mail?drawPrivateMail(slot):0;
  const inner=slot.querySelector('.v23inner');
  if(start&&inner)inner.style.height=start+'px';
  if(!drawOfflineRules(slot,mode,()=>openPage(key),{x:mail?11:35,height:mail?660:690,inner,start})&&!start)
    supplementNotice(view.layer,mail?'Chưa có thư thưởng offline':'Chưa có thành tựu offline',60,410);
  return view;
}

function drawVipWeekOffline(host){
  reloadOfflineConfig();
  const view=supplementWindow(host,'VipWeeklyGifts',{
    header:true,hide:['RewardView','VipBoxInfoView'],words:{DescriptionInfo:'Quà VIP tuần'},
    controls:{OnShowAllVipGifts:{label:'Đặc quyền VIP',action:()=>openPage('vip85')}}
  });
  if(!drawOfflineRules(view.layer,'vipweek',()=>openPage('vipWeekDev'),{y:300,height:405}))
    supplementNotice(view.layer,'Chưa có quà tuần offline',60,410);
  return view;
}

// MDH_MYSTERY_SHOP_R1: default catalog, original item IDs, three-hour rotations.
const mdhMysteryFieldR1='mdhMysteryShopR1';
const mdhMysteryPeriodR1=10800000,mdhMysteryOffsetR1=25200000;
// MDH_MYSTERY_CATALOG_R3: whitelist audited from original item_base; non-event only.
const mdhMysteryCatalogR3=Object.freeze({"1001":[1,200],"1002":[1,200],"1003":[1,200],"1004":[1,500],"1005":[1,500],"1006":[1,1500],"1007":[1,1500],"1008":[1,4000],"1009":[1,4000],"1010":[1,1500],"1011":[1,200],"1012":[1,200],"1013":[1,200],"1014":[1,500],"1015":[1,500],"1016":[1,1500],"1017":[1,1500],"1018":[1,4000],"1019":[1,4000],"1021":[1,200],"1022":[1,200],"1023":[1,200],"1024":[1,500],"1025":[1,500],"1026":[1,1500],"1027":[1,1500],"1028":[1,4000],"1029":[1,4000],"1030":[1,1500],"1031":[1,200],"1032":[1,200],"1033":[1,200],"1034":[1,500],"1035":[1,500],"1036":[1,1500],"1037":[1,1500],"1038":[1,4000],"1039":[1,4000],"1040":[1,1500],"1041":[1,200],"1042":[1,500],"1043":[1,1500],"1044":[1,4000],"1051":[1,200],"1052":[1,500],"1053":[1,1500],"1054":[1,4000],"1061":[1,200],"1062":[1,8000],"1063":[1,8000],"1064":[1,8000],"1065":[1,8000],"1066":[1,8000],"1067":[1,8000],"1068":[1,8000],"1069":[1,8000],"1070":[1,8000],"1071":[1,8000],"1072":[1,8000],"1073":[1,8000],"1074":[1,8000],"1075":[1,8000],"1076":[1,8000],"1077":[1,8000],"1078":[1,8000],"1079":[1,8000],"1080":[1,8000],"1081":[1,8000],"1082":[1,8000],"1083":[1,8000],"1084":[1,8000],"1085":[1,8000],"1086":[1,8000],"1087":[1,8000],"1088":[1,8000],"1089":[1,8000],"1090":[1,8000],"1091":[1,8000],"1092":[1,8000],"1093":[1,8000],"1094":[1,8000],"1095":[1,8000],"1096":[1,8000],"1097":[1,8000],"1098":[1,8000],"1099":[1,8000],"1100":[1,8000],"1101":[1,8000],"1102":[1,8000],"1103":[1,8000],"1104":[1,8000],"1105":[1,8000],"1106":[1,8000],"1107":[1,8000],"1108":[1,8000],"1109":[1,8000],"1110":[1,8000],"1111":[1,8000],"1112":[1,8000],"1113":[1,8000],"1114":[1,8000],"1115":[1,8000],"1116":[1,8000],"1117":[1,8000],"1118":[1,8000],"1119":[1,8000],"1120":[1,8000],"1121":[1,8000],"1122":[1,12000],"1123":[1,12000],"1124":[1,12000],"1125":[1,12000],"1126":[1,12000],"1127":[1,12000],"1128":[1,12000],"1129":[1,12000],"1130":[1,12000],"1131":[1,12000],"2001":[1,8000],"2002":[1,500],"2003":[1,1500],"2004":[1,500],"2005":[1,1500],"2006":[1,500],"2007":[1,1500],"2008":[1,500],"2009":[1,1500],"2010":[1,100],"2011":[1,100],"2012":[1,100],"2013":[1,100],"2014":[1,100],"2015":[1,200],"2016":[1,500],"2017":[1,1500],"2018":[1,1500],"2019":[5,1000],"2020":[3,1500],"2021":[1,50],"2022":[1,500],"2023":[1,500],"2025":[1,500],"2026":[1,500],"2502":[1,1500],"3001":[1,500],"3002":[1,100],"3003":[1,100],"3004":[1,100],"3005":[1,500],"3006":[1,12],"3007":[1,28],"3008":[1,300],"3009":[1,600],"3010":[1,1000],"3011":[1,100],"3012":[1,100],"3013":[1,100],"3014":[1,100],"3015":[1,100],"3016":[1,100],"3017":[1,100],"3018":[1,100],"3021":[1,4000],"3022":[1,4000],"3101":[30,1000],"3102":[1,400],"3104":[10,1800],"3201":[1,100],"3202":[1,100],"3203":[1,100],"3204":[1,100],"3205":[1,100],"3206":[1,100],"3207":[1,100],"3208":[1,100],"3209":[1,100],"3210":[1,100],"3211":[1,100],"3212":[1,100],"3213":[1,100],"3214":[1,100],"3215":[1,100],"3216":[1,100],"3217":[1,100],"3218":[1,100],"3219":[1,100],"3220":[1,100],"3221":[1,100],"3222":[1,100],"3223":[1,100],"3224":[1,100],"3225":[1,100],"3226":[1,100],"3227":[1,100],"3228":[1,100],"3229":[1,100],"3230":[1,100],"3231":[1,100],"3232":[1,100],"3233":[1,100],"3234":[1,100],"3235":[1,100],"3236":[1,100],"3237":[1,100],"3238":[1,100],"3239":[1,100],"3240":[1,100],"3241":[1,100],"3242":[1,100],"3243":[1,100],"3244":[1,100],"3245":[1,100],"3301":[10,2000],"3302":[20,1600],"3303":[10,2500],"3304":[1,1500],"3305":[1,1500],"3401":[5,3000],"3402":[1,1500],"3403":[1,1500],"3404":[1,1500],"3405":[1,1500],"3406":[1,1500],"3412":[1,1500],"3413":[1,1500],"3414":[1,1500],"3415":[1,1500],"3416":[1,1500],"3417":[1,1500],"3418":[1,1500],"3419":[1,1500],"3420":[1,1500],"3421":[1,1500],"3422":[1,1500],"4001":[1,200],"4002":[1,200],"4003":[1,200],"4004":[1,200],"4022":[1,200],"4023":[1,500],"4024":[1,1500],"4101":[1,200],"4102":[1,200],"4103":[1,500],"4104":[1,1500],"4105":[1,1500],"4106":[1,1500],"4107":[1,4000],"4108":[1,4000],"4109":[1,8000],"4110":[1,8000],"4111":[1,100],"4112":[1,100],"4113":[1,100],"4114":[1,100],"4115":[1,1050],"4116":[1,100],"4117":[1,18],"4118":[1,100],"4119":[1,100],"4120":[1,18],"4121":[1,100],"4200":[30,1800],"4201":[1,5],"4202":[1,10],"4203":[3,1200],"4204":[1,100],"4205":[1,100],"4206":[1,1500],"4207":[1,1500],"4211":[1,10],"4212":[1,20],"4213":[1,50],"4214":[1,100],"4215":[1,100],"4216":[1,100],"4217":[1,100],"4218":[1,500],"4219":[1,1500],"4220":[1,1500],"4221":[1,100],"4222":[1,50],"4223":[1,200],"4224":[1,1500],"4225":[1,60],"4227":[1,500],"4228":[1,198],"4231":[1,1500],"4232":[1,1500],"4233":[1,1500],"4234":[1,1500],"4235":[1,1500],"4301":[1,1500],"4305":[1,1500],"4306":[1,1500],"4307":[1,1500],"4308":[1,1500],"4309":[1,1500],"4326":[1,1500],"4327":[1,1500],"4330":[1,88],"4337":[1,1500],"4341":[1,1500],"5001":[1,489],"5002":[1,100],"5003":[20,1200],"5004":[3,1800],"5005":[1,100],"6001":[1,100],"6002":[1,100],"6003":[1,100],"6004":[1,100],"6005":[1,100],"7001":[1,200],"7002":[1,500],"7003":[1,500],"7004":[1,2800],"7005":[1,1500],"7006":[1,1500],"7007":[1,5500],"7008":[1,4000],"7009":[1,4000],"7010":[1,4000],"7011":[1,4000],"7012":[1,4000],"7013":[1,4000],"7014":[1,4000],"7015":[1,4000],"7016":[1,4000],"7017":[1,8000],"7018":[1,8000],"7019":[1,8000],"7020":[1,8000],"7021":[1,8000],"7022":[1,8000],"7023":[1,8000],"7024":[1,8000],"7025":[1,8000],"8001":[1,200],"8002":[1,200],"8003":[1,200],"8004":[1,200],"8005":[1,200],"8006":[1,200],"8007":[1,200],"8008":[1,500],"8009":[1,500],"8010":[1,500],"8011":[1,500],"8012":[1,500],"8013":[1,500],"8014":[1,500],"8015":[1,500],"8016":[1,1500],"8017":[1,500],"8018":[1,500],"8022":[1,1500],"8024":[1,1500],"8027":[1,1500],"8028":[1,1500],"8029":[1,1500],"8030":[1,1500],"8031":[1,1500],"8033":[1,7500],"8035":[1,1500],"8036":[1,1500],"8037":[1,1500],"8038":[1,1500],"8039":[1,1500],"8042":[1,1500],"8044":[1,1500],"8047":[1,1500],"8049":[1,1500],"8051":[1,1500],"8055":[1,1500],"8057":[1,1500],"8058":[1,1500],"8060":[1,1500],"8061":[1,1500],"8065":[1,500],"8067":[1,1500],"8070":[1,1500],"8073":[1,1500],"8076":[1,1500],"9001":[1,200],"9002":[1,500],"9003":[1,2500],"9004":[1,1500],"10001":[1,200],"10002":[1,500],"10003":[1,500],"10004":[1,1600],"10005":[1,3000],"10006":[1,1500],"10007":[1,4000],"10008":[1,4000],"10009":[1,200],"10010":[1,500],"10011":[1,500],"10012":[1,1600],"10013":[1,3000],"10014":[1,1500],"10015":[1,4000],"10016":[1,4000],"10017":[1,200],"10018":[1,500],"10019":[1,500],"10020":[1,1600],"10021":[1,3000],"10022":[1,1500],"10023":[1,4000],"10024":[1,4000],"10025":[1,200],"10026":[1,500],"10027":[1,500],"10028":[1,1500],"10029":[1,1500],"10030":[1,1500],"10031":[1,4000],"10032":[1,4000],"10033":[1,200],"10034":[1,500],"10035":[1,500],"10036":[1,1500],"10037":[1,1500],"10038":[1,1500],"10039":[1,4000],"10040":[1,4000],"10041":[1,200],"10042":[1,500],"10043":[1,500],"10044":[1,1500],"10045":[1,1500],"10046":[1,1500],"10047":[1,4000],"10048":[1,4000],"10049":[1,200],"10050":[1,500],"10051":[1,500],"10052":[1,1500],"10053":[1,1500],"10054":[1,1500],"10055":[1,4000],"10056":[1,4000],"10057":[1,200],"10058":[1,500],"10059":[1,500],"10060":[1,1500],"10061":[1,1500],"10062":[1,1500],"10063":[1,4000],"10064":[1,4000],"10065":[1,200],"10066":[1,500],"10067":[1,500],"10068":[1,1500],"10069":[1,1500],"10070":[1,1500],"10071":[1,4000],"10072":[1,4000],"10073":[1,200],"10074":[1,500],"10075":[1,500],"10076":[1,1500],"10077":[1,1500],"10078":[1,1500],"10079":[1,4000],"10080":[1,4000],"10081":[1,200],"10082":[1,500],"10083":[1,500],"10084":[1,1500],"10085":[1,1500],"10086":[1,1500],"10087":[1,4000],"10088":[1,4000],"11001":[1,4000],"11002":[1,4000],"11003":[1,4000],"11004":[1,4000],"11005":[1,4000],"11006":[1,4000],"11007":[1,4000],"11008":[1,4000],"11009":[1,4000],"11010":[1,4000],"11011":[1,4000],"11012":[1,4000],"11013":[1,4000],"11014":[1,4000],"11015":[1,4000],"11016":[1,4000],"11017":[1,4000],"11018":[1,4000],"11019":[1,4000],"11020":[1,4000],"11021":[1,4000],"11022":[1,4000],"11023":[1,4000],"11024":[1,4000],"11025":[1,4000],"11026":[1,4000],"11027":[1,4000],"11028":[1,4000],"11029":[1,4000],"11030":[1,4000],"11031":[1,4000],"11032":[1,4000],"11033":[1,4000],"11034":[1,4000],"11035":[1,4000],"11036":[1,4000],"11037":[1,4000],"11038":[1,4000],"11039":[1,4000],"11040":[1,4000],"11041":[1,4000],"11042":[1,4000],"11043":[1,4000],"11044":[1,4000],"11045":[1,4000],"11046":[1,4000],"11047":[1,4000],"11048":[1,4000],"11049":[1,4000],"11050":[1,4000],"11051":[1,4000],"11052":[1,4000],"11053":[1,4000],"11054":[1,4000],"11055":[1,4000],"11056":[1,4000],"11057":[1,4000],"11058":[1,4000],"11059":[1,4000],"11060":[1,4000],"11061":[1,4000],"11062":[1,4000],"11063":[1,4000],"11064":[1,4000],"11065":[1,4000],"11066":[1,4000],"11067":[1,4000],"11068":[1,4000],"11069":[1,4000],"11070":[1,4000],"11071":[1,4000],"11072":[1,4000],"11073":[1,4000],"11074":[1,4000],"11075":[1,4000],"11076":[1,4000],"11077":[1,4000],"11078":[1,4000],"11079":[1,4000],"11080":[1,4000],"11081":[1,4000],"11082":[1,4000],"11083":[1,4000],"11084":[1,4000],"11085":[1,4000],"11086":[1,4000],"11087":[1,4000],"11088":[1,4000],"18001":[1,200],"18002":[1,200],"18003":[1,200],"18004":[1,200],"18005":[1,200],"18006":[1,200],"18007":[1,200],"18008":[1,500],"18009":[1,500],"18010":[1,500],"18011":[1,500],"18012":[1,500],"18013":[1,500],"18014":[1,500],"18015":[1,500],"18016":[1,500],"18017":[1,500],"18018":[1,500],"18022":[1,1500],"18024":[1,1500],"18027":[1,1500],"18028":[1,1500],"18029":[1,1500],"18030":[1,1500],"18031":[1,1500],"18033":[1,1500],"18035":[1,1500],"18036":[1,1500],"18037":[1,1500],"18038":[1,1500],"18039":[1,1500],"18042":[1,1500],"18044":[1,1500],"18047":[1,1500],"18049":[1,1500],"18051":[1,1500],"18055":[1,1500],"18057":[1,1500],"18058":[1,1500],"18060":[1,1500],"18061":[1,1500],"18065":[1,500],"18067":[1,1500],"18070":[1,1500],"18073":[1,1500],"18076":[1,1500],"19001":[1,1500],"19002":[1,1500],"19003":[1,1500],"22131":[1,4000],"22136":[1,1500],"22141":[1,1500],"22151":[1,1500],"22171":[1,1500],"22176":[1,1500],"22181":[1,1500],"22186":[1,1500],"22201":[1,1500],"22211":[1,1500],"22216":[1,1500],"22221":[1,1500],"22226":[1,1500],"22231":[1,1500],"22236":[1,1500],"22241":[1,1500],"22246":[1,1500],"22251":[1,1500],"22256":[1,1500],"22261":[1,1500],"22266":[1,1500],"22271":[1,1500],"22276":[1,1500],"22281":[1,1500],"22286":[1,1500],"22291":[1,1500],"22296":[1,1500],"22301":[1,1500],"22306":[1,1500],"22311":[1,1500],"22316":[1,1500],"22321":[1,1500],"22326":[1,1500],"22331":[1,1500],"22336":[1,1500],"22346":[1,1500],"22351":[1,1500],"22356":[1,1500],"22361":[1,1500],"22366":[1,1500],"22371":[1,1500],"22376":[1,1500],"22381":[1,500],"22385":[1,500],"22389":[1,500],"22393":[1,500],"22397":[1,500],"22401":[1,500],"22405":[1,500],"22409":[1,500],"22413":[1,500],"22417":[1,500],"22421":[1,500],"22425":[1,500],"22429":[1,500],"22433":[1,500],"22437":[1,500],"22441":[1,500],"22445":[1,500],"22512":[1,200],"22513":[1,200],"22514":[1,200],"22515":[1,200],"22516":[1,200],"22517":[1,200],"22518":[1,500],"22519":[1,500],"22520":[1,1500],"22521":[1,1500],"50001":[1,200],"50002":[1,200],"50003":[1,200],"50006":[1,200],"50007":[1,200],"50008":[1,200],"50009":[1,200],"50011":[1,200],"50012":[1,200],"50101":[1,200],"50102":[1,1500],"50103":[1,1500],"50104":[1,1500],"50201":[1,200],"50202":[1,200],"50203":[1,200],"50204":[1,200],"50205":[1,200],"50206":[1,200],"50207":[1,200],"50208":[1,200],"50209":[1,200],"50210":[1,200],"50211":[1,1500],"50212":[1,500],"50213":[1,500],"50214":[1,1500],"50215":[1,1500],"50216":[1,1500],"50217":[1,1500],"50218":[1,1500],"50219":[1,1500],"50220":[1,99],"50221":[1,1500],"50222":[1,1500],"50223":[1,1500],"50239":[1,1500],"50240":[1,1500],"50241":[1,1500],"50242":[1,1500],"50243":[1,1500],"50244":[1,1500],"50245":[1,1500],"50246":[1,1500],"50247":[1,1500],"50248":[1,1500],"50249":[1,1500],"50250":[1,1500],"50251":[1,1500],"50252":[1,1500],"50253":[1,1500],"50254":[1,1500],"50255":[1,1500],"50256":[1,1500],"50257":[1,1500],"50501":[1,1500],"50502":[1,1500],"50503":[1,1500],"50504":[1,1500],"50505":[1,1500],"50506":[1,1500],"50507":[1,1500],"50508":[1,1500],"50509":[1,1500],"50510":[1,1500],"50511":[1,1500],"50512":[1,1500],"99011":[1,200],"99012":[30,2500],"99013":[20,3000]});
// MDH_MYSTERY_PRICE_R4: five specifically approved exceptions; preserve all other filters.
const mdhMysteryPricesR4=Object.freeze({"50238":[1,50000],"50036":[1,25000],"4299":[10,20000],"4300":[10,10000],"4298":[10,5000]});
const mdhMysteryNamesR4=Object.freeze({"50238":"Thiên Kiếm Lệnh","50036":"Hiệp Khách Lệnh","4299":"Thần Phách","4300":"Tiên Phách","4298":"Linh Phách"});
const mdhMysteryCatalogR4=Object.freeze({...mdhMysteryCatalogR3,...mdhMysteryPricesR4});
function mdhMysteryEligibleR3(id){
 if(mdhFrozenPieceR4(id))return false;
 const v=DB.item_base[id];if(!v||!Object.hasOwn(mdhMysteryCatalogR4,id)||!ITEMICONS[id])return false;
 if(Object.hasOwn(mdhMysteryPricesR4,id))return v.name===mdhMysteryNamesR4[id];
 const t=[v.name,v.desc1,v.desc2].join(' ').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/đ/g,'d');
 return ![6,99].includes(Number(v.type))&&!/\b(qua vip|vo hiep vip)\s*\d+/.test(t)&&!/su kien|admin|thu nghiem|tai nguyen cu diem|\b(noel|giang sinh|tet|nam moi|trung thu|valentine|qua vip|qua nap|nap lan dau|nap tien|ky niem|sinh nhat)\b/.test(t);
}
function mdhMysteryMarketRuleR3(rule){
 if(!Array.isArray(rule?.outcomes)||!rule.outcomes.length||!rule.outcomes.every(x=>Array.isArray(x.items)&&x.items.length>0&&x.items.every(y=>mdhMysteryEligibleR3(y.id))))return false;
 if(!rule.outcomes.some(x=>x.items.some(y=>Object.hasOwn(mdhMysteryPricesR4,y.id))))return true;
 // Reject conflicting custom market offers rather than silently changing an Admin rule.
 if(rule.outcomes.length!==1||rule.outcomes[0].items.length!==1||rule.cost?.length!==1)return false;
 const it=rule.outcomes[0].items[0],price=mdhMysteryPricesR4[it.id];
 return !!price&&Number(it.amount)===price[0]&&Number(rule.cost[0].id)===21&&Number(rule.cost[0].amount)===price[1];
}
function mdhMysteryEpochR1(now=Date.now()){return Math.floor((now+mdhMysteryOffsetR1)/mdhMysteryPeriodR1);}
function mdhMysteryCleanR1(v){
 if(!v||!Number.isSafeInteger(v.epoch)||v.epoch<0||!Array.isArray(v.bought)||v.bought.length>6||new Set(v.bought).size!==v.bought.length||v.bought.some(n=>!Number.isSafeInteger(n)||n<0||n>=6))throw Error('Lịch Tiệm thần bí không hợp lệ.');
 return {epoch:v.epoch,bought:v.bought.slice()};
}
keepField74(mdhMysteryFieldR1,mdhMysteryCleanR1);
function mdhMysteryRowsR1(now=Date.now()){
 const epoch=mdhMysteryEpochR1(now),old=saved[mdhMysteryFieldR1];
 const pool=Object.keys(mdhMysteryCatalogR4).map(Number).filter(mdhMysteryEligibleR3).sort((a,b)=>a-b);
 if(!pool.length)return [];
 const cursor=((epoch%pool.length)*6)%pool.length;
 return Array.from({length:Math.min(6,pool.length)},(_,slot)=>{const id=pool[(cursor+slot)%pool.length], [amount,price]=mdhMysteryCatalogR4[id];return {epoch,slot,id,amount,price,bought:old?.epoch===epoch&&old.bought.includes(slot)};});
}
function mdhMysteryBuyR1(expected){
 return mdhV10Locked(()=>{
  if(typeof profileWriteBlocked55!=='undefined'&&profileWriteBlocked55)throw Error('Hồ sơ chưa sẵn sàng.');
  reloadOfflineConfig();if(gameOfflineConfigError||validOfflineRules('market').length)throw Error('Cấu hình tiệm đã đổi, mở lại tiệm.');
  const now=Date.now(),epoch=mdhMysteryEpochR1(now),old=saved[mdhMysteryFieldR1];
  if(old&&old.epoch>epoch)throw Error('Đồng hồ thiết bị không hợp lệ.');
  const row=mdhMysteryRowsR1(now).find(r=>r.slot===expected.slot);
  if(!row||row.epoch!==expected.epoch||row.id!==expected.id||row.amount!==expected.amount||row.price!==expected.price)throw Error('Hàng đã đổi. Mở lại tiệm.');
  if(row.bought)throw Error('Đã mua món này trong tua hiện tại.');
  const stored=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;
  if(stored&&['bag',mdhMysteryFieldR1].some(k=>JSON.stringify(stored[k])!==JSON.stringify(saved[k])))throw Error('Hồ sơ đã đổi. Tải lại trang.');
  if((saved.bag[21]||0)<row.price)throw Error('Không đủ vàng.');
  const bag=offlineRewardBag({...saved.bag,21:saved.bag[21]-row.price},[{id:row.id,amount:row.amount}]);
  const next=mdhMysteryCleanR1({epoch,bought:[...(old?.epoch===epoch?old.bought:[]),row.slot]});
  mdhV10Commit({bag,[mdhMysteryFieldR1]:next});mdhV10Flush();
  return {[row.id]:{id:row.id,value:row.amount}};
 });
}
function mdhMysteryRenderR1(host){
 // MDH_MYSTERY_SHOP_R2: use the original NormalPart and single BuyButton.
 // The Lua-driven offer arrangement is unavailable in the staging archive.
 const view=supplementWindow(host,'JuniorMarketWindow',{header:true,
  hide:['CheckBuyNumView','BottomItemPanel','BottomEquipPanel','CheckExchangeNumView','RefreshShopButton','RefreshShopButtonBG','RefreshShopButtonLabel','YuanBaoIcon','Word_julixiacishuaxin'],
  words:{Title:'Tiệm Thần Bí',CountDownTf:''},
  controls:{OnGoToBagButtonPressed:routeButtonDev('Túi đồ','bag'),OnBuyButtonPressed:{label:'Mua',action:()=>buySelected()}}});
 const area=view.node('NormalPart'),buy=view.node('BuyButton'),countdown=view.node('CountDownTf');
 if(!area||!buy||!countdown)throw Error('Thiếu bố cục JuniorMarketWindow gốc.');
 area.style.overflow='hidden';
 const grid=placeDev(el('div',null,area),27,0,586,325);grid.style.position='absolute';
 const countdownView=view.node('CountDownView');
 // No manual refresh transaction exists for this default catalog. Hide its entire control.
 if(countdownView){placeDev(countdownView,220,510,200,60);nativeLabel(countdownView,'Đổi hàng sau',0,0,200,27,20);placeDev(countdown,0,29,200,28);}
 const detail= nativeLabel(view.layer,'',45,825,550,64,22);detail.style.whiteSpace='pre-line';
 let displayedEpoch=-1,busy=false,selectedSlot=null,rows=[];
 function syncSelection(){
  const selected=rows.find(r=>r.slot===selectedSlot);
  for(const cell of grid.querySelectorAll('button[data-mdh-market-slot]')){
   const active=Number(cell.dataset.mdhMarketSlot)===selectedSlot;
   cell.setAttribute('aria-pressed',String(active));cell.style.outline=active?'2px solid #ffdc76':'none';
   cell.style.outlineOffset='-2px';
  }
  buy.disabled=busy||!selected||selected.bought;
  buy.style.opacity=buy.disabled?'0.55':'1';
  detail.textContent=selected?DB.item_base[selected.id].name+' ×'+f12(selected.amount)+'\n'+(selected.bought?'Đã mua':f12(selected.price)+' vàng'):'Chọn vật phẩm để mua';
 }
 function draw(){
  rows=mdhMysteryRowsR1();const epoch=mdhMysteryEpochR1();
  if(epoch!==displayedEpoch)selectedSlot=null;
  displayedEpoch=epoch;grid.replaceChildren();
  rows.forEach((row,i)=>{
   const x=(i%3)*198,y=Math.floor(i/3)*158;
   const cell=placeDev(el('div',null,grid),x,y,190,150);cell.style.position='absolute';
   const hit=placeDev(imageButtonDev(cell,DB.item_base[row.id].name,null,()=>{selectedSlot=row.slot;syncSelection();}),0,0,190,150);
   hit.dataset.mdhMarketSlot=String(row.slot);Object.assign(hit.style,{borderRadius:'6px',background:'transparent',border:'0',zIndex:'2'});
   supplementItem(cell,row.id,row.amount,53,4);
   const title=nativeLabel(cell,DB.item_base[row.id].name,4,88,182,30,17);title.style.lineHeight='1.05';title.style.textAlign='center';
   if(row.bought){nativeLabel(cell,'Đã mua',4,121,182,25,19);cell.style.opacity='0.65';}
   else{nativeArt(cell,'png/item/resource/Yuan_bao_01.png',25,120,27,27);nativeLabel(cell,f12(row.price),56,119,112,27,21);}
  });
  syncSelection();
 }
 function buySelected(){
  const row=rows.find(r=>r.slot===selectedSlot);if(busy||!row||row.bought)return;
  nativeNotice('Tiệm Thần Bí','Mua '+DB.item_base[row.id].name+' ×'+row.amount+' với '+f12(row.price)+' vàng?',async()=>{
   if(busy)return;busy=true;if(area.isConnected)syncSelection();
   try{const rewards=await mdhMysteryBuyR1(row);if(area.isConnected)draw();nativeRewards('Tiệm Thần Bí',rewards);}
   catch(e){nativeNotice('Tiệm Thần Bí',e.message);}
   finally{busy=false;if(area.isConnected)syncSelection();}
  });
 }
 function tick(){if(!area.isConnected)return;const now=Date.now(),epoch=mdhMysteryEpochR1(now);if(displayedEpoch!==epoch)draw();const sec=Math.max(0,Math.ceil(((epoch+1)*mdhMysteryPeriodR1-mdhMysteryOffsetR1-now)/1000));countdown.textContent=[Math.floor(sec/3600),Math.floor(sec%3600/60),sec%60].map(n=>String(n).padStart(2,'0')).join(':');setTimeout(tick,1000);}
 draw();setTimeout(tick,0);return view;
}

function drawOfflineSupplement(host,key){
  reloadOfflineConfig();
  const market=key==='mystery73';
  if(market&&!gameOfflineConfigError&&!validOfflineRules('market').length)return mdhMysteryRenderR1(host);
  const inventory=market?marketInventory():null;
  const refresh=inventory?.rotation;
  const quote=refresh&&offlineQuote(refresh);
  const view=supplementWindow(host,market?'JuniorMarketWindow':'ExchangeGoodsWindow',{
    header:true,hide:['CheckBuyNumView','BottomItemPanel','BottomEquipPanel','CheckExchangeNumView'],
    words:{DescriptionInfo:market?'Tiệm Thần Bí':'Đổi sự kiện'},
    controls:{OnGoToBagButtonPressed:routeButtonDev('Túi đồ','bag'),
      ...(refresh&&!quote.reason&&inventory.canRotate?
        {OnRefreshShopButtonPressed:{label:'Làm mới hàng',action:()=>refreshMarketOffline(refresh)}}:{})}
  });
  const target=market?view.layer:view.node('RewardListView');
  if(!drawOfflineRules(target,market?'market':'exchange',()=>openPage(key),{y:market?278:0,height:market?460:390}))
    supplementNotice(view.layer,gameOfflineConfigError||'Chưa có cấu hình offline',60,402);
  if(refresh)supplementText(view,'RefreshShopButton','Làm mới '+quote.daily+'/'+refresh.daily);
  return view;
}

function drawWeeklyRewardOffline(host){return mdhRenderWeekly20261205(host);}

let specialShopTab='soulshop';
function drawSoulShopOffline(host){
  reloadOfflineConfig();
  const treasure=specialShopTab==='treasureshop';
  const view=playerXml('SoulShopWindow',host,{
    localAnchors:true,
    visible:node=>{
      if(node.id==='RightPart')return !treasure;
      if(node.id==='RightPart2')return treasure;
      if(['upBg','downBg'].includes(node.id)){
        const selected=(node.parentElement.id==='BaoWuShop')===treasure;
        return node.id==='downBg'?selected:!selected;
      }
    },
    text:node=>node.id==='itemLabel'?(node.parentElement.id==='BaoWuShop'?'Tinh Hoa':'Võ Hồn'):
      ({HeroSoulLabel:f12(saved.bag[61]||0),BaoWuSoulLabel:f12(saved.bag[81]||0)})[node.id]||'',
    bind:bindXmlDev({
      OnGoBackButtonPressed:{label:'Trở về',action:back54},
      OnWuHunButtonPressed:{label:'Tiệm Võ Hồn',action:()=>select('soulshop')},
      OnBaoWuButtonPressed:{label:'Tiệm Tinh Hoa',action:()=>select('treasureshop')}
    })
  });
  function select(mode){specialShopTab=mode;openPage('soulShopDev');}
  const slot=view.node('ItemListView');
  if(!drawOfflineRules(slot,specialShopTab,()=>openPage('soulShopDev'),{x:10,width:570,height:420}))
    supplementNotice(view.layer,'Tiệm chưa có hàng offline',60,402);
  return view;
}

function gameOfflineConfigDialog(){
  if(usesCloudProfile55())return gameFirebaseDialog();
  reloadOfflineConfig();
  const host=popup16('Cấu hình offline');
  const intro=el('p','Dùng JSON để chuyển cấu hình từ Admin sang game. Dữ liệu gốc và hồ sơ chơi được lưu riêng.',host);
  const status=el('p','',host);status.setAttribute('role','status');
  function show(){
    status.textContent=gameOfflineConfigError||gameOfflineConfig.rules.filter(rule=>rule.enabled).length+' quy tắc offline đang bật.';
  }
  function persist(config){
    gameOfflineConfig=OfflineConfig.store(config,DB.item_base);
    gameOfflineConfigError='';
    show();
  }
  // Admin navigation removed in player export only.
  const label=el('label','Nhập JSON ',host);
  const input=el('input',null,label);input.type='file';input.accept='.json,application/json';
  input.onchange=async()=>{
    try{
      const file=input.files[0];if(!file)return;
      if(file.size>512000)throw Error('Tệp vượt dung lượng cho phép.');
      const config=OfflineConfig.parse(await file.text(),DB.item_base);
      if(!input.isConnected||!modal16.open)return;
      if(confirm('Áp dụng cấu hình offline từ '+file.name+'?'))persist(config);
    }catch(error){status.textContent=error.message;}
    finally{input.value='';}
  };
  btn('Xuất JSON',()=>OfflineConfig.download(gameOfflineConfig),host);
  btn('Khôi phục bản trước',()=>{
    try{
      const backup=OfflineConfig.load(DB.item_base).backup;
      if(!backup)throw Error('Chưa có bản cấu hình trước.');
      if(confirm('Khôi phục cấu hình offline trước đó?'))persist(backup);
    }catch(error){status.textContent=error.message;}
  },host);
  for(const [title,key] of [['Đổi sự kiện','exchangeEventsNative'],['Tiệm Thần Bí','mystery73'],['Tiệm Võ Hồn','soulShopDev'],
    ['Báo Danh','activities54'],['Rương và chìa','bag']]){
    btn(title,()=>{
      if(key==='activities54')encounterTab75=1;
      modal16.close();
      openPage(key);
    },host);
  }
  intro.classList.add('muted');
  show();
}

function renderOfflineGift(host){
  reloadOfflineConfig();
  const enabled=validOfflineRules('gift').length>0;
  const view=supplementWindow(host,'GiftWindow',{
    header:true,words:{DescriptionInfo:'Quà tặng',SearchNameInfo:'Mã quà',OkLabel:'Nhận'},
    controls:enabled?{SearchNameBtn:{label:'Nhận',action:submit}}:{}
  });
  const input=view.node('InviteNameEditor');
  const status=supplementNotice(view.layer,enabled?'Mã quà offline':'Chưa có mã quà offline',60,603);
  input.disabled=!enabled;
  input.title='Mã quà offline';
  input.setAttribute('aria-label','Mã quà offline');
  input.onkeydown=event=>{if(enabled&&event.key==='Enter')submit();};
  function submit(){
    reloadOfflineConfig();
    const rule=validOfflineRules('gift').find(row=>row.id===input.value.trim().toLowerCase());
    if(!rule){status.textContent='Mã quà offline không hợp lệ.';return;}
    openOfflineRule(rule,()=>openPage('gift54'));
  }
  return view;
}

window.addEventListener('storage',event=>{
  if(event.key===OfflineConfig.key||event.key===null)reloadOfflineConfig();
});
window.addEventListener('focus',reloadOfflineConfig);

// MDH: weekly activity original calendar, banner catalog and local PVE battle pipeline.
function mdhWeeklySection20261205(id){const row=sections53[id],first=row&&missions53[row.missions[0]];return first&&[4,5].includes(Number(first.type))?row:null;}
function mdhWeeklyDay20261205(now=Date.now()){const day=new Date(now+2*3600000).getUTCDay();return day||7;}
function mdhWeeklyOpen20261205(m,now=Date.now()){return Number(m.type)!==5||m.weekDays?.includes(mdhWeeklyDay20261205(now));}
function mdhWeeklyMissionValid20261205(m){return !!m&&Number.isFinite(m.attackLimit)&&Array.isArray(m.subMissions)&&m.subMissions.length>0&&m.subMissions.every(s=>G12.map_ziguanqia[s]?.monsters?.length&&G12.map_ziguanqia[s].monsters.every(id=>G12.map_guaiwu[id]))&&[...Object.values(m.rewards||{}),...Object.values(m.firstRewards||{})].every(r=>DB.item_base[r.id]&&Number.isSafeInteger(r.value)&&r.value>=0);}
// Set accepts these original activity missions before Firebase loads profile.
for(const section of Object.values(sections53)){if(!mdhWeeklySection20261205(section.id))continue;for(const id of section.missions){if(mdhWeeklyMissionValid20261205(missions53[id]))campaignIds53.add(Number(id));}}
const mdhWeeklyPriorLock20261205=missionLock53;
missionLock53=function(m,state){const base=mdhWeeklyPriorLock20261205(m,state);if(base)return base;if(mdhWeeklySection20261205(m.HuiMuID)){if(!campaignIds53.has(Number(m.id)))return 'Thiếu dữ liệu ải';if(!mdhWeeklyOpen20261205(m))return 'Chưa đến ngày mở';}return '';};
function mdhRenderWeekly20261205(host){
 const view=playerXml('WeeklyActivityBattleWindow',host,{localAnchors:true,text:()=>'',bind:bindXmlDev({OnGoBackButtonPressed:{label:'Trở về',action:()=>{section53=mission53=null;openPage('home');}},OnGoToMainBattlWindowPressed:{label:'Giang hồ',action:()=>{section53=mission53=null;openPage('pve');}},OnGoToMainBattleWindowButtonPressed:{label:'Giang hồ',action:()=>{section53=mission53=null;openPage('pve');}}})});
 const viewport=view.node('TaskList'),list=viewport?.querySelector('.v23inner');if(!list)return view;
 const entries=Object.values(sections53).map(row=>({row,m:missions53[row.missions[0]]})).filter(({m})=>m&&[4,5,6,7,11].includes(Number(m.type))).sort((a,b)=>{const rank=m=>({6:0,7:1,4:2,11:3,5:4})[m.type]??5;return rank(a.m)-rank(b.m)||Number(mdhWeeklyOpen20261205(b.m))-Number(mdhWeeklyOpen20261205(a.m))||a.row.id-b.row.id;});
 list.style.height=Math.max(850,entries.length*163+8)+'px';list.replaceChildren();
 const dayNames=['','T2','T3','T4','T5','T6','T7','CN'];
 for(const [i,{row,m}] of entries.entries()){
  const y=8+i*163,x=10,implemented=[4,5,6,7].includes(Number(m.type)),has=[6,7].includes(Number(m.type))?typeof mdhSpecialPveV20!=='undefined'&&mdhSpecialPveV20.available(row.id):implemented&&row.missions.some(id=>campaignIds53.has(Number(id))),open=mdhWeeklyOpen20261205(m),level=daily72Level()>=m.requireLevel;
  const art=nativeArt(list,'png/ui/windows/EliteBattleWindow/'+row.bgImgSrc,x,y,576,156);if(art)art.style.opacity=open&&level?1:.45;
  const days=m.weekDays?.length&&m.weekDays.length<7?'Mở '+m.weekDays.map(d=>dayNames[d]).join(', '):'';
  const note=!level?'Yêu cầu cấp '+m.requireLevel:!open?days:!implemented?'Chưa phục dựng cơ chế riêng':!has?'Thiếu dữ liệu':days;
  nativeLabel(list,note,x+235,y+10,327,33,18);
  const b=placeDev(imageButtonDev(list,row.name,null,()=>{section53=row.id;mission53=null;openPage('pve');}),x,y,576,156);b.disabled=!(has&&open&&level);
 }
 reloadOfflineConfig();drawOfflineRules(view.layer,'weekly',()=>openPage('weekly54'),{inner:list,start:entries.length*163+8,x:10,width:576});
 view.wantsHeader=false;return view;
}
