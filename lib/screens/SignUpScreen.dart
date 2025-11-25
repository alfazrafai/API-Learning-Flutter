import 'package:api_learning_app/controllers/AuthController.dart';
import 'package:api_learning_app/routes/app_routes.dart';
import 'package:api_learning_app/routes/app_screens.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final auth = Get.find<AuthController>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SingUp")),
      body: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(labelText: "Email"),
          ),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(labelText: "Password"),
          ),
          SizedBox(height: 30),

          Obx(
            () => auth.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => auth.register(
                      emailController.text,
                      passwordController.text,
                    ),
                    child: Text("Signup"),
                  ),
          ),

          SizedBox(height: 30),
          TextButton(
            onPressed: () => Get.toNamed(AppRoutes.SIGN_UP),
            child: Text("Go To Login"),
          ),
        ],
      ),
    );
  }
}
