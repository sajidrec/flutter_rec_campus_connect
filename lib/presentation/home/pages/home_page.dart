import 'package:flutter/material.dart';
import 'package:flutter_rec_campus_connect/routes/app_routes.dart';
import 'package:flutter_rec_campus_connect/theme/app_color.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("REC Campus Connect"),
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildSectionButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.noticeBoard);
                        },
                        buttonName: "Notice Board",
                        btnIcon: Icons.article_rounded,
                      ),
                      _buildSectionButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.reviewBoard);
                        },
                        buttonName: "Review Board",
                        btnIcon: Icons.star,
                      ),

                      _buildSectionButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.chatRoom);
                        },
                        buttonName: "Chatroom",
                        btnIcon: Icons.chat_bubble,
                      ),

                      _buildSectionButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.myProfile);
                        },
                        buttonName: "My profile",
                        btnIcon: Icons.person,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  GestureDetector _buildSectionButton({
    required void Function() onTap,
    required String buttonName,
    required IconData btnIcon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: Get.width / 3,
            height: Get.width / 3,
            child: Card(
              surfaceTintColor: AppColor.green,
              color: AppColor.green,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      buttonName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColor.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(btnIcon, color: AppColor.white, size: 50),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
