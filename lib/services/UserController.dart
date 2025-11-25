import 'package:api_learning_app/services/ApiService.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final ApiService apiService = ApiService();

  var isLoading = false.obs;
  var user = [].obs;

  Future<void> loadUsers() async {
    try {
      isLoading.value = true;
      user.value = await apiService.fetchUsers();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
