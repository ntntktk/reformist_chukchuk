// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/page/history/CoffeeChatHistoryScreen.dart';
// import 'package:lms_app/_chukchuk/page/survey/PreQuestionPreviewBottomSheet.dart';
// import 'package:lms_app/_chukchuk/widget/survey/PreQuestionTile.dart';
// import 'package:lms_app/_chukchuk/widget/survey/SuggestedQuestionTile.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';

// class PreQuestionScreen extends StatefulWidget {
//   final void Function(Map<String, String>) onNext;
//   const PreQuestionScreen({super.key, required this.onNext});

//   @override
//   _PreQuestionScreenState createState() => _PreQuestionScreenState();
// }

// class _PreQuestionScreenState extends State<PreQuestionScreen> {
//   final List<TextEditingController> _controllers =
//       List.generate(5, (index) => TextEditingController());

//   final List<String> _suggestedQuestions = [
//     "취업 전략에 관련된 질문. 언제부터 취업을 준비해야 하나요?",
//     "포트폴리오 퀄리티가 얼마나 좋아야 하나요?",
//     "네이버 프로덕트 디자이너의 일하는 방식이 궁금해요",
//   ];

//   /// ✅ 입력 필드가 하나라도 채워져 있는지 확인하여 완료 버튼 활성화 여부 결정
//   bool get _isCompleteEnabled =>
//       _controllers.any((controller) => controller.text.trim().isNotEmpty);

//   /// ✅ 사용자가 입력한 질문을 수집하여 전달할 데이터로 변환
//   Map<String, String> _collectQuestions() {
//     return {
//       "details": _controllers
//           .map((controller) => controller.text.trim())
//           .where((q) => q.isNotEmpty)
//           .join("\n"), // 여러 질문을 하나의 문자열로 저장
//     };
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           /// **📌 스텝 UI 추가**
//           // StepIndicator(currentStep: 1, steps: ["주문 확인 및 결제", "사전질문 작성"]),

//           /// **📌 본문 구성 (Custom Widget으로 분리)**
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// **📌 질문 입력 섹션**
//                     PreQuestionForm(
//                       controllers: _controllers,
//                       onChanged: () => setState(() {}),
//                     ),
//                     const SizedBox(height: 24),

//                     /// **📌 멘토 추천 질문 섹션**
//                     MentorSuggestedQuestions(
//                         suggestedQuestions: _suggestedQuestions),
//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           /// **📌 완료 버튼 섹션**
//           SubmitButton(
//             isEnabled: _isCompleteEnabled,
//             onSubmit: () {
//               showModalBottomSheet(
//                 context: context,
//                 isScrollControlled: true, // 풀스크린 대응
//                 shape: RoundedRectangleBorder(
//                   borderRadius:
//                       BorderRadius.vertical(top: Radius.circular(16.r)),
//                 ),
//                 builder: (context) {
//                   return PreQuestionPreviewBottomSheet(
//                     questions: _controllers
//                         .map((controller) => controller.text.trim())
//                         .where((q) => q.isNotEmpty)
//                         .toList(),
//                     onSubmit: () {
//                       Navigator.pop(context); // Bottom Sheet 닫기
//                       widget.onNext(_collectQuestions()); // 최종 제출
//                     },
//                   );
//                 },
//               );
//               widget.onNext(_collectQuestions());
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **✅ 사전질문 입력 섹션 (`PageView` 적용)**
// class PreQuestionForm extends ConsumerStatefulWidget {
//   final List<TextEditingController> controllers;
//   final VoidCallback onChanged;

//   const PreQuestionForm({
//     super.key,
//     required this.controllers,
//     required this.onChanged,
//   });

//   @override
//   _PreQuestionFormState createState() => _PreQuestionFormState();
// }

// class _PreQuestionFormState extends ConsumerState<PreQuestionForm> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   /// **📌 다음 질문으로 이동**
//   void _nextPage() {
//     if (_currentPage < widget.controllers.length - 1) {
//       _pageController.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   /// **📌 이전 질문으로 이동**
//   void _prevPage() {
//     if (_currentPage > 0) {
//       _pageController.previousPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeRef = ref.watch(themeProvider);
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// **📌 질문 작성 안내**
//         const Text(
//           "사전질문을 작성해주세요",
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 6),
//         const Text(
//           "구체적으로 작성할수록 상세한 답변 받을 수 있어요.",
//           style: TextStyle(fontSize: 14, color: Colors.grey),
//         ),
//         const SizedBox(height: 8),

