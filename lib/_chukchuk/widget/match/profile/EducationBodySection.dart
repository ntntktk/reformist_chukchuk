import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/profile/EducationFormScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

class EducationBodySection extends StatefulWidget {
  const EducationBodySection({super.key});

  @override
  State<EducationBodySection> createState() => _EducationBodySectionState();
}

class _EducationBodySectionState extends State<EducationBodySection> {
  List<Education> educations = [
    Education(school: "고려대학교", major: "미디어커뮤니케이션", degree: "학사"),
    Education(
        school: "NYU",
        major: "Media, Culture, and Communication",
        degree: "석사"),
  ];

  void _removeEducation(int index) {
    setState(() => educations.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("학력",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text("이전 학력부터 순차적으로 작성해주세요",
              style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 24),

          /// ✅ 학력 추가 버튼
          GestureDetector(
            onTap: () {
              // TODO: 실제 EducationFormScreen에서 추가 구현 필요
              // NextScreen.iOS(context, EducationFormScreen());
            },
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 18, color: Colors.black),
                  SizedBox(width: 8),
                  Text("학력 추가", style: TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          /// ✅ 등록된 학력 리스트
          Column(
            children: List.generate(educations.length, (index) {
              final edu = educations[index];
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(edu.school,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text("${edu.major} ・ ${edu.degree}",
                                style: const TextStyle(
                                    fontSize: 13, color: Colors.grey)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _removeEducation(index),
                        child: const Icon(Icons.close,
                            size: 18, color: Colors.grey),
                      )
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1),
                  )
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

// class _EducationBodySectionState extends State<EducationBodySection> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("학력",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 4),
//           const Text("이전 학력부터 순차적으로 작성해주세요",
//               style: TextStyle(color: Colors.grey, fontSize: 13)),
//           const SizedBox(height: 24),

//           /// + 학력 추가 버튼
//           GestureDetector(
//             onTap: () {
//               // TODO: 학력 추가 로직 연결
//               NextScreen.iOS(
//                   context,
//                   EducationFormScreen(
//                       // isEdit: false,
//                       // education: null,
//                       ));
//             },
//             child: Container(
//               height: 48,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: const Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.add, size: 18, color: Colors.black),
//                   SizedBox(width: 8),
//                   Text("학력 추가", style: TextStyle(fontSize: 14)),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class Education {
  final String school;
  final String major;
  final String degree;

  Education({required this.school, required this.major, required this.degree});
}
