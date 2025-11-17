import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.orange.shade100,
        appBar: AppBar(
          title: const Text("แมวแบบ Card สวย ๆ"),
          backgroundColor: Colors.pink.shade400,
        ),

        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              buildCatCard(
                image:
                    "https://upload.wikimedia.org/wikipedia/commons/2/25/Siam_lilacpoint.jpg",
                name: "Siam Lilacpoint",
                info: "แมวไทยสีเทาอมม่วง",
              ),

              buildCatCard(
                image:
                    "https://upload.wikimedia.org/wikipedia/commons/3/3a/Cat03.jpg",
                name: "Cute Cat",
                info: "แมวน่ารักกำลังมองกล้อง",
              ),

              buildCatCard(
                image:
                    "https://upload.wikimedia.org/wikipedia/commons/0/0b/Cat_poster_1.jpg",
                name: "Poster Cat",
                info: "ภาพแมวแบบศิลปะ",
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// ----- WIDGET การ์ดแมวแบบสวย -----
Widget buildCatCard({
  required String image,
  required String name,
  required String info,
}) {
  return Container(
    width: 220,
    margin: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 10,
          offset: const Offset(3, 5),
        ),
      ],
    ),
    child: Column(
      children: [
        // รูปภาพ
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.network(
            image,
            width: 220,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 10),

        // ชื่อแมว
        Text(
          name,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.pink,
          ),
        ),

        const SizedBox(height: 5),

        // ข้อมูลแมว
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            info,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ),

        const SizedBox(height: 15),
      ],
    ),
  );
}
