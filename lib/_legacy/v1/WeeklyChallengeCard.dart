// import 'package:flutter/material.dart';

// /// **🏆 위클리 챌린지 카드 위젯**
// class WeeklyChallengeCard extends StatelessWidget {
//   const WeeklyChallengeCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("🏆 위클리 긍정 챌린지",
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           const SizedBox(height: 4),
//           const Text("미션명: 환경을 지키는 텀블러 사용",
//               style: TextStyle(color: Colors.grey)),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               Expanded(
//                 child: LinearProgressIndicator(
//                   value: 7 / 10,
//                   backgroundColor: Colors.grey.shade200,
//                   valueColor: AlwaysStoppedAnimation(Colors.blue.shade300),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               const Text("7 / 10"),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
