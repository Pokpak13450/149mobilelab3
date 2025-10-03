import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class Item extends StatelessWidget {
  const Item({super.key});

  // ✅ ฟังก์ชันกำหนดสีพื้นหลัง
  Color getBackgroundColor(String type, String name) {
    if (name.contains("พิซซ่า") || name.contains("เบอร์เกอร์ชีส")) {
      return const Color(0xFFFFAB40); // ส้มอ่อน
    } else if (type.contains("ทอด") || type.contains("อบ") || type.contains("จานร้อน")) {
      return const Color(0xFFFFF9C4); // เหลืองอ่อน
    } else if (type.contains("ต้ม")) {
      return const Color(0xFFB3E5FC); // ฟ้าอ่อน
    } else if (type.contains("สุขภาพ")) {
      return const Color(0xFFC8E6C9); // เขียวอ่อน
    } else {
      return const Color(0xFFF5F5F5); // เทาอ่อน (default)
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("รายการเมนูอาหาร"),
        backgroundColor: const Color.fromARGB(255, 255, 136, 179),
      ),
      body: ListView.builder(
        itemCount: emp.length,
        itemBuilder: (context, index) {
          final food = emp[index];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: getBackgroundColor(food.type, food.name),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: const Offset(2, 2),
                )
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "ประเภทอาหาร : ${food.type}",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "ส่วนประกอบ : ${food.component}",
                        style: const TextStyle(fontSize: 14),
                      ),
                      Text(
                        "ราคา : ${food.price} บาท",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    food.foodpic.image, // ✅ ต้องมี extension image ใน foodmenu.dart
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
