// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/review/ReviewScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ReviewActionButtons.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ReviewTagButton.dart';
// // import 'review_tag_button.dart';
// // import 'review_action_buttons.dart';

// import 'package:lms_app/utils/next_screen.dart';

// class CoffeeChatCompleteScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   final String menteeId;
//   final String userId;
//   final String sessionId;
//   const CoffeeChatCompleteScreen(
//       {super.key,
//       required this.mentorId,
//       required this.menteeId,
//       required this.userId,
//       required this.sessionId});

//   @override
//   ConsumerState<CoffeeChatCompleteScreen> createState() =>
//       _CoffeeChatCompleteScreenState();
// }

// class _CoffeeChatCompleteScreenState
//     extends ConsumerState<CoffeeChatCompleteScreen> {
//   final List<String> selectedTags = [];
//   bool isReviewSubmitted = false;

//   /// **🔹 태그 선택 토글**
//   void _toggleTag(String tag) {
//     setState(() {
//       if (selectedTags.contains(tag)) {
//         selectedTags.remove(tag);
//       } else {
//         selectedTags.add(tag);
//       }
//     });
//   }

//   /// **🔹 리뷰 작성 완료 처리**
//   void _submitReview() {
//     setState(() => isReviewSubmitted = true);
//     NextScreen.iOS(
//         context,
//         CoffeeChatReviewScreen(
//           mentorId: widget.mentorId,
//           menteeId: widget.menteeId,
//           userId: widget.userId,
//           sessionId: widget.sessionId,
//           // selectedTags: selectedTags,
//         ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isMentor = widget.userId == widget.mentorId;
//     final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//     // ref.watch(mentorReviewsProvider(widget.mentorId));

//     return mentor.when(
//       data: (mentor) => Scaffold(
//         appBar: AppBar(
//           title: Text("${mentor?.name} 멘토 커피챗"
//               // "○○○ 멘토 커피챗",
//               ),
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.close),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 🔹 종료 메시지
//               Text(
//                 "${mentor?.name} 멘토와\n커피챗이 종료되었습니다.",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 "리뷰를 작성하고 포인트를 얻을 수 있어요!",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 24),

//               // 🔹 "간편리뷰" 섹션
//               const Text(
//                 "간편리뷰",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 "리뷰는 다음번 멘토 매칭에 사용될 수 있어요",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 12),

//               // 🔹 리뷰 태그 버튼들
//               Column(
//                 children: [
//                   ReviewTagButton(
//                       text: "멘토님이 친절해요",
//                       isSelected: selectedTags.contains("멘토님이 친절해요"),
//                       onTap: () => _toggleTag("멘토님이 친절해요")),
//                   ReviewTagButton(
//                       text: "질문에 대해 구체적인 예시를 들어줘요",
//                       isSelected: selectedTags.contains("질문에 대해 구체적인 예시를 들어줘요"),
//                       onTap: () => _toggleTag("질문에 대해 구체적인 예시를 들어줘요")),
//                   ReviewTagButton(
//                       text: "피드백이 명확하고 현실적이에요",
//                       isSelected: selectedTags.contains("피드백이 명확하고 현실적이에요"),
//                       onTap: () => _toggleTag("피드백이 명확하고 현실적이에요")),
//                 ],
//               ),

//               const Spacer(),

//               // 🔹 리뷰 작성 & 구매 확정 버튼
//               Row(
//                 children: [
//                   Expanded(
//                     child: ActionButton(
//                       text: "리뷰작성",
//                       isPrimary: false,
//                       onPressed: isMentor ? null : _submitReview,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: ActionButton(
//                       text: "구매확정",
//                       isPrimary: true,
//                       onPressed: isReviewSubmitted
//                           ? () {
//                               // ✅ 리뷰 제출 후 구매 확정 로직 실행
//                               Navigator.pop(context);
//                             }
//                           : null, // 리뷰 미제출 시 비활성화
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stackTrace) => Center(child: Text("Error: $error")),
//     );
//   }
// }

// // class CoffeeChatCompleteScreen extends StatelessWidget {
// //   const CoffeeChatCompleteScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("○○○ 멘토 커피챗"),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.close),
// //             onPressed: () => Navigator.pop(context),
// //           ),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // 🔹 종료 메시지
// //             const Text(
// //               "○○○ 멘토와\n커피챗이 종료되었습니다.",
// //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 8),
// //             const Text(
// //               "리뷰를 작성하고 포인트를 얻을 수 있어요!",
// //               style: TextStyle(fontSize: 14, color: Colors.grey),
// //             ),
// //             const SizedBox(height: 24),

// //             // 🔹 "간편리뷰" 섹션
// //             const Text(
// //               "간편리뷰",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 4),
// //             const Text(
// //               "리뷰는 다음번 멘토 매칭에 사용될 수 있어요",
// //               style: TextStyle(fontSize: 14, color: Colors.grey),
// //             ),
// //             const SizedBox(height: 12),

// //             // 🔹 리뷰 태그 버튼들
// //             Column(
// //               children: [
// //                 ReviewTagButton(text: "멘토님이 친절해요"),
// //                 ReviewTagButton(text: "질문에 대해 구체적인 예시를 들어줘요"),
// //                 ReviewTagButton(text: "질문에 대해 구체적인 예시를 들어줘요"),
// //               ],
// //             ),

// //             const Spacer(),

// //             // 🔹 리뷰 작성 & 구매 확정 버튼
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: ActionButton(
// //                     text: "리뷰작성",
// //                     isPrimary: false,
// //                     onPressed: () {
// //                       NextScreen.iOS(context, CoffeeChatReviewScreen());
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 8),
// //                 Expanded(
// //                   child: ActionButton(
// //                     text: "구매확정",
// //                     isPrimary: true,
// //                     onPressed: () {},
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }



// /// **🔹 리뷰 작성 & 구매 확정 버튼**


// // class CoffeeChatCompleteScreen extends StatelessWidget {
// //   const CoffeeChatCompleteScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("○○○멘토 커피챗"),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.close),
// //             onPressed: () => Navigator.pop(context),
// //           ),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               "○○○ 멘토와\n커피챗이 종료되었습니다.",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 8),
// //             const Text(
// //               "리뷰를 작성하고 포인트를 얻을 수 있어요!",
// //               style: TextStyle(fontSize: 14, color: Colors.grey),
// //             ),
// //             const SizedBox(height: 20),

// //             // 간편 리뷰 태그 선택
// //             const Text(
// //               "간편리뷰",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 4),
// //             const Text(
// //               "리뷰는 다음번 멘토 매칭에 사용될 수 있어요",
// //               style: TextStyle(fontSize: 14, color: Colors.grey),
// //             ),
// //             const SizedBox(height: 12),

// //             // 리뷰 태그 버튼 목록
// //             ReviewTagButton(
// //               text: "멘토님이 친절해요",
// //               onPressed: () {},
// //             ),
// //             ReviewTagButton(
// //               text: "질문에 대해 구체적인 예시를 들어줘요",
// //               onPressed: () {},
// //             ),
// //             ReviewTagButton(
// //               text: "질문에 대해 구체적인 예시를 들어줘요",
// //               onPressed: () {},
// //             ),

// //             const SizedBox(height: 24),

// //             // 리뷰 작성 & 구매확정 버튼
// //             ReviewActionButtons(
// //               onReview: () {},
// //               onConfirmPurchase: () {},
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
