import 'package:flutter/material.dart';

/// **하단 리뷰 및 구매확정 버튼**
/// **🔹 리뷰 태그 버튼**
import 'package:flutter/material.dart';

/// **리뷰 액션 버튼**
class ActionButton extends StatelessWidget {
  final String text;
  final bool isPrimary;
  final VoidCallback? onPressed;

  const ActionButton({
    super.key,
    required this.text,
    required this.isPrimary,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        backgroundColor: isPrimary ? Colors.blue : Colors.grey[200],
        foregroundColor: isPrimary ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }
}

// class ActionButton extends StatelessWidget {
//   final String text;
//   final bool isPrimary;
//   final VoidCallback onPressed;

//   const ActionButton({
//     super.key,
//     required this.text,
//     required this.isPrimary,
//     required this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: Container(
//         height: 50,
//         decoration: BoxDecoration(
//           color: isPrimary ? Colors.black : Colors.grey[300],
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Center(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 16,
//               color: isPrimary ? Colors.white : Colors.black,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class ReviewActionButtons extends StatelessWidget {
//   final VoidCallback onReview;
//   final VoidCallback onConfirmPurchase;

//   const ReviewActionButtons({
//     super.key,
//     required this.onReview,
//     required this.onConfirmPurchase,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: OutlinedButton(
//             onPressed: onReview,
//             style: OutlinedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               side: const BorderSide(color: Colors.black),
//             ),
//             child: const Text("리뷰작성", style: TextStyle(fontSize: 16)),
//           ),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: OutlinedButton(
//             onPressed: onConfirmPurchase,
//             style: OutlinedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               backgroundColor: Colors.grey[300],
//               side: const BorderSide(color: Colors.black),
//             ),
//             child: const Text("구매확정",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           ),
//         ),
//       ],
//     );
//   }
// }
