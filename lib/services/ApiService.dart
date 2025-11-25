import 'dart:async';
import 'dart:convert';

import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;

class ApiService extends GetxController {
  static const String BASE_URL = "https://reqres.in/api";
  static const String API_KEY = "reqres-free-v1";

  Map<String, String> get headers => {
    "Content-Type": "application/json",
    "x-api-key": API_KEY, // REQUIRED
  };

  // logging

  void logRequest(String method, String url, [dynamic body]) {
    print("--------------------- Request ---------------");
    print("Method: $method");
    print("Url: $url");
    print("Body: $body");
  }

  void logResponse(int statusCode, String body) {
    print("================== Response =============");
    print("Status code: $statusCode");
    print("Body:$body");
  }

  // Login

  Future<String> login(String email, String password) async {
    final url = "$BASE_URL/login";
    print("FINAL URL HITTING: ${Uri.parse(url)}");

    logRequest("POST", url, {"email": email, "password": password});

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode({"email": email, "password": password}),
    );

    logResponse(response.statusCode, response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body)["token"];
    } else {
      throw jsonDecode(response.body)["error"];
    }
  }

  Future<String> register(String email, String password) async {
    final url = "$BASE_URL/register";
    print("FINAL URL HITTING: ${Uri.parse(url)}");

    logRequest("POST", url, {"email": email, "password": password});

    final response = await http.post(
      Uri.parse(url),

      headers: headers,
      body: jsonEncode({"email": email, "password": password}),
    );

    logResponse(response.statusCode, response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body)["token"];
    } else {
      throw jsonDecode(response.body)["error"];
    }
  }

  Future<List<dynamic>> fetchUsers() async {
    final url = "$BASE_URL/users?page=1";

    logRequest("GET", url);

    final response = await http.get(Uri.parse(url));

    logResponse(response.statusCode, response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body)["data"];
    } else {
      throw "Failed to get users";
    }
  }
}
