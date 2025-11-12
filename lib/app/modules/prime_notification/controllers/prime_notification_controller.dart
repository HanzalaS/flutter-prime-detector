import 'package:get/get.dart';

class PrimeNotificationController extends GetxController {
  final primeNumber = 0.obs;
  final timeElapsed = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Get parameters passed from the previous screen
    if (Get.arguments != null) {
      primeNumber.value = Get.arguments['primeNumber'] ?? 0;
      timeElapsed.value = Get.arguments['timeElapsed'] ?? '';
    }
  }

  void closeNotification() {
    Get.back();
  }
}
