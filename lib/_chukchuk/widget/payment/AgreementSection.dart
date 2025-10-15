import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/widget/payment/AgreementCheckboxTile.dart';
import 'package:lms_app/theme/theme_provider.dart';

class AgreementSection extends ConsumerWidget {
  final bool isAllChecked;
  final List<bool> agreements;
  final Function(bool?) toggleAll;
  final Function(int, bool?) toggleSingle;

  const AgreementSection({
    super.key,
    required this.isAllChecked,
    required this.agreements,
    required this.toggleAll,
    required this.toggleSingle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// **📌 전체 동의 (필수)**
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border(bottom: BorderSide(color: themeRef.gray100)),
            // Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                    value: isAllChecked,
                    onChanged: toggleAll,
                    activeColor: themeRef.primaryColor,
                    //  Colors.black,
                  ),
                  const Text(
                    "아래 내용에 전체 동의합니다.",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Spacer(),
              const Text(
                "필수동의",
                style: TextStyle(fontSize: 14, color: Colors.red),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        /// **📌 개별 약관 동의 목록**
        Column(
          children: List.generate(agreements.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: AgreementCheckboxTile(
                title: "척척 서비스 이용 약관 동의",
                isMandatory: index == 0,
                isChecked: agreements[index],
                onChanged: (value) => toggleSingle(index, value),
                onViewDetails: () {},
              ),
            );
          }),
        ),

        const SizedBox(height: 20),

        /// **📌 추가 유의사항**
        const Text(
          "유의사항",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          "• 해당 상품은 상담 과정에서 첵척에게 개인정보 제공이 필요할 수 있습니다.\n"
          "• 청약철회 등 환불 기준은 상품 상세 페이지의 “철약철회 등 환불 안내”를 참고해 주시기 바랍니다.",
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}

// class AgreementSection extends StatelessWidget {
//   final bool isAllChecked;
//   final List<bool> agreements;
//   final Function(bool?) toggleAll;
//   final Function(int, bool?) toggleSingle;

//   const AgreementSection({
//     super.key,
//     required this.isAllChecked,
//     required this.agreements,
//     required this.toggleAll,
//     required this.toggleSingle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Checkbox(value: isAllChecked, onChanged: toggleAll),
//             const Text("아래 내용에 전체 동의합니다."),
//           ],
//         ),
//         Column(
//           children: List.generate(agreements.length, (index) {
//             return AgreementCheckboxTile(
//               title: "약관 ${index + 1}",
//               isMandatory: index == 0,
//               isChecked: agreements[index],
//               onChanged: (value) => toggleSingle(index, value),
//               onViewDetails: () {},
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
