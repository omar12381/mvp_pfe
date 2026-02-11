import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_config.dart';
class RegisterService {
  static const String baseUrl = "http://10.0.2.2:8000"; 
  // 127.0.0.1 pour web, 10.0.2.2 pour Android emulator

  static Future<bool> signup({
    required String email,
    required String password,
    required String fullName,
  }) async {
    
    final url = Uri.parse("${ApiConfig.authBaseUrl}/signup");
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
        "full_name": fullName,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Signup failed: ${response.body}");
    }
  }
}
