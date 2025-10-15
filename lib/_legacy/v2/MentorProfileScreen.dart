// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/user_model.dart';

// class CCMentorProfileScreen extends ConsumerStatefulWidget {
//   // final UserModel user;

//   const CCMentorProfileScreen({
//     super.key,
//     // required this.user,
//   });

//   @override
//   ConsumerState<CCMentorProfileScreen> createState() =>
//       _MentorProfileScreenState();
// }

// class _MentorProfileScreenState extends ConsumerState<CCMentorProfileScreen> {
//   bool isMenteeTab = true; // 🔹 멘티/멘토 탭 전환

//   @override
//   Widget build(BuildContext context) {
//     final user = ref.watch(currentUserProvider);
//     final mentors = ref.watch(currentMentorsProvider);
//     // final asyncValue = ref.watch(mentorProfileProvider(user?.id ?? ""));

//     return Scaffold(
//       backgroundColor: Colors.grey[200], // 전체 배경색

//       body: user == null
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 // _buildTabSwitcher(), // 🔹 멘티 / 멘토 탭
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         MentorProfileHeader(user: user), // 🔹 프로필 헤더
//                         const SizedBox(height: 10),
//                         const MentorProfileStats(), // 🔹 북마크 & 요청 개수
//                         const SizedBox(height: 10),
//                         const MentorProfileBanner(), // 🔹 배너
//                         const SizedBox(height: 10),
//                         MentorProfileMenu(
//                             user: user, mentors: mentors), // 🔹 하단 메뉴 리스트
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//     // asyncValue.when(
//     //   data: (mentor) {
//     //     return Scaffold(
//     //       backgroundColor: Colors.grey[200], // 전체 배경색
//     //       // appBar: AppBar(
//     //       //   title:
//     //       //       const Text("마이페이지", style: TextStyle(fontWeight: FontWeight.bold)),
//     //       //   backgroundColor: Colors.grey[300], // 상단 바 색상
//     //       //   elevation: 0,
//     //       //   actions: [
//     //       //     IconButton(
//     //       //       icon: Stack(
//     //       //         children: [
//     //       //           const Icon(Icons.notifications_outlined, color: Colors.black),
//     //       //           Positioned(
//     //       //             right: 0,
//     //       //             top: 0,
//     //       //             child: Container(
//     //       //               width: 8,
//     //       //               height: 8,
//     //       //               decoration: BoxDecoration(
//     //       //                 color: Colors.red, // 알림 배지
//     //       //                 shape: BoxShape.circle,
//     //       //               ),
//     //       //             ),
//     //       //           )
//     //       //         ],
//     //       //       ),
//     //       //       onPressed: () {},
//     //       //     ),
//     //       //   ],
//     //       // ),
//     //       body: user == null || mentor == null
//     //           ? const Center(child: CircularProgressIndicator())
//     //           : Column(
//     //               children: [
//     //                 // _buildTabSwitcher(), // 🔹 멘티 / 멘토 탭
//     //                 Expanded(
//     //                   child: SingleChildScrollView(
//     //                     child: Column(
//     //                       children: [
//     //                         MentorProfileHeader(user: user), // 🔹 프로필 헤더
//     //                         const SizedBox(height: 10),
//     //                         const MentorProfileStats(), // 🔹 북마크 & 요청 개수
//     //                         const SizedBox(height: 10),
//     //                         const MentorProfileBanner(), // 🔹 배너
//     //                         const SizedBox(height: 10),
//     //                         MentorProfileMenu(
//     //                             user: user, mentor: mentor), // 🔹 하단 메뉴 리스트
//     //                       ],
//     //                     ),
//     //                   ),
//     //                 ),
//     //               ],
//     //             ),
//     //     );
//     //   },
//     //   loading: () => const Scaffold(
//     //     body: Center(
//     //       child: CircularProgressIndicator(),
//     //     ),
//     //   ),
//     //   error: (error, stackTrace) => Scaffold(
//     //     body: Center(
//     //       child: Text("Error: $error"),
//     //     ),
//     //   ),
//     // );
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

// /// **📌 멘토 프로필 헤더 (이름, 회사, 직무, 연차)**
// class MentorProfileHeader extends StatelessWidget {
//   final UserModel user;

