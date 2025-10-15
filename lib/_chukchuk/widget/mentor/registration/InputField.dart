import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/util/app_utils.dart';

class InputField extends StatefulWidget {
  final String label;
  final String? hint;
  final Function(String) onChanged;

  const InputField({
    super.key,
    required this.label,
    this.hint,
    required this.onChanged,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  String _value = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            onChanged: (val) {
              setState(() => _value = val);
              widget.onChanged(val);
            },
            decoration: AppUtils.inputDecoration(
              hintText: widget.hint ?? '',
              hasValue: _value.isNotEmpty,
            ),
          ),
        ],
      ),
    );
  }
}

// class InputField extends StatelessWidget {
//   final String label;
//   final String? hint;
//   final Function(String) onChanged;

//   const InputField({
//     super.key,
//     required this.label,
//     this.hint,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextField(
//           decoration: AppUtils.inputDecoration(hintText: hint ?? ''),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }

// class InputField extends StatelessWidget {
//   final String label;
//   final String? hint;
//   final Function(String) onChanged;

//   const InputField({
//     super.key,
//     required this.label,
//     this.hint,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // ✅ 라벨 텍스트 (위에 따로 배치)
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 8),

//         // ✅ 입력 필드
//         TextField(
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(
//               color: Color(0xFFADB5BD),
//               fontSize: 14,
//             ),
//             filled: true,
//             fillColor: Colors.white,
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: Color(0xFFE6E8EC),
//               ),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: Color(0xFFE6E8EC),
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: Color(0xFFADB5BD),
//               ),
//             ),
//           ),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }

/// **🔹 공통 입력 필드 위젯**
// class InputField extends StatelessWidget {
//   final String label;
//   final String? hint; // ✅ hint 추가
//   final Function(String) onChanged;

//   const InputField({
//     super.key,
//     required this.label,
//     this.hint, // ✅ optional
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextField(
//         decoration: InputDecoration(
//           labelText: label,
//           hintText: hint, // ✅ 힌트 텍스트 적용
//           border: const OutlineInputBorder(),
//         ),
//         onChanged: onChanged,
//       ),
//     );
//   }
// }

// class InputField extends StatelessWidget {
//   final String label;
//   final Function(String) onChanged;

//   const InputField({super.key, required this.label, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextField(
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         onChanged: (value) => onChanged(value), // 🔹 입력 값 변경 시 콜백 호출
//       ),
//     );
//   }
// }
