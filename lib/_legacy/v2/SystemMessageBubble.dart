// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/inbox/SystemMessageScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/model/message.dart';

// /// **📌 시스템 메시지 버블**
// class SystemMessageBubble extends StatelessWidget {
//   final MessageModel message;
//   const SystemMessageBubble({super.key, required this.message});

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.center,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 8),
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.grey[300],
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Text(
//           message.text,
//           textAlign: TextAlign.center,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
// }
