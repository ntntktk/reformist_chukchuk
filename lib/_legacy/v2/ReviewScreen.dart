// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/review/StarRatingWidget.dart';
// import 'package:lms_app/_chukchuk/widget/review/ReviewTextInput.dart';
// import 'package:lms_app/_chukchuk/widget/review/SubmitReviewButton.dart';

// import 'package:lms_app/_chukchuk/widget/review/ReviewTagSelection.dart';
// import 'package:lms_app/_chukchuk/widget/review/MentorFeedbackInput.dart';
// import 'package:lms_app/_chukchuk/widget/review/ScriptReviewButtons.dart';
// import 'package:lms_app/_chukchuk/widget/review/ReviewVisibilityToggle.dart';

// import 'package:lms_app/_chukchuk/supabase/api/review/review_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:logger/logger.dart';

// class CoffeeChatReviewScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   final String menteeId;
//   final String userId;
//   final String sessionId;

//   const CoffeeChatReviewScreen({
//     super.key,
//     required this.mentorId,
//     required this.menteeId,
//     required this.userId,
//     required this.sessionId,
//   });

//   @override
//   _ReviewScreenState createState() => _ReviewScreenState();
// }

// class _ReviewScreenState extends ConsumerState<CoffeeChatReviewScreen> {
//   int _selectedRating = 0;
//   final TextEditingController _mentorFeedbackController =
//       TextEditingController();
//   bool _isReviewPublic = true;
//   String? _selectedScriptReview;

//   // 사전 질문 & 답변 저장
//   final List<String> _preQuestions = [
//     "멘토님과의 대화에서 가장 인상 깊었던 점은?",
//     "이번 커피챗에서 얻은 가장 중요한 인사이트는?",
//     "추가로 궁금한 점이나 개선할 부분이 있나요?"
//   ];
//   Map<String, String> _preAnswers = {};

//   Set<String> _selectedTags = {}; // ✅ 선택된 태그 목록 추가

//   /// **📌 리뷰 제출**
//   void _submitReview() async {
//     final user = ref.watch(currentUserProvider);
//     final reviewController = ref.read(reviewControllerProvider.notifier);
//     final content = _preAnswers.values.join("\n");
//     final review = ReviewModel(
//       id: "", // 서버에서 자동 생성됨
//       company: '', jobTitle: '', sessionDuration: 0,
//       mentorId: widget.mentorId,
//       reviewerId: widget.menteeId,
//       // menteeId: widget.menteeId,
//       reviewerName: user?.fullName ?? "익명",
//       // "익명", // 필요시 사용자 이름 불러오기
//       content: content,
//       // _preAnswers.values.join("\n"), // 사전 질문 답변을 하나의 내용으로 변환
//       rating: _selectedRating.toDouble(),
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//       sessionId: widget.sessionId,
//     );

//     Logger().i("📩 리뷰 제출 중: $review");

//     await reviewController
//         .addReview(
//       mentorId: widget.mentorId,
//       menteeId: widget.menteeId,
//       content: content,
//       rating: _selectedRating.toDouble(),
//       sessionId: widget.sessionId,
//       // tags: _selectedTags.toList(),
//     )
//         .then((success) {
//       if (success) {
//         Logger().i("✅ 리뷰 제출 성공");
//         Navigator.pop(context); // 리뷰 제출 후 화면 닫기
//       } else {
//         Logger().e("❌ 리뷰 제출 실패");
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//     return mentor.when(
//       data: (mentor) {
//         return Scaffold(
//           appBar: AppBar(title: const Text("리뷰 작성")),
//           bottomNavigationBar: SubmitReviewButton(onSubmit: _submitReview),
//           body: Padding(
//             padding: const EdgeInsets.all(16),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ⭐ 별점 선택
//                   StarRatingWidget(
//                     rating: _selectedRating,
//                     onRatingChanged: (rating) {
//                       setState(() {
//                         _selectedRating = rating;
//                       });
//                     },
//                   ),

//                   const SizedBox(height: 20),

//                   // 🔖 간편 리뷰 태그 선택
//                   // 🔖 간편 리뷰 태그 선택 (✅ 콜백 추가)
//                   ReviewTagSelection(
//                     onTagsChanged: (tags) {
//                       setState(() {
//                         _selectedTags = tags;
//                       });
//                     },
//                   ),
//                   // ReviewTagSelection(),

