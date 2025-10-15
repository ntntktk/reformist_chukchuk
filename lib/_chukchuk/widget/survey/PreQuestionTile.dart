import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// **✅ 커스텀 입력 필드 위젯 (`PreQuestionTile`)**
/// - 사전 질문 입력을 위한 개별 텍스트 필드
/// - `hintText`: 플레이스홀더 텍스트
/// - `controller`: 텍스트 입력 컨트롤러
/// - `onChanged`: 텍스트 변경 감지 콜백
class PreQuestionTile extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const PreQuestionTile({
    super.key,
    required this.hintText,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 156.h, // ✅ 높이 고정
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        maxLines: null, // ✅ 여러 줄 입력 가능
        expands: true, // ✅ 컨테이너 높이에 맞게 확장
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: 12.h,
            horizontal: 16.w,
          ),
        ),
      ),
    );
  }
}

/// **사전 질문 입력 필드 위젯**

/// **✅ 커스텀 입력 필드 위젯 (`PreQuestionTile`)**
/// - 사전 질문 입력을 위한 개별 텍스트 필드
/// - `hintText`: 플레이스홀더 텍스트
/// - `controller`: 텍스트 입력 컨트롤러
/// - `onChanged`: 텍스트 변경 감지 콜백
// class PreQuestionTile extends StatelessWidget {
//   final String hintText;
//   final TextEditingController controller;
//   final ValueChanged<String>? onChanged;

//   const PreQuestionTile({
//     super.key,
//     required this.hintText,
//     required this.controller,
//     this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: controller,
//       onChanged: onChanged,
//       maxLines: 3,
//       decoration: InputDecoration(
//         hintText: hintText,
//         hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
//         filled: true,
//         fillColor: Colors.grey[100],
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         contentPadding:
//             const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       ),
//     );
//   }
// }

// class PreQuestionTile extends StatelessWidget {
//   final String hintText;
//   final TextEditingController controller;

//   const PreQuestionTile({
//     super.key,
//     required this.hintText,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey),
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.white,
//       ),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: const TextStyle(fontSize: 16, color: Colors.grey),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }
