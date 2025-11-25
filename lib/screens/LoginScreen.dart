import 'package:api_learning_app/controllers/AuthController.dart';
import 'package:api_learning_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final auth = Get.find<AuthController>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen")),
      body: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(labelText: "Email"),
          ),
          SizedBox(height: 20),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(labelText: "Password"),
          ),
          SizedBox(height: 30),

          Obx(
            () => auth.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => auth.login(
                      emailController.text,
                      passwordController.text,
                    ),
                    child: Text("Login"),
                  ),
          ),

          SizedBox(height: 20),

          TextButton(
            onPressed: () => Get.toNamed(AppRoutes.SIGN_UP),
            child: Text("Go To SignUp"),
          ),
        ],
      ),
    );
  }
}
