'use strict';

const MdhDelivery=(()=>{
  const empty=()=>({vip:null,mail:[]});
  const batchId=/^[a-z0-9][a-z0-9_-]{0,47}$/;
  const currency=new Set([1,11,21,61,81]);
  function rewards(raw,catalog){
    if(!Array.isArray(raw)||!raw.length||raw.length>8)throw Error('Đính kèm từ 1 đến 8 loại vật phẩm.');
    const seen=new Set();
    return raw.map(({id,amount})=>{
      const row=Object.hasOwn(catalog,id)?catalog[id]:null;
      const type=Array.isArray(row)?row[1]:row?.type;
      if(!Number.isSafeInteger(id)||!row||type===99||(type===6&&!currency.has(id))||
         !Number.isSafeInteger(amount)||amount<1||amount>1000000000||seen.has(id))
        throw Error('Vật phẩm đính kèm không hợp lệ hoặc trùng.');
      seen.add(id);
      return {id,amount};
    });
  }
  function validate(raw,catalog){
    if(!raw||!Array.isArray(raw.mail)||raw.mail.length>200||!(raw.vip===null||
       Number.isSafeInteger(raw.vip)&&raw.vip>=0&&raw.vip<=18))throw Error('Hồ sơ giao thư hoặc VIP không hợp lệ.');
    const ids=new Set();
    const mail=raw.mail.map(row=>{
      if(typeof row.id!=='string'||!batchId.test(row.id)||ids.has(row.id)||
         typeof row.title!=='string'||!row.title.trim()||row.title.length>70||
         typeof row.body!=='string'||row.body.length>1000)throw Error('Mã hoặc nội dung thư không hợp lệ.');
      ids.add(row.id);
      return {id:row.id,title:row.title.trim(),body:row.body.trim(),items:rewards(row.items,catalog)};
    });
    return {vip:raw.vip,mail};
  }
  function addMail(snapshot,letter,catalog){
    const bundle=JSON.parse(snapshot);
    if(!bundle?.profile||bundle.version!==107)throw Error('Bản hồ sơ không hợp lệ.');
    const before=validate(bundle.profile.adminDelivery??empty(),catalog);
    const claimed=bundle.profile.adminMailClaims??[];
    const previous=before.mail.find(row=>row.id===letter.id);
    if(previous){
      const checked=validate({vip:null,mail:[letter]},catalog).mail[0];
      if(JSON.stringify(previous)!==JSON.stringify(checked))throw Error('Mã đợt đã dùng cho nội dung khác.');
      return null;
    }
    if(claimed.includes(letter.id))throw Error('Hồ sơ đã nhận mã thư này.');
    bundle.profile.adminDelivery=validate({...before,mail:[...before.mail,letter]},catalog);
    return JSON.stringify(bundle);
  }
  function setVip(snapshot,vip,catalog){
    const bundle=JSON.parse(snapshot);
    if(!bundle?.profile||bundle.version!==107)throw Error('Bản hồ sơ không hợp lệ.');
    bundle.profile.adminDelivery=validate({...bundle.profile.adminDelivery??empty(),vip},catalog);
    return JSON.stringify(bundle);
  }
  function canonical(value){
    if(Array.isArray(value))return value.map(canonical);
    if(value&&typeof value==='object')
      return Object.fromEntries(Object.keys(value).sort().map(key=>[key,canonical(value[key])]));
    return value;
  }
  function core(snapshot){
    const bundle=JSON.parse(snapshot);
    delete bundle.profile.adminDelivery;
    return JSON.stringify(canonical(bundle));
  }
  return {empty,batchId,validate,addMail,setVip,core};
})();
