
const opening107=[{"id":10017,"position":2,"blocks":[["Thiên thạch giáng thế khiến cho thiên địa hỗn loạn, các vị diện không gian vì thế mà được gắn kết với nhau tạo ra một phen đại chiến.","white"]],"skip":false},{"id":10019,"position":1,"blocks":[["Hoa Vô Khuyết, trận chiến này ta và người không thể không đánh sao?","white"]],"skip":false,"width":560,"height":810,"x":217,"y":-160,"portrait":"png/role/xiaoyuer5/portrait/1.png","name":"png/ui/roleInfo/xiao_yu_er_name.png","charNameWidth":111,"charNameHeight":146},{"id":10022,"position":1,"blocks":[["Ngươi không cần nói nữa, ta và ngươi vốn không thể chung đường!","white"]],"skip":false,"width":751,"height":807,"x":105,"y":-58,"portrait":"png/role/huawuque5/portrait/1.png","name":"png/ui/roleInfo/hua_wu_que_name.png","charNameWidth":144,"charNameHeight":146},{"id":10023,"position":1,"blocks":[["Nếu đã như vậy, đừng trách ta! Giá Y Thần Công!","white"]],"skip":false,"width":560,"height":810,"x":217,"y":-160,"portrait":"png/role/xiaoyuer5/portrait/1.png","name":"png/ui/roleInfo/xiao_yu_er_name.png","charNameWidth":111,"charNameHeight":146},{"id":10026,"position":0,"blocks":[["Giá Y Thần Công đỉnh đỉnh đại danh thì ra cũng chỉ có thế.","white"]],"skip":true,"width":751,"height":807,"x":-216,"y":-58,"portrait":"png/role/huawuque5/portrait/1.png","name":"png/ui/roleInfo/hua_wu_que_name.png","charNameWidth":144,"charNameHeight":146},{"id":10027,"position":0,"blocks":[["Di Hoa Tiếp Mộc!","white"]],"skip":true,"width":751,"height":807,"x":-216,"y":-58,"portrait":"png/role/huawuque5/portrait/1.png","name":"png/ui/roleInfo/hua_wu_que_name.png","charNameWidth":144,"charNameHeight":146},{"id":10029,"position":1,"blocks":[["Hự! Huynh Đệ…ta thực sự không nỡ…","white"]],"skip":true,"width":560,"height":810,"x":217,"y":-160,"portrait":"png/role/xiaoyuer5/portrait/1.png","name":"png/ui/roleInfo/xiao_yu_er_name.png","charNameWidth":111,"charNameHeight":146},{"id":10032,"position":1,"blocks":[["3 vị tiền bối, họ là huynh đệ, mau giúp ta ngăn bọn họ!","white"]],"skip":true,"width":841,"height":654,"x":-119,"y":-2,"portrait":"png/role/linghuchong4/portrait/1.png","name":"png/ui/roleInfo/ling_hu_chong_name.png","charNameWidth":90,"charNameHeight":135},{"id":10036,"position":1,"blocks":[["Tiểu tử mau dừng tay!","white"]],"skip":true,"width":868,"height":1335,"x":120,"y":-699,"portrait":"png/role/fudongtianwan5/portrait/1.png","name":"png/ui/roleInfo/fu_dong_tian_wang_name.png","charNameWidth":128,"charNameHeight":214},{"id":10038,"position":1,"blocks":[["Hự! Ta suýt chút nữa đã ra tay với huynh đệ của ta. Các vị cao nhân, mong các vị hãy chiếu cố cho Tiểu Ngư Nhi!","white"]],"skip":true,"width":751,"height":807,"x":105,"y":-58,"portrait":"png/role/huawuque5/portrait/1.png","name":"png/ui/roleInfo/hua_wu_que_name.png","charNameWidth":144,"charNameHeight":146},{"id":10043,"position":0,"blocks":[["Phù Đổng Thiên Vương, nơi đây thực sự rất hỗn loạn, người hãy tương trợ họ một tay vậy.","white"]],"skip":true,"width":1022,"height":1061,"x":-371,"y":-164,"portrait":"png/role/yuji5/portrait/1.png","name":"png/ui/roleInfo/yu_ji_name.png","charNameWidth":116,"charNameHeight":103},{"id":10044,"position":0,"blocks":[["Thế giới này không nên ở lâu. Khi nào chúng ta tìm được biện pháp quay về sẽ tìm gặp ngươi vậy.","white"]],"skip":true,"width":1023,"height":976,"x":-266,"y":-293,"portrait":"png/role/luolongjun5/portrait/1.png","name":"png/ui/roleInfo/luo_long_jun_name.png","charNameWidth":111,"charNameHeight":146},{"id":10045,"position":1,"blocks":[["Được, việc quay về trông cậy vào hai vị. Nhưng nơi đây có vẻ thú vị, ta sẽ khám phá một phen đã.","white"]],"skip":true,"width":868,"height":1335,"x":120,"y":-699,"portrait":"png/role/fudongtianwan5/portrait/1.png","name":"png/ui/roleInfo/fu_dong_tian_wang_name.png","charNameWidth":128,"charNameHeight":214}];
function playOpening107(){
  const body=popup16('Mở đầu');
  const stage=el('div',null,body);
  stage.className='opening107';
  const actions=el('div',null,body);
  actions.className='story-actions105';
  let index=0;
  const skip=btn('Bỏ qua',()=>modal16.close(),actions);
  const next=btn('Tiếp tục',advance,actions);
  function advance(){
    if(index+1>=opening107.length){modal16.close();return;}
    index++;
    render();
  }
  function render(){
    const act=opening107[index];
    stage.replaceChildren();
    stage.dataset.narration=String(act.position===2);
    if(act.portrait){
      const pictures=el('div',null,stage);
      pictures.className='opening-picture107';
      const portrait=image16(act.portrait,pictures,'portrait107'+(act.position===0?' flip107':''));
      portrait.alt='';
      portrait.style.left=act.x/640*100+'%';
      portrait.style.top=act.y/600*100+'%';
      portrait.style.width=act.width/640*100+'%';
      portrait.style.height=act.height/600*100+'%';
      if(act.name){
        const name=image16(act.name,pictures,'name107');
        name.alt='';
        name.style[act.position===0?'right':'left']='5.47%';
        name.style.bottom='15%';
        name.style.width=act.charNameWidth/640*100+'%';
        name.style.height=act.charNameHeight/600*100+'%';
      }
    }
    const line=el('p',null,stage);
    line.className='opening-copy107';
    line.setAttribute('role','status');
    for(const [value,color] of act.blocks)el('span',value,line).className=color+'107';
    skip.hidden=!act.skip;
    next.textContent=index===opening107.length-1?'Kết thúc':'Tiếp tục';
  }
  render();
  next.focus();
}
setVersion81(107);
