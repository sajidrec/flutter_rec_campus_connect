import 'package:flutter/material.dart';

import '../../../theme/app_color.dart';

class ReviewBoardPage extends StatelessWidget {
  const ReviewBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Review board"),
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
          centerTitle: true,
        ),
        body: ListView.separated(
          itemBuilder: (context, index) => Card(
            color: AppColor.greyBlue,
            surfaceTintColor: AppColor.green,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              title: Image.network(
                "https://avatars.githubusercontent.com/u/69637820?v=4",
                width: 100,
                height: 100,
                loadingBuilder: (context, child, loadingProgress) =>
                    loadingProgress == null
                    ? child
                    : Center(
                        child: CircularProgressIndicator(color: AppColor.white),
                      ),
                errorBuilder: (context, error, stackTrace) => Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: AppColor.red),
                    Text(
                      "Error loading image",
                      style: TextStyle(color: AppColor.white),
                    ),
                    Icon(Icons.error_outline, color: AppColor.red),
                  ],
                ),
              ),
              subtitle: Column(
                children: [
                  const SizedBox(height: 10),
                  Text("Name", style: TextStyle(color: AppColor.white)),
                  Text("Dept", style: TextStyle(color: AppColor.white)),
                  Text("reviews", style: TextStyle(color: AppColor.white)),
                ],
              ),
            ),
          ),
          separatorBuilder: (context, index) => SizedBox(height: 5),
          itemCount: 3,
        ),
      ),
    );
  }
}
