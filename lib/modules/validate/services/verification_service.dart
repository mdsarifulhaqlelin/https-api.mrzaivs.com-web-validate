// lib/services/verification_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class VerificationService {
  final String baseUrl = "https://api.mrzaivs.com/web"; // আপনার original API

  // 1️⃣ Validate UIN + Mobile
  Future<Map<String, dynamic>> validateUin(String uin, String mobile) async {
    final response = await http.post(
      Uri.parse("$baseUrl/validate"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"uin": uin, "mobile": mobile}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Validation failed: ${response.statusCode} ${response.body}");
    }
  }

  // 2️⃣ Send OTP
  Future<Map<String, dynamic>> sendOtp(String token) async {
    final response = await http.post(
      Uri.parse("$baseUrl/send-otp"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Send OTP failed: ${response.statusCode} ${response.body}");
    }
  }

  // 3️⃣ Verify OTP
  Future<Map<String, dynamic>> verifyOtp(String token, String otp) async {
    final response = await http.post(
      Uri.parse("$baseUrl/verify-otp"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      body: jsonEncode({"otp": otp}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("OTP verification failed: ${response.statusCode} ${response.body}");
    }
  }

  // 4️⃣ Get Verification Result
  Future<Map<String, dynamic>> getVerificationResult(String resultToken, String applicationId) async {
    final response = await http.post(
      Uri.parse("$baseUrl/get-verification-result"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $resultToken"
      },
      body: jsonEncode({"applicationId": applicationId}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Get result failed: ${response.statusCode} ${response.body}");
    }
  }
}
