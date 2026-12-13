
const missionDialogue105 = {"1001":[{"portrait":"png/role/guojing5/portrait/1.png","name":"Quách Tĩnh","width":836,"height":905,"x_offset":-71,"y_offset":-120,"blocks":[["Thiếu hiệp, ta đến giúp ngươi một tay!","white"]]}],"1003":[{"portrait":"png/role/xiaolongnv5/portrait/1.png","name":"Tiểu Long Nữ","width":978,"height":1041,"x_offset":-298,"y_offset":-140,"blocks":[["Quá Nhi đâu rồi? Ta tới tìm Quá Nhi...","white"]]}],"1103":[{"portrait":"png/role/yangguo5/portrait/1.png","name":"Dương Quá","width":898,"height":676,"x_offset":-195,"y_offset":138,"blocks":[["Hòa thượng phía trước có","white"],["HP cao","red"],[", lại có trợ thủ, nên dùng","white"],["Ám Nhiên Tiêu Hồn","red"],["để","white"],["đánh bại","red"],[".","white"]]}],"1203":[{"portrait":"png/role/qingyifuwang5/portrait/1.png","name":"Thanh Dực Bức Vương","width":1055,"height":819,"x_offset":-163,"y_offset":68,"blocks":[["BOSS này","white"],["HP cao","red"],[", dùng","white"],["Hàn Băng Miên Chưởng","red"],["để","white"],["tiêu hao dần HP","red"],[".","white"]]}],"1205":[{"portrait":"png/role/miaorenfeng5/portrait/1.png","name":"Miêu Nhân Phụng","width":863,"height":736,"x_offset":-94,"y_offset":103,"blocks":[["Kẻ địch có","white"],["kỹ năng mạnh,","red"],["hãy dùng","white"],["Kiếm Tự Quyết","red"],["để","white"],["làm choáng","red"],[".","white"]]}]};
function showMissionDialogue105(mission, resume) {
  const frames = missionDialogue105[mission.id];
  const body = popup16('Trợ trận · ' + mission.name);
  const scene = el('div', null, body);
  scene.className = 'story-scene105';
  scene.style.backgroundImage = 'url("png/battle/BattleFieldBg/' + mission.bgPic + '")';
  const controls = el('div', null, body);
  controls.className = 'story-actions105';
  let index = 0;
  const advance = btn('Tiếp tục', () => {
    if (++index < frames.length) return render();
    modal16.close();
    resume();
  }, controls);
  function render() {
    const frame = frames[index];
    scene.replaceChildren();
    el('div', null, scene).className = 'story-bg105';
    const portrait = image16(frame.portrait, scene, 'story-portrait105');
    portrait.alt = '';
    portrait.style.left = (156 + (640 * .2) + frame.x_offset * .6) / 640 * 100 + '%';
    portrait.style.bottom = ((960 - 384 - 620 * .2) - frame.y_offset * .6 - frame.height * .6) / 430 * 100 + '%';
    portrait.style.width = frame.width * .6 / 640 * 100 + '%';
    portrait.style.height = frame.height * .6 / 430 * 100 + '%';
    const copy = el('div', null, scene);
    copy.className = 'story-copy105';
    el('strong', frame.name, copy);
    const line = el('p', null, copy);
    line.setAttribute('aria-live', 'polite');
    for (const [value, color] of frame.blocks) el('span', value, line).className = color + '105';
  }
  render();
  scene.addEventListener('click', () => advance.click());
  advance.focus();
}
function startMissionWithDialogue105(mission, message, button) {
  const state = profile53(saved.pve53);
  const begin = () => {
    if (button.isConnected) startCampaign53(mission, message, button);
  };
  if (missionDialogue105[mission.id] && !state.stars[mission.id] && !battleLock53(mission, state)) {
    showMissionDialogue105(mission, begin);
    return;
  }
  begin();
}
setVersion81(105);
