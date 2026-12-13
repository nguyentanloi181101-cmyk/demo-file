'use strict';

function equipmentProfileForView() {
  const formation = readFormation87();
  return {
    level:daily72Level(),
    heroes:formation.slots.flatMap((serial,index)=>{
      const hero=heroRecord87(serial);
      return hero?[{position:index+1,hero,card:G12.card_base[hero[0]]}]:[];
    })
  };
}

function equipmentSlotForView(position,part) {
  const stock=readEquipment88();
  const index=position?wornEquipment88(position,part,stock):-1;
  const worn=stock[index]||null;
  const choices=stock.flatMap((item,record)=>!item.owner&&equipmentItems88[item.id][0]===part
    ? [{id:item.id,record,count:1,magic:item.magic||0,level:item.level||0}] : []);
  for(const [key,count] of Object.entries(saved.bag)){
    const id=Number(key);
    if(count>0&&equipmentItems88[id]?.[0]===part)choices.push({id,record:null,count,magic:0,level:0});
  }
  choices.sort((a,b)=>DB.item_base[a.id].sortId-DB.item_base[b.id].sortId||a.id-b.id);
  return {index,worn,choices};
}

function equipmentGemChoices(item){
  const used=new Set(Object.values(item.gems).map(id=>DB.item_gem[id].effectType));
  return Object.keys(DB.item_gem).flatMap(key=>{
    const count=freeGem67(key);
    return count>0?[{id:Number(key),count,valid:!used.has(DB.item_gem[key].effectType)}]:[];
  });
}

function equipmentWearFromView(position,choice){
  return wearEquipment88(position,choice.id,choice.record);
}
