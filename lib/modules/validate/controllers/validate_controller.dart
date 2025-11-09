// lib/controllers/validate_controller.dart
import 'package:get/get.dart';
import '../services/verification_service.dart';

class ValidateController extends GetxController {
  final VerificationService service = VerificationService();

  var isLoading = false.obs;
  var token = ''.obs;
  var resultToken = ''.obs;
  var applicationId = ''.obs;
  var message = ''.obs;

  // Step 1: Validate UIN
  Future<void> validateUin(String uin, String mobile) async {
    try {
      isLoading.value = true;
      final res = await service.validateUin(uin, mobile);
      token.value = res['token'] ?? '';
      message.value = "✅ Validation successful";
    } catch (e) {
      message.value = "❌ Error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  // Step 2: Send OTP
  Future<void> sendOtp() async {
    try {
      isLoading.value = true;
      final res = await service.sendOtp(token.value);
      message.value = res['message'] ?? "OTP sent";
    } catch (e) {
      message.value = "❌ Error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  // Step 3: Verify OTP
  Future<void> verifyOtp(String otp) async {
    try {
      isLoading.value = true;
      final res = await service.verifyOtp(token.value, otp);
      resultToken.value = res['resultToken'] ?? '';
      applicationId.value = res['applicationId'] ?? '';
      message.value = "✅ OTP verified";
    } catch (e) {
      message.value = "❌ Error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  // Step 4: Get Verification Result
  Future<void> getVerificationResult() async {
    try {
      isLoading.value = true;
      final res = await service.getVerificationResult(resultToken.value, applicationId.value);
      message.value = "📜 Result: ${res['certificate'] ?? 'No data'}";
    } catch (e) {
      message.value = "❌ Error: $e";
    } finally {
      isLoading.value = false;
    }
  }
}
