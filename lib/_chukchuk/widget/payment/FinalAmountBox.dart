import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 최종 결제 금액 박스 위젯**
class FinalAmountBox extends ConsumerWidget {
  final int amount; // ✅ 최종 결제 금액

  const FinalAmountBox({
    super.key,
    required this.amount, // ✅ 필수 파라미터
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider); // ✅ 테마 참조
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// **📌 "최종 결제금액" 제목**
        const Text(
          "최종 결제금액",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        /// **📌 결제 금액 박스**
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300), // ✅ 테두리 추가
            borderRadius: BorderRadius.circular(8), // ✅ 둥근 모서리
          ),
          child: Column(
            children: [
              /// **📌 상품 금액**
              _buildAmountRow("상품 금액", "$amount 원",
                  textColor: themeRef.gray500, fontWeight: FontWeight.normal),

              /// **📌 구분선**
              const Divider(height: 1, color: Colors.grey),

              /// **📌 결제 금액 (굵은 글씨)**
              _buildAmountRow("결제 금액", "$amount 원",
                  textColor: themeRef.gray900, fontWeight: FontWeight.bold),
            ],
          ),
        ),
      ],
    );
  }

  /// **📌 금액 정보 행 생성 함수**
  Widget _buildAmountRow(String label, String value,
      {Color textColor = Colors.black,
      FontWeight fontWeight = FontWeight.bold}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: pretendardTextTheme.bodyLarge?.copyWith(color: textColor)),
          Text(
            value,
            style: label == "상품 금액"
                ? pretendardTextTheme.bodyLarge?.copyWith(
                    color: textColor,
                    fontWeight: fontWeight,
                  )
                : pretendardTextTheme.headlineMedium?.copyWith(
                    color: textColor,
                    fontWeight: fontWeight,
                  ),

            // TextStyle(
            //     fontSize: 16, fontWeight: fontWeight, color: textColor,),
          ),
        ],
      ),
    );
  }
}

// class FinalAmountBox extends StatelessWidget {
//   final int amount; // ✅ 외부에서 전달받을 최종 결제 금액

//   const FinalAmountBox({
//     super.key,
//     required this.amount, // ✅ 필수 파라미터로 변경
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("상품 금액", style: TextStyle(fontSize: 14)),
//           const SizedBox(height: 5),
//           Text(
//             '$amount', // ✅ 동적 데이터 적용
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
