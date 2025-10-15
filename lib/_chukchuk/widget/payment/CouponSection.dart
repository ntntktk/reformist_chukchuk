import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class CouponSection extends ConsumerWidget {
  const CouponSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// **📌 "쿠폰 할인" 제목 & 쿠폰 등록 버튼**
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "쿠폰 할인",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {}, // ✅ 쿠폰 등록 액션
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero, // ✅ 버튼 크기 최소화
                minimumSize: const Size(0, 0),
              ),
              child: Text("쿠폰 등록하기",
                  style: pretendardTextTheme.labelLarge?.copyWith(
                    color: themeRef.blue300,
                    // primary300,
                  )
                  // TextStyle(fontSize: 14, color: Colors.blue),
                  ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        /// **📌 쿠폰 정보 카드**
        Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!), // ✅ 테두리 추가
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "사용 가능한 쿠폰이 없습니다.",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const Icon(Icons.chevron_right,
                  color: Colors.grey), // ✅ 화살표 아이콘 추가
            ],
          ),
        ),
      ],
    );
  }
}

// class CouponSection extends StatelessWidget {
//   const CouponSection({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const Text("사용 가능한 쿠폰이 없습니다.",
//               style: TextStyle(fontSize: 14, color: Colors.grey)),
//           TextButton(
//             onPressed: () {},
//             child: const Text("쿠폰 등록하기"),
//           ),
//         ],
//       ),
//     );
//   }
// }
