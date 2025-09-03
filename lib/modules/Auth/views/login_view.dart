import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/layout/app_main_layout.dart';
import 'package:pendaftaran_app/modules/Auth/controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final TextEditingController emailC = TextEditingController();
    final TextEditingController passC = TextEditingController();

    return AppMainLayout(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon/logo
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.purple.shade100,
                child: const Icon(
                  Icons.show_chart,
                  size: 50,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 20),

              // Judul
              const Text(
                "Welcome Back!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              // Input Email
              TextField(
	controller: emailC,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.email_outlined),
                  hintText: "Email",
                  border: OutlineInputBorder(
                    // borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Input Password
              TextField(
                controller: passC,
obscureText: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline),
                  hintText: "Password",
                  border: OutlineInputBorder(
                    // borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Tombol Login
              Obx(() => ElevatedButton(
                    onPressed: authController.isLoading.value
                        ? null
                        : () {
                            authController.login(
                                emailC.text.trim(), passC.text.trim());
                          },
                    child: authController.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Login"),
                  )),
              const SizedBox(height: 20),

              // Link Register
              GestureDetector(
                onTap: () {
                  // Navigasi ke Register Page
                  Get.toNamed('/register');
                },
                child: const Text(
                  "No account? Register",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
              const SizedBox(height: 10),

              // Link Forgot Password
              GestureDetector(
                onTap: () {
                  // Navigasi ke Forgot Password Page
                  Get.toNamed('/forgot-password');
                },
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
