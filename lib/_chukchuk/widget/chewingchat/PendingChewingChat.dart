import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/chewingchat/ChewingChatCallScreen.dart';

class PendingChewingChat extends StatelessWidget {
  // 가상의 진행 중 츄잉챗 데이터
  final bool hasOngoingChat = true; // 진행 중 츄잉챗이 있을 경우
  final String menteeName = "김민준"; // 가상의 멘티 이름
  final String scheduledTime = "2025-02-22 (토) 14:00";

  const PendingChewingChat({super.key});

  @override
  Widget build(BuildContext context) {
    if (!hasOngoingChat) return const SizedBox.shrink(); // 진행 중이 없으면 숨김

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("진행 예정 츄잉챗",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900)),
          const SizedBox(height: 6),
          Text("멘티: $menteeName"),
          Text("일정: $scheduledTime"),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              // 츄잉챗 진행 화면으로 이동
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ChewingChatCallScreen()));
            },
            child: const Text("츄잉챗 참여하기"),
          ),
        ],
      ),
    );
  }
}
