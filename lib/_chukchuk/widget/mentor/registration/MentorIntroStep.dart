// MentorIntroStep.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MentorIntroStep extends StatefulWidget {
  final VoidCallback onNext;
  final Function(String) onChanged;

  const MentorIntroStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  State<MentorIntroStep> createState() => _MentorIntroStepState();
}

class _MentorIntroStepState extends State<MentorIntroStep> {
  final TextEditingController _controller = TextEditingController();
  final int _maxLength = 1000;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      widget.onChanged(_controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFilled = _controller.text.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '자기소개를 작성해주세요',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            '○○○ 멘토님, 멘토로서의 자기소개를 작성해주세요',
            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              // decoration: BoxDecoration(
              //   color: const Color(0xFFF9FAFB),
              //   borderRadius: BorderRadius.circular(12),
              //   border: Border.all(
              //     color: const Color(0xFFE5E7EB),
              //   ),
              // ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: 200), // 원하는 높이 지정
                child: TextField(
                  textAlignVertical: TextAlignVertical.top,
                  expands: true,
                  controller: _controller,
                  maxLines: null,
                  maxLength: _maxLength,
                  // maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  decoration: InputDecoration(
                    hintText: '자기소개를 입력해주세요.',
                    hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
                    counterText: '', // 하단 카운터 제거 (커스텀으로 따로 구현하므로)
                    filled: true,
                    fillColor: const Color(0xFFF9FAFB),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFF3E68FF), width: 1.5),
                    ),
                  ),
                  style: const TextStyle(fontSize: 15),
                ),
              ),

              //  TextField(
              //   controller: _controller,
              //   maxLines: null,
              //   maxLength: _maxLength,
              //   decoration: const InputDecoration(
              //     hintText: '자기소개를 입력해주세요.',
              //     hintStyle: TextStyle(color: Colors.black38),
              //     border: InputBorder.none,
              //     counterText: '',
              //   ),
              //   style: const TextStyle(fontSize: 15),
              // ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${_controller.text.length} / $_maxLength자',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: isFilled ? widget.onNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isFilled ? const Color(0xFF3E68FF) : Colors.grey.shade300,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("다음"),
            ),
          )
        ],
      ),
    );
  }
}

// class MentorIntroStep extends StatefulWidget {
//   final VoidCallback onNext;
//   final Function(String) onChanged;

//   const MentorIntroStep({
//     super.key,
//     required this.onNext,
//     required this.onChanged,
//   });

//   @override
//   State<MentorIntroStep> createState() => _MentorIntroStepState();
// }

// class _MentorIntroStepState extends State<MentorIntroStep> {
//   final TextEditingController _controller = TextEditingController();
//   final int _maxLength = 1000;

//   @override
//   void initState() {
//     super.initState();
//     _controller.addListener(() {
//       widget.onChanged(_controller.text);
//       setState(() {}); // 글자 수 및 버튼 상태 업데이트
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isFilled = _controller.text.trim().isNotEmpty;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 타이틀
//           const Text(
//             '자기소개를 작성해주세요',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             '○○○ 멘토님, 멘토로서의 자기소개를 작성해주세요',
//             style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
//           ),
//           const SizedBox(height: 24),

//           // 입력 필드
//           Container(
//             height: 240,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF9FAFB),
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(
//                 color: const Color(0xFF3E68FF), // 포커스된 상태 색상
//                 width: 1.5,
//               ),
//             ),
//             child: TextField(
//               controller: _controller,
//               expands: true,
//               maxLines: null,
//               minLines: null,
//               textAlignVertical: TextAlignVertical.top,
//               style: const TextStyle(fontSize: 15),
//               decoration: const InputDecoration(
//                 hintText: '자기소개를 입력해주세요.',
//                 hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
//                 border: InputBorder.none,
//               ),
//             ),
//           ),

//           const SizedBox(height: 8),

//           // 글자 수 카운터
//           Align(
//             alignment: Alignment.centerRight,
//             child: Text(
//               '${_controller.text.length} / $_maxLength자',
//               style: const TextStyle(
//                 fontSize: 13,
//                 color: Color(0xFF6B7280),
//               ),
//             ),
//           ),

//           const SizedBox(height: 24),

//           // 다음 버튼
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: isFilled ? widget.onNext : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: isFilled
//                     ? const Color(0xFF3E68FF)
//                     : const Color(0xFFE5E7EB),
//                 foregroundColor:
//                     isFilled ? Colors.white : const Color(0xFF9CA3AF),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text("다음"),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
