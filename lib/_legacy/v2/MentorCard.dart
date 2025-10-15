// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/model/mentor_model.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:lms_app/_chukchuk/page/match/profile/MentorProfilePublicScreen.dart';

// /// **📌 멘토 카드 UI (이미지와 동일한 디자인)**
// class CCSearchedMentorCard extends ConsumerWidget {
//   final Mentor mentor;
//   const CCSearchedMentorCard({super.key, required this.mentor});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return GestureDetector(
//       onTap: () {
//         NextScreen.iOS(
//             context, MentorProfilePublicScreen(mentorIdx: mentor.id));
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           // borderRadius: BorderRadius.circular(10),
//           border: Border(
//               bottom: BorderSide(
//             color: themeRef.gray100,
//             //  Colors.grey[300]!,
//           )),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ✅ 프로필 이미지
//             ClipRRect(
//               borderRadius: BorderRadius.circular(30), // 원형
//               child: Container(
//                 width: 50,
//                 height: 50,
//                 color: Colors.grey[300],
//                 child: Image.asset('assets/images/img_profile_avatar.png',
//                     width: 30, height: 30),
//                 // const Icon(Icons.person,
//                 //     color: Colors.white, size: 28),
//               ),
//             ),
//             const SizedBox(width: 12),

//             // ✅ 멘토 정보 (텍스트)
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // 🔹 멘토 이름 + 인증 아이콘
//                   Row(
//                     children: [
//                       Text(
//                         mentor.name ?? "익명 멘토",
//                         style: TextStyle(
//                           fontSize: 15,
//                           color: themeRef.gray900,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const Icon(Icons.verified,
//                           color: Colors.blue, size: 16), // ✅ 아이콘
//                     ],
//                   ),

//                   const SizedBox(height: 2),

//                   // 🔹 신입 연차
//                   Text(
//                     "신입 (${mentor?.experience ?? '0-1'}년차)",
//                     // "신입 (${mentor?.experienceYears ?? '0-1'}년차)",
//                     style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                   ),

//                   const SizedBox(height: 4),

//                   // 🔹 회사 + 직무 (Bold 스타일)
//                   Text(
//                     "${mentor.company} · ${mentor.jobTitle}",
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 6),

//                   // 🔹 태그 (예: 취업전략, AI스크립트)
//                   Wrap(
//                     spacing: 6,
//                     children: [
//                       _buildTag("취업전략", Colors.green[200]!),
//                       _buildTag("AI스크립트", Colors.grey[300]!),
//                     ],
//                   ),

//                   const SizedBox(height: 8),

//                   // 🔹 평점 및 커피챗 횟수
//                   Row(
//                     children: [
//                       Image.asset('assets/images/ic_star_inactive.png',
//                           // 'assets/images/ic_star_gray.png',
//                           width: 16,
//                           height: 16),
//                       // const Icon(Icons.star, color: Colors.amber, size: 16),
//                       const SizedBox(width: 4),
//                       Text(
//                         "${mentor.rating?.toStringAsFixed(1)}",
//                         // "${mentor.rating?.toStringAsFixed(1)} (${mentor.reviewCount})",
//                         style: TextStyle(fontSize: 13, color: Colors.grey[800]),
//                       ),
//                       const SizedBox(width: 10),
//                       // Text(
//                       //   "커피챗 ${mentor.chatCount}회",
//                       //   // "커피챗 ${mentor.chatCount}회",
//                       //   style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                       // ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             // ✅ 북마크 아이콘 (우측 상단)
//             IconButton(
//               icon: Icon(
//                 Icons.bookmark_border,
//                 color: Colors.grey[500],
//               ),
//               onPressed: () {
//                 // TODO: 북마크 기능 추가
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// **📌 태그 위젯**
//   Widget _buildTag(String label, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Text(
//         label,
//         style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
