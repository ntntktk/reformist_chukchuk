// import 'package:flutter/material.dart';

// /// **📩 요청 섹션 위젯**
// class RequestsSection extends StatelessWidget {
//   RequestsSection({super.key});

//   final List<Map<String, String>> requests = [
//     {"title": "자원 공유, 잉여 자원이 있습니까? 🤔", "time": "2시간 전"},
//     {"title": "어린이의 🌱성장🌱을 도와요", "time": "4시간 전"},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: const Text("📩 미키 님에게 온 요청",
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//         ),
//         const SizedBox(height: 8),
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: requests.map((request) {
//               return Container(
//                 padding: const EdgeInsets.all(12),
//                 margin: const EdgeInsets.only(right: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(request["title"]!,
//                         style: const TextStyle(fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 4),
//                     Text(request["time"]!,
//                         style:
//                             const TextStyle(color: Colors.grey, fontSize: 12)),
//                   ],
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//       ],
//     );
//   }
// }
