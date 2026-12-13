'use strict';

const OfflineConfig = (() => {
  const key = 'mdh.offline.config.v1';
  const schema = 'mdh-offline-rules';
  const modes = {
    exchange: {label:'Đổi sự kiện',group:'F047'},
    market: {label:'Tiệm Thần Bí',group:'F012'},
    rotation: {label:'Làm mới Tiệm Thần Bí',group:'F012'},
    checkin: {label:'Báo Danh offline',group:'F031'},
    chest: {label:'Rương và chìa',group:'F010'},
    gift: {label:'Mã quà',group:'F042'},
    strength: {label:'Cường hóa',group:'F006'},
    summon: {label:'Chiêu mộ',group:'F014'},
    growth: {label:'Phát triển',group:null},
    mail: {label:'Thư thưởng',group:'F042'},
    achievement: {label:'Thành tựu',group:'F028'},
    vipweek: {label:'Quà tuần VIP',group:'F043'},
    weekly: {label:'Quà hoạt động tuần',group:'F046'},
    practice: {label:'Tỷ Võ luyện tập',group:'F035'},
    soulshop: {label:'Tiệm Võ Hồn',group:'F012'},
    treasureshop: {label:'Tiệm Tinh Hoa',group:'F012'},
    refit: {label:'Đổi Linh phù',group:'F026'},
    draft: {label:'Nháp cơ chế'}
  };
  const empty = () => ({schema,version:1,source:'offline-admin',rules:[]});
  const idPattern = /^[a-z0-9][a-z0-9_-]{0,47}$/;
  const groupPattern = /^F0(?:[0-4][0-9]|5[0-5])$/;
  const datePattern = /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(\.\d{3})?Z$/;
  const balances = new Set([1,11,21,61,81]);
  // item_box.requireKey in the original client data.
  const chestKeys = Object.freeze({4201:4211,4202:4212,4203:4213});
  const growthTracks=Object.freeze({
    'hero-level':['F018','Cấp võ hiệp'],'hero-star':['F018','Sao võ hiệp'],
    'hero-training':['F018','Bồi dưỡng võ hiệp'],'hero-skill':['F019','Tuyệt kỹ'],
    'hero-awake':['F019','Mốc thức tỉnh'],'hero-internal':['F019','Mốc nội công'],
    'treasure-level':['F021','Cấp Bảo vật'],'treasure-star':['F021','Sao Bảo vật'],
    'beast-level':['F023','Cấp Linh thú'],'beast-break':['F023','Đột phá Linh thú'],
    'pet-level':['F025','Cấp Thần thú'],'pet-star':['F025','Sao Thần thú']
  });

  function object(value,allowed,label) {
    if(!value||typeof value!=='object'||Array.isArray(value))throw Error(label+' phải là đối tượng.');
    for(const field of Object.keys(value)){
      if(!allowed.includes(field))throw Error(label+' có trường không hỗ trợ: '+field);
    }
    return value;
  }

  function integer(value,min,max,label) {
    if(!Number.isSafeInteger(value)||value<min||value>max)throw Error(label+' phải là số nguyên từ '+min+' đến '+max+'.');
    return value;
  }

  function iso(value,label) {
    if(value===null)return null;
    if(typeof value!=='string'||!datePattern.test(value))throw Error(label+' phải là thời điểm UTC.');
    const timestamp = Date.parse(value);
    if(!Number.isFinite(timestamp))throw Error(label+' không hợp lệ.');
    const result = new Date(timestamp).toISOString();
    if(result!==value&&result.replace('.000Z','Z')!==value)throw Error(label+' không hợp lệ.');
    return result;
  }

  function validate(value,catalog) {
    const root=object(value,['schema','version','source','rules'],'Cấu hình');
    if(root.schema!==schema||root.version!==1||root.source!=='offline-admin')throw Error('Sai loại hoặc phiên bản cấu hình offline.');
    if(!Array.isArray(root.rules)||root.rules.length>120)throw Error('Danh mục chỉ nhận tối đa 120 cấu hình.');
    const ids=new Set();
    const activeChests=new Set();
    const activePolicies=new Set();
    const items=(values,label,allowEmpty) => {
      if(!Array.isArray(values)||values.length>8||(!allowEmpty&&!values.length))throw Error(label+' phải có '+(allowEmpty?'từ 0':'ít nhất 1')+' và tối đa 8 mục.');
      const unique=new Set();
      return values.map(entry=>{
        const data=object(entry,['id','amount'],label);
        const id=integer(data.id,1,2147483647,label+' / mã vật phẩm');
        const item=Object.hasOwn(catalog,id)?catalog[id]:null;
        const type=Array.isArray(item)?item[1]:item?.type;
        if(!item||type===99||(type===6&&!balances.has(id))||unique.has(id))throw Error(label+' có vật phẩm trùng hoặc không thuộc Túi đồ: '+id);
        unique.add(id);
        return {id,amount:integer(data.amount,1,1000000000,label+' / số lượng')};
      });
    };
    const rules=root.rules.map(rule=>{
      object(rule,['id','group','mode','name','enabled','level','daily','total','start','end','cost','outcomes','policy'],'Quy tắc');
      if(typeof rule.id!=='string'||!idPattern.test(rule.id)||ids.has(rule.id))throw Error('Mã quy tắc sai định dạng hoặc trùng: '+rule.id);
      ids.add(rule.id);
      if(!Object.hasOwn(modes,rule.mode)||typeof rule.group!=='string'||!groupPattern.test(rule.group)||rule.group==='F000'||
        (modes[rule.mode].group&&modes[rule.mode].group!==rule.group))throw Error(rule.id+' có danh mục không phù hợp.');
      const name=typeof rule.name==='string'?rule.name.trim():'';
      if(!name||name.length>70||typeof rule.enabled!=='boolean'||(rule.mode==='draft'&&rule.enabled))throw Error(rule.id+' có tên hoặc trạng thái không hợp lệ.');
      const level=integer(rule.level,1,1000,rule.id+' / cấp');
      const daily=integer(rule.daily,0,10000,rule.id+' / lượt ngày');
      const total=integer(rule.total,0,1000000,rule.id+' / lượt tổng');
      const start=iso(rule.start,'Bắt đầu'),end=iso(rule.end,'Kết thúc');
      if(start&&end&&start>=end)throw Error(rule.id+' có lịch kết thúc trước thời điểm bắt đầu.');
      if(rule.mode==='checkin'&&(rule.cost?.length||daily!==1))throw Error('Báo Danh offline dùng một lượt mỗi ngày và không thu phí.');
      if(rule.mode==='gift'&&(rule.id.length>20||rule.cost?.length||daily!==0||total!==1))
        throw Error('Mã quà tối đa 20 ký tự, miễn phí và nhận một lần.');
      if(['mail','achievement'].includes(rule.mode)&&(rule.cost?.length||daily!==0||total!==1))
        throw Error('Phần thưởng này miễn phí và nhận một lần.');
      if(['vipweek','weekly'].includes(rule.mode)&&(daily!==1||total!==0))throw Error('Quà tuần dùng một lượt mỗi tuần.');
      const needsCost=['exchange','market','chest','summon'].includes(rule.mode)||
        (rule.mode==='growth'&&rule.policy?.channel!=='beast-break');
      const cost=items(rule.cost,'Chi phí',!needsCost);
      if(rule.mode==='soulshop'&&(cost.length!==1||cost[0].id!==61||rule.outcomes?.length!==1))
        throw Error('Tiệm Võ Hồn dùng đúng một giá Võ Hồn và một kết quả cố định.');
      if(rule.mode==='treasureshop'&&(cost.length!==1||cost[0].id!==81||rule.outcomes?.length!==1))
        throw Error('Tiệm Tinh Hoa dùng đúng một giá Tinh Hoa và một kết quả cố định.');
      const policyOnly=['refit','rotation','practice'].includes(rule.mode);
      if(policyOnly){
        if(!Array.isArray(rule.outcomes)||rule.outcomes.length)throw Error('Thao tác này không dùng bảng rút.');
        if(rule.enabled&&activePolicies.has(rule.mode))throw Error('Chỉ bật một cấu hình cho thao tác này.');
        if(rule.enabled)activePolicies.add(rule.mode);
        if(rule.mode==='rotation'&&!daily)throw Error('Làm mới cần giới hạn ngày.');
        if(rule.mode==='practice'&&(cost.length||daily||total))
          throw Error('Tỷ Võ luyện tập không thu phí hoặc đếm lượt thưởng.');
      }
      const strength=rule.mode==='strength',summon=rule.mode==='summon',growth=rule.mode==='growth';
      let policy;
      if(strength||summon||growth){
        const raw=object(rule.policy,strength?['cap','auto']:growth?['channel','cap']:['channel','pity'],'Chính sách offline');
        if(growth&&(!Object.hasOwn(growthTracks,raw.channel)||growthTracks[raw.channel][0]!==rule.group))
          throw Error('Danh mục phát triển không hợp lệ.');
        if(growth&&raw.channel==='beast-break'&&cost.length)throw Error('Đột phá Linh thú dùng vật tư gốc.');
        policy=strength?{cap:integer(raw.cap,1,1000,'Trần cường hóa'),auto:integer(raw.auto,1,100,'Số lần tự động')}:
          growth?{channel:raw.channel,cap:integer(raw.cap,1,100000,'Trần offline')}:
          {channel:integer(raw.channel,0,2,'Cột chiêu mộ'),pity:integer(raw.pity,0,100000,'Mốc bảo hiểm')};
        const target=rule.mode+':'+(policy.channel??0);
        if(rule.enabled&&activePolicies.has(target))throw Error('Chỉ bật một quy tắc cho mỗi vị trí.');
        if(rule.enabled)activePolicies.add(target);
        if(strength&&cost.length)throw Error('Cường hóa dùng giá Bạc gốc.');
      }else if(rule.mode==='achievement'){
        const raw=object(rule.policy,['cleared'],'Điều kiện thành tựu');
        policy={cleared:integer(raw.cleared,1,619,'Số ải khác nhau đã thắng')};
      }else if(rule.mode==='vipweek'){
        const raw=object(rule.policy,['vip'],'Điều kiện VIP');
        policy={vip:integer(raw.vip,0,18,'Hạng VIP')};
      }else if(rule.mode==='rotation'){
        const raw=object(rule.policy,['slots'],'Số món mỗi lần mở');
        policy={slots:integer(raw.slots,1,12,'Số món')};
      }else if(rule.policy!==undefined)throw Error('Danh mục này không có chính sách riêng.');
      if(rule.mode==='chest'){
        const chest=cost.find(({id})=>Object.hasOwn(chestKeys,id));
        if(!chest||cost.length!==2||chest.amount!==1||
           !cost.some(({id,amount})=>id===chestKeys[chest.id]&&amount===1))
          throw Error('Một lượt cần đúng 1 rương và 1 chìa cùng loại.');
        if(rule.enabled&&activeChests.has(chest.id))throw Error('Mỗi loại rương chỉ bật được một quy tắc.');
        if(rule.enabled)activeChests.add(chest.id);
      }
      if(!Array.isArray(rule.outcomes)||(!rule.outcomes.length&&!policyOnly)||rule.outcomes.length>24)
        throw Error('Cần từ 1 đến 24 kết quả thưởng.');
      const outcomes=rule.outcomes.map(row=>{
        const result=object(row,strength||growth?['weight','step']:['weight','items'],'Kết quả');
        const weight=integer(result.weight,1,1000000,'Trọng số');
        if(strength||growth)return {weight,step:integer(result.step,0,policy?.channel==='beast-break'?1:100,'Mức tăng')};
        const rewards=items(result.items,'Phần thưởng',false);
        if(summon&&(rewards.length!==1||catalog[rewards[0].id]?.type!==8&&catalog[rewards[0].id]?.[1]!==8))
          throw Error('Mỗi kết quả chiêu mộ phải dùng một mã mảnh võ hiệp.');
        return {weight,items:rewards};
      });
      if(outcomes.reduce((sum,row)=>sum+row.weight,0)>1000000)throw Error('Tổng trọng số tối đa 1.000.000.');
      if((strength||growth)&&!outcomes.some(row=>row.step>0))throw Error('Cần ít nhất một kết quả tăng.');
      return {id:rule.id,group:rule.group,mode:rule.mode,name,enabled:rule.enabled,level,daily,total,start,end,cost,outcomes,...(policy?{policy}:{})};
    });
    return {...empty(),rules};
  }

  function parse(json,catalog) {
    if(typeof json!=='string'||json.length>512000)throw Error('Tệp cấu hình tối đa 512.000 ký tự.');
    return validate(JSON.parse(json),catalog);
  }

  function load(catalog) {
    const raw=localStorage.getItem(key);
    if(!raw)return {current:empty(),backup:null};
    const data=object(JSON.parse(raw),['current','backup'],'Kho cấu hình');
    return {current:validate(data.current,catalog),backup:data.backup===null?null:validate(data.backup,catalog)};
  }

  function store(data,catalog) {
    const current=validate(data,catalog);
    let backup=null;
    try {backup=load(catalog).current;} catch(error) {
      if(error.name==='SecurityError')throw error;
    }
    if(backup&&JSON.stringify(backup)===JSON.stringify(current))return current;
    localStorage.setItem(key,JSON.stringify({current,backup}));
    return current;
  }

  function download(data) {
    const url=URL.createObjectURL(new Blob([JSON.stringify(data,null,2)],{type:'application/json'}));
    const link=document.createElement('a');
    link.href=url;link.download='mong-dai-hiep-offline-config.json';link.click();
    setTimeout(()=>URL.revokeObjectURL(url),30000);
  }

  return Object.freeze({key,modes,chestKeys,growthTracks,empty,validate,parse,load,store,download,idPattern});
})();
