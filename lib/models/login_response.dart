import 'users.dart';

class LoginResponse {
  final String status, message;
  final String? accessToken;
  final User? user;

  LoginResponse({required this.status, required this.message, this.accessToken, this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      message: json['message'],
      accessToken: json['accessToken'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
  bool get isValid => status == 'ok' && accessToken != null && user != null;
}