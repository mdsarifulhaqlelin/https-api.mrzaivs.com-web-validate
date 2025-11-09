import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/validate/controllers/verification_controller.dart';

class ValidateView extends StatelessWidget {
  final VerificationController controller = Get.put(VerificationController());

  ValidateView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Code Validation'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.bug_report),
            onPressed: controller.testWithSampleData,
            tooltip: 'Test with sample data',
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Information Card
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Icon(Icons.qr_code_scanner, size: 40, color: Colors.blue),
                    SizedBox(height: 10),
                    Text('UIN Validation',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text('Enter your UIN and mobile number for verification',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // UIN Input Field
            TextField(
              controller: controller.uinController,
              decoration: InputDecoration(
                labelText: 'Enter UIN',
                hintText: 'e.g., 1234',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.qr_code),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),

            // Mobile Number Input Field
            TextField(
              controller: controller.mobileController,
              decoration: InputDecoration(
                labelText: 'Enter Mobile Number',
                hintText: 'e.g., 01711',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 30),

            // Validate Button
            Obx(() => controller.isLoading.value
                ? Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 10),
                Text('Validating with API...',
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            )
                : ElevatedButton(
              onPressed: controller.validateUin,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 55),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: Text('Validate UIN',
                style: TextStyle(fontSize: 16),
              ),
            ),
            ),

            // Test Button
            SizedBox(height: 15),
            OutlinedButton(
              onPressed: controller.testWithSampleData,
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 45),
              ),
              child: Text('Test with Sample Data',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}