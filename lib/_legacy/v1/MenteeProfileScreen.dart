// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileHeaderEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/utils/next_screen.dart';

// class CCMenteeProfileScreen extends ConsumerWidget {
//   const CCMenteeProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);

//     return Scaffold(
//       backgroundColor: Colors.grey[200], // 전체 배경색
//       // appBar: AppBar(
//       //   title:
//       //       const Text("마이페이지", style: TextStyle(fontWeight: FontWeight.bold)),
//       //   backgroundColor: Colors.grey[300], // 상단 바 색상
//       //   elevation: 0,
//       //   actions: [
//       //     IconButton(
//       //       icon: Stack(
//       //         children: [
//       //           const Icon(Icons.notifications_outlined, color: Colors.black),
//       //           Positioned(
//       //             right: 0,
//       //             top: 0,
//       //             child: Container(
//       //               width: 8,
//       //               height: 8,
//       //               decoration: BoxDecoration(
//       //                 color: Colors.red, // 알림 배지
//       //                 shape: BoxShape.circle,
//       //               ),
//       //             ),
//       //           ),
//       //         ],
//       //       ),
//       //       onPressed: () {},
//       //     ),
//       //   ],
//       // ),
//       body: user == null
//           ? const Center(child: CircularProgressIndicator())
//           : MenteeProfileBody(user: user),
//     );
//   }
// }

// /// **📌 멘티 프로필 화면 본문**
// class MenteeProfileBody extends ConsumerWidget {
//   final UserModel user;
//   const MenteeProfileBody({super.key, required this.user});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           MenteeProfileHeader(user: user), // ✅ 프로필 정보
//           const SizedBox(height: 10),
//           const MenteeProfileStats(), // ✅ 북마크 & 요청 개수 (추후 데이터 연결 가능)
//           const SizedBox(height: 10),
//           const MenteeProfileBanner(), // ✅ 배너 섹션
//           const SizedBox(height: 10),
//           const MenteeProfileMenu(), // ✅ 메뉴 리스트
//         ],
//       ),
//     );
//   }
// }

// /// **📌 멘티 프로필 헤더 (이름, 관심 직무, 관심 회사)**

// class MenteeProfileHeader extends StatelessWidget {
//   final UserModel user; // 🔹 유저 데이터 주입

//   const MenteeProfileHeader({super.key, required this.user});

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
//                 // 🔹 프로필 이미지 (유저 데이터 반영)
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
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user.fullName ?? "사용자 이름 없음",
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // 🔹 수정 버튼
//                 ElevatedButton(
//                   onPressed: () {
//                     // 프로필 편집 화면 이동
//                     NextScreen.iOS(
//                         context,
//                         MentorProfileHeaderEditScreen(
//                           // mentorId: mentor?.id,
//                           mentor: null,
//                           // mentor,
//                           user: user,
//                         ));
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[300],
//                     foregroundColor: Colors.black,
//                     minimumSize: const Size(50, 30),
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                   ),
//                   child: const Text("수정", style: TextStyle(fontSize: 12)),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),

//             // 🔹 관심회사 & 관심직무 (더미 데이터 → API 연동 가능)
//             Container(
//               padding: const EdgeInsets.symmetric(vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 children: const [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Text("관심회사",
//                           style: TextStyle(fontSize: 12, color: Colors.grey)),
//                       Text("관심직무",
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

