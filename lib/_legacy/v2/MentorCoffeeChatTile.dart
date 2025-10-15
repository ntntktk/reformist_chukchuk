// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/detail/CoffeeChatDetailScreen.dart';
// import 'package:lms_app/_chukchuk/page/request/RequestedCoffeeChatScreen.dart';
// import 'package:lms_app/utils/next_screen.dart';

// /// **📌 멘토용 커피챗 내역 위젯**
// class MentorCoffeeChatTile extends StatelessWidget {
//   final String menteeName;
//   final String duration;
//   final String date;
//   final bool isConfirmed; // ✅ 확정 여부
//   final VoidCallback onAcceptRequest; // ✅ 요청 수락 콜백
//   final VoidCallback onTimeChange; // ✅ 시간 변경 콜백

//   const MentorCoffeeChatTile({
//     super.key,
//     required this.menteeName,
//     required this.duration,
//     required this.date,
//     required this.isConfirmed,
//     required this.onAcceptRequest,
//     required this.onTimeChange,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.grey[100],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 🔹 상단 타이틀 영역 (수락 대기 & 더보기 버튼)
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color:
//                       isConfirmed ? Colors.grey.shade400 : Colors.grey.shade300,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 child: Text(
//                   isConfirmed ? "확정" : "수락 대기",
//                   style: const TextStyle(fontSize: 12, color: Colors.black),
//                 ),
//               ),
//               const Spacer(),
//               TextButton(
//                 onPressed: () {
//                   // ✅ 커피챗 상세 화면으로 이동
//                   NextScreen.iOS(context, RequestedCoffeeChatScreen());
//                 },
//                 child: const Text("더보기 >",
//                     style: TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),

//           // 🔹 멘티 정보
//           Text("$menteeName 멘티",
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 4),
//           Text("시간  $duration", style: const TextStyle(fontSize: 14)),
//           Text("일시  $date", style: const TextStyle(fontSize: 14)),
//           const SizedBox(height: 8),

//           // 🔹 **버튼 영역 (확정 여부에 따라 버튼 변경)**
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: isConfirmed ? onTimeChange : onAcceptRequest,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: isConfirmed ? Colors.black : Colors.white,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                     side: isConfirmed
//                         ? BorderSide.none
//                         : const BorderSide(color: Colors.black)),
//               ),
//               child: Text(
//                 isConfirmed ? "시간 변경하기" : "요청 수락",
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: isConfirmed ? Colors.white : Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // 🔹 **수락 대기 시 주의 메시지**
//           if (!isConfirmed) ...[
//             const SizedBox(height: 8),
//             Container(
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade500,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: const Text(
//                 "24시간 내 확정하지 않으면 요청이 취소됩니다",
//                 style: TextStyle(fontSize: 12, color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }

// // class CoffeeChatTile extends StatelessWidget {
// //   final String mentorName;
// //   final String duration;
// //   final String date;
// //   final bool isConfirmed;
// //   final VoidCallback onTimeChange;
// //   final VoidCallback onEditPreQuestions;

// //   const CoffeeChatTile({
// //     super.key,
// //     required this.mentorName,
// //     required this.duration,
// //     required this.date,
// //     required this.isConfirmed,
// //     required this.onTimeChange,
// //     required this.onEditPreQuestions,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.symmetric(vertical: 8),
// //       padding: const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         border: Border.all(color: Colors.grey.shade300),
// //         borderRadius: BorderRadius.circular(8),
// //         color: Colors.grey[100],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               if (!isConfirmed)
// //                 Container(
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey.shade300,
// //                     borderRadius: BorderRadius.circular(6),
// //                   ),
// //                   child: const Text("확정 대기",
// //                       style: TextStyle(fontSize: 12, color: Colors.black)),
// //                 ),
// //               const Spacer(),
// //               TextButton(
// //                 onPressed: () {
// //                   // ✅ 커피챗 상세 화면으로 이동
// //                   NextScreen.iOS(context, CoffeeChatDetailScreen());
// //                   ;
// //                 },
// //                 child: const Text("더보기 >",
// //                     style: TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //             ],
// //           ),
// //           Text(mentorName,
// //               style:
// //                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 4),
// //           Text("시간  $duration", style: const TextStyle(fontSize: 14)),
// //           Text("일시  $date", style: const TextStyle(fontSize: 14)),
// //           const SizedBox(height: 8),
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: onTimeChange,
// //                   child: const Text("시간 변경하기"),
// //                 ),
// //               ),
// //               const SizedBox(width: 8),
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: onEditPreQuestions,
// //                   child: const Text("사전 질문 수정하기"),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
