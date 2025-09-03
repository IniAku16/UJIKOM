// import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart'; // ⬅️ penting untuk TextEditingController

class AuthController extends GetxController {
  // http://0.0.0.0:8000/api isi ipv 4 address anda
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://127.0.0.1:8000/api"));

  var isLoading = false.obs;
  var token = "".obs;

  // 🔹 tambahkan ini
  var email = "".obs;
  final emailC = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _loadSavedEmail();
  }

  Future<void> login(String emailInput, String password) async {
    isLoading.value = true;
    try {
      final response = await _dio.post(
        "/login",
        data: {"email": emailInput, "password": password},
      );

      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        token.value = response.data["token"];
        email.value = response.data['user']['email'];
        emailC.text = email.value;
        await prefs.setString("token", token.value);
        await prefs.setString("email", email.value);

        Get.offAllNamed("/students"); // langsung ke profile
      }
    } catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString("email");
    if (savedEmail != null) {
      email.value = savedEmail;
      emailC.text = savedEmail;
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedToken = prefs.getString("token") ?? "";

      await _dio.post(
        "/logout",
        options: Options(headers: {"Authorization": "Bearer $savedToken"}),
      );

      await prefs.remove("token");
      await prefs.remove("email");
      token.value = "";
      email.value = "";
      emailC.clear();

      Get.offAllNamed("/login");
    } catch (e) {
      Get.snackbar("Logout Failed", e.toString());
    }
  }
}
