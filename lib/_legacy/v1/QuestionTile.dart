// import 'package:flutter/material.dart';

// /// **자주 묻는 질문 개별 항목 (FAQ)**
// class QuestionTile extends StatelessWidget {
//   final String question;

//   const QuestionTile({super.key, required this.question});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200], // 배경 색상
//         borderRadius: BorderRadius.circular(8), // 둥근 모서리
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Text(
//               question,
//               style: const TextStyle(fontSize: 14, color: Colors.black87),
//               overflow: TextOverflow.ellipsis, // 너무 길 경우 생략(...)
//             ),
//           ),
//           const Icon(Icons.arrow_forward_ios,
//               size: 14, color: Colors.grey), // 화살표 아이콘
//         ],
//       ),
//     );
//   }
// }
