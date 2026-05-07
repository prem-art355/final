import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AttractionDetailScreen extends StatefulWidget {
  final int id;
  const AttractionDetailScreen({super.key, required this.id});

  @override
  State<AttractionDetailScreen> createState() => _AttractionDetailScreenState();
}

class _AttractionDetailScreenState extends State<AttractionDetailScreen> {
  Map<String, dynamic>? _detail;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    final response = await http.get(Uri.parse(
        'https://assignment-one-liart-53.vercel.app/api/attractions/${widget.id}'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _detail = data is List ? data[0] : data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _detail == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Image.network(_detail!['coverimage'],
                          height: 380,
                          width: double.infinity,
                          fit: BoxFit.cover),
                      Positioned(
                          top: 45,
                          left: 20,
                          child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: IconButton(
                                  icon: const Icon(Icons.arrow_back),
                                  onPressed: () => Navigator.pop(context)))),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Text(_detail!['name'],
                                    style: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold))),
                            Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color: Colors.orange[50],
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text("⭐ ${_detail!['rating']}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Colors.orange))),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(children: [
                          const Icon(Icons.location_on,
                              size: 18, color: Colors.red),
                          Text(" ${_detail!['location']}",
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.grey))
                        ]),
                        const Divider(height: 40),
                        const Text("ข้อมูลร้าน",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(_detail!['detail'],
                            style: const TextStyle(
                                fontSize: 17,
                                height: 1.6,
                                color: Colors.black87)),
                        const SizedBox(height: 30),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: Colors.orange[50],
                              borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: [
                              const Icon(Icons.payments, color: Colors.orange),
                              const SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("งบประมาณเฉลี่ย",
                                      style: TextStyle(color: Colors.grey)),
                                  Text(_detail!['avg_price'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
