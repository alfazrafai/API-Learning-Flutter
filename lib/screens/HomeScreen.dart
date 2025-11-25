import 'package:api_learning_app/controllers/AuthController.dart';
import 'package:api_learning_app/services/UserController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

/// user
/// email: eve.holt@reqres.in
///  password: cityslicka
///  r = pistol
///

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final auth = Get.find<AuthController>();
  final userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    userController.loadUsers();
    return Scaffold(
      appBar: AppBar(title: Text("User List")),
      body: Obx(() {
        if (userController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: userController.user.length,
          itemBuilder: (_, index) {
            var user = userController.user[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(user["avatar"]),
              ),
              title: Text("${user["first_name"]} ${user["last_name"]}"),
              subtitle: Text(user["email"]),
            );
          },
        );
      }),
    );
  }
}
