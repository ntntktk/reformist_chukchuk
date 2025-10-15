import 'package:flutter/material.dart';

/// **사전 질문 입력 필드**
import 'package:flutter/material.dart';

/// **사전 질문 입력 필드**
class QuestionEditor extends StatelessWidget {
  final List<String> questions;
  final VoidCallback onEdit;

  const QuestionEditor({
    super.key,
    required this.questions,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 **타이틀 & 수정 버튼**
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "사전 질문",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: onEdit,
                child: const Text(
                  "수정하기",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // 🔹 **"취업" 태그**
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "취업",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),

          const SizedBox(height: 12),

          // 🔹 **질문 입력 필드**
          Column(
            children: List.generate(
              questions.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: InputBorder.none,
                    hintText: questions[index],
                    hintStyle: const TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class QuestionEditor extends StatelessWidget {
//   final List<String> questions;
//   final VoidCallback onEdit;

//   const QuestionEditor(
//       {super.key, required this.questions, required this.onEdit});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 상단 타이틀 + 수정 버튼
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text("사전 질문",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             TextButton(onPressed: onEdit, child: const Text("수정하기")),
//           ],
//         ),
//         Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: const Text("취업", style: TextStyle(fontSize: 12)),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         // 사전 질문 리스트
//         Column(
//           children: questions
//               .map(
//                 (q) => Container(
//                   padding: const EdgeInsets.all(10),
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(q, style: const TextStyle(fontSize: 14)),
//                 ),
//               )
//               .toList(),
//         ),
//       ],
//     );
//   }
// }
