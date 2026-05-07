import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/auth_service.dart'; // Import AuthService ที่สร้างใหม่
import 'attraction_detail_screen.dart';
import 'interest_screen.dart';
import 'login_screen.dart';

class AttractionsScreen extends StatefulWidget {
  final String username;
  const AttractionsScreen({super.key, required this.username});

  @override
  State<AttractionsScreen> createState() => _AttractionsScreenState();
}

class _AttractionsScreenState extends State<AttractionsScreen> {
  List<dynamic> _attractions = [];
  final List<dynamic> _interestedList = [];
  final AuthService _authService = AuthService(); // สร้าง Instance ของ AuthService

  @override
  void initState() {
    super.initState();
    _fetchAttractions();
  }

  // ดึงข้อมูลจาก API รายการร้านอาหาร
  Future<void> _fetchAttractions() async {
    const String url = 'https://assignment-one-liart-53.vercel.app/api/attractions';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {
          _attractions = json.decode(response.body);
        });
      }
    } catch (e) {
      debugPrint("Error fetching attractions: $e");
    }
  }

  // ฟังก์ชันสลับสถานะความสนใจ (หัวใจ)
  void _toggleInterest(dynamic attraction) {
    setState(() {
      if (_interestedList.contains(attraction)) {
        _interestedList.remove(attraction);
      } else {
        _interestedList.add(attraction);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Aroi Restaurant',
              style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.orange,
            labelColor: Colors.orange,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Icon(Icons.restaurant), text: 'รายการ'),
              Tab(icon: Icon(Icons.favorite), text: 'ที่สนใจ'),
              Tab(icon: Icon(Icons.person), text: 'โปรไฟล์'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildLargeCardListView(), // แท็บรายการ
            InterestScreen(interestedItems: _interestedList), // แท็บที่สนใจ
            _buildProfilePage(), // แท็บโปรไฟล์
          ],
        ),
      ),
    );
  }

  // Widget แสดงรายการร้านอาหารแบบ Card ใหญ่
  Widget _buildLargeCardListView() {
    if (_attractions.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: Colors.orange));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: _attractions.length,
      itemBuilder: (context, index) {
        final item = _attractions[index];
        final isFav = _interestedList.contains(item);
        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5))
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  AttractionDetailScreen(id: item['id']))),
                      child: Column(
                        children: [
                          Image.network(item['coverimage'],
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover),
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item['name'],
                                    style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(item['type'],
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 14)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // ปุ่มหัวใจขวาบน
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () => _toggleInterest(item),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4)
                          ]),
                      child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : Colors.grey,
                          size: 26),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget หน้าโปรไฟล์ (มีการเรียกใช้ logout จาก AuthService)
  Widget _buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
              radius: 60,
              backgroundColor: Colors.orange[50],
              child: Icon(Icons.person, size: 60, color: Colors.orange[800])),
          const SizedBox(height: 20),
          const Text('ยินดีต้อนรับคุณ',
              style: TextStyle(fontSize: 18, color: Colors.grey)),
          Text(widget.username.isEmpty ? 'Guest' : widget.username,
              style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange)),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[50],
                foregroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            onPressed: () async {
              // ขั้นตอน Logout: ลบ Token และเด้งไปหน้า Login
              await _authService.logout();
              if (mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}