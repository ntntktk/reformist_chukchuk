import 'package:flutter/material.dart';

class CoffeeChatTopicForm extends StatelessWidget {
  final String title;
  final String content;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onContentChanged;

  const CoffeeChatTopicForm({
    super.key,
    required this.title,
    required this.content,
    required this.onTitleChanged,
    required this.onContentChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ✅ 제목 입력 필드
        Stack(
          alignment: Alignment.centerRight,
          children: [
            TextField(
              controller: TextEditingController(text: title),
              onChanged: onTitleChanged,
              maxLength: 20,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                hintText: '주제를 입력해주세요',
                hintStyle: const TextStyle(color: Color(0xFFB0B8C1)),
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Color(0xFF3E68FF), width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                '${title.length}/20자',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // ✅ 내용 입력 필드
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            TextField(
              controller: TextEditingController(text: content),
              onChanged: onContentChanged,
              maxLength: 70,
              minLines: 3,
              maxLines: 5,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                hintText: '내용을 입력해주세요',
                hintStyle: const TextStyle(color: Color(0xFFB0B8C1)),
                counterText: '',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Color(0xFF3E68FF), width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8, right: 12),
              child: Text(
                '${content.length}/70자',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// class CoffeeChatTopicForm extends StatelessWidget {
//   final String title;
//   final String content;
//   final Function(String) onTitleChanged;
//   final Function(String) onContentChanged;

//   const CoffeeChatTopicForm({
//     super.key,
//     required this.title,
//     required this.content,
//     required this.onTitleChanged,
//     required this.onContentChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 제목 입력 필드
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           decoration: BoxDecoration(
//             color: const Color(0xFFF9FAFB),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: const Color(0xFFE5E7EB)),
//           ),
//           child: TextField(
//             maxLength: 20,
//             onChanged: onTitleChanged,
//             controller: TextEditingController.fromValue(
//               TextEditingValue(
//                 text: title,
//                 selection: TextSelection.collapsed(offset: title.length),
//               ),
//             ),
//             decoration: InputDecoration(
//               hintText: "제목을 입력해주세요",
//               border: InputBorder.none,
//               counterText: "${title.length} / 20자",
//               counterStyle: const TextStyle(
//                 fontSize: 13,
//                 color: Color(0xFF3E68FF),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 12),
//         // 내용 입력 필드
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//           decoration: BoxDecoration(
//             color: const Color(0xFFF9FAFB),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: const Color(0xFFE5E7EB)),
//           ),
//           child: TextField(
//             maxLength: 70,
//             maxLines: null,
//             minLines: 3,
//             onChanged: onContentChanged,
//             controller: TextEditingController.fromValue(
//               TextEditingValue(
//                 text: content,
//                 selection: TextSelection.collapsed(offset: content.length),
//               ),
//             ),
//             decoration: InputDecoration(
//               hintText: "내용을 입력해주세요",
//               border: InputBorder.none,
//               isDense: true,
//               counterText: "${content.length} / 70자",
//               counterStyle: const TextStyle(
//                 fontSize: 13,
//                 color: Color(0xFF3E68FF),
//               ),
//             ),
//             style: const TextStyle(fontSize: 14),
//           ),
//         ),
//       ],
//     );
//   }
// }