//                   const SizedBox(height: 20),

//                   // 📝 사전 질문 답변 입력
//                   ReviewTextInput(
//                     initialAnswers: _preAnswers,
//                     onAnswersChanged: (answers) {
//                       setState(() {
//                         _preAnswers = answers;
//                       });
//                     },
//                     questions: _preQuestions,
//                   ),

//                   const SizedBox(height: 20),

//                   // 📩 멘토 피드백 입력
//                   MentorFeedbackInput(controller: _mentorFeedbackController),

//                   const SizedBox(height: 20),

//                   // 📄 스크립트 리뷰 평가
//                   ScriptReviewButtons(
//                     selectedOption: _selectedScriptReview,
//                     onOptionSelected: (value) {
//                       setState(() {
//                         _selectedScriptReview = value;
//                       });
//                     },
//                   ),

//                   const SizedBox(height: 20),

//                   // 🔓 리뷰 공개 여부 선택
//                   ReviewVisibilityToggle(
//                     isPublic: _isReviewPublic,
//                     onToggle: (value) {
//                       setState(() {
//                         _isReviewPublic = value;
//                       });
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stackTrace) => Center(child: Text("Error: $error")),
//     );
//   }
// }

// // class CoffeeChatReviewScreen extends ConsumerStatefulWidget {
// //   final String mentorId;
// //   final String menteeId;
// //   final String userId;
// //   final String sessionId;
// //   const CoffeeChatReviewScreen(
// //       {super.key,
// //       required this.mentorId,
// //       required this.menteeId,
// //       required this.userId,
// //       required this.sessionId});

// //   @override
// //   _ReviewScreenState createState() => _ReviewScreenState();
// // }

// // class _ReviewScreenState extends ConsumerState<CoffeeChatReviewScreen> {
// //   int _selectedRating = 0;
// //   final TextEditingController _reviewController = TextEditingController();
// //   final TextEditingController _scriptReviewController = TextEditingController();
// //   final TextEditingController _mentorFeedbackController =
// //       TextEditingController();
// //   bool _isReviewPublic = true;
// //   String? _selectedScriptReview;

// //   // 사전 질문 & 답변 저장
// //   final List<String> _preQuestions = [
// //     "멘토님과의 대화에서 가장 인상 깊었던 점은?",
// //     "이번 커피챗에서 얻은 가장 중요한 인사이트는?",
// //     "추가로 궁금한 점이나 개선할 부분이 있나요?"
// //   ];

// //   Map<String, String> _preAnswers = {};

// //   void _submitReview() {
// //     print("리뷰 제출됨: $_preAnswers");
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("리뷰 작성")),
// //       bottomNavigationBar: // 📩 리뷰 제출 버튼
// //           SubmitReviewButton(onSubmit: _submitReview),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // ⭐ 별점 선택
// //               StarRatingWidget(
// //                 rating: _selectedRating,
// //                 onRatingChanged: (rating) {
// //                   setState(() {
// //                     _selectedRating = rating;
// //                   });
// //                 },
// //               ),

// //               const SizedBox(height: 20),

// //               // 🔖 간편 리뷰 태그 선택
// //               ReviewTagSelection(),

// //               const SizedBox(height: 20),

// //               // 📝 줄글 리뷰 입력
// //               // 📝 사전 질문 답변 입력
// //               ReviewTextInput(
// //                 initialAnswers: _preAnswers,
// //                 onAnswersChanged: (answers) {
// //                   setState(() {
// //                     _preAnswers = answers;
// //                   });
// //                 },
// //                 questions: _preQuestions,
// //               ),

// //               const SizedBox(height: 20),

// //               // 📩 멘토 피드백 입력
// //               MentorFeedbackInput(controller: _mentorFeedbackController),

// //               const SizedBox(height: 20),

// //               // 📄 스크립트 리뷰 평가
// //               ScriptReviewButtons(
// //                 selectedOption: _selectedScriptReview,
// //                 onOptionSelected: (value) {
// //                   setState(() {
// //                     _selectedScriptReview = value;
// //                   });
// //                 },
// //               ),

// //               const SizedBox(height: 20),

// //               // 🔓 리뷰 공개 여부 선택
// //               ReviewVisibilityToggle(
// //                 isPublic: _isReviewPublic,
// //                 onToggle: (value) {
// //                   setState(() {
// //                     _isReviewPublic = value;
// //                   });
// //                 },
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
