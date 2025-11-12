import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/services/api_service.dart';
import 'app/respositories/random_number_repository.dart';

void main() {
  final api = ApiService();
  api.init();

  Get.put<ApiService>(api, permanent: true);

  Get.put<RandomNumberRepository>(
    RandomNumberRepository(Get.find<ApiService>()),
    permanent: true,
  );

  runApp(
    GetMaterialApp(
      title: "Programming Challenge",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
