import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class NoticeSection extends StatelessWidget {
  const NoticeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16), // ✅ 내부 패딩
      decoration: BoxDecoration(
        color: Colors.grey[100], // ✅ 배경색 (연한 회색)
        borderRadius: BorderRadius.circular(8), // ✅ 모서리 둥글게
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **📌 "주의사항" 제목**
          Text("주의사항",
              style: pretendardTextTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600)
              //  TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
          const SizedBox(height: 8),

          /// **📌 주의사항 내용 (불릿 스타일)**
          const BulletPointText(text: "실제 상담 시작은 상호 협의하에 진행됩니다."),
          const BulletPointText(
              text: "커피챗 내용을 요약한 동일한 AI 스크립트를 멘토/멘티에게 제공합니다."),
          const BulletPointText(text: "음성통화는 첵척 앱에서만 사용 가능합니다."),
        ],
      ),
    );
  }
}

/// **✅ 불릿 포인트 스타일 텍스트**
class BulletPointText extends ConsumerWidget {
  final String text;

  const BulletPointText({super.key, required this.text});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4), // ✅ 항목 간 간격 조절
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("•  ",
              style: TextStyle(fontSize: 14, color: Colors.black)), // ✅ 불릿
          Expanded(
            child: Text(text,
                style: pretendardTextTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w400, color: themeRef.gray600)
                //  const TextStyle(
                //     fontSize: 14, color: Colors.black87), // ✅ 글자 색 조정
                ),
          ),
        ],
      ),
    );
  }
}

// class NoticeSection extends StatelessWidget {
//   const NoticeSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("주의사항",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         SizedBox(height: 8),
//         Text(
//           "- 실제 상담 시작은 상호 협의하에 진행됩니다.\n"
//           "- 커피챗 내용을 요약한 AI 스크립트를 제공합니다.\n"
//           "- 음성통화는 첵척 앱에서만 사용 가능합니다.",
//           style: TextStyle(fontSize: 14, color: Colors.grey),
//         ),
//       ],
//     );
//   }
// }
