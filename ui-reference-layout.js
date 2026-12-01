/* Bố cục mới (theo ảnh mẫu) cho 2 màn: TRANG BỊ và VÕ HIỆP.
   Chỉ đổi cách sắp xếp; dữ liệu, công thức, ảnh và màu của game giữ nguyên.
   Nạp SAU game.js (dùng chung các biến/hàm toàn cục của game.js). */
(() => {
  'use strict';
  const $ = id => document.getElementById(id);
  const esc = s => String(s == null ? '' : s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

  /* ================= TRANG BỊ ================= */
  let eqSelId = null;

  window.eqSelect = id => { eqSelId = id; renderEquip(); };
  window.eqSetMode = m => { eqMode = m; renderEquip(); };

  const baseRender = renderEquip;   // bản cũ: vẫn dùng cho chế độ "chọn trang bị gắn vào khung"

  function heroOfFrame(f) {
    return f >= 0 && teamSlots[f] != null ? heroById(teamSlots[f]) : null;
  }

  function itemsOfView() {
    if (eqFrameSel >= 0) return EQUIP.map(x => eqAt(eqFrameSel, x.k)).filter(Boolean);
    return EQUIP.reduce((o, x) => o.concat(eqBag.filter(i => i.k === x.k && i.f < 0).sort((a, b) => a.id - b.id)), []);
  }

  window.renderEquip = function () {
    const modal = $('equip-modal');
    if (eqLock) {            // mở từ ô trang bị của khung: giữ danh sách chọn như cũ
      modal.classList.add('eqx-lock');
      $('eq-title').textContent = 'Trang Bị';
      baseRender();
      return;
    }
    modal.classList.remove('eqx-lock');
    const star = eqMode === 'star';
    $('eq-title').textContent = 'Trang Bị';

    // --- tab chế độ (giống Cường Hóa / Phụ Linh / Ngọc) ---
    $('eq-modes').innerHTML =
      `<button class="eqx-tab ${star ? '' : 'on'}" onclick="eqSetMode('lv')">Cường Hóa</button>` +
      `<button class="eqx-tab ${star ? 'on' : ''}" onclick="eqSetMode('star')">Tăng Sao</button>`;

    // --- cột trái: các khung (tướng) + túi đồ ---
    const freeCount = eqBag.filter(i => i.f < 0).length;
    $('eq-tabs').innerHTML = [0, 1, 2, 3, 4, -1].map(f => {
      const hero = heroOfFrame(f);
      const body = f >= 0
        ? `<span class="eqx-av">${hero ? heroIcon(hero) : '＋'}</span><i>Khung ${f + 1}</i>`
        : `<span class="eqx-bag">🎒</span><i>Túi đồ</i><em>${fmtN(freeCount)}</em>`;
      return `<button class="eqx-hero ${f === eqFrameSel ? 'on' : ''}" onclick="eqSetFrame(${f})" title="${hero ? esc(hero.name) : ''}">${body}</button>`;
    }).join('');

    // --- cột giữa: trang bị của khung đang chọn ---
    const items = itemsOfView();
    if (!items.some(i => i.id === eqSelId)) eqSelId = items.length ? items[0].id : null;
    const slotBtn = it => {
      const e = eqType(it.k);
      return `<button class="eqx-slot ${it.id === eqSelId ? 'on' : ''}" onclick="eqSelect(${it.id})">` +
        `<span class="ic">${e.icon}</span><b>+${it.lv}</b><small>${e.name}${(it.star | 0) ? ' ★' + (it.star | 0) : ''}</small></button>`;
    };
    $('eq-slots').innerHTML = eqFrameSel >= 0
      ? EQUIP.map(x => { const it = eqAt(eqFrameSel, x.k); return it ? slotBtn(it) : `<div class="eqx-slot empty"><span class="ic">${x.icon}</span><small>${x.name}</small></div>`; }).join('')
      : (items.map(slotBtn).join('') || '');

    // --- ghi chú đầu panel ---
    $('eq-pills').innerHTML = '';
    $('eq-sub').innerHTML = star
      ? `<div class="management-resource">${gdIco(EQ_STONE, '🪨')} <span>${EQ_STONE} đang có</span><b>${fmtN(skbQty(EQ_STONE))}</b></div>`
      : `Cấp acc ${accLevel} → trang bị nâng tối đa cấp ${eqLvCap()}`;

    const it = items.find(i => i.id === eqSelId);
    if (!it) {
      $('eq-body').innerHTML = `<div class="eq-empty">${eqFrameSel >= 0
        ? `Khung ${eqFrameSel + 1} chưa mặc trang bị nào.<br>Chọn <b>Túi đồ</b> để gắn.`
        : (eqBag.length ? 'Túi đồ không có trang bị nào đang tháo.' : `🎒 Túi đồ trống.<br>Thắng <b>Ải ${EQ_REWARD.stage} - Bàn ${EQ_REWARD.battle}</b> để nhận trang bị.`)}</div>`;
      $('eq-info').innerHTML = '<div class="eqx-info-r">Chọn một trang bị để xem chi tiết</div>';
      return;
    }

    const e = eqType(it.k), cap = eqLvCap(), maxLv = it.lv >= cap, sMax = eqStarMax(), maxStar = (it.star | 0) >= sMax;
    const hero = heroOfFrame(it.f);
    const where = it.f < 0 ? '📦 Trong túi đồ' : `Khung ${it.f + 1}${hero ? ' – ' + esc(hero.name) : ' (trống)'}`;

    // --- panel phải: Trang Bị hiện tại  ↔  Cấp sau (giống ảnh mẫu) ---
    let cmp, reqHtml, btns;
    if (star) {
      const nxt = Object.assign({}, it, { star: (it.star | 0) + 1 });
      const need = eqStarCost((it.star | 0) + 1), have = skbQty(EQ_STONE), ok = !maxStar && have >= need;
      cmp = [['Trang Bị', `★${it.star | 0}`, `+${fmtN(eqVal(it))} ${e.label}`],
             ['Sao sau', maxStar ? 'Tối đa' : `★${(it.star | 0) + 1}`, maxStar ? '—' : `+${fmtN(eqVal(nxt))} ${e.label}`]];
      reqHtml = maxStar ? '' : `<div class="eqx-req"><span>${gdIco(EQ_STONE, '🪨')}</span><b style="color:${ok ? '#bbf7d0' : '#f87171'}">${fmtN(have)}/${fmtN(need)}</b></div>`;
      btns = `<button class="eqx-go blue" ${ok ? '' : 'disabled'} onclick="eqStarUp(${it.id})">Tăng Sao</button>`;
    } else {
      const nxt = Object.assign({}, it, { lv: it.lv + 1 });
      const cst = maxLv ? [] : eqStoneCost(it.lv), ok = !maxLv && !cst.some(x => eqStoneQty(x.item) < x.n);
      cmp = [['Trang Bị', `Cấp ${it.lv}`, `+${fmtN(eqVal(it))} ${e.label}`],
             ['Cấp sau', maxLv ? 'Tối đa' : `Cấp ${it.lv + 1}`, maxLv ? '—' : `+${fmtN(eqVal(nxt))} ${e.label}`]];
      reqHtml = cst.map(x => { const have = eqStoneQty(x.item); return `<div class="eqx-req" title="${esc(x.item)}"><span>${eqStoneImg(x.item)}</span><b style="color:${have >= x.n ? '#bbf7d0' : '#f87171'}">${fmtN(have)}/${fmtN(x.n)}</b></div>`; }).join('');
      btns = `<button class="eqx-go blue" ${ok ? '' : 'disabled'} onclick="eqUpgrade(${it.id},1)">Nâng Cấp</button>` +
             `<button class="eqx-go" ${ok ? '' : 'disabled'} onclick="eqUpgrade(${it.id},${eqMaxLv()})">Tối Đa</button>`;
    }
    const mount = it.f < 0
      ? `<button class="eqx-go gold" onclick="frPick('eq',${it.id})">Gắn vào khung</button>`
      : `<button class="eqx-go gray" onclick="eqUnmount(${it.id})">Gỡ Ra</button>`;

    $('eq-body').innerHTML =
      `<div class="eqx-cmp">${cmp.map(c => `<div class="eqx-col"><div class="eqx-h">${c[0]}</div><div class="eqx-big">${e.icon}</div><div class="eqx-ribbon">${c[1]}</div><div class="eqx-stat">${c[2]}</div></div>`).join('')}</div>` +
      (reqHtml ? `<div class="eqx-reqs"><div class="eqx-h">Yêu cầu</div><div class="eqx-reqrow">${reqHtml}</div></div>` : '') +
      `<div class="eqx-acts">${btns}${mount}</div>`;

    // --- thanh thông tin dưới (giống ảnh mẫu) ---
    $('eq-info').innerHTML =
      `<div class="eqx-info-l"><div><span>Loại</span><b>${e.name}</b></div><div><span>Cấp</span><b>${it.lv}/${cap}</b></div><div><span>Sao</span><b>★${it.star | 0}/${sMax}</b></div></div>` +
      `<button class="eqx-go ${it.f < 0 ? 'gold' : 'gray'}" onclick="${it.f < 0 ? `frPick('eq',${it.id})` : `eqUnmount(${it.id})`}">${it.f < 0 ? 'Gắn' : 'Gỡ Ra'}</button>` +
      `<div class="eqx-info-ic">${e.icon}</div>` +
      `<div class="eqx-info-r"><b>${e.name}</b><br>Hiện +${fmtN(eqVal(it))} ${e.label}<br><small>${where}</small></div>`;
  };

  /* ================= VÕ HIỆP (lưới + thanh thông tin) ================= */
  let vgSel = null;

  function vgOrder() {
    return ownedHeroes().sort((a, b) => (team.includes(b.id) - team.includes(a.id)) || (getProg(b.id).lv - getProg(a.id).lv));
  }

  function renderVhero() {
    const order = vgOrder();
    if (!order.some(h => h.id === vgSel)) vgSel = order.length ? order[0].id : null;
    $('vg-grid').innerHTML = order.map(h => {
      const p = getProg(h.id), need = starCost(p.star + 1), have = shardsOf(h.id);
      const purple = (HERO_BORDER[h.id] || 'orange') === 'purple' ? 'purple' : '';
      return `<div class="vg-card ${purple} ${h.id === vgSel ? 'on' : ''}" onclick="vgSelect(${h.id})">` +
        `${team.includes(h.id) ? '<div class="vg-tag">Đội</div>' : ''}<div class="e">${heroIcon(h)}</div>` +
        `<span class="vg-cnt ${have >= need ? 'ok' : ''}">${have}/${need}</span></div>`;
    }).join('');
    const h = vgSel == null ? null : heroById(vgSel);
    if (!h) { $('vg-info').innerHTML = ''; return; }
    const p = getProg(h.id), st = heroStats(h.id), need = starCost(p.star + 1), have = shardsOf(h.id);
    $('vg-info').innerHTML =
      `<div class="vg-info-l"><div><span>Cấp</span><b>${p.lv}/${LV_MAX}</b></div><div><span>Sao</span><b>★${p.star}</b></div><div><span>Mảnh</span><b>${have}/${need}</b></div></div>` +
      `<button class="eqx-go blue" onclick="pkMode='sao';openUpg(${h.id})">Tăng Sao</button>` +
      `<div class="vg-info-ic">${heroIcon(h)}</div>` +
      `<button class="eqx-go" onclick="openHeroDetail(${h.id})">Chi Tiết</button>` +
      `<div class="vg-info-r"><b>${esc(h.name)}</b><br>HP ${fmtN(st.hp)} • Công ${fmtN(st.atk)}<br>Thủ ${fmtN(st.def)} • Tốc ${st.spd}</div>`;
  }

  window.vgSelect = id => { vgSel = id; renderVhero(); };

  window.openVhero = function () {
    if (!vgOrder().length) { scToast('Chưa có tướng nào — hãy Chiêu Mộ trước'); return; }
    renderVhero();
    switchScreen('vhero');
  };
})();
