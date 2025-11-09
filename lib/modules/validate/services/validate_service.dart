import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ValidateService extends GetxService {
  final String baseUrl = "https://api.mrzaivs.com/web";

  /// 🟢 Validate UIN + Mobile
  Future<Map<String, dynamic>> validateUIN(String uin, String mobile) async {
    final response = await http.post(
      Uri.parse("$baseUrl/validate"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'uin': uin, 'mobile': mobile}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to validate UIN: ${response.body}");
    }
  }

  /// 🟢 Verify OTP
  Future<Map<String, dynamic>> verifyOtp(String token, String otp) async {
    final response = await http.post(
      Uri.parse("$baseUrl/verify-otp"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'otp': otp}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to verify OTP: ${response.body}");
    }
  }
}
