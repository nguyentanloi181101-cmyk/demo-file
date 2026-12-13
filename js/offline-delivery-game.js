'use strict';

keepField74('adminDelivery',raw=>MdhDelivery.validate(raw,DB.item_base));
keepField74('adminMailClaims',raw=>{
  if(!Array.isArray(raw)||raw.length>200||new Set(raw).size!==raw.length||
     raw.some(id=>typeof id!=='string'||!MdhDelivery.batchId.test(id)))
    throw Error('Lịch sử nhận thư riêng không hợp lệ.');
  return [...raw];
});

function claimAdminMail(id){
  const execute=()=>{
    const letter=saved.adminDelivery?.mail.find(row=>row.id===id);
    if(!letter)throw Error('Thư không tồn tại trong bản lưu này.');
    const claims=saved.adminMailClaims||[];
    if(claims.includes(id))throw Error('Thư này đã nhận.');
    const keys=['bag','adminDelivery','adminMailClaims'];
    const persisted=JSON.parse(localStorage.getItem(storageKey55)||'null')?.profile;
    if(persisted&&keys.some(key=>JSON.stringify(persisted[key])!==JSON.stringify(saved[key])))
      throw Error('Hồ sơ đã thay đổi. Tải lại trước khi nhận thư.');
    const oldBag=saved.bag,oldClaims=saved.adminMailClaims;
    saved.bag=offlineRewardBag(oldBag,letter.items);
    saved.adminMailClaims=[...claims,id];
    if(!save()){
      saved.bag=oldBag;
      if(oldClaims===undefined)delete saved.adminMailClaims;
      else saved.adminMailClaims=oldClaims;
      throw Error('Không lưu được. Đã hoàn tác phần thưởng.');
    }
    return Object.fromEntries(letter.items.map(({id,amount})=>[id,{id,value:amount}]));
  };
  return navigator.locks?navigator.locks.request('mdh-offline-profile',execute):Promise.resolve().then(execute);
}

function drawPrivateMail(slot){
  const rows=saved.adminDelivery?.mail||[];
  if(!rows.length)return 0;
  const inner=slot.querySelector('.v23inner');
  if(!inner)return 0;
  let y=0;
  for(const letter of [...rows].reverse()){
    const done=saved.adminMailClaims?.includes(letter.id);
    nativeArt(inner,'png/ui/windows/TaskWindow/bg_normal.png',11,y,570,109);
    supplementItem(inner,letter.items[0].id,letter.items[0].amount,24,y+13);
    nativeLabel(inner,letter.title,116,y+12,343,40,23);
    nativeLabel(inner,done?'Đã nhận':'Thư từ quản trị',116,y+51,343,40,19);
    supplementButton(inner,done?'Đã nhận':'Mở','png/ui/generalButtons/green_small_btn.png',474,y+20,93,69,done?undefined:()=>{
      const text=[letter.body,...letter.items.map(({id,amount})=>DB.item_base[id].name+' ×'+f12(amount))]
        .filter(Boolean).join('\n');
      nativeNotice(letter.title,text,async()=>{
        try{
          const rewards=await claimAdminMail(letter.id);
          openPage('mail54');
          nativeRewards(letter.title,rewards);
        }catch(error){nativeNotice(letter.title,error.message);}
      });
    });
    y+=115;
  }
  return y;
}
