// Chỉ số và ảnh theo thứ tự từ 1 đến 20 sao.
const EQUIPMENT_DATA = [
  {
    k: "hat", name: "Mũ", dir: "khoi", stat: "hp", label: "HP", legacy: true,
    values: [500,750,1100,1500,2000,2750,3750,5000,6500,8500,11000,14000,17500,22000,27500,34000,42000,52000,65000,80000],
    images: [
      "bach-vu-khoi.png", "cuu-lam-khoi.png", "hai-van-khoi.png", "han-thiet-khoi.png", "hon-don-phuong-khoi.png",
      "huyen-bang-khoi.png", "huyen-long-khoi.png", "huyet-diem-than-khoi.png", "kim-ngoc-khoi.png", "lam-long-khoi.png",
      "lam-ngoc-khoi.png", "long-vu-khoi.png", "thanh-van-khoi.png", "thien-lam-khoi.png", "thien-tu-than-khoi.png",
      "thien-vu-khoi.png", "thiet-khoi.png", "tu-dien-khoi.png", "tu-tieu-khoi.png", "tu-van-khoi.png"
    ]
  },
  {
    k: "armor", name: "Áo", dir: "ao", stat: "def", label: "Thủ", legacy: true,
    values: [80,120,176,240,320,440,600,800,1040,1360,1760,2240,2800,3520,4400,5440,6720,8320,10400,12800],
    images: [
      "bich-hai-phi-phong.png", "bo-y-phi-phong.png", "cuu-thien-phuong-vu.png", "han-nguyet-phi-phong.png", "hau-tho-phi-phong.png",
      "hon-don-vo-anh-than-bao.png", "huyet-vu-phi-phong.png", "kim-van-phi-phong.png", "lam-van-phi-phong.png", "liet-diem-phi-phong.png",
      "ngu-phong-phi-phong.png", "thanh-cuong-phi-phong.png", "thanh-long-phi-phong.png", "thien-phuong-thanh-bao.png", "tu-duc-linh-phi-phong.png",
      "tu-ha-phi-phong.png", "tu-tinh-phi-phong.png", "tuyet-vu-phi-phong.png", "xich-kim-phi-phong.png", "xich-van-phi-phong.png"
    ]
  },
  {
    k: "sword", name: "Kiếm", dir: "kiem", stat: "atk", label: "Công", legacy: true,
    values: [100,150,220,300,400,550,750,1000,1300,1700,2200,2800,3500,4400,5500,6800,8400,10400,13000,16000],
    images: [
      "bang-phach-kiem.png", "bang-tam-kiem.png", "cuu-thien-viem-long-kiem.png", "hai-lam-kiem.png", "han-quang-kiem.png",
      "hon-don-tru-thien-than-kiem.png", "huyen-bang-kiem.png", "kim-diem-kiem.png", "lam-ngoc-kiem.png", "liet-duong-thanh-kiem.png",
      "thanh-cuong-kiem.png", "thien-lam-kiem.png", "thiet-kiem.png", "thuong-long-kiem.png", "tu-dien-kiem.png",
      "tu-long-thien-kiem.png", "tu-tieu-kiem.png", "tu-van-kiem.png", "u-minh-kiem.png", "xich-kim-long-kiem.png"
    ]
  },
  {
    k: "boots", name: "Giày", dir: "giay", stat: "spd", label: "Tốc", legacy: true,
    values: [5,8,12,16,21,27,34,42,51,61,73,86,100,116,134,154,176,200,225,250],
    images: [
      "bang-phach-ngoa.png", "bo-bi-ngoa.png", "cuu-thien-phuong-ngoa.png", "han-thiet-ngoa.png", "hon-don-vo-anh-than-ngoa.png",
      "huyen-anh-linh-ngoa.png", "huyet-vu-ngoa.png", "kim-duc-than-ngoa.png", "kim-van-ngoa.png", "lam-ngoc-ngoa.png",
      "liet-duong-thanh-ngoa.png", "luu-van-ngoa.png", "ngu-phong-ngoa.png", "thanh-cuong-ngoa.png", "thiet-bi-ngoa.png",
      "tu-dien-ngoa.png", "tu-ha-ngoa.png", "tu-tinh-ngoa.png", "xich-diem-ngoa.png", "xich-kim-ngoa.png"
    ]
  },
  {
    k: "belt", name: "Đai lưng", dir: "dai", stat: "dodge", label: "Né", legacy: false,
    values: [2,3,5,7,9,12,15,18,21,24,28,32,36,40,45,50,55,60,65,70],
    images: [
      "bang-phach-dai.png", "bich-hai-dai.png", "bo-y-dai.png", "cuu-thien-phuong-dai.png", "han-ngoc-dai.png",
      "hau-tho-dai.png", "hon-don-long-phuong-dai.png", "huyet-vu-dai.png", "kim-lam-dai.png", "liet-diem-dai.png",
      "thanh-long-dai.png", "thanh-phong-dai.png", "thien-vu-than-dai.png", "thiet-ngoc-dai.png", "tinh-linh-dai.png",
      "tu-long-dai.png", "tu-ngoc-dai.png", "tu-tieu-dai.png", "tu-van-dai.png", "xich-ngoc-dai.png"
    ]
  },
  {
    k: "ring", name: "Nhẫn", dir: "nhan", stat: "crit", label: "Bạo", legacy: false,
    values: [2,4,6,8,11,14,17,20,24,28,32,36,41,46,51,56,62,68,74,80],
    images: [
      "bang-phach-nhan.png", "cuu-thien-long-nhan.png", "han-bang-nhan.png", "han-thiet-nhan.png", "hon-don-phuong-nhan.png",
      "huyen-thiet-nhan.png", "huyet-diem-nhan.png", "huyet-long-nhan.png", "kim-lam-nhan.png", "lam-ngoc-nhan.png",
      "liet-duong-long-nhan.png", "linh-lam-nhan.png", "long-ngam-nhan.png", "thien-lam-nhan.png", "thiet-nhan.png",
      "tu-dien-nhan.png", "tu-ngoc-nhan.png", "tu-tieu-nhan.png", "xich-long-nhan.png", "xich-ngoc-nhan.png"
    ]
  },
  {
    k: "necklace", name: "Dây chuyền", dir: "day-chuyen", stat: "critDmg", label: "Bạo Sát", legacy: false,
    values: [5,10,15,20,27,34,42,50,60,70,82,94,108,122,138,154,172,190,210,230],
    images: [
      "bang-phach-lien.png", "cuu-thien-phuong-lien.png", "hai-long-lien.png", "han-bang-lien.png", "hon-don-phuong-hoang-lien.png",
      "huyen-thiet-lien.png", "huyet-ngoc-lien.png", "lam-ngoc-lien.png", "lam-vu-lien.png", "liet-duong-than-lien.png",
      "moc-linh-lien.png", "thanh-phong-lien.png", "thien-vu-lien.png", "thiet-ngoc-lien.png", "tu-duc-lien.png",
      "tu-ngoc-lien.png", "tu-tieu-lien.png", "tu-van-lien.png", "xich-diem-lien.png", "xich-long-lien.png"
    ]
  },
  {
    k: "eyeCharm", name: "Nhãn phù", dir: "nhan-phu", stat: "acc", label: "Chính Xác", legacy: false,
    values: [3,6,9,12,16,20,25,30,36,42,49,56,64,72,81,90,100,110,120,130],
    images: [
      "bang-phach-nhan-phu.png", "cuu-thien-long-nhan.png", "han-bang-nhan-phu.png", "hon-don-thien-nhan.png", "huyen-bang-nhan-phu.png",
      "huyen-thiet-nhan-phu.png", "huyet-long-nhan-phu.png", "lam-ngoc-nhan-phu.png", "liet-duong-than-nhan.png", "linh-nhan-phu.png",
      "moc-nhan-phu.png", "pha-quan-nhan-phu.png", "thanh-phong-nhan-phu.png", "thien-loi-nhan-phu.png", "thiet-nhan-phu.png",
      "thuong-long-nhan-phu.png", "tu-dien-nhan-phu.png", "tu-tieu-nhan-phu.png", "u-minh-nhan-phu.png", "xich-diem-nhan-phu.png"
    ]
  },
  {
    k: "spear", name: "Thương", dir: "thuong", stat: "pierce", label: "Phá Giáp", legacy: false,
    values: [2,4,6,8,11,14,17,20,24,28,32,36,41,46,51,56,62,68,74,80],
    images: [
      "bang-phach-thuong.png", "cuu-thien-long-thuong.png", "han-bang-thuong.png", "han-thiet-thuong.png", "hon-don-diet-the-thuong.png",
      "huyen-bang-thuong.png", "huyen-thiet-thuong.png", "huyet-long-thuong.png", "lam-ngoc-thuong.png", "liet-duong-than-thuong.png",
      "long-ngam-thuong.png", "pha-quan-thuong.png", "thanh-phong-thuong.png", "thien-loi-thuong.png", "thiet-thuong.png",
      "thuong-long-thuong.png", "tu-dien-thuong.png", "tu-tieu-thuong.png", "u-minh-thuong.png", "xich-diem-thuong.png"
    ]
  },
  {
    k: "pendant", name: "Ngọc bội", dir: "ngoc-boi", stat: "heal", label: "Hồi", legacy: false,
    values: [20,35,55,80,110,150,200,260,330,420,530,660,820,1000,1250,1550,1900,2350,2850,3500],
    images: [
      "bich-lien-ngoc-boi.png", "bich-ngoc-boi.png", "cuu-lien-ngoc-boi.png", "cuu-thien-than-boi.png", "duong-sinh-ngoc-boi.png",
      "hoi-xuan-ngoc-boi.png", "huyen-ngoc-boi.png", "kim-lien-ngoc-boi.png", "linh-lien-ngoc-boi.png", "ngu-linh-ngoc-boi.png",
      "song-long-truong-sinh-boi.png", "thanh-lien-ngoc-boi.png", "thanh-ngoc-boi.png", "thanh-van-ngoc-boi.png", "thien-duc-ngoc-boi.png",
      "thien-linh-ngoc-boi.png", "tien-linh-ngoc-boi.png", "truong-sinh-ngoc-boi.png", "tu-linh-ngoc-boi.png", "van-linh-ngoc-boi.png"
    ]
  },
  {
    k: "shield", name: "Khiên", dir: "khien", stat: "block", label: "Đỡ Đòn", legacy: false,
    values: [2,4,6,8,11,14,17,20,24,28,32,36,41,46,51,56,62,68,74,80],
    images: [
      "bach-su-thuan.png", "cuu-thien-phuong-thuan.png", "cuu-u-huyen-thuan.png", "han-thiet-thuan.png", "hon-don-bat-diet-than-thuan.png",
      "huyen-linh-thuan.png", "huyet-long-thuan.png", "kim-duc-thuan.png", "kim-long-thuan.png", "lam-vu-thuan.png",
      "liet-diem-long-thuan.png", "moc-thuan.png", "thanh-cuong-thuan.png", "thien-vu-thuan.png", "thiet-moc-thuan.png",
      "thuong-lam-linh-thuan.png", "tu-dien-thanh-thuan.png", "tu-tieu-thuan.png", "tu-tinh-thuan.png", "xich-long-thuan.png"
    ]
  }
];
