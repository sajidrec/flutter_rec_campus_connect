import 'dart:convert';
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

  Future<void> _signUp() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // Email validation
    if (email.isEmpty) {
      Get.snackbar('Error', 'Please enter email',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      Get.snackbar('Error', 'Please enter a valid email',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    // Password validation
    if (password.isEmpty) {
      Get.snackbar('Error', 'Please enter password',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (password.length < 6) {
      Get.snackbar('Error', 'Password must be at least 6 characters',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Retrieve existing users (stored as JSON string list)
    List<String> users = prefs.getStringList('users') ?? [];

    // Convert JSON strings back to maps
    List<Map<String, dynamic>> userList =
    users.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    // Check if email already exists
    bool emailExists = userList.any((user) => user['email'] == email);

    if (emailExists) {
      Get.snackbar('Error', 'This email is already registered. Please login.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    // Save new user
    Map<String, dynamic> newUser = {'email': email, 'password': password};
    userList.add(newUser);

    // Save updated user list
    List<String> encodedUsers =
    userList.map((user) => jsonEncode(user)).toList();
    await prefs.setStringList('users', encodedUsers);

    // Mark user as logged in
    await prefs.setBool('is_logged_in', true);
    await prefs.setString('current_user', email);

    Get.snackbar('Success', 'Account created successfully',
        backgroundColor: Colors.green, colorText: Colors.white);

    Get.back();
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
                  onPressed: _signUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.green,
                    foregroundColor: AppColor.white,
                  ),
                  child: const Text("Sign Up"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
