// Bảng mẫu QA: mã mảnh và giá lấy từ client; trọng số và số mảnh là giả lập, không phải tỷ lệ gốc.
'use strict';
const MdhSummonQA=(()=>{
 const pools=Object.freeze({"0": [22381, 22385, 22389, 22393, 22397, 22401, 22405, 22409], "1": [22136, 22141, 22151, 22156, 22161, 22166, 22171, 22176], "2": [22136, 22141, 22151, 22156, 22161, 22166, 22171, 22176]});
 const prices=[100,280,2800], names=['Phổ thông','Cao cấp','10 lần'];
 function addMissing(config,catalog){
   const data=OfflineConfig.validate(config,catalog), rules=data.rules.slice();
   for(let channel=0;channel<3;channel++){
     if(rules.some(r=>r.mode==='summon'&&r.policy.channel===channel))continue;
     const id='qa-summon-'+channel;
     if(rules.some(r=>r.id===id))throw Error('Mã cấu hình QA đã được sử dụng: '+id);
     rules.push({id,group:'F014',mode:'summon',name:'QA mô phỏng · '+names[channel],enabled:true,level:1,daily:0,total:0,start:null,end:null,cost:[{id:21,amount:prices[channel]}],outcomes:pools[channel].map(id=>({weight:1,items:[{id,amount:1}]})),policy:{channel,pity:0}});
   }
   return OfflineConfig.validate({...data,rules},catalog);
 }
 return Object.freeze({addMissing});
})();
