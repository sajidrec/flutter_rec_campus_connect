import 'package:flutter/material.dart';
import 'package:flutter_rec_campus_connect/routes/app_pages.dart';
import 'package:flutter_rec_campus_connect/routes/app_routes.dart';
import 'package:get/get.dart';

class RECCampusConnect extends StatelessWidget {
  const RECCampusConnect({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: AppPages.pages,
      initialRoute: AppRoutes.login,
    );
  }
}
