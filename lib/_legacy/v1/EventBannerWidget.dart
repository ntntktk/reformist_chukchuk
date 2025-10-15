// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';

// class CCEventBannerWidget extends StatelessWidget {
//   const CCEventBannerWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Container(
//         width: double.infinity,
//         height: 130,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.brown.shade600, Colors.orange.shade400],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.brown.shade300.withOpacity(0.4),
//               blurRadius: 6,
//               spreadRadius: 2,
//               offset: const Offset(2, 4),
//             ),
//           ],
//         ),
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Positioned(
//               left: 20,
//               child: Text(
//                 "🎉 신규 가입 이벤트!",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//             Positioned(
//               left: 20,
//               top: 40,
//               child: Text(
//                 "☕ 첫 커피챗 10% 할인 🎁",
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             Positioned(
//               right: 20,
//               child: ElevatedButton(
//                 onPressed: () {
//                   // 이벤트 클릭 시 액션 (예: 상세보기 페이지 이동)
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.white,
//                   foregroundColor: Colors.brown.shade700,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: const Text("혜택 받기"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // class CCEventBannerWidget extends StatelessWidget {
// //   const CCEventBannerWidget({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Container(
// //         width: double.infinity,
// //         height: 120,
// //         decoration: BoxDecoration(
// //           color: Colors.orange,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: const Center(
// //           child: Text("🎉 신규 가입 이벤트! 첫 상담 10% 할인",
// //               style: TextStyle(
// //                   fontSize: 18,
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.bold)),
// //         ),
// //       ),
// //     );
// //   }
// // }
