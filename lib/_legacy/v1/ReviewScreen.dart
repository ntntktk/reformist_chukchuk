// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/widget/review/StarRatingWidget.dart';
// import 'package:lms_app/_chukchuk/widget/review/ReviewTextInput.dart';
// import 'package:lms_app/_chukchuk/widget/review/SubmitReviewButton.dart';

// import 'package:lms_app/_chukchuk/widget/review/ReviewTagSelection.dart';
// import 'package:lms_app/_chukchuk/widget/review/MentorFeedbackInput.dart';
// import 'package:lms_app/_chukchuk/widget/review/ScriptReviewButtons.dart';
// import 'package:lms_app/_chukchuk/widget/review/ReviewVisibilityToggle.dart';

// class CoffeeChatReviewScreen extends StatefulWidget {
//   final String mentorId;
//   final String menteeId;
//   final String userId;
//   final String sessionId;
//   const CoffeeChatReviewScreen(
//       {super.key,
//       required this.mentorId,
//       required this.menteeId,
//       required this.userId,
//       required this.sessionId});

//   @override
//   _ReviewScreenState createState() => _ReviewScreenState();
// }

// class _ReviewScreenState extends State<CoffeeChatReviewScreen> {
//   int _selectedRating = 0;
//   final TextEditingController _reviewController = TextEditingController();
//   final TextEditingController _scriptReviewController = TextEditingController();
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

//   void _submitReview() {
//     print("리뷰 제출됨: $_preAnswers");
//   }
//   // void _submitReview() {
//   //   // TODO: Submit review logic
//   //   print("Review Submitted!");
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("리뷰 작성")),
//       bottomNavigationBar: // 📩 리뷰 제출 버튼
//           SubmitReviewButton(onSubmit: _submitReview),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // ⭐ 별점 선택
//               StarRatingWidget(
//                 rating: _selectedRating,
//                 onRatingChanged: (rating) {
//                   setState(() {
//                     _selectedRating = rating;
//                   });
//                 },
//               ),

//               const SizedBox(height: 20),

//               // 🔖 간편 리뷰 태그 선택
//               ReviewTagSelection(),

//               const SizedBox(height: 20),

//               // 📝 줄글 리뷰 입력
//               // 📝 사전 질문 답변 입력
//               ReviewTextInput(
//                 initialAnswers: _preAnswers,
//                 onAnswersChanged: (answers) {
//                   setState(() {
//                     _preAnswers = answers;
//                   });
//                 },
//                 questions: _preQuestions,
//               ),
//               // ReviewTextInput(
//               //   controller: _reviewController,
//               //   hintText: "커피챗에서 느낀 점을 자유롭게 작성해주세요.",
//               // ),

//               const SizedBox(height: 20),

//               // 📩 멘토 피드백 입력
//               MentorFeedbackInput(controller: _mentorFeedbackController),

//               const SizedBox(height: 20),

//               // 📄 스크립트 리뷰 평가
//               ScriptReviewButtons(
//                 selectedOption: _selectedScriptReview,
//                 onOptionSelected: (value) {
//                   setState(() {
//                     _selectedScriptReview = value;
//                   });
//                 },
//               ),

//               const SizedBox(height: 20),

//               // 🔓 리뷰 공개 여부 선택
//               ReviewVisibilityToggle(
//                 isPublic: _isReviewPublic,
//                 onToggle: (value) {
//                   setState(() {
//                     _isReviewPublic = value;
//                   });
//                 },
//               ),

//               // const Spacer(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // class CoffeeChatReviewScreen extends StatefulWidget {
// //   const CoffeeChatReviewScreen({super.key});

// //   @override
// //   _ReviewScreenState createState() => _ReviewScreenState();
// // }

// // class _ReviewScreenState extends State<CoffeeChatReviewScreen> {
// //   int _selectedRating = 0;
// //   final TextEditingController _reviewController = TextEditingController();
// //   final TextEditingController _scriptReviewController = TextEditingController();

// //   void _submitReview() {
// //     // TODO: Submit review logic
// //     print("Review Submitted!");
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("리뷰 작성")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // ⭐ 별점 선택
// //             StarRatingWidget(
// //               rating: _selectedRating,
// //               onRatingChanged: (rating) {
// //                 setState(() {
// //                   _selectedRating = rating;
// //                 });
// //               },
// //             ),

// //             const SizedBox(height: 20),

// //             // 📝 줄글 리뷰 입력
// //             ReviewTextInput(
// //               controller: _reviewController,
// //               hintText: "커피챗에서 느낀 점을 자유롭게 작성해주세요.",
// //             ),

// //             const SizedBox(height: 20),

// //             // 📄 스크립트 리뷰
// //             ScriptReviewSection(controller: _scriptReviewController),

// //             const Spacer(),

// //             // 📩 리뷰 제출 버튼
// //             SubmitReviewButton(onSubmit: _submitReview),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
