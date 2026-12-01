/* Icon vật phẩm dùng ảnh (không vẽ bằng code nữa).
   Đặt ảnh vào giao-dien/vat-pham-game/vat-pham/ với đúng tên bên dưới (đổi ICON_DIR / EXT nếu bạn để chỗ khác). */
(() => {
  const ICON_DIR = 'giao-dien/vat-pham-game/vat-pham/';
  const EXT = '.webp';
  const names = {
    'Vàng': 'gold', 'Thỏi vàng': 'gold', 'Bạc': 'silver', 'Thỏi bạc': 'silver', 'Gạo': 'rice',
    'Viên Thể Lực': 'stamina', 'Tiên Đan': 'immortal_pill', 'Thần Đan': 'divine_pill',
    'Bí Kíp': 'secret_book', 'Yếu Quyết': 'manual', EXP: 'exp', 'Đào Tiên': 'peach', 'Đào Tiên Vương': 'peach'
  };
  const gems = { 'Ngọc Công': 'gem-atk', 'Ngọc Thủ': 'gem-def', 'Ngọc Tốc': 'gem-spd', 'Ngọc HP': 'gem-hp' };
  const keys = { than: 'divine_pill', tien: 'immortal_pill', pill: 'stamina' };
  const ids = new Set(Object.values(names));

  function src(name) {
    const id = Object.hasOwn(gems, name) ? gems[name]
      : Object.hasOwn(keys, name) ? keys[name]
      : Object.hasOwn(names, name) ? names[name] : name;
    return (ids.has(id) || id.startsWith('gem-')) ? ICON_DIR + id + EXT : '';
  }
  window.ItemIcons = { src };
})();
