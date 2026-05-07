import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_response.dart';

class AuthService {
  static const String baseUrl = 'https://www.melivecode.com';

  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password, 'expiresIn': 600000}),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final res = LoginResponse.fromJson(jsonDecode(response.body));
        if (res.isValid) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', res.accessToken!);
        }
        return res;
      }
      return LoginResponse(status: 'error', message: 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง');
    } catch (e) {
      return LoginResponse(status: 'error', message: 'การเชื่อมต่อผิดพลาด');
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}