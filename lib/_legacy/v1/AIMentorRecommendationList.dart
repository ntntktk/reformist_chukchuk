// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/page/match/profile/MentorProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:nb_utils/nb_utils.dart';

// /// **2. AI 추천 멘토 리스트**
// class AIMentorRecommendationList extends ConsumerWidget {
//   const AIMentorRecommendationList({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // final user = ref.watch(currentUserProvider);
//     final themeRef = ref.watch(themeProvider);
//     final homeState = ref.watch(homeControllerProvider);

//     return homeState.when(
//       data: (homeData) {
//         Logger().i("🔍 현재 AI 추천 멘토 개수: ${homeData.recommendedMentors.length}");

//         return Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "🔮 AI 추천 멘토",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: themeRef.isDarkMode ? Colors.white : Colors.black,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Container(
//                 margin: const EdgeInsets.only(top: 8),
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   color:
//                       themeRef.isDarkMode ? Colors.grey[900] : Colors.grey[50],
//                 ),
//                 height: 160,
//                 child: ListView.separated(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: homeData.recommendedMentors.length,
//                   // 5, // 예제용
//                   separatorBuilder: (_, __) => const SizedBox(width: 10),
//                   itemBuilder: (context, index) {
//                     final mentor = homeData.recommendedMentors[index];

//                     return Container(
//                       width: 240,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(8),
//                         color: themeRef.isDarkMode
//                             ? Colors.grey[900]
//                             : Colors.grey[50],
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.2),
//                             spreadRadius: 2,
//                             blurRadius: 4,
//                           ),
//                         ],
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(12.0),
//                         child: Row(
//                           children: [
//                             ClipOval(
//                               child: mentor.profileImage != null
//                                   ? Image.network(
//                                       mentor.profileImage!,
//                                       width: 60,
//                                       height: 60,
//                                       fit: BoxFit.cover,
//                                     )
//                                   : Container(
//                                       width: 60,
//                                       height: 60,
//                                       color: Colors.grey[300],
//                                     ),
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     mentor.name ?? "익명 멘토",
//                                     // "홍길동",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   SizedBox(height: 4),
//                                   Text(
//                                     "${mentor.company ?? "소속 없음"}, ${mentor.jobTitle ?? "직무 정보 없음"}",
//                                     // "네이버, UX/UI 디자이너",
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                   SizedBox(height: 6),
//                                   Text(
//                                     "✨ 추천 이유: ${mentor.benefits?.join(
//                                           ", ",
//                                         ) ?? "경험 많은 멘토"}",
//                                     // "✨ 추천 이유: 경험 많은 멘토",
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.blueAccent,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ).onTap(
//                       () {
//                         // ✅ 멘토 프로필 화면으로 이동
//                         NextScreen.iOS(context,
//                             MentorProfilePublicScreen(mentorId: mentor.id));
//                         // context, MentorProfilePublicScreen(mentor: mentor));
//                       },
//                     );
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
//     // Padding(
//     //   padding: const EdgeInsets.all(8.0),
//     //   child: Column(
//     //     crossAxisAlignment: CrossAxisAlignment.start,
//     //     children: [
//     //       const Text(
//     //         "🔮 AI 추천 멘토",
//     //         style: TextStyle(
//     //           fontSize: 18,
//     //           fontWeight: FontWeight.w700,
//     //         ),
//     //       ),
//     //       const SizedBox(height: 8),
//     //       Container(
//     //         height: 160,
//     //         child: ListView.separated(
//     //           scrollDirection: Axis.horizontal,
//     //           itemCount: 5, // 예제용
//     //           separatorBuilder: (_, __) => const SizedBox(width: 10),
//     //           itemBuilder: (context, index) {
//     //             return Container(
//     //               width: 240,
//     //               decoration: BoxDecoration(
//     //                 borderRadius: BorderRadius.circular(8),
//     //                 color: Colors.grey[50],
//     //                 boxShadow: [
//     //                   BoxShadow(
//     //                     color: Colors.grey.withOpacity(0.2),
//     //                     spreadRadius: 2,
//     //                     blurRadius: 4,
//     //                   ),
//     //                 ],
//     //               ),
//     //               child: Padding(
//     //                 padding: const EdgeInsets.all(12.0),
//     //                 child: Row(
//     //                   children: [
//     //                     ClipOval(
//     //                       child: Container(
//     //                         width: 60,
//     //                         height: 60,
//     //                         color: Colors.grey[300],
//     //                       ),
//     //                     ),
//     //                     const SizedBox(width: 12),
//     //                     Expanded(
//     //                       child: Column(
//     //                         crossAxisAlignment: CrossAxisAlignment.start,
//     //                         children: const [
//     //                           Text(
//     //                             "홍길동",
//     //                             style: TextStyle(
//     //                               fontSize: 16,
//     //                               fontWeight: FontWeight.bold,
//     //                             ),
//     //                           ),
//     //                           SizedBox(height: 4),
//     //                           Text(
//     //                             "네이버, UX/UI 디자이너",
//     //                             style: TextStyle(
//     //                               fontSize: 12,
//     //                               color: Colors.grey,
//     //                             ),
//     //                           ),
//     //                           SizedBox(height: 6),
//     //                           Text(
//     //                             "✨ 추천 이유: 경험 많은 멘토",
//     //                             style: TextStyle(
//     //                               fontSize: 12,
//     //                               color: Colors.blueAccent,
//     //                             ),
//     //                           ),
//     //                         ],
//     //                       ),
//     //                     ),
//     //                   ],
//     //                 ),
//     //               ),
//     //             ).onTap(
//     //               () {
//     //                 // ✅ 멘토 프로필 화면으로 이동
//     //                 NextScreen.iOS(context, MentorProfilePublicScreen());
//     //               },
//     //             );
//     //           },
//     //         ),
//     //       ),
//     //     ],
//     //   ),
//     // );
//   }
// }

// // class AIMentorRecommendationList extends StatelessWidget {
// //   const AIMentorRecommendationList({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("AI 추천 멘토",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           SizedBox(
// //             height: 140 + 5 + 12,
// //             child: ListView.builder(
// //               scrollDirection: Axis.horizontal,
// //               itemCount: 3,
// //               itemBuilder: (context, index) {
// //                 return Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
// //                   child: Column(
// //                     children: [
// //                       Container(
// //                         width: 100,
// //                         height: 100,
// //                         decoration: const BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           color: Colors.grey,
// //                         ),
// //                       ),
// //                       const SizedBox(height: 5),
// //                       const Text("홍길동"),
// //                       const Text("네이버, UXUI디자인",
// //                           style: TextStyle(fontSize: 12, color: Colors.grey)),
// //                     ],
// //                   ),
// //                 ).onTap(
// //                   () {
// //                     // ✅ 멘토 프로필 화면으로 이동
// //                     NextScreen.iOS(context, MentorProfilePublicScreen());
// //                   },
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
