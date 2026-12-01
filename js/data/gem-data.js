// Mỗi mảng chỉ số đi theo thứ tự cấp 1 đến cấp 7.
const GEM_DATA = [
  { k: "cong", label: "Công", stat: "atk", values: [100,250,600,1200,2500,4500,8000] },
  { k: "thu", label: "Thủ", stat: "def", values: [80,200,480,960,2000,3600,6400] },
  { k: "mau", label: "Máu", stat: "hp", values: [500,1250,3000,6000,12500,22500,40000] },
  { k: "toc", label: "Tốc", stat: "spd", values: [5,12,25,45,65,90,125] },
  { k: "ne", label: "Né", stat: "dodge", values: [1,3,6,11,17,25,35] },
  { k: "bao", label: "Bạo", stat: "crit", values: [2,4,8,13,20,30,40] },
  { k: "bao-sat", label: "Bạo Sát", stat: "critDmg", values: [5,12,25,40,60,85,115] },
  { k: "chinh-xac", label: "Chính Xác", stat: "acc", values: [3,7,14,23,35,50,65] },
  { k: "pha-giap", label: "Phá Giáp", stat: "pierce", values: [2,4,8,13,20,30,40] },
  { k: "hoi", label: "Hồi", stat: "heal", values: [20,60,150,350,700,1200,1750] },
  { k: "do-don", label: "Đỡ Đòn", stat: "block", values: [2,4,8,13,20,30,40] }
];

const gemItemName = (type, lv) => 'Ngọc ' + type.label + ' cấp ' + lv;
const gemItemPath = (type, lv) => 'ngoc-trang-bi/ngoc-' + type.k + '-cap-' + String(lv).padStart(2, '0') + '.png';
const GEM_ITEMS = GEM_DATA.flatMap(type => type.values.map((_, i) => {
  const lv = i + 1;
  return { k: type.k, lv, name: gemItemName(type, lv), path: gemItemPath(type, lv) };
}));
