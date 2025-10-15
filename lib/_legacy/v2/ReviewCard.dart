// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';

// /// **📌 개별 리뷰 카드**
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// /// **📌 개별 리뷰 카드**
// class CCReviewCard extends ConsumerWidget {
//   final ReviewModel review;

//   const CCReviewCard({super.key, required this.review});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     /// ✅ 커피챗 세션 비동기 데이터 가져오기 (StateNotifier 직접 수정 X)
//     final chatSessionAsync =
//         ref.watch(getChatSessionProvider(review.sessionId));
//     final themeRef = ref.watch(themeProvider);

//     return chatSessionAsync.when(
//         data: (session) {
//           return Column(
//             children: [
//               /// 리뷰 카드 (패딩 적용)
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// 🔹 리뷰 제목 (리뷰어 이름 + 더보기 아이콘)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           review.reviewerName,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const Icon(Icons.more_vert, color: Colors.grey),
//                       ],
//                     ),

//                     const SizedBox(height: 4),

//                     /// 🔹 별점 + 작성일
//                     Row(
//                       children: [
//                         _buildStars(review.rating),
//                         const SizedBox(width: 6),
//                         Text(
//                           _formatDate(review.createdAt),
//                           style:
//                               const TextStyle(fontSize: 14, color: Colors.grey),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 6),

//                     /// 🔹 커피챗 정보 (세션 시간)
//                     Text(
//                       "${session.duration}분 커피챗",
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.blue,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     /// 🔹 리뷰 내용 (최대 3줄 제한)
//                     Text(
//                       review.content,
//                       style:
//                           const TextStyle(fontSize: 14, color: Colors.black87),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),

