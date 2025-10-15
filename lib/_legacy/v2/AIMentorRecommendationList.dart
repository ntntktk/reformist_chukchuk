// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/match/profile/MentorProfilePublicScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/widget/finder/AIMentorCard.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:nb_utils/nb_utils.dart';

// /// **AI 추천 멘토 리스트**
// class AIMentorRecommendationList extends ConsumerWidget {
//   const AIMentorRecommendationList({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     final homeState = ref.watch(homeControllerProvider);
//     final user = ref.watch(currentUserProvider);

//     return homeState.when(
//       data: (homeData) {
//         Logger().i("🔍 현재 AI 추천 멘토 개수: ${homeData.recommendedMentors.length}");

//         return Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "AI 추천 멘토",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: themeRef.isDarkMode ? Colors.white : Colors.black,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               SizedBox(
//                 height: 132,
//                 // 180, // ✅ 높이 고정 (UI 맞춤)
//                 child: ListView.separated(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: homeData.recommendedMentors.length,
//                   separatorBuilder: (_, __) => const SizedBox(width: 10),
//                   itemBuilder: (context, index) {
//                     final mentor = homeData.recommendedMentors[index];

//                     return AIMentorCard(mentor: mentor).onTap(() {
//                       // ✅ 멘토 프로필 화면으로 이동
//                       NextScreen.iOS(
//                         context,
//                         CCMentorProfileEditScreen(
//                           user: user,
//                           mentorIdx: mentor.id,
//                         ),
//                         // MentorProfilePublicScreen(mentorId: mentor.id),
//                       );
//                     });
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//       loading: () => const CircularProgressIndicator(),
//       error: (err, stack) => Text("❌ 오류 발생: $err"),
//     );
//   }
// }

// /// **2. AI 추천 멘토 리스트**
// // class AIMentorRecommendationList extends ConsumerWidget {
// //   const AIMentorRecommendationList({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     // final user = ref.watch(currentUserProvider);
// //     final themeRef = ref.watch(themeProvider);
// //     final homeState = ref.watch(homeControllerProvider);

// //     return homeState.when(
// //       data: (homeData) {
// //         Logger().i("🔍 현재 AI 추천 멘토 개수: ${homeData.recommendedMentors.length}");

// //         return Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 "🔮 AI 추천 멘토",
// //                 style: TextStyle(
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.w700,
// //                   color: themeRef.isDarkMode ? Colors.white : Colors.black,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               Container(
// //                 margin: const EdgeInsets.only(top: 8),
// //                 padding: const EdgeInsets.all(8),
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(8),
// //                   color:
// //                       themeRef.isDarkMode ? Colors.grey[900] : Colors.grey[50],
// //                 ),
// //                 height: 160,
// //                 child: ListView.separated(
// //                   scrollDirection: Axis.horizontal,
// //                   itemCount: homeData.recommendedMentors.length,
// //                   // 5, // 예제용
// //                   separatorBuilder: (_, __) => const SizedBox(width: 10),
// //                   itemBuilder: (context, index) {
// //                     final mentor = homeData.recommendedMentors[index];

// //                     return Container(
// //                       width: 240,
// //                       height: 100,
// //                       decoration: BoxDecoration(
// //                         borderRadius: BorderRadius.circular(8),
// //                         color: themeRef.isDarkMode
// //                             ? Colors.grey[900]
// //                             : Colors.grey[50],
// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: Colors.grey.withOpacity(0.2),
// //                             spreadRadius: 2,
// //                             blurRadius: 4,
// //                           ),
// //                         ],
// //                       ),
// //                       child: Padding(
// //                         padding: const EdgeInsets.all(12.0),
// //                         child: Row(
// //                           children: [
// //                             ClipOval(
// //                               child: mentor.profileImage != null
// //                                   ? Image.network(
// //                                       mentor.profileImage!,
// //                                       width: 60,
// //                                       height: 60,
// //                                       fit: BoxFit.cover,
// //                                     )
// //                                   : Container(
// //                                       width: 60,
// //                                       height: 60,
// //                                       color: Colors.grey[300],
// //                                     ),
// //                             ),
// //                             const SizedBox(width: 12),
// //                             Expanded(
// //                               child: Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Text(
// //                                     mentor.name ?? "익명 멘토",
// //                                     // "홍길동",
// //                                     style: TextStyle(
// //                                       fontSize: 16,
// //                                       fontWeight: FontWeight.bold,
// //                                     ),
// //                                   ),
// //                                   SizedBox(height: 4),
// //                                   Text(
// //                                     "${mentor.company ?? "소속 없음"}, ${mentor.jobTitle ?? "직무 정보 없음"}",
// //                                     // "네이버, UX/UI 디자이너",
// //                                     style: TextStyle(
// //                                       fontSize: 12,
// //                                       color: Colors.grey,
// //                                     ),
// //                                   ),
// //                                   SizedBox(height: 6),
// //                                   Text(
// //                                     "✨ 추천 이유: ${mentor.benefits?.join(
// //                                           ", ",
// //                                         ) ?? "경험 많은 멘토"}",
// //                                     // "✨ 추천 이유: 경험 많은 멘토",
// //                                     style: TextStyle(
// //                                       fontSize: 12,
// //                                       color: Colors.blueAccent,
// //                                     ),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ).onTap(
// //                       () {
// //                         // ✅ 멘토 프로필 화면으로 이동
// //                         NextScreen.iOS(context,
// //                             MentorProfilePublicScreen(mentorId: mentor.id));
// //                         // context, MentorProfilePublicScreen(mentor: mentor));
// //                       },
// //                     );
// //                   },
// //                 ),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //       loading: () => const CircularProgressIndicator(),
// //       error: (err, stack) => Text("❌ 오류 발생: $err"),
// //     );
// //   }
// // }
