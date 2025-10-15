import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class CCFilterButton extends StatelessWidget {
  final String label;
  final String selectedValue;
  final VoidCallback onTap;

  const CCFilterButton({
    required this.label,
    required this.selectedValue,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedValue != label;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color:
                isSelected ? const Color(0xFF3366FF) : const Color(0xFFD9D9D9),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedValue,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.arrow_drop_down, size: 18),
          ],
        ),
      ),
    );
  }
}

/// **📌 필터 버튼 (재사용 가능)**
// class CCFilterButton extends ConsumerWidget {
//   final String label;
//   final String selectedValue;
//   final VoidCallback onTap;

//   const CCFilterButton({
//     super.key,
//     required this.label,
//     required this.selectedValue,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         decoration: BoxDecoration(
//           border: Border.all(color: themeRef.gray100
//               //  Color(0xffEDF0F3)
//               // Colors.grey[400]!,
//               ),
//           borderRadius: BorderRadius.circular(8),
//           color: selectedValue.isEmpty ? Colors.white : Colors.blue[50],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               selectedValue.isEmpty ? label : "$label: $selectedValue",
//               style: TextStyle(
//                 color: selectedValue.isEmpty ? themeRef.gray500 : Colors.blue,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(width: 6),
//             Icon(Icons.keyboard_arrow_down, color: themeRef.gray500
//                 //  Colors.grey[600]
//                 ),
//           ],
//         ),
//       ),
//     );
//   }
// }
