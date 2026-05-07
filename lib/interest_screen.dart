import 'package:flutter/material.dart';
import 'attraction_detail_screen.dart'; // อย่าลืม import หน้า detail เพื่อให้กดดูต่อได้

class InterestScreen extends StatelessWidget {
  final List<dynamic> interestedItems;
  const InterestScreen({super.key, required this.interestedItems});

  @override
  Widget build(BuildContext context) {
    if (interestedItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 60, color: Colors.grey),
            SizedBox(height: 10),
            Text("ยังไม่มีร้านที่สนใจ",
                style: TextStyle(fontSize: 18, color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: interestedItems.length,
      itemBuilder: (context, index) {
        final item = interestedItems[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: () {
                // กดจากหน้าสนใจ ก็ไปดูรายละเอียดได้เหมือนหน้าหลัก
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AttractionDetailScreen(id: item['id']),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // รูปภาพขนาดใหญ่เท่าหน้าหลัก
                  Image.network(
                    item['coverimage'],
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['name'],
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const Icon(Icons.favorite,
                                color: Colors
                                    .red), // โชว์หัวใจสีแดงยืนยันว่าเลือกไว้แล้ว
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['type'],
                          style:
                              const TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(item['location'],
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
