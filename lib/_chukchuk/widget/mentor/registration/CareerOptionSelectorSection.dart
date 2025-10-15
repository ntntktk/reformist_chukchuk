import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'OptionCard.dart';

class CareerOptionSelectorSection extends StatelessWidget {
  final String? selectedMethod;
  final Function(String) onSelect;

  const CareerOptionSelectorSection({
    super.key,
    required this.selectedMethod,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: OptionCard(
              method: "nhis",
              title: "건강보험공단에서\n경력 불러오기",
              badge: "경력 인증 배지",
              imageAsset: "assets/images/nhis_logo.png",
              isSelected: selectedMethod == "nhis",
              onTap: () => onSelect("nhis"),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: OptionCard(
              method: "manual",
              title: "명함으로\n경력 등록하기",
              imageAsset: "assets/images/card_icon.png",
              isSelected: selectedMethod == "manual",
              onTap: () => onSelect("manual"),
            ),
          ),
        ],
      ),
    );
  }
}

// class CareerOptionSelectorSection extends StatelessWidget {
//   final String? selectedMethod;
//   final Function(String) onSelect;

//   const CareerOptionSelectorSection({
//     super.key,
//     required this.selectedMethod,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Row(
//           children: [
//             Expanded(
//                 child: OptionCard(
//               method: "nhis",
//               title: "건강보험공단에서\n경력 불러오기",
//               badge: "경력 인증 배지",
//               icon: Icons.verified,
//               isSelected: selectedMethod == "nhis",
//               onTap: () => onSelect("nhis"),
//             )),
//             SizedBox(width: 8.w),
//             Expanded(
//                 child: OptionCard(
//               method: "manual",
//               title: "명함으로\n경력 등록하기",
//               icon: Icons.badge_outlined,
//               isSelected: selectedMethod == "manual",
//               onTap: () => onSelect("manual"),
//             )),
//           ],
//         ),
//       ),
//     );
//   }
// }
