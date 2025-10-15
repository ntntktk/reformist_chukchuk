// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/inbox/SystemMessageScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/widget/detail/MentorInfoCard.dart';
// import 'package:lms_app/_chukchuk/widget/detail/QuestionEditor.dart';
// import 'package:lms_app/utils/next_screen.dart';
// // import 'mentor_info_card.dart';
// // import 'question_editor.dart';

// class CoffeeChatDetailScreen extends ConsumerWidget {
//   final String mentorId;

//   const CoffeeChatDetailScreen({super.key, required this.mentorId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mentorAsyncValue = ref.watch(mentorProfileProvider(mentorId));

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("커피챗 상세"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: mentorAsyncValue.when(
//           data: (mentor) {
//             return SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// ✅ 멘토 정보 카드
//                   MentorInfoCard(
//                     mentorName: mentor?.name ?? '', // 🔥 실제 멘토 이름
//                     company: mentor?.company ?? '', // 🔥 실제 회사명
//                     position: mentor?.jobTitle ?? '', // 🔥 실제 직책
//                     duration: mentor?.experience ?? 0, // 🔥 실제 경력
//                     date: "2025년 2월 20일 18:00", // TODO: 실제 커피챗 예약 시간 연결
//                   ),
//                   const SizedBox(height: 16),

//                   /// ✅ 버튼: 시간 변경
//                   ElevatedButton(
//                     onPressed: () {
//                       // TODO: 시간 변경 로직 추가
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey[400],
//                       minimumSize: const Size(double.infinity, 44),
//                     ),
//                     child: const Text("시간 변경"),
//                   ),
//                   const SizedBox(height: 8),

//                   /// ✅ 버튼: 쪽지함 이동
//                   ElevatedButton(
//                     onPressed: () {
//                       NextScreen.iOS(context, const CCMessageScreen());
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey[400],
//                       minimumSize: const Size(double.infinity, 44),
//                     ),
//                     child: const Text("쪽지함"),
//                   ),
//                   const SizedBox(height: 8),

//                   /// ✅ 버튼: 커피챗 취소
//                   OutlinedButton(
//                     onPressed: () {
//                       // TODO: 커피챗 취소 로직 추가
//                     },
//                     style: OutlinedButton.styleFrom(
//                       minimumSize: const Size(double.infinity, 44),
//                     ),
//                     child: const Text("커피챗 취소"),
//                   ),
//                   const SizedBox(height: 12),

//                   /// ✅ 커피챗 진행 가이드
//                   TextButton(
//                     onPressed: () {
//                       // TODO: 가이드 화면 이동
//                     },
//                     child: const Text(
//                       "커피챗 진행 가이드",
//                       style: TextStyle(decoration: TextDecoration.underline),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   /// ✅ 사전 질문 입력 섹션
//                   QuestionEditor(
//                     questions: [
//                       "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요.",
//                       "Q2.",
//                       "Q3.",
//                       "Q4.",
//                       "Q5.",
//                     ],
//                     onEdit: () {},
//                   ),
//                 ],
//               ),
//             );
//           },
//           loading: () =>
//               const Center(child: CircularProgressIndicator()), // 🔄 로딩 UI
//           error: (error, stackTrace) {
//             return Center(
//               child: Text('⚠️ 오류 발생: ${error.toString()}'),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// // class CoffeeChatDetailScreen extends ConsumerWidget {
// //   final String mentorId;
// //   // final MentorModel mentor;
// //   const CoffeeChatDetailScreen({
// //     super.key,
// //     required this.mentorId,
// //     // required this.mentor,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final mentorAsyncValue = ref.watch(mentorProfileProvider(mentorId));
// //     return mentorAsyncValue.when(
// //       data: (mentor) {
// //         return Scaffold(
// //           appBar: AppBar(
// //             title: const Text("커피챗 상세"),
// //           ),
// //           body: Padding(
// //             padding: const EdgeInsets.all(16),
// //             child: SingleChildScrollView(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // 멘토 정보 카드
// //                   const MentorInfoCard(
// //                     mentorName: "○○○ 멘토",
// //                     company: "Coupang Korea",
// //                     position: "프로덕트 디자이너",
// //                     duration: 20,
// //                     date: "2025년 2월 20일 18:00",
// //                   ),
// //                   const SizedBox(height: 16),

// //                   // 시간 변경 및 취소 버튼
// //                   ElevatedButton(
// //                     onPressed: () {},
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.grey[400],
// //                       minimumSize: const Size(double.infinity, 44),
// //                     ),
// //                     child: const Text("시간 변경"),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   // 쪽지함 버튼
// //                   ElevatedButton(
// //                     onPressed: () {
// //                       NextScreen.iOS(context, CCMessageScreen());
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.grey[400],
// //                       minimumSize: const Size(double.infinity, 44),
// //                     ),
// //                     child: const Text("쪽지함"),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   OutlinedButton(
// //                     onPressed: () {},
// //                     style: OutlinedButton.styleFrom(
// //                       minimumSize: const Size(double.infinity, 44),
// //                     ),
// //                     child: const Text("커피챗 취소"),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   TextButton(
// //                     onPressed: () {},
// //                     child: const Text(
// //                       "커피챗 진행 가이드",
// //                       style: TextStyle(decoration: TextDecoration.underline),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 20),

// //                   // 사전 질문 수정 영역
// //                   QuestionEditor(
// //                     questions: [
// //                       "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요.",
// //                       "Q2.",
// //                       "Q3.",
// //                       "Q4.",
// //                       "Q5.",
// //                     ],
// //                     onEdit: () {},
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         );
// //       },
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (error, stackTrace) => const Center(child: Text('Error')),
// //     );
// //   }
// // }
