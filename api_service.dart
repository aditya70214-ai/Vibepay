// api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:3000/api"; // Server ka address

  // Login karne ka function
  static Future<void> loginUser(String phone) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/send-otp'),
      body: jsonEncode({'phone': phone}),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode == 200) {
      print("OTP sent successfully!");
    }
  }

  // Balance fetch karne ka function
  static Future<double> getBalance(String userId) async {
    final response = await http.get(Uri.parse('$baseUrl/wallet/balance/$userId'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['balance'];
    }
    return 0.0;
  }
}
