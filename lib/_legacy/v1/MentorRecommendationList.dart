// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/finder/MentorFinderScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';

// /// **📌 맞춤 멘토 추천 리스트**
// class CCHomeMentorRecommendationList extends ConsumerWidget {
//   final List<MentorModel> mentors;
//   const CCHomeMentorRecommendationList({super.key, required this.mentors});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     final user = ref.watch(currentUserProvider);
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
//       // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "${user?.fullName} 님 맞춤 멘토",
//             // "맞춤 멘토 ${mentors.length}명",
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             height: 180, // ✅ 프로필 카드 높이 조정
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: mentors.length,
//               itemBuilder: (context, index) {
//                 final mentor = mentors[index];
//                 return _buildMentorCard(mentor, context, themeRef);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 개별 멘토 카드**
//   Widget _buildMentorCard(
//       MentorModel mentor, BuildContext context, ThemeProviderState themeRef) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ 멘토 클릭 시 상세 페이지 이동
//         NextScreen.iOS(context, MentorSearchScreen());
//       },
//       child: Container(
//         width: 129, // ✅ 카드 너비 조정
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
//         child: Stack(
//           children: [
//             Positioned.fill(
//                 child: Column(
//               children: [
//                 Stack(
//                   children: [
//                     CircleAvatar(
//                       radius: 30,
//                       backgroundImage: AssetImage(
//                         'assets/images/img_profile_avatar.png', // ✅ 기본 프로필 이미지
//                       ),
//                     ),
//                     // ✅ 활성 상태를 나타내는 파란색 도트
//                     Positioned(
//                       top: 5,
//                       right: 5,
//                       child: Container(
//                         width: 10,
//                         height: 10,
//                         decoration: BoxDecoration(
//                           color: themeRef.primaryColor,
//                           //  Colors.blue,
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   mentor.name,
//                   style: const TextStyle(
//                       fontSize: 14, fontWeight: FontWeight.bold),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Flexible(
//                       child: _buildTag(mentor.company, Color(0xffD7F4DF)
//                           // themeRef.secondaryColor,
//                           // Colors.green[200]!,
//                           ),
//                     ),
//                     SizedBox(width: 4),
//                     Flexible(
//                       child: _buildTag(mentor.jobTitle, Colors.grey[300]!),
//                     )
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//               ],
//             )),
//             // ✅ 북마크 아이콘
//             Positioned(
//               top: 0,
//               right: 0,
//               child: Icon(
//                   mentor.isBookmarked == true
//                       ? Icons.bookmark
//                       : Icons.bookmark_border,
//                   size: 20,
//                   color: mentor.isBookmarked == true
//                       ? themeRef.primaryBgColor
//                       : Color(0xffDBDBDB)
//                   // themeRef.greyBgColor,
//                   ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// **📌 태그 UI (회사 / 직무)**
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

// /// **📌 맞춤 멘토 추천 리스트**
// // class CCHomeMentorRecommendationList extends StatelessWidget {
// //   final List<MentorModel> mentors;
// //   const CCHomeMentorRecommendationList({super.key, required this.mentors});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("맞춤 멘토 ${mentors.length}명",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           SizedBox(
// //             height: 160,
// //             child: ListView.builder(
// //               scrollDirection: Axis.horizontal,
// //               itemCount: mentors.length,
// //               itemBuilder: (context, index) {
// //                 final mentor = mentors[index];
// //                 return Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
// //                   child: Column(
// //                     children: [
// //                       CircleAvatar(
// //                         radius: 45,
// //                         backgroundImage: mentor.profileImage != null
// //                             ? NetworkImage(mentor.profileImage!)
// //                             : null,
// //                         backgroundColor:
// //                             mentor.profileImage == null ? Colors.grey : null,
// //                         child: mentor.profileImage == null
// //                             ? const Icon(Icons.person,
// //                                 size: 40, color: Colors.white)
// //                             : null,
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Text(
// //                         mentor.name,
// //                         style: const TextStyle(
// //                             fontSize: 14, fontWeight: FontWeight.bold),
// //                       ),
// //                       Text(
// //                         "${mentor.company}, ${mentor.jobTitle}",
// //                         style:
// //                             const TextStyle(fontSize: 12, color: Colors.grey),
// //                       ),
// //                     ],
// //                   ),
// //                 ).onTap(
// //                   () {
// //                     NextScreen.iOS(
// //                       context,
// //                       MentorSearchScreen(),
// //                     );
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

// // class MentorRecommendationList extends StatelessWidget {
// //   final List<MentorModel> mentors;
// //   const MentorRecommendationList({super.key, required this.mentors});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("맞춤 멘토 ${mentors.length}명",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           SizedBox(
// //             height: 140 + 5 + 12,
// //             child: ListView.builder(
// //               scrollDirection: Axis.horizontal,
// //               itemCount: mentors.length,
// //               itemBuilder: (context, index) {
// //                 final mentor = mentors[index];
// //                 return Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
// //                   child: Column(
// //                     children: [
// //                       Container(
// //                         width: 100,
// //                         height: 100,
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           image: mentor.profileImage != null
// //                               ? DecorationImage(
// //                                   image: NetworkImage(mentor.profileImage!),
// //                                   fit: BoxFit.cover,
// //                                 )
// //                               : null,
// //                           color:
// //                               mentor.profileImage == null ? Colors.grey : null,
// //                         ),
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Text(mentor.name,
// //                           style: TextStyle(
// //                               fontSize: 14, fontWeight: FontWeight.bold)),
// //                       Text("${mentor.company}, ${mentor.jobTitle}",
// //                           style: const TextStyle(
// //                               fontSize: 12, color: Colors.grey)),
// //                     ],
// //                   ),
// //                 ).onTap(
// //                   () {
// //                     // ✅ 멘토 프로필 화면으로 이동
// //                     NextScreen.iOS(
// //                       context,
// //                       MentorSearchScreen(
// //                           // mentorId: mentor.id,
// //                           ),
// //                     );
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

// // class MentorRecommendationList extends StatelessWidget {
// //   final List<MentorModel> mentors;
// //   const MentorRecommendationList({super.key, required this.mentors});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("맞춤 멘토",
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
// //                     NextScreen.iOS(context, MentorSearchScreen()
// //                         // MentorFinderScreen(),
// //                         );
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