//               /// 🔹 구분선
//               const Divider(height: 1, thickness: 1, color: Colors.grey),
//             ],
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error, _) => Column(
//               children: [
//                 /// 리뷰 카드 (패딩 적용)
//                 Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /// 🔹 리뷰 제목 (리뷰어 이름 + 더보기 아이콘)
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             review.reviewerName,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const Icon(Icons.more_vert, color: Colors.grey),
//                         ],
//                       ),

//                       const SizedBox(height: 4),

//                       /// 🔹 별점 + 작성일
//                       Row(
//                         children: [
//                           _buildStars(review.rating),
//                           const SizedBox(width: 6),
//                           Text(
//                             _formatDate(review.createdAt),
//                             style: const TextStyle(
//                                 fontSize: 14, color: Colors.grey),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 6),

//                       /// 🔹 커피챗 정보 (세션 시간)
//                       Text(
//                         "20분 커피챗",
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: themeRef.primaryColor,
//                           //  Colors.blue,
//                         ),
//                       ),

//                       SizedBox(height: 10.h),

//                       /// 🔹 리뷰 내용 (최대 3줄 제한)
//                       Text(
//                         review.content,
//                         style: const TextStyle(
//                             fontSize: 14, color: Colors.black87),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       SizedBox(height: 16.h),
//                     ],
//                   ),
//                 ),

//                 /// 🔹 구분선
//                 Divider(height: 1, thickness: 1, color: themeRef.gray100),
//               ],
//             )
//         // const SizedBox.shrink(), // 에러 발생 시 아무것도 표시하지 않음
//         );
//   }

//   /// **📌 별점 표시 위젯**
//   Widget _buildStars(double rating) {
//     return Row(
//       children: List.generate(
//         5,
//         (index) => Padding(
//           padding: EdgeInsets.only(right: 4),
//           child: SvgPicture.asset('assets/images/ic_star_active.svg',
//               width: 16,
//               height: 16,
//               color: index < rating.floor() ? Colors.amber : Colors.grey),
//         ),
//         // Icon(
//         //   index < rating.floor() ? Icons.star : Icons.star_border,
//         //   size: 18,
//         //   color: Colors.amber,
//         // ),
//       ),
//     );
//   }

//   /// **📌 날짜 포맷 변환**
//   String _formatDate(DateTime date) {
//     return DateFormat('y년 M월 d일').format(date);
//   }
// }

// /// **📌 비동기 Provider로 변경**
// /// **📌 비동기 Provider로 변경 (nullable 처리)**
// final getChatSessionProvider = FutureProvider.family<CoffeeChatSession, String>(
//     (ref, chatSessionId) async {
//   final coffeeChatController = ref.read(coffeeChatControllerProvider.notifier);

//   /// ✅ `null` 방지를 위해 기본값 제공
//   final session = await coffeeChatController.getChatSession(chatSessionId);
//   if (session == null) {
//     throw Exception("❌ 세션을 찾을 수 없음");
//   }

//   return session;
// });

// // final getChatSessionProvider = FutureProvider.family<CoffeeChatSession, String>(
// //     (ref, chatSessionId) async {
// //   final coffeeChatController = ref.read(coffeeChatControllerProvider.notifier);
// //   return await coffeeChatController.getChatSession(chatSessionId);
// // });

// // class CCReviewCard extends ConsumerWidget {
// //   final ReviewModel review;

// //   const CCReviewCard({super.key, required this.review});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return FutureBuilder(
// //         future: ref
// //             .watch(coffeeChatControllerProvider.notifier)
// //             .getChatSession(review.sessionId),
// //         builder: (context, snapshot) {
// //           if (snapshot.connectionState == ConnectionState.waiting) {
// //             return const Center(child: CircularProgressIndicator());
// //           }
// //           if (snapshot.hasError) {
// //             return Text("Error: ${snapshot.error}");
// //           }
// //           final session = snapshot.data as CoffeeChatSession;
// //           return Padding(
// //             padding: const EdgeInsets.symmetric(vertical: 8),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 /// 🔹 리뷰 헤더 (작성자 + 별점 + 시간)
// //                 Row(
// //                   children: [
// //                     Text(
// //                       review.reviewerName,
// //                       style: const TextStyle(
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: 14,
// //                       ),
// //                     ),
// //                     const SizedBox(width: 6),
// //                     _buildStars(review.rating),
// //                     const Spacer(),
// //                     Text(
// //                       "1일 전", // TODO: 상대적 시간 변환 필요
// //                       style: const TextStyle(color: Colors.grey, fontSize: 12),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 4),

// //                 /// 🔹 커피챗 시간
// //                 Text(
// //                   "${session.duration}분 커피챗",
// //                   style: const TextStyle(
// //                     color: Colors.blue,
// //                     fontSize: 12,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 6),

// //                 /// 🔹 리뷰 내용
// //                 Text(
// //                   review.content,
// //                   style: const TextStyle(fontSize: 14),
// //                   maxLines: 2,
// //                   overflow: TextOverflow.ellipsis,
// //                 ),

// //                 const SizedBox(height: 4),

// //                 const Divider(),
// //               ],
// //             ),
// //           );
// //         });
// //   }

// //   /// **📌 별점 표시 위젯**
// //   Widget _buildStars(double rating) {
// //     return Row(
// //       children: List.generate(
// //         5,
// //         (index) => Icon(
// //           index < rating.floor() ? Icons.star : Icons.star_border,
// //           size: 16,
// //           color: Colors.amber,
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class CCReviewCard extends ConsumerWidget {
// //   final ReviewModel review;

// //   const CCReviewCard({super.key, required this.review});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return FutureBuilder(
// //         future: ref
// //             .watch(coffeeChatControllerProvider.notifier)
// //             .getChatSession(review.sessionId),
// //         builder: (context, snapshot) {
// //           if (snapshot.connectionState == ConnectionState.waiting) {
// //             return const Center(child: CircularProgressIndicator());
// //           }
// //           if (snapshot.hasError) {
// //             return Text("Error: ${snapshot.error}");
// //           }
// //           final session = snapshot.data as CoffeeChatSession;
// //           return Card(
// //             margin: const EdgeInsets.symmetric(vertical: 6),
// //             shape:
// //                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //             child: Padding(
// //               padding: const EdgeInsets.all(12),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   /// 🔹 리뷰 헤더 (커피챗 시간 + 별점)
// //                   Row(
// //                     children: [
// //                       Text(
// //                         "${session.duration}분 커피챗",
// //                         style: const TextStyle(
// //                             fontWeight: FontWeight.bold, fontSize: 14),
// //                       ),
// //                       const Spacer(),
// //                       _buildStars(review.rating),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 6),

// //                   /// 🔹 리뷰 텍스트
// //                   Text(
// //                     review.content,
// //                     style: const TextStyle(fontSize: 14),
// //                     maxLines: 2,
// //                     overflow: TextOverflow.ellipsis,
// //                   ),

// //                   const SizedBox(height: 6),

// //                   /// 🔹 리뷰 작성자 및 날짜
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text(review.reviewerName,
// //                           style: const TextStyle(color: Colors.grey)),
// //                       Text(review.createdAt.toIso8601String(),
// //                           style: const TextStyle(color: Colors.grey)),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         });
// //   }

// //   /// **📌 별점 표시 위젯**
// //   Widget _buildStars(double rating) {
// //     return Row(
// //       children: List.generate(
// //         5,
// //         (index) => Icon(
// //           index < rating.floor() ? Icons.star : Icons.star_border,
// //           size: 16,
// //           color: Colors.amber,
// //         ),
// //       ),
// //     );
// //   }
// // }
