// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/widget/profile/QuestionTile.dart';

// /// **7. 자주 묻는 질문**
// class FrequentQuestions extends StatelessWidget {
//   final List<String> questions = [
//     "포트폴리오 퀄리티가 얼마나 좋아야 하나요?",
//     "네이버 프로덕트 디자이너의 일하는 방식이 궁금해요",
//     "IT 대기업 프로덕트 디자이너의 연봉이 궁금해요",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("○○○ 멘토는 이런 질문을 많이 받아요.",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 10),
//           ...questions.map((q) => QuestionTile(question: q)).toList(),
//         ],
//       ),
//     );
//   }
// }
