import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/chewingchat/ChewingChatMatch.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/chewingchat/ChewingChatScreen.dart';
import 'package:lms_app/_chukchuk/widget/chewingchat/ChewingChatMessageInbox.dart';
import 'package:lms_app/_chukchuk/widget/chewingchat/PendingChewingChat.dart';

class ChewingChatScreen extends StatelessWidget {
  const ChewingChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("츄잉챗")),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ChewingChatMatch(), // 📌 츄잉챗 매칭 UI
            SizedBox(height: 20),

            PendingChewingChat(), // 📌 진행 중인 츄잉챗 확인 UI
            SizedBox(height: 20),
            ChewingChatMessageInbox(), // 📌 츄잉챗 메시지함 UI
          ],
        ),
      ),
    );
  }
}
