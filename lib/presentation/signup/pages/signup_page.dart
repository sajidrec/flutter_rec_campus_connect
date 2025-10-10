import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../theme/app_color.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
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

                    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                    if (!emailRegex.hasMatch(emailController.text.trim())) {
                      Get.snackbar('Error', 'Please enter a valid email',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    // Validate password
                    if (passwordController.text.trim().isEmpty) {
                      Get.snackbar('Error', 'Please enter password',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    if (passwordController.text.trim().length < 6) {
                      Get.snackbar('Error', 'Password must be at least 6 characters',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    SharedPreferences pref = await SharedPreferences.getInstance();

                    // Check if user already exists
                    String? existingEmail = pref.getString('user_email');
                    if (existingEmail != null) {
                      Get.snackbar('Error', 'User already exists. Please login.',
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    // Save user data
                    await pref.setString('user_email', emailController.text.trim());
                    await pref.setString('user_password', passwordController.text.trim());
                    await pref.setBool('is_logged_in', true);

                    Get.snackbar('Success', 'Account created successfully',
                        backgroundColor: Colors.green, colorText: Colors.white);

                    Get.back();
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