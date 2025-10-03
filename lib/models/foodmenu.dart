// lib/models/foodmenu.dart

enum Foodpic {
  menu1("assets/images/1.png"),
  menu2("assets/images/2.png"),
  menu3("assets/images/3.png"),
  menu4("assets/images/4.png"),
  menu5("assets/images/5.png"),
  menu6("assets/images/6.png"),
  menu7("assets/images/7.png");

  const Foodpic(this.image);
  final String image;
}

class FoodMenu {
  final String name;
  final String type;
  final String component;
  final int price;
  final Foodpic foodpic;

  const FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}

List<FoodMenu> emp = [
  FoodMenu(
    name: "สุกี้ผักรวม",
    type: "ต้ม",
    component: "ไข่, ผัก, หมู, วุ้นเส้น",
    price: 129,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: "สลัดผัก",
    type: "สุขภาพ",
    component: "ผักรวม, น้ำสลัด, มะเขือเทศ",
    price: 89,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: "สเต็กหมู",
    type: "ของทอด",
    component: "หมู, ผักต้ม, มะเขือเทศ",
    price: 159,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: "สเต็กเนื้อวากิว",
    type: "จานร้อน",
    component: "เนื้อ, ไข่, มะเขือเทศ, ผัก",
    price: 179,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: "เบอร์เกอร์ชีส",
    type: "ของทอด",
    component: "ขนมปัง, เนื้อ, ชีส, ผัก",
    price: 99,
    foodpic: Foodpic.menu5,
  ),
  FoodMenu(
    name: "พิซซ่าชีส",
    type: "อบ",
    component: "แป้ง, ชีส, ไส้กรอก, ซอส",
    price: 149,
    foodpic: Foodpic.menu6,
  ),
  FoodMenu(
    name: "ราเมนญี่ปุ่น",
    type: "ต้ม",
    component: "เส้นราเมน, ไข่, หมูชาชู",
    price: 129,
    foodpic: Foodpic.menu7,
  ),
];
