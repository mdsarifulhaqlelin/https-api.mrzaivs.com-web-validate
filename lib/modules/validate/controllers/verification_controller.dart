import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../app/data/models/validate_response.dart';


class VerificationController extends GetxController {
  TextEditingController uinController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  var isLoading = false.obs;
  var validateResponse = ValidateResponse().obs;

  // UIN validate মেথড - Postman এর মতোই exact implementation
  Future<void> validateUin() async {
    try {
      if (uinController.text.isEmpty || mobileController.text.isEmpty) {
        Get.snackbar('Error', 'Please fill all fields');
        return;
      }

      isLoading.value = true;

      // Postman এর মতো exact same request
      final response = await http.post(
        Uri.parse('https://api.mrzaivs.com/web/validate'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'Flutter-App',
        },
        body: json.encode({
          "uin": uinController.text.trim(),
          "mobile": mobileController.text.trim(),
          "un": "" // Postman এ দেখছি empty string
        }),
      );

      debugPrint('API URL: https://api.mrzalvs.com/web/validate');
      debugPrint('Request Body: ${json.encode({
        "uin": uinController.text.trim(),
        "mobile": mobileController.text.trim(),
        "un": ""
      })}');
      debugPrint('Response Status: ${response.statusCode}');
      debugPrint('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);
        validateResponse.value = ValidateResponse.fromJson(responseData);

        if (validateResponse.value.success == true) {
          Get.snackbar(
              'Success',
              '${validateResponse.value.message}',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: Duration(seconds: 3)
          );

          // Success হলে next screen এ navigate
          if (validateResponse.value.token != null) {
            Get.to(() => OtpVerificationScreen(
              token: validateResponse.value.token!,
              applicationId: validateResponse.value.applicationId ?? 'N/A',
            ));
          }
        } else {
          Get.snackbar(
              'Error',
              validateResponse.value.message ?? "Validation failed",
              backgroundColor: Colors.red,
              colorText: Colors.white
          );
        }
      } else if (response.statusCode == 400) {
        Get.snackbar('Error', 'Bad Request - Check your input data');
      } else if (response.statusCode == 401) {
        Get.snackbar('Error', 'Unauthorized - API access issue');
      } else if (response.statusCode == 404) {
        Get.snackbar('Error', 'API endpoint not found');
      } else if (response.statusCode == 500) {
        Get.snackbar('Error', 'Server error - Please try again later');
      } else {
        Get.snackbar('Error', 'HTTP Error ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Exception: $e');
      Get.snackbar(
          'Network Error',
          'Please check your internet connection: $e',
          backgroundColor: Colors.orange,
          colorText: Colors.white
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Test with sample data from Postman
  void testWithSampleData() {
    uinController.text = "908589";
    mobileController.text = "01711347754";
    validateUin();
  }
}

// OTP Verification Screen
class OtpVerificationScreen extends StatelessWidget {
  final String token;
  final String applicationId;

  const OtpVerificationScreen({
    Key? key,
    required this.token,
    required this.applicationId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verification Successful'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('✅ Validation Successful!',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green
                        )
                    ),
                    SizedBox(height: 10),
                    Text('Your UIN has been successfully validated.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('API Response Details:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                    ),
                    SizedBox(height: 10),
                    _buildDetailRow('Token:', token),
                    _buildDetailRow('Application ID:', applicationId),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                },
                child: Text('Back to Validation'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value,
              style: TextStyle(fontFamily: 'Monospace', fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}