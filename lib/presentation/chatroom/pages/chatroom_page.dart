import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../theme/app_color.dart';

class ChatroomPage extends StatefulWidget {
  const ChatroomPage({super.key});

  @override
  State<ChatroomPage> createState() => _ChatroomPageState();
}

class _ChatroomPageState extends State<ChatroomPage> {
  TextEditingController messageController = TextEditingController();
  List<Map<String, dynamic>> messages = [];
  String currentUser = '';

  @override
  void initState() {
    super.initState();
    loadChatData();
  }

  Future<void> loadChatData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Get current user
    currentUser = prefs.getString('current_user') ?? 'Anonymous';

    // Load chat history
    List<String> storedMessages = prefs.getStringList('chat_messages') ?? [];

    setState(() {
      messages = storedMessages
          .map((msg) => jsonDecode(msg) as Map<String, dynamic>)
          .toList();
    });
  }

  Future<void> sendMessage() async {
    String text = messageController.text.trim();
    if (text.isEmpty) return;

    SharedPreferences prefs = await SharedPreferences.getInstance();

    Map<String, dynamic> newMessage = {
      'user': currentUser,
      'text': text,
      'timestamp': DateTime.now().toIso8601String(),
    };

    // Add to local list
    messages.add(newMessage);

    // Save to SharedPreferences
    List<String> encodedMessages =
    messages.map((m) => jsonEncode(m)).toList();
    await prefs.setStringList('chat_messages', encodedMessages);

    // Clear input & update UI
    messageController.clear();
    setState(() {});
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text("Chatroom"),
          centerTitle: true,
          backgroundColor: AppColor.green,
          foregroundColor: AppColor.white,
        ),
        body: Column(
          children: [
            Expanded(
              child: messages.isEmpty
                  ? const Center(
                child: Text(
                  "No messages yet",
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isCurrentUser = msg['user'] == currentUser;

                  return Align(
                    alignment: isCurrentUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isCurrentUser
                            ? AppColor.green
                            : AppColor.greyBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg['user'],
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            msg['text'],
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom message input
            Container(
              color: AppColor.lightBlue,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: "Type a message...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send),
                    color: AppColor.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
