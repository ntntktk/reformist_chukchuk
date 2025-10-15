import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **멘토/멘티의 정보를 표시하는 위젯**
class ParticipantCard extends ConsumerWidget {
  final String profileLetter;
  final String name;
  final bool isSelected;

  const ParticipantCard({
    super.key,
    required this.profileLetter,
    required this.name,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider); // ✅ 테마 프로바이더에서 색상 가져오기
    final primaryColor = theme.primaryColor; // ✅ primaryColor 적용

    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.grey[200], // ✅ 활성화된 경우 배경색 변경
        border: Border.all(
          color: isSelected
              ? primaryColor
              : Colors.transparent, // ✅ primaryColor 테두리 적용
          width: 3, // ✅ 강조된 테두리 두께 설정
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: primaryColor.withOpacity(0.3), // ✅ 강조된 그림자 효과 추가
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: isSelected
                ? primaryColor
                : Colors.grey[400], // ✅ 선택된 경우 프로필 색 변경
            child: Text(
              profileLetter,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color:
                  isSelected ? primaryColor : Colors.black, // ✅ 선택된 경우 글씨 색 변경
            ),
          ),
        ],
      ),
    );
  }
}

/// **멘토/멘티의 정보를 표시하는 위젯**
// class ParticipantCard extends StatelessWidget {
//   final String profileLetter;
//   final String name;
//   final bool isSelected;

//   const ParticipantCard({
//     super.key,
//     required this.profileLetter,
//     required this.name,
//     required this.isSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 140,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: isSelected ? Colors.white : Colors.grey[200],
//         border: Border.all(
//           color: isSelected ? Colors.grey.shade600 : Colors.transparent,
//           width: 2,
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundColor: Colors.grey[400],
//             child: Text(
//               profileLetter,
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             name,
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