//   const MentorProfileHeader({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.grey[200], // 배경색 (전체 영역)
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white, // 카드 배경색
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 CircleAvatar(
//                   radius: 32,
//                   backgroundColor: Colors.grey[300],
//                   backgroundImage:
//                       user.avatarUrl != null && user.avatarUrl!.isNotEmpty
//                           ? NetworkImage(user.avatarUrl!)
//                           : null,
//                   child: user.avatarUrl == null || user.avatarUrl!.isEmpty
//                       ? const Icon(Icons.person, size: 32, color: Colors.white)
//                       : null,
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user.fullName ?? "고멘티",
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[300],
//                     foregroundColor: Colors.black,
//                     minimumSize: const Size(50, 30),
//                   ),
//                   child: const Text("수정", style: TextStyle(fontSize: 12)),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Container(
//               padding: const EdgeInsets.symmetric(vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: const Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Text("회사",
//                           style: TextStyle(fontSize: 12, color: Colors.grey)),
//                       Text("직무",
//                           style: TextStyle(fontSize: 12, color: Colors.grey)),
//                       Text("연차",
//                           style: TextStyle(fontSize: 12, color: Colors.grey)),
//                     ],
//                   ),
//                   SizedBox(height: 4),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Text("현대자동차",
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold)),
//                       Text("설비, 제조",
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold)),
//                       Text("주니어(1-3년차)",
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **📌 북마크 & 요청 개수**
// class MentorProfileStats extends StatelessWidget {
//   const MentorProfileStats({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: const [
//           Column(
//             children: [
//               Text("0건",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text("북마크", style: TextStyle(fontSize: 14, color: Colors.grey)),
//             ],
//           ),
//           Column(
//             children: [
//               Text("0장",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text("요청", style: TextStyle(fontSize: 14, color: Colors.grey)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 배너 섹션**
// class MentorProfileBanner extends StatelessWidget {
//   const MentorProfileBanner({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 80,
//       color: Colors.grey[300],
//       alignment: Alignment.center,
//       child: const Text("배너",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//     );
//   }
// }

// /// **📌 메뉴 리스트**
// class MentorProfileMenu extends StatelessWidget {
//   final UserModel user;
//   final List<MentorModel> mentors;
//   // final MentorModel? mentor;
//   const MentorProfileMenu(
//       {super.key, required this.user, required this.mentors});

//   @override
//   Widget build(BuildContext context) {
//     final List<String> menuItems = [
//       "멘토 프로필 수정하기",
//       "멘티 분석 대시보드",
//       "커피챗 리스트",
//       "커피챗 일정",
//       "쪽지함",
//     ];

//     return Container(
//       color: Colors.white,
//       child: Column(
//         children: menuItems.map((menuItem) {
//           return ListTile(
//             title: Text(menuItem, style: const TextStyle(fontSize: 16)),
//             trailing: const Icon(Icons.chevron_right),
//             onTap: () {
//               switch (menuItem) {
//                 case "멘토 프로필 수정하기":
//                   if (mentors.isEmpty) {
//                     Logger().e("멘토 정보가 없습니다.");
//                     return;
//                   }
//                   Logger().i(
//                       "멘토 정보: ${mentors.first.toJson()}, 멘토 수: ${mentors.length}");
//                   NextScreen.iOS(
//                       context,
//                       CCMentorProfileEditScreen(
//                         user: user,
//                         mentorId: mentors.isNotEmpty ? mentors.first.id : null,
//                         // mentor?.id,
//                       ));

//                   break;
//                 case "멘티 분석 대시보드":
//                   // NextScreen.iOS(context, const MenteeAnalysisDashboardScreen());
//                   break;
//                 case "커피챗 리스트":
//                   // NextScreen.iOS(context, const CoffeeChatListScreen());
//                   break;
//                 case "커피챗 일정":
//                   // NextScreen.iOS(context, const CoffeeChatScheduleScreen());
//                   break;
//                 case "쪽지함":
//                   // NextScreen.iOS(context, const MessageScreen());
//                   break;
//                 default:
//               }
//             },
//           );
//         }).toList(),
//       ),
//     );
//   }
// }
