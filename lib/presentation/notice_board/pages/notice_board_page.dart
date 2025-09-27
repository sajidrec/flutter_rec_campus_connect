import 'package:flutter/material.dart';
import 'package:flutter_rec_campus_connect/theme/app_color.dart';

class NoticeBoardPage extends StatelessWidget {
  const NoticeBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Notice Board"),
          centerTitle: true,
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
        ),
        body: ListView.separated(
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) => Card(
            color: AppColor.greyBlue,
            surfaceTintColor: AppColor.green,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              title: Text(
                "Title",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColor.white),
              ),
              subtitle: Text(
                "description",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColor.white),
              ),
            ),
          ),
          separatorBuilder: (context, index) => SizedBox(height: 5),
          itemCount: 5,
        ),
      ),
    );
  }
}
