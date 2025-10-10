import 'package:flutter/material.dart';
import 'package:flutter_rec_campus_connect/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../theme/app_color.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                style: TextStyle(color: AppColor.white),
                controller: emailController,
                cursorColor: AppColor.white,
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: AppColor.white),
                  hintStyle: TextStyle(color: AppColor.white),
                  filled: true,
                  fillColor: AppColor.greyBlue,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                obscureText: true,
                style: TextStyle(color: AppColor.white),
                cursorColor: AppColor.white,
                decoration: InputDecoration(
                  labelText: "Password",
                  labelStyle: TextStyle(color: AppColor.white),
                  filled: true,
                  fillColor: AppColor.greyBlue,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    // Validate email
                    if (emailController.text.trim().isEmpty) {
                      Get.snackbar('Error', 'Please enter email',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    // Validate password
                    if (passwordController.text.trim().isEmpty) {
                      Get.snackbar('Error', 'Please enter password',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    SharedPreferences pref = await SharedPreferences.getInstance();

                    // Check if user exists
                    String? savedEmail = pref.getString('user_email');
                    String? savedPassword = pref.getString('user_password');

                    if (savedEmail == null) {
                      Get.snackbar('Error', 'No account found. Please sign up.',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    // Check credentials
                    if (emailController.text.trim() == savedEmail &&
                        passwordController.text.trim() == savedPassword) {
                      await pref.setBool('is_logged_in', true);

                      Get.snackbar('Success', 'Login successful',
                          backgroundColor: Colors.green, colorText: Colors.white);

                      Get.offAllNamed(AppRoutes.home);
                    } else {
                      Get.snackbar('Error', 'Invalid email or password',
                          backgroundColor: Colors.red, colorText: Colors.white);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.green,
                    foregroundColor: AppColor.white,
                  ),
                  child: Text("Login"),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed(AppRoutes.signup);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.green,
                    foregroundColor: AppColor.white,
                  ),
                  child: Text("Sign Up"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}