import 'package:flutter/material.dart';
import 'dart:async';

class ChewingChatCallScreen extends StatefulWidget {
  const ChewingChatCallScreen({super.key});

  @override
  _ChewingChatCallScreenState createState() => _ChewingChatCallScreenState();
}

class _ChewingChatCallScreenState extends State<ChewingChatCallScreen> {
  bool isMuted = false;
  bool isSpeakerOn = false;
  int timeLeft = 600; // 10분 (600초)

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  /// ⏳ 츄잉챗 타이머 시작 (10분 카운트다운)
  void _startTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();
        _endChewingChat();
      }
    });
  }

  /// ⏹ 츄잉챗 종료 후 리뷰 화면으로 이동
  void _endChewingChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("츄잉챗 종료"),
        content: const Text("츄잉챗 시간이 종료되었습니다. 리뷰를 남겨주세요."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // 메인 화면으로 이동
              // TODO: 리뷰 화면으로 이동
            },
            child: const Text("확인"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("츄잉챗 진행 중"),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ⏳ 남은 시간 표시
            Text(
              "${(timeLeft ~/ 60).toString().padLeft(2, '0')}:${(timeLeft % 60).toString().padLeft(2, '0')}",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("멘티와 대화 중...",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 16),

            // 👥 멘토 & 멘티 프로필
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
                    const SizedBox(height: 6),
                    const Text("멘토"),
                  ],
                ),
                const SizedBox(width: 16),
                Column(
                  children: [
                    CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
                    const SizedBox(height: 6),
                    const Text("멘티"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 🎤 음소거 및 스피커 기능
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => setState(() => isMuted = !isMuted),
                  child: Column(
                    children: [
                      Icon(isMuted ? Icons.mic_off : Icons.mic, size: 32),
                      const SizedBox(height: 4),
                      Text(isMuted ? "음소거 해제" : "음소거"),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => isSpeakerOn = !isSpeakerOn),
                  child: Column(
                    children: [
                      Icon(isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                          size: 32),
                      const SizedBox(height: 4),
                      Text(isSpeakerOn ? "스피커 끄기" : "스피커"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 🚪 통화 종료 버튼
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: _endChewingChat,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: Text("통화 종료",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class ChewingChatCallScreen extends StatefulWidget {
//   @override
//   _ChewingChatCallScreenState createState() => _ChewingChatCallScreenState();
// }

// class _ChewingChatCallScreenState extends State<ChewingChatCallScreen> {
//   bool isMuted = false;
//   bool isSpeakerOn = false;
//   int timeLeft = 300; // 5분 남은 시간

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("츄잉챗 진행 중"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.close),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Text(
//               "${(timeLeft ~/ 60).toString().padLeft(2, '0')}:${(timeLeft % 60).toString().padLeft(2, '0')}",
//               style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             const Text("매칭된 유저와 대화 중...",
//                 style: TextStyle(fontSize: 14, color: Colors.grey)),
//             const SizedBox(height: 16),

//             // 유저 프로필
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
//                 const SizedBox(width: 16),
//                 CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
//               ],
//             ),
//             const SizedBox(height: 24),

//             // 음소거 및 스피커 버튼
//             Container(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               color: Colors.grey[200],
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   TextButton(
//                     onPressed: () => setState(() => isMuted = !isMuted),
//                     child: Text(isMuted ? "음소거 해제" : "음소거",
//                         style: const TextStyle(fontSize: 16)),
//                   ),
//                   TextButton(
//                     onPressed: () => setState(() => isSpeakerOn = !isSpeakerOn),
//                     child: Text(isSpeakerOn ? "스피커 끄기" : "스피커",
//                         style: const TextStyle(fontSize: 16)),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
