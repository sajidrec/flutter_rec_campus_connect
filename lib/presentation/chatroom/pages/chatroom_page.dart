import 'package:flutter/material.dart';

import '../../../theme/app_color.dart';

class ChatroomPage extends StatelessWidget {
  const ChatroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Text("Chatroom"),
          centerTitle: true,
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Chip(
                  backgroundColor: AppColor.greyBlue,

                  label: ListTile(
                    title: Text(
                      "username",
                      style: TextStyle(
                        color: AppColor.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "msg",
                      style: TextStyle(color: AppColor.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        bottomSheet: Container(
          color: AppColor.lightBlue,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: TextField()),
                IconButton(onPressed: () {}, icon: Icon(Icons.send)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
