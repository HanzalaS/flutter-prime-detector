import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/prime_notification/bindings/prime_notification_binding.dart';
import '../modules/prime_notification/views/prime_notification_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PRIME_NOTIFICATION,
      page: () => const PrimeNotificationView(),
      binding: PrimeNotificationBinding(),
    ),
  ];
}