// /// **📌 멘티 프로필 헤더**
// // class MenteeProfileHeader extends StatelessWidget {
// //   final UserModel user;
// //   const MenteeProfileHeader({super.key, required this.user});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.grey[200], // 배경색 (전체 영역)
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //       child: Container(
// //         width: double.infinity,
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           color: Colors.white, // 카드 배경색
// //           borderRadius: BorderRadius.circular(12),
// //         ),
// //         child: Column(
// //           children: [
// //             Row(
// //               children: [
// //                 // 🔹 프로필 이미지 (유저 데이터 반영)
// //                 CircleAvatar(
// //                   radius: 32,
// //                   backgroundColor: Colors.grey[300],
// //                   backgroundImage:
// //                       user.avatarUrl != null && user.avatarUrl!.isNotEmpty
// //                           ? NetworkImage(user.avatarUrl!)
// //                           : null,
// //                   child: user.avatarUrl == null || user.avatarUrl!.isEmpty
// //                       ? const Icon(Icons.person, size: 32, color: Colors.white)
// //                       : null,
// //                 ),
// //                 const SizedBox(width: 16),
// //                 // 🔹 이름 & 관심 정보
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         user.fullName ?? "사용자 이름 없음",
// //                         style: const TextStyle(
// //                             fontSize: 18, fontWeight: FontWeight.bold),
// //                       ),
// //                       const SizedBox(height: 8),
// //                       // 🔹 관심 회사 & 관심 직무
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(vertical: 8),
// //                         decoration: BoxDecoration(
// //                           color: Colors.grey[200],
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Column(
// //                           children: const [
// //                             Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                               children: [
// //                                 Text("관심회사",
// //                                     style: TextStyle(
// //                                         fontSize: 12, color: Colors.grey)),
// //                                 Text("관심직무",
// //                                     style: TextStyle(
// //                                         fontSize: 12, color: Colors.grey)),
// //                               ],
// //                             ),
// //                             SizedBox(height: 4),
// //                             Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                               children: [
// //                                 Text("현대자동차",
// //                                     style: TextStyle(
// //                                         fontSize: 14,
// //                                         fontWeight: FontWeight.bold)),
// //                                 Text("설비, 제조",
// //                                     style: TextStyle(
// //                                         fontSize: 14,
// //                                         fontWeight: FontWeight.bold)),
// //                               ],
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //                 // 🔹 수정 버튼
// //                 ElevatedButton(
// //                   onPressed: () {},
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.grey[300],
// //                     foregroundColor: Colors.black,
// //                     minimumSize: const Size(50, 30),
// //                     padding:
// //                         const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //                   ),
// //                   child: const Text("수정", style: TextStyle(fontSize: 12)),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// /// **📌 북마크 & 요청 개수**
// class MenteeProfileStats extends StatelessWidget {
//   const MenteeProfileStats({super.key});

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
// class MenteeProfileBanner extends StatelessWidget {
//   const MenteeProfileBanner({super.key});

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
// class MenteeProfileMenu extends ConsumerWidget {
//   const MenteeProfileMenu({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final List<String> menuItems = [
//       "관심 키워드 설정하기",
//       "관심 회사, 직무 설정하기",
//       "북마크 멘토 보기",
//       "쪽지함",
//       "멘토 등록하기",
//       "로그아웃",
//     ];

//     return Container(
//       color: Colors.white,
//       child: Column(
//         children: menuItems.map((menuItem) {
//           return ListTile(
//             title: Text(menuItem, style: const TextStyle(fontSize: 16)),
//             trailing: const Icon(Icons.chevron_right),
//             onTap: () {
//               // TODO: 각 메뉴 페이지 이동 로직 추가
//               switch (menuItem) {
//                 case "로그아웃":
//                   ref.read(authControllerProvider.notifier).signOut();
//                   break;

//                 case "멘토 등록하기":
//                   // NextScreen().push(context, MentorRegistrationScreen());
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

// // class CCMenteeProfileScreen extends ConsumerWidget {
// //   const CCMenteeProfileScreen({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final user = ref.watch(currentUserProvider);
// //     return Scaffold(
// //       backgroundColor: Colors.grey[200], // 전체 배경색
// //       appBar: AppBar(
// //         title:
// //             const Text("마이페이지", style: TextStyle(fontWeight: FontWeight.bold)),
// //         backgroundColor: Colors.grey[300], // 상단 바 색상
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: Stack(
// //               children: [
// //                 const Icon(Icons.notifications_outlined, color: Colors.black),
// //                 Positioned(
// //                   right: 0,
// //                   top: 0,
// //                   child: Container(
// //                     width: 8,
// //                     height: 8,
// //                     decoration: BoxDecoration(
// //                       color: Colors.red, // 알림 배지
// //                       shape: BoxShape.circle,
// //                     ),
// //                   ),
// //                 )
// //               ],
// //             ),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: const MenteeProfileBody(), // 본문 위젯 호출
// //     );
// //   }
// // }

// // /// **📌 멘티 프로필 화면 본문**
// // class MenteeProfileBody extends StatelessWidget {
// //   const MenteeProfileBody({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return SingleChildScrollView(
// //       child: Column(
// //         children: const [
// //           MenteeProfileHeader(), // 프로필 정보
// //           SizedBox(height: 10),
// //           MenteeProfileStats(), // 북마크 & 요청 개수
// //           SizedBox(height: 10),
// //           MenteeProfileBanner(), // 배너 섹션
// //           SizedBox(height: 10),
// //           MenteeProfileMenu(), // 메뉴 리스트
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 멘티 프로필 헤더 (이름, 관심 직무, 관심 회사)**
// // class MenteeProfileHeader extends StatelessWidget {
// //   const MenteeProfileHeader({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.grey[200], // 배경색 (전체 영역)
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //       child: Container(
// //         width: double.infinity,
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           color: Colors.white, // 카드 배경색
// //           borderRadius: BorderRadius.circular(12),
// //         ),
// //         child: Column(
// //           children: [
// //             Column(
// //               children: [
// //                 Row(
// //                   children: [
// //                     const CircleAvatar(
// //                       radius: 32,
// //                       backgroundColor: Colors.grey,
// //                       child: Icon(Icons.person, size: 32, color: Colors.white),
// //                     )
// //                   ],
// //                 ),
// //                 const SizedBox(height: 16),
// //                 Row(
// //                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     const Text(
// //                       "김멘티",
// //                       style:
// //                           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                     ),
// //                     Spacer(),
// //                     // 🔹 수정 버튼
// //                     ElevatedButton(
// //                       onPressed: () {},
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.grey[300],
// //                         foregroundColor: Colors.black,
// //                         minimumSize: const Size(50, 30),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 10, vertical: 6),
// //                       ),
// //                       child: const Text("수정", style: TextStyle(fontSize: 12)),
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 8),
// //               ],
// //             ),
// //             Row(
// //               crossAxisAlignment: CrossAxisAlignment.start, // 위쪽 정렬
// //               children: [
// //                 // 🔹 프로필 이미지 (회색 원)
// //               ],
// //             ),
// //             Row(
// //               children: [
// //                 // 🔹 이름 & 관심 정보
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       // 관심 회사 & 관심 직무
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(vertical: 8),
// //                         decoration: BoxDecoration(
// //                           color: Colors.grey[200],
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Column(
// //                           children: [
// //                             const Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                               children: [
// //                                 Text("관심회사",
// //                                     style: TextStyle(
// //                                         fontSize: 12, color: Colors.grey)),
// //                                 Text("관심직무",
// //                                     style: TextStyle(
// //                                         fontSize: 12, color: Colors.grey)),
// //                               ],
// //                             ),
// //                             const SizedBox(height: 4),
// //                             const Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                               children: [
// //                                 Text("현대자동차",
// //                                     style: TextStyle(
// //                                         fontSize: 14,
// //                                         fontWeight: FontWeight.bold)),
// //                                 Text("설비, 제조",
// //                                     style: TextStyle(
// //                                         fontSize: 14,
// //                                         fontWeight: FontWeight.bold)),
// //                               ],
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // /// **📌 북마크 & 요청 개수**
// // class MenteeProfileStats extends StatelessWidget {
// //   const MenteeProfileStats({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.white,
// //       padding: const EdgeInsets.symmetric(vertical: 12),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceAround,
// //         children: const [
// //           Column(
// //             children: [
// //               Text("0건",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //               Text("북마크", style: TextStyle(fontSize: 14, color: Colors.grey)),
// //             ],
// //           ),
// //           Column(
// //             children: [
// //               Text("0장",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //               Text("요청", style: TextStyle(fontSize: 14, color: Colors.grey)),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 배너 섹션**
// // class MenteeProfileBanner extends StatelessWidget {
// //   const MenteeProfileBanner({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       height: 80,
// //       color: Colors.grey[300],
// //       alignment: Alignment.center,
// //       child: const Text("배너",
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //     );
// //   }
// // }

// // /// **📌 메뉴 리스트**
// // class MenteeProfileMenu extends StatelessWidget {
// //   const MenteeProfileMenu({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     final List<String> menuItems = [
// //       "관심 키워드 설정하기",
// //       "관심 회사, 직무 설정하기",
// //       "북마크 멘토 보기",
// //       "쪽지함",
// //       "멘토 등록하기",
// //     ];

// //     return Container(
// //       color: Colors.white,
// //       child: Column(
// //         children: menuItems.map((menuItem) {
// //           return ListTile(
// //             title: Text(menuItem, style: const TextStyle(fontSize: 16)),
// //             trailing: const Icon(Icons.chevron_right),
// //             onTap: () {
// //               // TODO: 각 메뉴 페이지 이동 로직 추가
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }
// // }


// /// **📌 멘티 프로필 헤더 (이름, 관심 직무, 관심 회사)**
// // class MenteeProfileHeader extends StatelessWidget {
// //   const MenteeProfileHeader({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.white,
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         children: [
// //           Row(
// //             children: [
// //               const CircleAvatar(
// //                 radius: 40,
// //                 backgroundColor: Colors.grey,
// //                 child: Icon(Icons.person,
// //                     size: 40, color: Colors.white), // 기본 프로필 이미지
// //               ),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text("김멘티",
// //                         style: TextStyle(
// //                             fontSize: 18, fontWeight: FontWeight.bold)),
// //                     const SizedBox(height: 8),
// //                     Container(
// //                       padding: const EdgeInsets.symmetric(vertical: 6),
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[200],
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                       child: Column(
// //                         children: const [
// //                           Text("관심회사    관심직무",
// //                               style:
// //                                   TextStyle(fontSize: 12, color: Colors.grey)),
// //                           SizedBox(height: 4),
// //                           Text("현대자동차    설비, 제조",
// //                               style: TextStyle(
// //                                   fontSize: 14, fontWeight: FontWeight.bold)),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               ElevatedButton(
// //                 onPressed: () {},
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.grey[300],
// //                   foregroundColor: Colors.black,
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //                 ),
// //                 child: const Text("수정"),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }