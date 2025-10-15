// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/request/CoffeeChatRequestScreen.dart';
// import 'package:lms_app/_chukchuk/page/select/TimeSelectionScreen.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

// /// **📌 1:1 커피챗 요청 버튼 (이미지 스타일 반영)**
// class CCCoffeeChatButton extends StatelessWidget {
//   final String mentorId;
//   final String userId;

//   const CCCoffeeChatButton({
//     super.key,
//     required this.mentorId,
//     required this.userId,
//   });

//   @override
//   Widget build(BuildContext context) {
//     Logger().i("🔥 CoffeeChatButton: $mentorId, $userId");

//     return Container(
//       width: double.infinity, // 💡 전체 너비 사용
//       height: 50, // 💡 이미지 크기에 맞춰 높이 설정
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: const Color(0xFF2D4FFF), // 💡 이미지와 동일한 푸른색 버튼
//         borderRadius: BorderRadius.circular(8), // 💡 둥근 모서리 적용
//       ),
//       child: TextButton(
//         onPressed: () {
//           showBarModalBottomSheet(
//               context: context,
//               builder: (context) {
//                 return TimeSelectionScreen(
//                   mentorId: mentorId,
//                   userId: userId,
//                   // onNext: onNext,
//                 );
//               });
//           // NextScreen.iOS(
//           //   context,
//           //   CoffeeChatRequestScreen(
//           //     mentorId: mentorId,
//           //     userId: userId,
//           //   ),
//           // );
//         },
//         child: const Text(
//           "1:1 커피챗 요청하기",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 16, // 💡 텍스트 크기 조정
//             fontWeight: FontWeight.w500, // 💡 텍스트 강조
//           ),
//         ),
//       ),
//     );
//   }
// }

// // class CCCoffeeChatButton extends StatelessWidget {
// //   final String mentorId;
// //   final String userId;
// //   const CCCoffeeChatButton(
// //       {super.key, required this.mentorId, required this.userId});

// //   @override
// //   Widget build(BuildContext context) {
// //     Logger().i("🔥 CoffeeChatButton: $mentorId, $userId");
// //     return Container(
// //       height: 60 + 16.0,
// //       color: Colors.grey[700],
// //       padding: const EdgeInsets.all(16),
// //       child: Center(
// //         child: TextButton(
// //           onPressed: () {
// //             NextScreen.iOS(
// //                 context,
// //                 CoffeeChatRequestScreen(
// //                   mentorId: mentorId,
// //                   userId: userId,
// //                 ));
// //           },
// //           child: const Text(
// //             "1:1 커피챗 요청하기",
// //             style: TextStyle(color: Colors.white, fontSize: 16),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
