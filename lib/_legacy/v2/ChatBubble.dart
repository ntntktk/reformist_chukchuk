// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/supabase/model/message.dart';

// /// **📌 채팅 버블 (일반 메시지)**
// class ChatBubble extends StatelessWidget {
//   final MessageModel message;
//   const ChatBubble({super.key, required this.message});

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: message.isMine ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 4),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: message.isMine ? Colors.grey[700] : Colors.grey[300],
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Text(
//           message.text,
//           style: TextStyle(
//             fontSize: 14,
//             color: message.isMine ? Colors.white : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }
