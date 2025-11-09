import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/validate/controllers/verification_controller.dart';

class VerificationView extends StatelessWidget {
  final VerificationController controller = Get.find<VerificationController>();

  VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verification'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Verification View'),
            Obx(() => Text('Token: ${controller.validateResponse.value.token ?? 'N/A'}')),
            Obx(() => Text('Application ID: ${controller.validateResponse.value.applicationId ?? 'N/A'}')),
            ElevatedButton(
              onPressed: () {
                // OTP functionality here
              },
              child: Text('Send OTP'),
            ),
          ],
        ),
      ),
    );
  }
}