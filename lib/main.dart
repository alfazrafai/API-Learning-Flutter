import 'package:api_learning_app/routes/app_routes.dart';
import 'package:api_learning_app/routes/app_screens.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/AuthController.dart';

void main() {
  Get.put(AuthController());
  runApp(APIApp());
}

class APIApp extends StatelessWidget {
  const APIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.LOGIN,
      getPages: AppScreens.screens,
    );
  }
}
