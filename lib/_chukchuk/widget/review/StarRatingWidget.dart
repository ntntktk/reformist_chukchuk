import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class StarRatingWidget extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const StarRatingWidget({
    super.key,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("별점 리뷰",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(5, (index) {
            return IconButton(
              icon: Image.asset(
                index < rating
                    ? 'assets/images/ic_star_active.png' // 활성화 별
                    : 'assets/images/ic_star_inactive.png', // 비활성화 별
                width: 32,
                height: 32,
              ),
              onPressed: () => onRatingChanged(index + 1),
            );
          }),
        ),
      ],
    );
  }
}

// class StarRatingWidget extends StatelessWidget {
//   final int rating;
//   final ValueChanged<int> onRatingChanged;

//   const StarRatingWidget({
//     super.key,
//     required this.rating,
//     required this.onRatingChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("별점 리뷰",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: List.generate(5, (index) {
//             return IconButton(
//               icon: Icon(
//                 index < rating ? LineIcons.star_1 : LineIcons.star,
//                 // Icons.star : Icons.star_border,
//                 color: Colors.amber,
//                 size: 32,
//               ),
//               onPressed: () => onRatingChanged(index + 1),
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
