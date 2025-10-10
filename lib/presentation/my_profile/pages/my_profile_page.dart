import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../routes/app_routes.dart';
import '../../../theme/app_color.dart';

class MyProfilePage extends StatefulWidget {
  const MyProfilePage({super.key});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      userEmail = pref.getString('user_email') ?? 'No email';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Profile"),
          centerTitle: true,
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
        ),
        body: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 10),
              // CircleAvatar(
              //   radius: 50,
              //   backgroundImage: NetworkImage(
              //     "https://avatars.githubusercontent.com/u/69637820?v=4",
              //   ),
              // ),
              const SizedBox(height: 10),
              Text(userEmail, textAlign: TextAlign.center),
              // Text("MD. Sajid Hossain", textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  SharedPreferences pref = await SharedPreferences.getInstance();
                  await pref.setBool('is_logged_in', false);

                  Get.snackbar('Success', 'Logged out successfully',
                      backgroundColor: Colors.green, colorText: Colors.white);

                  Get.offAllNamed(AppRoutes.login);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.greyBlue,
                  foregroundColor: AppColor.white,
                ),
                child: Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}