// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:nb_utils/nb_utils.dart';

// class CCMentorProfileEditHeader extends ConsumerWidget {
//   final UserModel? user;
//   final MentorModel? mentor;
//   const CCMentorProfileEditHeader(
//       {super.key, required this.user, required this.mentor});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Container(
//       color: themeRef.whiteColor,
//       height: 200 + 80,
//       // padding: const EdgeInsets.all(16),
//       // decoration: const BoxDecoration(
//       //   gradient: LinearGradient(
//       //     begin: Alignment.topCenter,
//       //     end: Alignment.bottomCenter,
//       //     colors: [Color(0xffB1FFC6), Colors.white], // 초록색 그라데이션
//       //   ),
//       // ),
//       child: Stack(
//         children: [
//           Positioned(
//               child: Container(
//             height: 80,
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   themeRef.secondary200.withValues(
//                     // opacity: 0.2
//                     alpha: .2,
//                   ),
//                   Colors.white
//                 ], // 초록색 그라데이션
//               ),
//             ),
//           )),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(
//                 height: 32,
//               ),

//               /// 🔹 프로필 기본 정보
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   /// 🔹 프로필 이미지

//                   const SizedBox(width: 24),

//                   /// 🔹 멘토 이름 및 정보
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CircleAvatar(
//                           radius: 36,
//                           backgroundImage:
//                               NetworkImage(mentor?.profileImage ?? ""),
//                         ),
//                         const SizedBox(height: 16),

//                         /// 🔹 닉네임 + 인증 마크
//                         Row(
//                           children: [
//                             Text(
//                               mentor?.name ?? "고멘토",
//                               style: const TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(width: 4),
//                             SvgPicture.asset('assets/images/ic_badge.svg',
//                                 width: 16, height: 16),
//                             // Icon(Icons.verified,
//                             //     size: 18, color: Colors.blue),
//                           ],
//                         ),
//                         const SizedBox(height: 4),

//                         /// 🔹 소속 및 경력
//                         Text(
//                           "@${mentor?.company ?? "이오컴퍼니"} · ${mentor?.jobTitle ?? "인사"}",
//                           style: const TextStyle(
//                               fontSize: 14, color: Colors.black87),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           "주니어 (${mentor?.experience ?? "1-3"}년차)",
//                           style:
//                               TextStyle(fontSize: 12, color: themeRef.gray300),
//                         ),
//                       ],
//                     ),
//                   ),

//                   /// 🔹 최신 접속 정보
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       SvgPicture.asset(
//                         'assets/images/ic_bookmark.svg',
//                         width: 20,
//                         height: 20,
//                       ).onTap(() {
//                         // 즐겨찾기 클릭
//                       }),
//                       SizedBox(
//                         height: 16,
//                       ),
//                       // IconButton(
//                       //   onPressed: () {},
//                       //   icon: SvgPicture.asset(
//                       //     'assets/images/ic_bookmark.svg',
//                       //     width: 20,
//                       //     height: 20,
//                       //   ),
//                       // ),
//                       Text(
//                         "1일 전 접속",
//                         style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     width: 24,
//                   )
//                 ],
//               ),
//               const SizedBox(height: 16),

//               /// 🔹 매칭 확률 박스
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 24),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: themeRef.whiteColor,
//                   //  Colors.green[100], // 연한 초록색 배경
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: themeRef.gray100),
//                 ),
//                 child: Row(
//                   children: [
//                     /// 🔹 확률 텍스트 (강조)
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: themeRef.secondary300,
//                         // Colors.green[600],
//                         border: Border.all(color: themeRef.secondary300),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         "69%",
//                         style: TextStyle(
//                             color: themeRef.blackColor,
//                             fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     const Expanded(
//                       child: Text(
//                         "원하는 정보를 얻을 수 있는 확률이 높아요",
//                         style: TextStyle(fontSize: 14, color: Colors.black87),
//                       ),
//                     ),
//                     const Icon(Icons.info_outline,
//                         size: 16, color: Colors.grey),
//                   ],
//                 ),
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }

// // class CCMentorProfileEditHeader extends StatelessWidget {
// //   final UserModel? user;
// //   final MentorModel? mentor;
// //   const CCMentorProfileEditHeader(
// //       {super.key, required this.user, required this.mentor});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       color: Colors.white, // 배경색
// //       child: Column(
// //         children: [
// //           /// 🔹 상단 프로필 정보
// //           Row(
// //             children: [
// //               /// 🔹 프로필 이미지
// //               const CircleAvatar(
// //                 radius: 40,
// //                 backgroundColor: Colors.grey,
// //                 child: Icon(Icons.person, size: 40, color: Colors.white),
// //               ),
// //               const SizedBox(width: 16),

