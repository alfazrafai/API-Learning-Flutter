import 'package:api_learning_app/routes/app_routes.dart';
import 'package:api_learning_app/services/ApiService.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final ApiService apiService = ApiService();

  var isLoading = false.obs;
  var token = "".obs;

  @override
  void onInit() {
    super.onInit();
    autoLogin();
  }

  // login
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final fetchedToken = await apiService.login(email, password);
      token.value = fetchedToken;

      final pref = await SharedPreferences.getInstance();
      pref.setString("token", fetchedToken);

      Get.offNamed(AppRoutes.HOME);
    } catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // register

  Future<void> register(String email, String password) async {
    try {
      isLoading.value = true;
      final fetchedToken = await apiService.register(email, password);
      token.value = fetchedToken;
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("token", fetchedToken);

      Get.offAllNamed(AppRoutes.HOME);
    } catch (e) {
      Get.snackbar("Registration Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> autoLogin() async {
    final pref = await SharedPreferences.getInstance();
    final savedToken = pref.getString("token");

    if (savedToken != null) {
      token.value = savedToken;
      Get.offNamed(AppRoutes.HOME);
    }
  }

  Future<void> logOut() async {
    final pref = await SharedPreferences.getInstance();
    pref.remove("token");
    token.value = "";
    Get.offNamed(AppRoutes.LOGIN);
  }
}
