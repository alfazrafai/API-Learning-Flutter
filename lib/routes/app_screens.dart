import 'package:api_learning_app/routes/app_routes.dart';
import 'package:api_learning_app/screens/HomeScreen.dart';
import 'package:api_learning_app/screens/SignUpScreen.dart';
import 'package:get/get.dart';

import '../screens/LoginScreen.dart';

class AppScreens {
  static final screens = [
    GetPage(name: AppRoutes.LOGIN, page: () => LoginScreen()),
    GetPage(name: AppRoutes.SIGN_UP, page: () => SignUpScreen()),
    GetPage(name: AppRoutes.HOME, page: () => Homescreen()),
  ];
}
