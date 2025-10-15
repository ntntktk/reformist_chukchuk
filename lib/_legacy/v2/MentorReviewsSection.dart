// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/review/review_controller.dart';

// import 'ReviewOverview.dart';
// import 'ReviewList.dart';

// /// **📌 리뷰 섹션 (MentorReviewsSection)**
// class MentorReviewsSection extends ConsumerWidget {
//   final String mentorId;

//   const MentorReviewsSection({super.key, required this.mentorId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final reviewsAsyncValue = ref.watch(mentorReviewsProvider(mentorId));

//     return reviewsAsyncValue.when(
//       data: (reviews) {
//         // if (reviews?.isEmpty ?? true) {
//         //   return const Center(child: Text("아직 리뷰가 없습니다."));
//         // }

//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// **🔹 리뷰 개요 (Summary + Keywords)**
//               ReviewOverview(
//                 averageRating: 4.5,
//                 reviewCount: reviews.length,
//                 keywords: ["인사", "HR", "대기업", "지방대", "취업"],
//               ),

//               const SizedBox(height: 16),

//               /// **🔹 리뷰 리스트**
//               ReviewList(reviews: reviews),
//             ],
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, _) => Center(child: Text('리뷰 불러오기 실패: $error')),
//     );
//   }
// }

// // class MentorReviewsSection extends ConsumerWidget {
// //   final String mentorId;

// //   const MentorReviewsSection({super.key, required this.mentorId});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final reviewsAsyncValue = ref.watch(mentorReviewsProvider(mentorId));

// //     return reviewsAsyncValue.when(
// //       data: (reviews) {
// //         if (reviews?.isEmpty ?? true) {
// //           return const Center(child: Text("아직 리뷰가 없습니다."));
// //         }

// //         return Padding(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               /// 🔹 리뷰 섹션 제목
// //               const SectionTitle(title: "리뷰"),

// //               const SizedBox(height: 10),

// //               /// 🔹 리뷰 통계 및 정렬 필터
// //               const CCReviewSummaryAndFilter(),

// //               const SizedBox(height: 10),

// //               /// 🔹 리뷰 리스트
// //               Column(
// //                 children: reviews
// //                     .map((review) => CCReviewCard(review: review))
// //                     .toList(),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (error, _) => Center(child: Text('리뷰 불러오기 실패: $error')),
// //     );
// //   }
// // }
