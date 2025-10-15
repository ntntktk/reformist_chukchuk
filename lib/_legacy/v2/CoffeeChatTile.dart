// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/widget/history/PastCoffeeChatSection.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class CoffeeChatTile extends ConsumerWidget {
//   final String mentorName;
//   final String date;
//   final String duration;
//   final bool isUpcoming;
//   final bool showPendingTag; // ✅ 확정 대기 태그 추가

//   const CoffeeChatTile({
//     super.key,
//     required this.mentorName,
//     required this.date,
//     required this.duration,
//     required this.isUpcoming,
//     this.showPendingTag = false,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 4),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                   child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// **📌 상단 (확정 대기 태그 & 더보기 버튼)**
//                   Row(
//                     children: [
//                       if (showPendingTag)
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(
//                             color: themeRef.gray100,
//                             // Colors.blue.shade100,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Text(
//                             "확정 대기",
//                             style: pretendardTextTheme.labelSmall?.copyWith(
//                                 fontSize: 11, color: themeRef.primaryColor),
//                             // TextStyle(
//                             //   fontSize: 12,
//                             //   color: Colors.blue,
//                             // ),
//                           ),
//                         ),
//                       // const Spacer(),
//                     ],
//                   ),
//                   const SizedBox(height: 8),

//                   /// **📌 멘토 정보**
//                   Text("$mentorName 멘토",
//                       style: const TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 4),
//                   _buildDetailRow("일시", date),
//                   const SizedBox(height: 4),
//                   _buildDetailRow("시간", duration),
//                 ],
//               )),
//               TextButton(
//                 onPressed: () {},
//                 child: Text("더보기 >",
//                     style: pretendardTextTheme.labelSmall
//                         ?.copyWith(fontSize: 12, color: Color(0xffB1B4B7))
//                     // TextStyle(fontSize: 14),
//                     ),
//               ),
//             ],
//           ),
//           // 👇 새로 추가된 하단 버튼 영역
//           if (!isUpcoming)
//             PastChatActionBar(
//               onWriteReview: () {
//                 // 리뷰 작성으로 이동
//               },
//               onConfirmPurchase: () {
//                 // 구매 확정 로직
//               },
//             ),
//         ],
//       ),
//     );
//   }

//   /// **✅ 일정 정보 Row 위젯**
//   Widget _buildDetailRow(String label, String value) {
//     return Row(
//       children: [
//         Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
//         const SizedBox(width: 8),
//         Text(value, style: const TextStyle(fontSize: 14)),
//       ],
//     );
//   }
// }

// /// **커피챗 내역을 표시하는 위젯**
// /// **📌 커피챗 내역을 표시하는 위젯**
// /// **✅ 커피챗 내역을 표시하는 타일 위젯**
// // class CoffeeChatTile extends ConsumerWidget {
// //   final String mentorName;
// //   final String date; // ✅ timestamptz 문자열 (예: "2025-03-17 00:17:40+00")
// //   final String duration;
// //   final bool isUpcoming;
// //   final VoidCallback? onEnter;

// //   const CoffeeChatTile({
// //     super.key,
// //     required this.mentorName,
// //     required this.date, // ✅ timestamptz 문자열 그대로 받음
// //     required this.duration,
// //     required this.isUpcoming,
// //     this.onEnter,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final themeRef = ref.watch(themeProvider);
// //     final dateTime = _parseTimestamp(date); // ✅ timestamptz 변환

// //     return Container(
// //       margin: const EdgeInsets.symmetric(vertical: 8),
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: Colors.grey.shade300),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           /// **📌 상단 멘토 정보**
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Text(
// //                 "$mentorName 멘토",
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               TextButton(
// //                 onPressed: () {},
// //                 child: const Text("더보기 >", style: TextStyle(fontSize: 14)),
// //               ),
// //             ],
// //           ),

// //           const SizedBox(height: 12),

// //           /// **📌 일정 정보**
// //           _buildDetailRow("일시", _formatDate(dateTime)), // ✅ 변환된 `DateTime` 적용
// //           const SizedBox(height: 4),
// //           _buildDetailRow("시간", duration),

// //           const SizedBox(height: 16),

// //           /// **📌 커피챗 입장 버튼**
// //           SizedBox(
// //             width: double.infinity,
// //             child: ElevatedButton(
// //               onPressed: isUpcoming ? onEnter : null,
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: themeRef.primaryColor,
// //                 shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8)),
// //               ),
// //               child: const Text("커피챗 입장",
// //                   style: TextStyle(fontSize: 16, color: Colors.white)),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **✅ 일정 정보 Row 위젯**
// //   Widget _buildDetailRow(String label, String value) {
// //     return Row(
// //       children: [
// //         Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
// //         const SizedBox(width: 8),
// //         Text(value, style: const TextStyle(fontSize: 14)),
// //       ],
// //     );
// //   }

// //   /// **📌 `timestamptz` 문자열을 `DateTime` 객체로 변환**
// //   DateTime _parseTimestamp(String timestamp) {
// //     return DateTime.parse(timestamp).toLocal(); // ✅ UTC → 로컬 시간 변환
// //   }

// //   /// **📌 `DateTime`을 `2025년 3월 17일 09:17` 형식으로 변환**
// //   String _formatDate(DateTime dateTime) {
// //     return DateFormat("yyyy년 M월 d일 HH:mm").format(dateTime);
// //   }
// // }

// /// **✅ 커피챗 내역을 표시하는 타일 위젯**
// // class CoffeeChatTile extends ConsumerWidget {
// //   final String mentorName;
// //   final String date;
// //   final String duration;
// //   final bool isUpcoming; // ✅ 입장 가능 여부
// //   final VoidCallback? onEnter; // ✅ 입장 버튼 클릭 시 호출

// //   const CoffeeChatTile({
// //     super.key,
// //     required this.mentorName,
// //     required this.date,
// //     required this.duration,
// //     required this.isUpcoming,
// //     this.onEnter,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final themeRef = ref.watch(themeProvider);
// //     return Container(
// //       margin: const EdgeInsets.symmetric(vertical: 8),
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: Colors.grey.shade300),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           /// **📌 상단 멘토 정보**
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Text(
// //                 "$mentorName 멘토",
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               TextButton(
// //                 onPressed: () {},
// //                 child: const Text("더보기 >", style: TextStyle(fontSize: 14)),
// //               ),
// //             ],
// //           ),

// //           const SizedBox(height: 12),

// //           /// **📌 일정 정보**
// //           _buildDetailRow("일시", date),
// //           const SizedBox(height: 4),
// //           _buildDetailRow("시간", duration),

// //           const SizedBox(height: 16),

// //           /// **📌 커피챗 입장 버튼**
// //           SizedBox(
// //             width: double.infinity,
// //             child: ElevatedButton(
// //               onPressed: isUpcoming ? onEnter : null,
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: themeRef.primaryColor,
// //                 //  Colors.blue,
// //                 shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8)),
// //               ),
// //               child: const Text("커피챗 입장",
// //                   style: TextStyle(fontSize: 16, color: Colors.white)),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **✅ 일정 정보 Row 위젯**
// //   Widget _buildDetailRow(String label, String value) {
// //     return Row(
// //       children: [
// //         Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
// //         const SizedBox(width: 8),
// //         Text(value, style: const TextStyle(fontSize: 14)),
// //       ],
// //     );
// //   }
// // }

// // class CoffeeChatTile extends StatelessWidget {
// //   final String mentorId;
// //   final String mentorName;
// //   final String duration;
// //   final String date;
// //   final bool isConfirmed;
// //   final bool isUpcoming; // ✅ 추가: 입장 가능 여부
// //   final VoidCallback onTimeChange;
// //   final VoidCallback onEditPreQuestions;
// //   final VoidCallback? onEnter; // ✅ 추가: 입장 버튼 클릭 시 호출

// //   const CoffeeChatTile({
// //     super.key,
// //     required this.mentorId,
// //     required this.mentorName,
// //     required this.duration,
// //     required this.date,
// //     required this.isConfirmed,
// //     required this.isUpcoming, // ✅ 추가
// //     required this.onTimeChange,
// //     required this.onEditPreQuestions,
// //     this.onEnter, // ✅ 추가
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
// //           // 🔹 상단 타이틀 영역 (확정 대기 표시 & 더보기 버튼)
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
// //                   NotificationService()
// //                       .scheduleMentoringReminder(DateTime.parse(date)
// //                           // sessionTime
// //                           );
// //                 },
// //                 child: const Text("스케줄 알림",
// //                     style: TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //               TextButton(
// //                 onPressed: () {
// //                   // ✅ 커피챗 상세 화면으로 이동
// //                   NextScreen.iOS(
// //                       context,
// //                       CoffeeChatDetailScreen(
// //                         mentorId: mentorId,
// //                       ));
// //                 },
// //                 child: const Text("더보기 >",
// //                     style: TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //             ],
// //           ),

// //           // 🔹 멘토 정보
// //           Text(mentorName,
// //               style:
// //                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 4),
// //           Text("시간  $duration", style: const TextStyle(fontSize: 14)),
// //           Text("일시  $date", style: const TextStyle(fontSize: 14)),
// //           const SizedBox(height: 8),

// //           // 🔹 **버튼 영역 (입장 가능 여부에 따라 버튼 변경)**
// //           if (isUpcoming)
// //             // ✅ 임박한 커피챗일 경우 `입장하기` 버튼 표시
// //             SizedBox(
// //               width: double.infinity,
// //               child: ElevatedButton(
// //                 onPressed: onEnter,
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.black,
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(8)),
// //                 ),
// //                 child: const Text("입장하기",
// //                     style: TextStyle(fontSize: 16, color: Colors.white)),
// //               ),
// //             )
// //           else
// //             // ✅ 일반 커피챗일 경우 기존 버튼 유지
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: OutlinedButton(
// //                     onPressed: onTimeChange,
// //                     child: const Text("시간 변경하기"),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 8),
// //                 Expanded(
// //                   child: OutlinedButton(
// //                     onPressed: onEditPreQuestions,
// //                     child: const Text("사전 질문 수정하기"),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //         ],
// //       ),
// //     );
// //   }
// // }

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
