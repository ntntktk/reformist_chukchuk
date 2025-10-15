// // import 'package:chukchuk/model/MentorModel.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class PaymentSummarySection extends StatelessWidget {
//   final AsyncValue<MentorModel?> mentor;
//   final List<Map<String, dynamic>> dateTimes; // ✅ 날짜-시간 조합 (최대 3개)
//   final String duration; // ✅ 상담 시간 (ex. "30분")
//   final String price; // ✅ 가격 (ex. "19,900원")

//   const PaymentSummarySection({
//     super.key,
//     required this.mentor,
//     required this.dateTimes,
//     required this.duration,
//     required this.price,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return mentor.when(
//       data: (mentor) {
//         if (mentor == null) {
//           return const Center(child: Text("멘토 정보 없음"));
//         }
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// **멘토 정보 + 상담 시간 + 가격**
//             Text("${mentor.name} 멘토", style: pretendardTextTheme.bodyLarge
//                 // const TextStyle(
//                 //     fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // Text("${mentor.name} 멘토", style: pretendardTextTheme.bodyLarge
//                   //     // const TextStyle(
//                   //     //     fontSize: 16, fontWeight: FontWeight.bold),
//                   //     ),
//                   Text("$duration 분 커피챗",
//                       style: pretendardTextTheme.headlineMedium
//                       //  const TextStyle(
//                       //     fontSize: 16, fontWeight: FontWeight.bold),
//                       ),
//                   Text("$price 원", style: pretendardTextTheme.headlineMedium
//                       // const TextStyle(
//                       //     fontSize: 16, fontWeight: FontWeight.bold),
//                       )
//                 ],
//               ),
//             ),

//             /// **선택한 일정 목록 (최대 3개)**
//             Column(
//               children: List.generate(dateTimes.length, (index) {
//                 final entry = dateTimes[index];
//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 8),
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey[300]!),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "${index + 1}순위",
//                         style: pretendardTextTheme.labelLarge,
//                         // const TextStyle(
//                         //     fontSize: 14, fontWeight: FontWeight.bold),
//                       ),
//                       Text("${_formatDate(entry['date']!)} ${entry['time']!}",
//                           style: pretendardTextTheme.bodyLarge
//                           // const TextStyle(fontSize: 14),
//                           ),
//                     ],
//                   ),
//                 );
//               }),
//             ),
//           ],
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (e, _) => const Text("멘토 정보를 불러올 수 없습니다."),
//     );
//   }

//   /// **📌 날짜 포맷 변경 (YYYY-MM-DD → M월 D일)**
//   String _formatDate(String isoDate) {
//     DateTime date = DateTime.parse(isoDate);
//     return "${date.month}월 ${date.day}일";
//   }
// }

// // class PaymentSummarySection extends StatelessWidget {
// //   final AsyncValue<MentorModel?> mentor;
// //   final String date;
// //   final String time;
// //   final String price;

// //   const PaymentSummarySection({
// //     super.key,
// //     required this.mentor,
// //     required this.date,
// //     required this.time,
// //     required this.price,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return mentor.when(
// //       data: (mentor) {
// //         if (mentor == null) {
// //           return const PaymentSummaryTile(
// //               title: "멘토 정보 없음",
// //               date: "날짜 선택 안됨",
// //               duration: "시간 선택 안됨",
// //               price: 0);
// //         }
// //         return PaymentSummaryTile(
// //           title: "${mentor.name} 멘토 커피챗",
// //           date: date,
// //           duration: time,
// //           price: int.parse(price == "가격 없음" ? "0" : price),
// //         );
// //       },
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (e, _) => const Text("멘토 정보를 불러올 수 없습니다."),
// //     );
// //   }
// // }
