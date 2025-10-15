import 'package:flutter/material.dart';

/// **리뷰 태그 선택 버튼**
import 'package:flutter/material.dart';

/// **리뷰 태그 선택 버튼**
class ReviewTagButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const ReviewTagButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : Colors.white,
          border: Border.all(color: isSelected ? Colors.blue : Colors.black),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

// class ReviewTagButton extends StatelessWidget {
//   final String text;

//   const ReviewTagButton({super.key, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       width: double.infinity,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.black),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Center(
//         child: Text(
//           text,
//           style: const TextStyle(fontSize: 16),
//         ),
//       ),
//     );
//   }
// }

// class ReviewTagButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;

//   const ReviewTagButton(
//       {super.key, required this.text, required this.onPressed});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: OutlinedButton(
//         onPressed: onPressed,
//         style: OutlinedButton.styleFrom(
//           minimumSize: const Size(double.infinity, 44),
//           side: const BorderSide(color: Colors.black, width: 1.2),
//         ),
//         child: Text(
//           text,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//         ),
//       ),
//     );
//   }
// }
