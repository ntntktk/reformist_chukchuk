import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 멘토가 자주 받는 질문을 보여주는 타일 위젯**
/// - 접을 수 있는 드롭다운 스타일 적용
class SuggestedQuestionTile extends ConsumerStatefulWidget {
  final String question;

  const SuggestedQuestionTile({
    super.key,
    required this.question,
  });

  @override
  _SuggestedQuestionTileState createState() => _SuggestedQuestionTileState();
}

class _SuggestedQuestionTileState extends ConsumerState<SuggestedQuestionTile> {
  bool _isExpanded = false; // ✅ 확장 여부 상태

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded; // ✅ 토글
        });
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.grey[100], // ✅ 배경색 변경
          borderRadius: BorderRadius.circular(12.r), // ✅ 둥근 모서리
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// **📌 질문 내용 (줄임 처리)**
            Expanded(
              child: Text(
                widget.question,
                style: pretendardTextTheme.labelLarge
                    ?.copyWith(color: themeRef.gray600),
                // TextStyle(fontSize: 16.sp, color: Colors.black),
                overflow: TextOverflow.ellipsis, // ✅ 너무 긴 경우 "..." 표시
              ),
            ),

            /// **📌 드롭다운 아이콘**
            Icon(
              _isExpanded ? Icons.expand_less : Icons.expand_more,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }
}

/// **멘토가 자주 받는 질문을 보여주는 타일 위젯**
// class SuggestedQuestionTile extends StatelessWidget {
//   final String question;

//   const SuggestedQuestionTile({
//     super.key,
//     required this.question,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey),
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.grey[200],
//       ),
//       child: Text(
//         question,
//         style: const TextStyle(fontSize: 16, color: Colors.black),
//       ),
//     );
//   }
// }