//         /// **📌 `Tip 사전질문 작성법`**
//         Align(
//           alignment: Alignment.centerRight,
//           child: TextButton(
//             onPressed: () {},
//             child: const Text(
//               "Tip 사전 질문 작성법",
//               style: TextStyle(fontSize: 14, color: Colors.blueAccent),
//             ),
//           ),
//         ),

//         /// **📌 PageView로 질문 입력 슬라이드 구현**
//         SizedBox(
//           height: 156.h, // 입력 필드 높이
//           child: PageView.builder(
//             controller: _pageController,
//             itemCount: widget.controllers.length,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentPage = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: PreQuestionTile(
//                   hintText: "궁금한 점을 구체적으로 작성해주세요.",
//                   controller: widget.controllers[index],
//                   onChanged: (text) => widget.onChanged(),
//                 ),
//               );
//             },
//           ),
//         ),

//         const SizedBox(height: 16),

//         /// **📌 하단 인디케이터**
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(widget.controllers.length, (index) {
//             return AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               margin: const EdgeInsets.symmetric(horizontal: 4),
//               width: _currentPage == index ? 12 : 6,
//               height: 6,
//               decoration: BoxDecoration(
//                 color: _currentPage == index ? Colors.black : Colors.grey[400],
//                 borderRadius: BorderRadius.circular(3),
//               ),
//             );
//           }),
//         ),

//         SizedBox(height: 26.h
//             // 20,
//             ),
//         Divider(
//           height: 1,
//           thickness: 4,
//           color: themeRef.gray100,
//         ),
//       ],
//     );
//   }
// }

// // /// **✅ 사전질문 입력 섹션**
// // class PreQuestionForm extends StatelessWidget {
// //   final List<TextEditingController> controllers;
// //   final VoidCallback onChanged;

// //   const PreQuestionForm({
// //     super.key,
// //     required this.controllers,
// //     required this.onChanged,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         /// **📌 질문 작성 안내**
// //         const Text(
// //           "사전질문을 작성해주세요",
// //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 6),
// //         const Text(
// //           "구체적으로 작성할수록 상세한 답변 받을 수 있어요.",
// //           style: TextStyle(fontSize: 14, color: Colors.grey),
// //         ),
// //         const SizedBox(height: 8),

// //         /// **📌 `Tip 사전질문 작성법`**
// //         Align(
// //           alignment: Alignment.centerRight,
// //           child: TextButton(
// //             onPressed: () {},
// //             child: const Text(
// //               "Tip 사전 질문 작성법",
// //               style: TextStyle(fontSize: 14, color: Colors.blueAccent),
// //             ),
// //           ),
// //         ),

// //         /// **📌 질문 입력 필드 (최대 5개)**
// //         Column(
// //           children: List.generate(5, (index) {
// //             return Padding(
// //               padding: const EdgeInsets.only(bottom: 8),
// //               child: PreQuestionTile(
// //                 hintText: "궁금한 점을 구체적으로 작성해주세요.",
// //                 controller: controllers[index],
// //                 onChanged: (text) => onChanged(),
// //               ),
// //             );
// //           }),
// //         ),
// //       ],
// //     );
// //   }
// // }

// /// **✅ 멘토 추천 질문 섹션**
// class MentorSuggestedQuestions extends ConsumerWidget {
//   final List<String> suggestedQuestions;

//   const MentorSuggestedQuestions({super.key, required this.suggestedQuestions});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 0.w),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             height: 32.h,
//           ),
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// **📌 추천 질문 안내**
//                 Text("멘토님이 추천하는 커피챗 주제예요",
//                     style: pretendardTextTheme.bodyLarge
//                         ?.copyWith(fontWeight: FontWeight.w600)
//                     // TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                 const SizedBox(height: 4),
//                 Text("커피챗 주제를 참고해서 질문을 작성하면 커피챗 만족도가 올라갈 수 있어요.",
//                     style: pretendardTextTheme.labelLarge?.copyWith(
//                       color: themeRef.gray500,
//                       fontWeight: FontWeight.w400,
//                     )
//                     // TextStyle(fontSize: 14, color: Colors.grey),
//                     ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 10),

//           /// **📌 추천 질문 리스트**
//           Column(
//             children: suggestedQuestions.map((question) {
//               return SuggestedQuestionTile(question: question);
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **✅ 완료 버튼 섹션**
// class SubmitButton extends ConsumerWidget {
//   final bool isEnabled;
//   final VoidCallback onSubmit;

//   const SubmitButton({
//     super.key,
//     required this.isEnabled,
//     required this.onSubmit,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//       child: SizedBox(
//         width: double.infinity,
//         height: 50,
//         child: ElevatedButton(
//           onPressed: isEnabled ? onSubmit : null,
//           style: ElevatedButton.styleFrom(
//             backgroundColor:
//                 isEnabled ? themeRef.primaryColor : Colors.grey[300],
//             //  isEnabled ? Colors.black : Colors.grey[300],
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           child: Text(
//             "완료",
//             style: TextStyle(
//               fontSize: 18,
//               color: isEnabled ? Colors.white : Colors.grey,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // class PreQuestionScreen extends StatefulWidget {
// //   final void Function(Map<String, String>) onNext;
// //   const PreQuestionScreen({super.key, required this.onNext});

// //   @override
// //   _PreQuestionScreenState createState() => _PreQuestionScreenState();
// // }

// // class _PreQuestionScreenState extends State<PreQuestionScreen> {
// //   final List<TextEditingController> _controllers =
// //       List.generate(5, (index) => TextEditingController());

// //   final List<String> _suggestedQuestions = [
// //     "포트폴리오 퀄리티가 얼마나 좋아야 하나요?",
// //     "네이버 프로덕트 디자이너의 일하는 방식이 궁금해요",
// //     "IT 대기업 프로덕트 디자이너의 연봉이 궁금해요",
// //   ];

// //   /// ✅ 질문 데이터 수집
// //   Map<String, String> _collectQuestions() {
// //     return {
// //       "details": _controllers
// //           .map((controller) => controller.text.trim())
// //           .where((q) => q.isNotEmpty)
// //           .join("\n"), // 여러 질문을 하나의 문자열로 저장
// //     };
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "사전 질문을 작성해주세요.",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 "사전 질문을 자세하게 작성할수록 커피챗에서 얻어가는 게 많아요",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 16),
// //               Column(
// //                 children: List.generate(5, (index) {
// //                   return PreQuestionTile(
// //                     hintText:
// //                         "Q${index + 1}. ${index == 0 ? '멘토에게 궁금한 점을 솔직하게 작성해주세요.' : ''}",
// //                     controller: _controllers[index],
// //                   );
// //                 }),
// //               ),
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "○○○ 멘토는 이런 질문을 많이 받아요.",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 10),
// //               Column(
// //                 children: _suggestedQuestions.map((question) {
// //                   return SuggestedQuestionTile(question: question);
// //                 }).toList(),
// //               ),
// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       widget.onNext(_collectQuestions()); // ✅ 데이터 전달
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.black,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     child: const Text(
// //                       "완료",
// //                       style: TextStyle(fontSize: 18, color: Colors.white),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class PreQuestionScreen extends StatefulWidget {
// //   final Null Function(dynamic) onNext;
// //   const PreQuestionScreen({super.key, required this.onNext});

// //   @override
// //   _PreQuestionScreenState createState() => _PreQuestionScreenState();
// // }

// // class _PreQuestionScreenState extends State<PreQuestionScreen> {
// //   final List<TextEditingController> _controllers =
// //       List.generate(5, (index) => TextEditingController());

// //   final List<String> _suggestedQuestions = [
// //     "포트폴리오 퀄리티가 얼마나 좋아야 하나요?",
// //     "네이버 프로덕트 디자이너의 일하는 방식이 궁금해요",
// //     "IT 대기업 프로덕트 디자이너의 연봉이 궁금해요",
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // appBar: AppBar(
// //       //   title: const Text("커피챗 예약"),
// //       //   backgroundColor: Colors.grey[200],
// //       //   elevation: 0,
// //       //   actions: [
// //       //     IconButton(
// //       //       icon: const Icon(Icons.close),
// //       //       onPressed: () => Navigator.pop(context),
// //       //     ),
// //       //   ],
// //       // ),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "사전 질문을 작성해주세요.",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 "사전 질문을 자세하게 작성할수록 커피챗에서 얻어가는 게 많아요",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 16),
// //               Column(
// //                 children: List.generate(5, (index) {
// //                   return PreQuestionTile(
// //                     hintText:
// //                         "Q${index + 1}. ${index == 0 ? '멘토에게 궁금한 점을 솔직하게 작성해주세요.' : ''}",
// //                     controller: _controllers[index],
// //                   );
// //                 }),
// //               ),
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "○○○ 멘토는 이런 질문을 많이 받아요.",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 10),
// //               Column(
// //                 children: _suggestedQuestions.map((question) {
// //                   return SuggestedQuestionTile(question: question);
// //                 }).toList(),
// //               ),
// //               // const Spacer(),
// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       widget.onNext();
// //                       // NextScreen.iOS(context, CoffeeChatHistoryScreen());
// //                     }, // 완료 버튼 액션 추가
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.black,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     child: const Text(
// //                       "완료",
// //                       style: TextStyle(fontSize: 18, color: Colors.white),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
