
'use strict';
(function(){
  const old=renderOfflineGift;
  renderOfflineGift=function(host){
    if(!usesCloudProfile55())return old(host);
    const view=supplementWindow(host,'GiftWindow',{header:true,words:{DescriptionInfo:'Giftcode',SearchNameInfo:'Mã quà',OkLabel:'Nhận'},controls:{SearchNameBtn:{label:'Nhận',action:submit}}});
    const input=view.node('InviteNameEditor');input.disabled=false;input.setAttribute('aria-label','Giftcode');
    const status=supplementNotice(view.layer,'Nhập Giftcode từ Admin',60,603);let busy=false;
    input.onkeydown=e=>{if(e.key==='Enter')submit();};
    async function submit(){if(busy)return;busy=true;try{const items=await gameCloud.redeemGift(input.value);nativeNotice('Giftcode','Nhận thành công: '+items.map(x=>(DB.item_base[x.id]?.name||x.id)+' × '+x.amount).join(', ')+(items.some(x=>summon74.pieces[x.id])?'\nMảnh võ hiệp: vào Võ hiệp > Mảnh võ hiệp > Ghép khi đủ mảnh.':''));}catch(e){status.textContent=e.message;nativeNotice('Giftcode',e.message);}finally{busy=false;}}
    return view;
  };
})();
