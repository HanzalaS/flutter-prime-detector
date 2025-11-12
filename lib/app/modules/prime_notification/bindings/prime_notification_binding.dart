import 'package:get/get.dart';

import '../controllers/prime_notification_controller.dart';

class PrimeNotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrimeNotificationController>(
      () => PrimeNotificationController(),
    );
  }
}
