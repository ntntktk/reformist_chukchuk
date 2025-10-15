// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
// import 'package:lms_app/utils/next_screen.dart';

// /// **📌 최신 후기 리스트**
// class CCHomeLatestReviewList extends ConsumerWidget {
//   final List<CoffeeChatReview> reviews;
//   const CCHomeLatestReviewList({super.key, required this.reviews});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 타이틀
//           const Text(
//             "최신 후기",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),

//           /// 🔹 가로 스크롤 가능한 카드 리스트
//           SizedBox(
//             height: 170, // ✅ 카드 높이 조정
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: reviews.length,
//               itemBuilder: (context, index) {
//                 final review = reviews[index];
//                 return _buildReviewCard(review, context);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 개별 리뷰 카드**
//   Widget _buildReviewCard(CoffeeChatReview review, BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ 클릭 시 상세 페이지 이동
//         NextScreen.iOS(context, const Placeholder()); // 상세 화면으로 변경 가능
//       },
//       child: Container(
//         width: 240, // ✅ 카드 너비 조정
//         padding: const EdgeInsets.all(12),
//         margin: const EdgeInsets.only(right: 12),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.white,
//           border: Border.all(color: Colors.grey[300]!),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// 🔹 멘토 정보
//             Row(
//               children: [
//                 /// 프로필 이미지
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: AssetImage(
//                       'assets/images/img_profile_avatar.png'), // ✅ 기본 이미지
//                 ),
//                 const SizedBox(width: 8),

//                 /// 🔹 텍스트 정보
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           review.reviewerName,
//                           style: const TextStyle(
//                               fontSize: 13, fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(width: 4),
//                         const Icon(Icons.verified,
//                             color: Colors.blue, size: 14), // ✅ 인증 뱃지
//                       ],
//                     ),
//                     Text(
//                       "${review.company} · ${review.jobTitle}",
//                       // "${review.company} · ${review.jobTitle}",
//                       style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 6),

//             /// 🔹 별점 및 진행 시간
//             Row(
//               children: [
//                 _buildStarRating(review.rating),
//                 const SizedBox(width: 6),
//                 _buildTag("${review.sessionDuration}분 커피챗", Colors.grey[300]!),
//               ],
//             ),
//             const SizedBox(height: 8),

//             /// 🔹 후기 내용
//             Text(
//               review.content,
//               maxLines: 3,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(fontSize: 12),
//             ),
//             const SizedBox(height: 6),

//             /// 🔹 리뷰 출처
//             Text(
//               "${review.reviewerName.substring(0, 1)}* 님의 후기",
//               style: TextStyle(fontSize: 11, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// **📌 별점 UI**
//   Widget _buildStarRating(double rating) {
//     return Row(
//       children: List.generate(5, (index) {
//         return Icon(
//           index < rating ? Icons.star : Icons.star_border,
//           color: Colors.orange,
//           size: 16,
//         );
//       }),
//     );
//   }

//   /// **📌 태그 UI (예: "30분 커피챗")**
//   Widget _buildTag(String text, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         text,
//         maxLines: 1,
//         overflow: TextOverflow.ellipsis,
//         style: const TextStyle(fontSize: 12, color: Colors.black),
//       ),
//     );
//   }
// }
