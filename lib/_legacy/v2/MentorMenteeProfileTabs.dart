// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/profile/MenteeProfileScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/user_model.dart';

// class CCMentorMenteeProfileScreen extends StatefulWidget {
//   final UserModel user;

//   const CCMentorMenteeProfileScreen({super.key, required this.user});

//   @override
//   State<CCMentorMenteeProfileScreen> createState() =>
//       _MentorMenteeProfileScreenState();
// }

// class _MentorMenteeProfileScreenState
//     extends State<CCMentorMenteeProfileScreen> {
//   bool isMenteeTab = true; // 🔹 멘티/멘토 탭 전환

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // backgroundColor: Colors.grey[200], // 전체 배경색
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         centerTitle: false,
//         title: Text(
//           "마이페이지",
//           style: pretendardTextTheme.headlineSmall
//               ?.copyWith(fontWeight: FontWeight.w600),
//           // TextStyle(fontWeight: FontWeight.bold),
//         ),
//         // backgroundColor: Colors.grey[300], // 상단 바 색상
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Stack(
//               children: [
//                 Image.asset(
//                   'assets/images/ic_notification.png',
//                   width: 20,
//                   // 24,
//                 ),
//                 // const Icon(Icons.notifications_outlined, color: Colors.black),
//                 Positioned(
//                   right: 0,
//                   top: 0,
//                   child: Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: Colors.red, // 알림 배지
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           _buildTabSwitcher(), // 🔹 멘티 / 멘토 탭
//           Expanded(
//               child: isMenteeTab
//                   ? CCMenteeProfileScreen()
//                   // MenteeProfileHeader(user: widget.user)
//                   : CCMentorProfileScreen()
//               // SingleChildScrollView(
//               //   child:
//               //     Column(
//               //   children: [
//               //     isMenteeTab
//               //         ? CCMenteeProfileScreen()
//               //         // MenteeProfileHeader(user: widget.user)
//               //         : CCMentorProfileScreen()
//               //     // MentorProfileHeader(user: widget.user), // 🔹 프로필 헤더
//               //     // const SizedBox(height: 10),
//               //     // const ProfileStats(), // 🔹 북마크 & 요청 개수
//               //     // const SizedBox(height: 10),
//               //     // const ProfileBanner(), // 🔹 배너
//               //     // const SizedBox(height: 10),
//               //     // isMenteeTab
//               //     //     ? const MenteeProfileMenu() // 🔹 멘티 메뉴
//               //     //     : const MentorProfileMenu(), // 🔹 멘토 메뉴
//               //   ],
//               // ),
//               // ),
//               ),
//         ],
//       ),
//     );
//   }

//   /// **📌 멘티 / 멘토 탭 전환 UI**
//   Widget _buildTabSwitcher() {
//     return Container(
//       color: Colors.white,
//       child: Row(
//         children: [
//           _buildTab("멘티", true),
//           _buildTab("멘토", false),
//         ],
//       ),
//     );
//   }

//   /// **📌 탭 버튼 UI**
//   Widget _buildTab(String title, bool isMentee) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             isMenteeTab = isMentee;
//           });
//         },
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               child: Text(
//                 title,
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: isMenteeTab == isMentee ? Colors.black : Colors.grey,
//                 ),
//               ),
//             ),
//             Container(
//               height: 2,
//               color:
//                   isMenteeTab == isMentee ? Colors.black : Colors.transparent,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **📌 멘티 프로필 헤더**
// class MenteeProfileHeader extends StatelessWidget {
//   final UserModel user;

//   const MenteeProfileHeader({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return _buildProfileHeader(
//       user,
//       title: user.fullName ?? "김멘티",
//       company: "현대자동차",
//       job: "설비, 제조",
//       experience: "-",
//     );
//   }
// }

// /// **📌 멘토 프로필 헤더**
// class MentorProfileHeader extends StatelessWidget {
//   final UserModel user;

//   const MentorProfileHeader({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return _buildProfileHeader(
//       user,
//       title: user.fullName ?? "고멘티",
//       company: "현대자동차",
//       job: "설비, 제조",
//       experience: "주니어(1-3년차)",
//     );
//   }
// }

// /// **📌 공통 프로필 헤더**
// Widget _buildProfileHeader(UserModel user,
//     {required String title,
//     required String company,
//     required String job,
//     required String experience}) {
//   return Container(
//     color: Colors.grey[200], // 배경색 (전체 영역)
//     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//     child: Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white, // 카드 배경색
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 32,
//                 backgroundColor: Colors.grey[300],
//                 backgroundImage:
//                     user.avatarUrl != null && user.avatarUrl!.isNotEmpty
//                         ? NetworkImage(user.avatarUrl!)
//                         : null,
//                 child: user.avatarUrl == null || user.avatarUrl!.isEmpty
//                     ? const Icon(Icons.person, size: 32, color: Colors.white)
//                     : null,
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(title,
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold)),
//                   ],
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: () {},
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.grey[300],
//                   foregroundColor: Colors.black,
//                   minimumSize: const Size(50, 30),
//                 ),
//                 child: const Text("수정", style: TextStyle(fontSize: 12)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Column(
//               children: [
//                 const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Text("회사",
//                         style: TextStyle(fontSize: 12, color: Colors.grey)),
//                     Text("직무",
//                         style: TextStyle(fontSize: 12, color: Colors.grey)),
//                     Text("연차",
//                         style: TextStyle(fontSize: 12, color: Colors.grey)),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Text(company,
//                         style: const TextStyle(
//                             fontSize: 14, fontWeight: FontWeight.bold)),
//                     Text(job,
//                         style: const TextStyle(
//                             fontSize: 14, fontWeight: FontWeight.bold)),
//                     Text(experience,
//                         style: const TextStyle(
//                             fontSize: 14, fontWeight: FontWeight.bold)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// /// **📌 공통 요소 (북마크 & 요청 개수, 배너, 메뉴 리스트)**
// // class ProfileStats extends StatelessWidget { /* 동일 코드 */ }
// // class ProfileBanner extends StatelessWidget { /* 동일 코드 */ }
// // class MenteeProfileMenu extends StatelessWidget { /* 멘티 메뉴 */ }
// // class MentorProfileMenu extends StatelessWidget { /* 멘토 메뉴 */ }