// //               /// 🔹 닉네임 & 인증 마크 & 최신 접속 정보
// //               const Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     /// 🔹 닉네임 + 인증 마크
// //                     Row(
// //                       children: [
// //                         Text(
// //                           "고멘토",
// //                           style: TextStyle(
// //                             fontSize: 20,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(width: 4),
// //                         Icon(Icons.verified,
// //                             size: 18, color: Colors.blue), // 인증 마크
// //                       ],
// //                     ),
// //                     SizedBox(height: 4),

// //                     /// 🔹 최신 접속 일자
// //                     Text(
// //                       "최신 접속 일자: 어제",
// //                       style: TextStyle(fontSize: 12, color: Colors.grey),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               /// 🔹 즐겨찾기 (★) + 인기 점수
// //               Column(
// //                 children: [
// //                   Icon(Icons.star_border, size: 24, color: Colors.grey[600]),
// //                   const SizedBox(height: 4),
// //                   const Text("120",
// //                       style: TextStyle(fontSize: 14, color: Colors.black)),
// //                 ],
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 16),

// //           /// 🔹 태그 (회사, 직무, 연차)
// //           Row(
// //             children: [
// //               _buildTag("이오컴퍼니"),
// //               _buildTag("인사"),
// //               _buildTag("2년차"),
// //             ],
// //           ),
// //           const SizedBox(height: 16),

// //           /// 🔹 커피챗 & 리뷰 카드
// //           Container(
// //             padding: const EdgeInsets.symmetric(vertical: 12),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[200],
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //             child: Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceAround,
// //               children: [
// //                 _buildInfoBox("커피챗", "47회 진행"),
// //                 _buildInfoBox("리뷰", "4.8 (13)"),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 16),

// //           /// 🔹 프로필 편집 & 미리보기 버튼
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: () {
// //                     // 프로필 편집 화면 이동
// //                     NextScreen.iOS(
// //                         context,
// //                         MentorProfileHeaderEditScreen(
// //                           // mentorId: mentor?.id,
// //                           mentor: mentor,
// //                           user: user,
// //                         ));
// //                   },
// //                   style: OutlinedButton.styleFrom(
// //                     foregroundColor: Colors.black,
// //                     side: const BorderSide(color: Colors.grey),
// //                     padding: const EdgeInsets.symmetric(vertical: 12),
// //                   ),
// //                   child: const Text("프로필 편집하기"),
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: () {},
// //                   style: OutlinedButton.styleFrom(
// //                     foregroundColor: Colors.black,
// //                     side: const BorderSide(color: Colors.grey),
// //                     padding: const EdgeInsets.symmetric(vertical: 12),
// //                   ),
// //                   child: const Text("미리보기"),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 태그 스타일**
// //   Widget _buildTag(String text) {
// //     return Container(
// //       margin: const EdgeInsets.only(right: 6),
// //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //       decoration: BoxDecoration(
// //         color: Colors.grey[300],
// //         borderRadius: BorderRadius.circular(8),
// //       ),
// //       child: Text(text, style: const TextStyle(fontSize: 12)),
// //     );
// //   }

// //   /// **📌 커피챗 & 리뷰 카드 스타일**
// //   Widget _buildInfoBox(String title, String value) {
// //     return Expanded(
// //       child: Column(
// //         children: [
// //           Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //           const SizedBox(height: 4),
// //           Text(value,
// //               style:
// //                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //         ],
// //       ),
// //     );
// //   }
// // }

// /// **2. 멘토 프로필 정보**
// // class MentorProfileHeader extends StatelessWidget {
// //   final MentorModel mentor;

// //   const MentorProfileHeader({super.key, required this.mentor});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         children: [
// //           CircleAvatar(
// //             radius: 50,
// //             backgroundImage:
// //                 mentor.profileImage != null && mentor.profileImage!.isNotEmpty
// //                     ? NetworkImage(mentor.profileImage!)
// //                     : null,
// //             backgroundColor: Colors.grey[300],
// //           ),
// //           const SizedBox(height: 10),
// //           Text(
// //             mentor.name,
// //             style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //           ),
// //           Text(
// //             "최신 접속 일자: 어제", // TODO: 멘토의 최신 접속 일자를 적용
// //             style: const TextStyle(color: Colors.grey),
// //           ),
// //           const SizedBox(height: 10),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               if (mentor.company.isNotEmpty) TagWidget(label: mentor.company),
// //               if (mentor.jobTitle.isNotEmpty) TagWidget(label: mentor.jobTitle),
// //               if (mentor.experience > 0)
// //                 TagWidget(label: "${mentor.experience}년 경력"),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
