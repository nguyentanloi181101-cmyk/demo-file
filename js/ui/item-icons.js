/* Icon vật phẩm dùng ảnh PNG: giao-dien/vat-pham-game/ (đan dược nằm trong dan-duoc/). Chỉ liệt kê file ĐÃ CÓ; vật phẩm khác trả '' để dùng icon vẽ bằng code. */
(() => {
  const ICON_DIR = 'giao-dien/vat-pham-game/';
  const EXT = '.png';
  const names = {
    'Vàng': 'vang', 'Thỏi vàng': 'vang', 'Bạc': 'bac', 'Thỏi bạc': 'bac', 'Gạo': 'gao',
    'Viên Thể Lực': 'vien-the-luc', 'Thú Hồn': 'thu-hon', 'Thú Linh': 'thu-linh',
    'Linh Phách': 'linh-phach', 'Tiên Phách': 'tien-phach', 'Thần Phách': 'than-phach', 'Hỏa Thạch': 'hoa-thach',
    'Tiên Đan': 'dan-duoc/tien-dan', 'Thần Đan': 'dan-duoc/than-dan', 'Bảo Đan': 'dan-duoc/bao-dan', 'Huyền Đan': 'dan-duoc/huyen-dan',
    'Kim Đan': 'dan-duoc/kim-dan', 'Đế Đan': 'dan-duoc/de-dan', 'Bồ Đề Đan': 'dan-duoc/bo-de-dan', 'Cửu Âm Huyền Long Đan': 'dan-duoc/cuu-am-huyen-long-dan'
  };
  const keys = { gold: 'vang', silver: 'bac', rice: 'gao', than: 'dan-duoc/than-dan', tien: 'dan-duoc/tien-dan', pill: 'vien-the-luc', hoathach: 'hoa-thach' };
  function src(name) {
    const id = Object.hasOwn(keys, name) ? keys[name] : Object.hasOwn(names, name) ? names[name] : '';
    return id ? ICON_DIR + id + EXT : '';
  }
  window.ItemIcons = { src };
})();
