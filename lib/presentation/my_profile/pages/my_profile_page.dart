import 'package:flutter/material.dart';

import '../../../theme/app_color.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});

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
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://avatars.githubusercontent.com/u/69637820?v=4",
                ),
              ),
              Text("sajidrec@gmail.com", textAlign: TextAlign.center),
              Text("MD. Sajid Hossain", textAlign: TextAlign.center),
              ElevatedButton(
                onPressed: () {},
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
