import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorIntroSection extends StatefulWidget {
  final String introText;
  final ValueChanged<String> onIntroUpdated; // ✅ 콜백 함수 추가

  const MentorIntroSection({
    super.key,
    required this.introText,
    required this.onIntroUpdated, // ✅ 필수 매개변수로 추가
  });

  @override
  _MentorIntroSectionState createState() => _MentorIntroSectionState();
}

class _MentorIntroSectionState extends State<MentorIntroSection> {
  bool isEditing = false; // 편집 모드 여부
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.introText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 "소개글" 타이틀 & 편집 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "소개",
                // "소개글",
                style: pretendardTextTheme.bodyMedium,
                //  TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  if (isEditing) {
                    widget.onIntroUpdated(_controller.text); // ✅ 업데이트 콜백 실행
                  }
                  setState(() {
                    isEditing = !isEditing; // 편집 모드 토글
                  });
                },
                child: Text(isEditing ? "저장" : "편집",
                    style: const TextStyle(fontSize: 14, color: Colors.grey)),
              ),
            ],
          ),
          // const Divider(height: 1, thickness: 1), // 🔹 구분선
          SizedBox(
            height: 16.h,
            //  8,
          ),

          /// 🔹 자기소개 내용 (편집 모드에 따라 UI 변경)
          isEditing
              ? _buildEditableIntro() // 🔹 편집 모드
              : _buildStaticIntro(), // 🔹 일반 모드
        ],
      ),
    );
  }

  /// **📌 일반 모드: 자기소개 텍스트 표시**
  Widget _buildStaticIntro() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      // const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _controller.text,
        style: pretendardTextTheme.bodySmall,
        //  const TextStyle(fontSize: 14),
      ),
    );
  }

  /// **📌 편집 모드: TextField로 자기소개 수정 가능**
  Widget _buildEditableIntro() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: _controller,
        maxLines: 5,
        decoration: const InputDecoration(
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }
}

// class MentorIntroSection extends StatefulWidget {
//   final String introText;

//   const MentorIntroSection({super.key, required this.introText});

//   @override
//   _MentorIntroSectionState createState() => _MentorIntroSectionState();
// }

// class _MentorIntroSectionState extends State<MentorIntroSection> {
//   bool isEditing = false; // 편집 모드 여부
//   late TextEditingController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(text: widget.introText);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "소개글" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("소개글",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               TextButton(
//                 onPressed: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(isEditing ? "저장" : "편집",
//                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1), // 🔹 구분선
//           const SizedBox(height: 8),

//           /// 🔹 자기소개 내용 (편집 모드에 따라 UI 변경)
//           isEditing
//               ? _buildEditableIntro() // 🔹 편집 모드
//               : _buildStaticIntro(), // 🔹 일반 모드
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 자기소개 텍스트 표시**
//   Widget _buildStaticIntro() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         _controller.text,
//         style: const TextStyle(fontSize: 14),
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 자기소개 수정 가능**
//   Widget _buildEditableIntro() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: _controller,
//         maxLines: 5,
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }
