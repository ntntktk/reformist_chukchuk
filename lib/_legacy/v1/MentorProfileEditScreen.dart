// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileHeaderEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CoffeeChatButton.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:url_launcher/url_launcher.dart';

// class CCMentorProfileEditScreen extends ConsumerWidget {
//   final UserModel? user;
//   const CCMentorProfileEditScreen({super.key, required this.user});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mentorAsyncValue = ref.watch(mentorProfileProvider(user!.id));
//     return mentorAsyncValue.when(data: (mentor) {
//       return Scaffold(
//         backgroundColor: Colors.grey[200], // 배경색
//         appBar: AppBar(
//           title: const Text("멘토 프로필"),
//           backgroundColor: Colors.white,
//           elevation: 0,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.more_vert, color: Colors.black),
//               onPressed: () {},
//             ),
//           ],
//         ),
//         bottomNavigationBar: CCCoffeeChatButton(
//           mentorId: mentor?.id ?? '',
//           //  mentorId,
//           userId: user?.id ?? '',
//         ),
//         body: MentorProfileBody(
//           user: user,
//           mentor: mentor,
//         ),
//       );
//     }, loading: () {
//       return const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(),
//         ),
//       );
//     }, error: (error, stackTrace) {
//       return Scaffold(
//         body: Center(
//           child: Text('Error: $error'),
//         ),
//       );
//     });
//     // Scaffold(
//     //   backgroundColor: Colors.grey[200], // 배경색
//     //   appBar: AppBar(
//     //     title: const Text("멘토 프로필"),
//     //     backgroundColor: Colors.white,
//     //     elevation: 0,
//     //     actions: [
//     //       IconButton(
//     //         icon: const Icon(Icons.more_vert, color: Colors.black),
//     //         onPressed: () {},
//     //       ),
//     //     ],
//     //   ),
//     //   body: const MentorProfileBody(),
//     // );
//   }
// }

// class MentorProfileBody extends ConsumerStatefulWidget {
//   final UserModel? user;
//   final MentorModel? mentor;

//   const MentorProfileBody(
//       {super.key, required this.user, required this.mentor});

//   @override
//   _MentorProfileBodyState createState() => _MentorProfileBodyState();
// }

// /// **📌 멘토 프로필 화면 본문**
// class _MentorProfileBodyState extends ConsumerState<MentorProfileBody> {
//   // final UserModel? user;
//   // final MentorModel? mentor;
//   // const MentorProfileBody(
//   //     {super.key, required this.user, required this.mentor});

//   int selectedIndex = 0; // 🔹 현재 선택된 탭 (0: 프로필, 1: 리뷰)

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           MentorProfileHeader(
//             user: widget.user,
//             mentor: widget.mentor,
//           ), // 🔹 프로필 헤더
//           const SizedBox(height: 10),
//           const MentorProfileProgress(
//             progress: 1.0,
//           ), // 🔹 프로필 진행도
//           const SizedBox(height: 10),

//           /// 🔹 프로필 & 리뷰 탭
//           MentorProfileTabs(
//             selectedIndex: selectedIndex,
//             onTabSelected: (index) {
//               setState(() {
//                 selectedIndex = index;
//               });
//             },
//           ),

//           /// 🔹 선택된 탭에 따른 UI 변경
//           selectedIndex == 0
//               ? _buildProfileSection(mentor: widget.mentor)
//               : MentorReviewsSection(mentorId: widget.mentor!.id),
//           // MentorCareerSection(
//           //   mentorId: widget.mentor!.id,
//           //   careers: [
//           //     {"company": "이오컴퍼니", "status": "현직", "duration": "1년 9개월"},
//           //     {"company": "서린컴퍼니", "status": "퇴사", "duration": "1년 3개월"},
//           //   ],
//           // ), // 🔹 경력 섹션
//           // const MentorKeywordSection(
//           //   keywords: [
//           //     "적극적인 멘토",
//           //     "취업전략",
//           //     "개인별 맞춤 전략",
//           //   ],
//           // ), // 🔹 대표 키워드 섹션
//           // const MentorIntroSection(
//           //   introText:
//           //       "안녕하세요! 저는 이오컴퍼니에서 인사팀장으로 근무하고 있는 고멘토입니다. 인사 분야에 대한 전문적인 조언을 드릴 수 있어요.",
//           // ), // 🔹 소개글 섹션
//           // const MentorCoffeeChatTopics(
//           //   topics: [
//           //     "취업 준비",
//           //     "이직 상담",
//           //     "인사 업무",
//           //   ],
//           // ), // 🔹 추천 커피챗 주제
//           // const MentorAvailableSchedule(
//           //   schedules: [
//           //     {"date": "2025-02-20", "time": "18:00"},
//           //     {"date": "2025-02-21", "time": "19:00"},
//           //     {"date": "2025-02-22", "time": "20:00"},
//           //   ],
//           // ), // 🔹 대화 가능 일정
//           // const MentorLinksSection(
//           //   links: [
//           //     {
//           //       "title": "블로그",
//           //       "url": "https://blog.naver.com",
//           //       "icon": "assets/images/ic_all.png"
//           //     },
//           //     {
//           //       "title": "페이스북",
//           //       "url": "https://facebook.com",
//           //       "icon": "assets/images/ic_arrow_left.png"
//           //     },
//           //     {
//           //       "title": "깃허브",
//           //       "url": "https://github.com",
//           //       "icon": "assets/images/ic_bookmark.png"
//           //     },
//           //   ],
//           // ), // 🔹 링크 섹션
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileSection({MentorModel? mentor}) {
//     final careersAsyncValue = ref.watch(mentorCareersProvider(mentor!.id));
//     return Column(
//       children: [
//         /// ✅ **멘토 경력 섹션 (비동기 데이터 연동)**
//         careersAsyncValue.when(
//           data: (careers) => MentorCareerSection(
//             mentorId: mentor.id,
//             careers: careers
//                 .map((career) => {
//                       "company": career.company,
//                       "status": career.endDate == null ? "현직" : "퇴사",
//                       "duration": "${career.experience}년"
//                     })
//                 .toList(),
//           ),
//           loading: () => const CircularProgressIndicator(), // 데이터 로딩 중
//           error: (error, _) => Text("❌ 경력 정보를 불러오는 중 오류 발생: $error"),
//         ),
//         // MentorCareerSection(
//         //   mentorId: widget.mentor!.id,
//         //   careers: [
//         //     {"company": "이오컴퍼니", "status": "현직", "duration": "1년 9개월"},
//         //     {"company": "서린컴퍼니", "status": "퇴사", "duration": "1년 3개월"},
//         //   ],
//         // ), // 🔹 경력 섹션
//         const MentorKeywordSection(
//           keywords: [
//             "적극적인 멘토",
//             "취업전략",
//             "개인별 맞춤 전략",
//           ],
//         ), // 🔹 대표 키워드 섹션
//         const MentorIntroSection(
//           introText:
//               "안녕하세요! 저는 이오컴퍼니에서 인사팀장으로 근무하고 있는 고멘토입니다. 인사 분야에 대한 전문적인 조언을 드릴 수 있어요.",
//         ), // 🔹 소개글 섹션
//         const MentorCoffeeChatTopics(
//           topics: [
//             "취업 준비",
//             "이직 상담",
//             "인사 업무",
//           ],
//         ), // 🔹 추천 커피챗 주제
//         const MentorAvailableSchedule(
//           schedules: [
//             {"date": "2025-02-20", "time": "18:00"},
//             {"date": "2025-02-21", "time": "19:00"},
//             {"date": "2025-02-22", "time": "20:00"},
//           ],
//         ), // 🔹 대화 가능 일정
//         const MentorLinksSection(
//           links: [
//             {
//               "title": "블로그",
//               "url": "https://blog.naver.com",
//               "icon": "assets/images/ic_all.png"
//             },
//             {
//               "title": "페이스북",
//               "url": "https://facebook.com",
//               "icon": "assets/images/ic_arrow_left.png"
//             },
//             {
//               "title": "깃허브",
//               "url": "https://github.com",
//               "icon": "assets/images/ic_bookmark.png"
//             },
//           ],
//         ), // 🔹 링크 섹션
//       ],
//     );
//   }
// }

// class MentorProfileHeader extends StatelessWidget {
//   final UserModel? user;
//   final MentorModel? mentor;
//   const MentorProfileHeader(
//       {super.key, required this.user, required this.mentor});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       color: Colors.white, // 배경색
//       child: Column(
//         children: [
//           /// 🔹 상단 프로필 정보
//           Row(
//             children: [
//               /// 🔹 프로필 이미지
//               const CircleAvatar(
//                 radius: 40,
//                 backgroundColor: Colors.grey,
//                 child: Icon(Icons.person, size: 40, color: Colors.white),
//               ),
//               const SizedBox(width: 16),

//               /// 🔹 닉네임 & 인증 마크 & 최신 접속 정보
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// 🔹 닉네임 + 인증 마크
//                     Row(
//                       children: [
//                         const Text(
//                           "고멘토",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(width: 4),
//                         Icon(Icons.verified,
//                             size: 18, color: Colors.blue), // 인증 마크
//                       ],
//                     ),
//                     const SizedBox(height: 4),

//                     /// 🔹 최신 접속 일자
//                     const Text(
//                       "최신 접속 일자: 어제",
//                       style: TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ),

//               /// 🔹 즐겨찾기 (★) + 인기 점수
//               Column(
//                 children: [
//                   Icon(Icons.star_border, size: 24, color: Colors.grey[600]),
//                   const SizedBox(height: 4),
//                   const Text("120",
//                       style: TextStyle(fontSize: 14, color: Colors.black)),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),

//           /// 🔹 태그 (회사, 직무, 연차)
//           Row(
//             children: [
//               _buildTag("이오컴퍼니"),
//               _buildTag("인사"),
//               _buildTag("2년차"),
//             ],
//           ),
//           const SizedBox(height: 16),

//           /// 🔹 커피챗 & 리뷰 카드
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildInfoBox("커피챗", "47회 진행"),
//                 _buildInfoBox("리뷰", "4.8 (13)"),
//               ],
//             ),
//           ),
//           const SizedBox(height: 16),

//           /// 🔹 프로필 편집 & 미리보기 버튼
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () {
//                     // 프로필 편집 화면 이동
//                     NextScreen.iOS(
//                         context,
//                         MentorProfileHeaderEditScreen(
//                           // mentorId: mentor?.id,
//                           mentor: mentor,
//                           user: user,
//                         ));
//                   },
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: Colors.black,
//                     side: const BorderSide(color: Colors.grey),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text("프로필 편집하기"),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: Colors.black,
//                     side: const BorderSide(color: Colors.grey),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text("미리보기"),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 태그 스타일**
//   Widget _buildTag(String text) {
//     return Container(
//       margin: const EdgeInsets.only(right: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: Colors.grey[300],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(text, style: const TextStyle(fontSize: 12)),
//     );
//   }

//   /// **📌 커피챗 & 리뷰 카드 스타일**
//   Widget _buildInfoBox(String title, String value) {
//     return Expanded(
//       child: Column(
//         children: [
//           Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 4),
//           Text(value,
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 멘토 프로필 헤더**
// // class MentorProfileHeader extends StatelessWidget {
// //   const MentorProfileHeader({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       color: Colors.white,
// //       child: Column(
// //         children: [
// //           Row(
// //             children: [
// //               const CircleAvatar(
// //                 radius: 40,
// //                 backgroundColor: Colors.grey,
// //                 child: Icon(Icons.person, size: 40, color: Colors.white),
// //               ),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text("고멘토",
// //                         style: TextStyle(
// //                             fontSize: 20, fontWeight: FontWeight.bold)),
// //                     const SizedBox(height: 4),
// //                     Row(
// //                       children: [
// //                         _buildTag("이오컴퍼니"),
// //                         _buildTag("인사"),
// //                         _buildTag("2년차"),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const Icon(Icons.star_border, size: 28),
// //               const SizedBox(width: 4),
// //               const Text("120"),
// //             ],
// //           ),
// //           const SizedBox(height: 16),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               _buildInfoBox("커피챗", "47회 진행"),
// //               _buildInfoBox("리뷰", "4.8 (13)"),
// //             ],
// //           ),
// //           const SizedBox(height: 12),
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: () {},
// //                   child: const Text("프로필 편집하기"),
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: OutlinedButton(
// //                   onPressed: () {},
// //                   child: const Text("미리보기"),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildTag(String text) {
// //     return Container(
// //       margin: const EdgeInsets.only(right: 6),
// //       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //       decoration: BoxDecoration(
// //         color: Colors.grey[300],
// //         borderRadius: BorderRadius.circular(8),
// //       ),
// //       child: Text(text, style: const TextStyle(fontSize: 12)),
// //     );
// //   }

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

// class MentorProfileProgress extends StatelessWidget {
//   final double progress; // 프로필 완성률 (0.0 ~ 1.0)

//   const MentorProfileProgress({super.key, required this.progress});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 프로필 진행률 안내 문구
//           const Text(
//             "프로필 항목을 완성하고\n더 많은 커피챗을 경험해 보세요",
//             style: TextStyle(fontSize: 14, color: Colors.black87),
//           ),
//           const SizedBox(height: 8),

//           /// 🔹 진행률 바
//           ClipRRect(
//             borderRadius: BorderRadius.circular(10), // 둥근 프로그래스 바 스타일
//             child: LinearProgressIndicator(
//               value: progress, // 진행률 반영
//               minHeight: 8,
//               backgroundColor: Colors.grey[300], // 배경색
//               valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[600]!),
//             ),
//           ),
//           const SizedBox(height: 8),

//           /// 🔹 진행률 % 텍스트
//           Text(
//             "${(progress * 100).toInt()}% 완성",
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 프로필 진행도 바**
// // class MentorProfileProgress extends StatelessWidget {
// //   const MentorProfileProgress({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       color: Colors.white,
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("프로필 항목을 완성하고\n더 많은 커피챗을 경험해 보세요"),
// //           const SizedBox(height: 8),
// //           LinearProgressIndicator(
// //             value: 1.0,
// //             backgroundColor: Colors.grey[300],
// //             valueColor: const AlwaysStoppedAnimation<Color>(Colors.black),
// //           ),
// //           const SizedBox(height: 8),
// //           const Text("100% 완성",
// //               style: TextStyle(fontSize: 12, color: Colors.grey)),
// //         ],
// //       ),
// //     );
// //   }
// // }
// class MentorProfileTabs extends StatefulWidget {
//   final int selectedIndex;
//   final Function(int) onTabSelected; // 🔹 탭 선택 콜백

//   const MentorProfileTabs({
//     super.key,
//     required this.selectedIndex,
//     required this.onTabSelected,
//   });

//   @override
//   _MentorProfileTabsState createState() => _MentorProfileTabsState();
// }

// class _MentorProfileTabsState extends State<MentorProfileTabs> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// 🔹 탭 선택 영역
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _buildTabItem(0, "프로필"),
//             _buildTabItem(1, "리뷰"),
//           ],
//         ),
//         const Divider(height: 1, thickness: 1), // 🔹 구분선
//       ],
//     );
//   }

//   /// **📌 탭 아이템 위젯**
//   Widget _buildTabItem(int index, String title) {
//     final bool isSelected = widget.selectedIndex == index;
//     return GestureDetector(
//       onTap: () {
//         widget.onTabSelected(index); // 🔹 탭 선택 시 콜백 호출
//       },
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               color: isSelected ? Colors.black : Colors.grey,
//             ),
//           ),
//           const SizedBox(height: 4),
//           if (isSelected)
//             Container(
//               width: 50,
//               height: 2,
//               color: Colors.black, // 선택된 탭의 밑줄
//             ),
//         ],
//       ),
//     );
//   }
// }

// // class MentorProfileTabs extends StatefulWidget {
// //   const MentorProfileTabs({super.key});

// //   @override
// //   _MentorProfileTabsState createState() => _MentorProfileTabsState();
// // }

// // class _MentorProfileTabsState extends State<MentorProfileTabs> {
// //   int selectedIndex = 0; // 선택된 탭 인덱스

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         /// 🔹 탭 선택 영역
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceAround,
// //           children: [
// //             _buildTabItem(0, "프로필"),
// //             _buildTabItem(1, "리뷰"),
// //           ],
// //         ),
// //         const Divider(height: 1, thickness: 1), // 🔹 구분선
// //       ],
// //     );
// //   }

// //   /// **📌 탭 아이템 위젯**
// //   Widget _buildTabItem(int index, String title) {
// //     final bool isSelected = selectedIndex == index;
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           selectedIndex = index;
// //         });
// //       },
// //       child: Column(
// //         children: [
// //           Text(
// //             title,
// //             style: TextStyle(
// //               fontSize: 16,
// //               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
// //               color: isSelected ? Colors.black : Colors.grey,
// //             ),
// //           ),
// //           const SizedBox(height: 4),
// //           if (isSelected)
// //             Container(
// //               width: 50,
// //               height: 2,
// //               color: Colors.black, // 선택된 탭의 밑줄
// //             ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// /// **📌 프로필 & 리뷰 탭**
// // class MentorProfileTabs extends StatelessWidget {
// //   const MentorProfileTabs({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.white,
// //       child: const Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceAround,
// //         children: [
// //           Text("프로필",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           Text("리뷰", style: TextStyle(fontSize: 16, color: Colors.grey)),
// //         ],
// //       ),
// //     );
// //   }
// // }

// class MentorCareerSection extends ConsumerStatefulWidget {
//   final String mentorId;
//   final List<Map<String, String>> careers;

//   const MentorCareerSection(
//       {super.key, required this.mentorId, required this.careers});

//   @override
//   _MentorCareerSectionState createState() => _MentorCareerSectionState();
// }

// class _MentorCareerSectionState extends ConsumerState<MentorCareerSection> {
//   bool isEditing = false; // 편집 모드 여부
//   late List<Map<String, String>> careers;

//   @override
//   void initState() {
//     super.initState();
//     careers = List.from(widget.careers); // 원본 데이터 복사
//   }

//   @override
//   Widget build(BuildContext context) {
//     final mentorController = ref.read(mentorControllerProvider.notifier);

//     return Column(
//       children: [
//         /// 🔹 "경력" 타이틀 & 편집 버튼
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("경력",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               TextButton(
//                 onPressed: () {
//                   if (isEditing) {
//                     // 편집을 종료하면서 서버에 업데이트 요청
//                     _updateCareers(mentorController);
//                   }
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(isEditing ? "저장" : "편집",
//                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),
//         ),
//         const Divider(height: 1, thickness: 1), // 🔹 구분선
//         Column(
//           children: List.generate(careers.length, (index) {
//             return _buildCareerItem(index);
//           }),
//         ),
//       ],
//     );
//   }

//   /// **📌 개별 경력 아이템**
//   Widget _buildCareerItem(int index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           /// 🔹 회사명 필드 (편집 모드 적용)
//           isEditing
//               ? Expanded(
//                   child: TextFormField(
//                     initialValue: careers[index]["company"],
//                     onChanged: (value) {
//                       careers[index]["company"] = value;
//                     },
//                     decoration: const InputDecoration(
//                       border: OutlineInputBorder(),
//                       contentPadding:
//                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     ),
//                   ),
//                 )
//               : Text(
//                   careers[index]["company"] ?? "",
//                   style: const TextStyle(
//                       fontSize: 14, fontWeight: FontWeight.bold),
//                 ),
//           const SizedBox(width: 12),

//           /// 🔹 현재 근무 상태 (현직 여부)
//           if (!isEditing && careers[index]["status"] == "현직")
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: const Text("현직",
//                   style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
//             ),

//           const SizedBox(width: 8),

//           /// 🔹 기간 필드 (편집 모드 적용)
//           isEditing
//               ? Expanded(
//                   child: TextFormField(
//                     initialValue: careers[index]["duration"],
//                     onChanged: (value) {
//                       careers[index]["duration"] = value;
//                     },
//                     decoration: const InputDecoration(
//                       border: OutlineInputBorder(),
//                       contentPadding:
//                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     ),
//                   ),
//                 )
//               : Text(
//                   careers[index]["duration"] ?? "",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//         ],
//       ),
//     );
//   }

//   /// **📌 경력 업데이트 (서버와 연동)**
//   void _updateCareers(MentorController mentorController) async {
//     try {
//       await mentorController.submitMentorCareers(
//         mentorId: widget.mentorId,
//         selectedCareers: careers.map((career) {
//           return {
//             "id": widget.mentorId, // mentorId 필요
//             "company": career["company"] ?? "",
//             "position": career["job_title"] ?? "",
//             "start_date": career["start_date"] ?? "",
//             "end_date": career["end_date"] ?? "",
//             "years": career["duration"] ?? "",
//           };
//         }).toList(),
//       );
//     } catch (e) {
//       print("❌ 경력 업데이트 실패: $e");
//     }
//   }
// }

// /// **📌 리뷰 섹션 (MentorReviewsSection)**
// class MentorReviewsSection extends ConsumerWidget {
//   final String mentorId;

//   const MentorReviewsSection({super.key, required this.mentorId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final reviewsAsyncValue = ref.watch(mentorReviewsProvider(mentorId));

//     return reviewsAsyncValue.when(
//       data: (reviews) {
//         if (reviews?.isEmpty ?? true) {
//           return const Center(child: Text("아직 리뷰가 없습니다."));
//         }

//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// 🔹 리뷰 섹션 제목
//               const SectionTitle(title: "리뷰"),

//               const SizedBox(height: 10),

//               /// 🔹 리뷰 통계 및 정렬 필터
//               const ReviewSummaryAndFilter(),

//               const SizedBox(height: 10),

//               /// 🔹 리뷰 리스트
//               Column(
//                 children: reviews
//                     .map((review) => ReviewCard(review: review))
//                     .toList(),
//               ),
//             ],
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, _) => Center(child: Text('리뷰 불러오기 실패: $error')),
//     );
//   }
// }

// /// **📌 섹션 제목 위젯**
// class SectionTitle extends StatelessWidget {
//   final String title;

//   const SectionTitle({super.key, required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       title,
//       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//     );
//   }
// }

// /// **📌 리뷰 평균 평점 및 정렬 필터**
// class ReviewSummaryAndFilter extends StatefulWidget {
//   const ReviewSummaryAndFilter({super.key});

//   @override
//   _ReviewSummaryAndFilterState createState() => _ReviewSummaryAndFilterState();
// }

// class _ReviewSummaryAndFilterState extends State<ReviewSummaryAndFilter> {
//   String selectedFilter = "최신순";

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         /// 🔹 평균 평점 및 리뷰 개수
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "4.8 ⭐",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             const Text("13개 리뷰", style: TextStyle(color: Colors.grey)),
//           ],
//         ),

//         /// 🔹 정렬 드롭다운
//         Row(
//           children: [
//             const Text("정렬: "),
//             DropdownButton<String>(
//               value: selectedFilter,
//               items: ["최신순", "별점 높은순", "별점 낮은순"]
//                   .map((filter) => DropdownMenuItem(
//                         value: filter,
//                         child: Text(filter),
//                       ))
//                   .toList(),
//               onChanged: (value) {
//                 setState(() {
//                   selectedFilter = value!;
//                 });
//               },
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// /// **📌 개별 리뷰 카드**
// class ReviewCard extends ConsumerWidget {
//   final ReviewModel review;

//   const ReviewCard({super.key, required this.review});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return FutureBuilder(
//         future: ref
//             .watch(coffeeChatControllerProvider.notifier)
//             .getChatSession(review.sessionId),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (snapshot.hasError) {
//             return Text("Error: ${snapshot.error}");
//           }
//           final session = snapshot.data as CoffeeChatSession;
//           return Card(
//             margin: const EdgeInsets.symmetric(vertical: 6),
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// 🔹 리뷰 헤더 (커피챗 시간 + 별점)
//                   Row(
//                     children: [
//                       Text(
//                         "${session.duration}분 커피챗",
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 14),
//                       ),
//                       const Spacer(),
//                       _buildStars(review.rating),
//                     ],
//                   ),

//                   const SizedBox(height: 6),

//                   /// 🔹 리뷰 텍스트
//                   Text(
//                     review.content,
//                     style: const TextStyle(fontSize: 14),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),

//                   const SizedBox(height: 6),

//                   /// 🔹 리뷰 작성자 및 날짜
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(review.reviewerName,
//                           style: const TextStyle(color: Colors.grey)),
//                       Text(review.createdAt.toIso8601String(),
//                           style: const TextStyle(color: Colors.grey)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         });
//     // Card(
//     //   margin: const EdgeInsets.symmetric(vertical: 6),
//     //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//     //   child: Padding(
//     //     padding: const EdgeInsets.all(12),
//     //     child: Column(
//     //       crossAxisAlignment: CrossAxisAlignment.start,
//     //       children: [
//     //         /// 🔹 리뷰 헤더 (커피챗 시간 + 별점)
//     //         Row(
//     //           children: [
//     //             Text(
//     //               "${review.sessionDuration}분 커피챗",
//     //               style: const TextStyle(
//     //                   fontWeight: FontWeight.bold, fontSize: 14),
//     //             ),
//     //             const Spacer(),
//     //             _buildStars(review.rating),
//     //           ],
//     //         ),

//     //         const SizedBox(height: 6),

//     //         /// 🔹 리뷰 텍스트
//     //         Text(
//     //           review.content,
//     //           style: const TextStyle(fontSize: 14),
//     //           maxLines: 2,
//     //           overflow: TextOverflow.ellipsis,
//     //         ),

//     //         const SizedBox(height: 6),

//     //         /// 🔹 리뷰 작성자 및 날짜
//     //         Row(
//     //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     //           children: [
//     //             Text(review.reviewerName,
//     //                 style: const TextStyle(color: Colors.grey)),
//     //             Text(review.date, style: const TextStyle(color: Colors.grey)),
//     //           ],
//     //         ),
//     //       ],
//     //     ),
//     //   ),
//     // );
//   }

//   /// **📌 별점 표시 위젯**
//   Widget _buildStars(double rating) {
//     return Row(
//       children: List.generate(
//         5,
//         (index) => Icon(
//           index < rating.floor() ? Icons.star : Icons.star_border,
//           size: 16,
//           color: Colors.amber,
//         ),
//       ),
//     );
//   }
// }

// // class MentorCareerSection extends ConsumerStatefulWidget {
// //   final List<Map<String, String>> careers;

// //   const MentorCareerSection({super.key, required this.careers});

// //   @override
// //   _MentorCareerSectionState createState() => _MentorCareerSectionState();
// // }

// // class _MentorCareerSectionState extends ConsumerState<MentorCareerSection> {
// //   bool isEditing = false; // 편집 모드 여부
// //   late List<Map<String, String>> careers;

// //   @override
// //   void initState() {
// //     super.initState();
// //     careers = List.from(widget.careers); // 원본 데이터 복사
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final mentorController = ref.read(mentorControllerProvider.notifier);
// //     return Column(
// //       children: [
// //         /// 🔹 "경력" 타이틀 & 편집 버튼
// //         Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text("경력",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               TextButton(
// //                 onPressed: () {
// //                   setState(() {
// //                     isEditing = !isEditing; // 편집 모드 토글
// //                   });
// //                 },
// //                 child: Text(isEditing ? "저장" : "편집",
// //                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //             ],
// //           ),
// //         ),
// //         const Divider(height: 1, thickness: 1), // 🔹 구분선
// //         Column(
// //           children: List.generate(careers.length, (index) {
// //             return _buildCareerItem(index);
// //           }),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **📌 개별 경력 아이템**
// //   Widget _buildCareerItem(int index) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           /// 🔹 회사명 필드 (편집 모드 적용)
// //           isEditing
// //               ? Expanded(
// //                   child: TextFormField(
// //                     initialValue: careers[index]["company"],
// //                     onChanged: (value) {
// //                       careers[index]["company"] = value;
// //                     },
// //                     decoration: const InputDecoration(
// //                       border: OutlineInputBorder(),
// //                       contentPadding:
// //                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //                     ),
// //                   ),
// //                 )
// //               : Text(
// //                   careers[index]["company"] ?? "",
// //                   style: const TextStyle(
// //                       fontSize: 14, fontWeight: FontWeight.bold),
// //                 ),
// //           const SizedBox(width: 12),

// //           /// 🔹 현재 근무 상태 (현직 여부)
// //           if (!isEditing && careers[index]["status"] == "현직")
// //             Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
// //               decoration: BoxDecoration(
// //                 color: Colors.grey[300],
// //                 borderRadius: BorderRadius.circular(6),
// //               ),
// //               child: const Text("현직",
// //                   style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
// //             ),

// //           const SizedBox(width: 8),

// //           /// 🔹 기간 필드 (편집 모드 적용)
// //           isEditing
// //               ? Expanded(
// //                   child: TextFormField(
// //                     initialValue: careers[index]["duration"],
// //                     onChanged: (value) {
// //                       careers[index]["duration"] = value;
// //                     },
// //                     decoration: const InputDecoration(
// //                       border: OutlineInputBorder(),
// //                       contentPadding:
// //                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //                     ),
// //                   ),
// //                 )
// //               : Text(
// //                   careers[index]["duration"] ?? "",
// //                   style: const TextStyle(fontSize: 14, color: Colors.grey),
// //                 ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// /// **📌 경력 섹션**
// // class MentorCareerSection extends StatelessWidget {
// //   const MentorCareerSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection("경력", ["이오컴퍼니 (현재) 1년 9개월", "서린컴퍼니 1년 3개월"]);
// //   }
// // }

// class MentorKeywordSection extends StatefulWidget {
//   final List<String> keywords;

//   const MentorKeywordSection({super.key, required this.keywords});

//   @override
//   _MentorKeywordSectionState createState() => _MentorKeywordSectionState();
// }

// class _MentorKeywordSectionState extends State<MentorKeywordSection> {
//   bool isEditing = false; // 편집 모드 여부
//   late List<String> keywords;

//   @override
//   void initState() {
//     super.initState();
//     keywords = List.from(widget.keywords); // 원본 데이터 복사
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "대표 키워드" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("대표 키워드",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               TextButton(
//                 onPressed: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(isEditing ? "저장" : "편집",
//                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1), // 🔹 구분선
//           const SizedBox(height: 8),

//           /// 🔹 키워드 리스트 (편집 모드에 따라 UI 변경)
//           Wrap(
//             spacing: 8,
//             children: keywords.map((keyword) {
//               return isEditing
//                   ? _buildEditableKeyword(keyword) // 🔹 편집 모드
//                   : _buildStaticKeyword(keyword); // 🔹 일반 모드
//             }).toList(),
//           ),

//           /// 🔹 키워드 추가 버튼 (편집 모드에서만 보임)
//           if (isEditing)
//             TextButton(
//               onPressed: _addKeyword,
//               child: const Text("+ 키워드 추가",
//                   style: TextStyle(fontSize: 14, color: Colors.grey)),
//             ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 키워드 버튼**
//   Widget _buildStaticKeyword(String keyword) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: Colors.grey[300],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(keyword, style: const TextStyle(fontSize: 14)),
//     );
//   }

//   /// **📌 편집 모드: 키워드 버튼 (삭제 가능)**
//   Widget _buildEditableKeyword(String keyword) {
//     return GestureDetector(
//       onTap: () => _removeKeyword(keyword), // 클릭 시 삭제
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: Colors.grey[300],
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(keyword, style: const TextStyle(fontSize: 14)),
//             const SizedBox(width: 6),
//             const Icon(Icons.close, size: 14, color: Colors.black54), // 삭제 아이콘
//           ],
//         ),
//       ),
//     );
//   }

//   /// **📌 키워드 추가**
//   void _addKeyword() {
//     setState(() {
//       keywords.add("새 키워드"); // 기본 키워드 추가
//     });
//   }

//   /// **📌 키워드 삭제**
//   void _removeKeyword(String keyword) {
//     setState(() {
//       keywords.remove(keyword);
//     });
//   }
// }

// /// **📌 대표 키워드 섹션**
// // class MentorKeywordSection extends StatelessWidget {
// //   const MentorKeywordSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection("대표 키워드", ["적극적인 멘토", "취업전략", "개인별 맞춤 전략"]);
// //   }
// // }

// class MentorIntroSection extends StatefulWidget {
//   final String introText;

//   const MentorIntroSection({super.key, required this.introText});

//   @override
//   _MentorIntroSectionState createState() => _MentorIntroSectionState();
// }

// class _MentorIntroSectionState extends State<MentorIntroSection> {
//   bool isEditing = false; // 편집 모드 여부
//   late TextEditingController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(text: widget.introText);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "소개글" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("소개글",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               TextButton(
//                 onPressed: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(isEditing ? "저장" : "편집",
//                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1), // 🔹 구분선
//           const SizedBox(height: 8),

//           /// 🔹 자기소개 내용 (편집 모드에 따라 UI 변경)
//           isEditing
//               ? _buildEditableIntro() // 🔹 편집 모드
//               : _buildStaticIntro(), // 🔹 일반 모드
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 자기소개 텍스트 표시**
//   Widget _buildStaticIntro() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         _controller.text,
//         style: const TextStyle(fontSize: 14),
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 자기소개 수정 가능**
//   Widget _buildEditableIntro() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: _controller,
//         maxLines: 5,
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }

// /// **📌 소개글 섹션**
// // class MentorIntroSection extends StatelessWidget {
// //   const MentorIntroSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection(
// //         "소개글", ["이오컴퍼니 인사팀 소속 홍길동입니다.", "시간에 대한 정보를 적거나 자기소개를 작성하세요."]);
// //   }
// // }

// class MentorCoffeeChatTopics extends StatefulWidget {
//   final List<String> topics;

//   const MentorCoffeeChatTopics({super.key, required this.topics});

//   @override
//   _MentorCoffeeChatTopicsState createState() => _MentorCoffeeChatTopicsState();
// }

// class _MentorCoffeeChatTopicsState extends State<MentorCoffeeChatTopics> {
//   bool isEditing = false; // 편집 모드 여부
//   late List<TextEditingController> _controllers;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = widget.topics
//         .map((topic) => TextEditingController(text: topic))
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "추천 커피챗 주제" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "추천 커피챗 주제",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 변경
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 커피챗 주제 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _controllers.length,
//               (index) => isEditing
//                   ? _buildEditableTopic(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticTopic(
//                       _controllers[index].text), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 커피챗 주제 표시 (이미지에 맞춘 디자인)**
//   Widget _buildStaticTopic(String topic) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         topic,
//         style: const TextStyle(fontSize: 14),
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 주제 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableTopic(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: _controllers[index],
//         style: const TextStyle(fontSize: 14),
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }

// /// **📌 추천 커피챗 주제**
// // class MentorCoffeeChatTopics extends StatelessWidget {
// //   const MentorCoffeeChatTopics({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection("추천 커피챗 주제", [
// //       "이오컴퍼니에 대한 전반적인 회사생활",
// //       "대기업 인사팀 취업전략, 합격 비법",
// //       "지방 사립대에서 서울 대기업 인사팀 취업 전략"
// //     ]);
// //   }
// // }

// class MentorAvailableSchedule extends StatefulWidget {
//   final List<Map<String, String>> schedules; // 🔹 일정 데이터

//   const MentorAvailableSchedule({super.key, required this.schedules});

//   @override
//   _MentorAvailableScheduleState createState() =>
//       _MentorAvailableScheduleState();
// }

// class _MentorAvailableScheduleState extends State<MentorAvailableSchedule> {
//   bool isEditing = false; // 🔹 편집 모드 여부
//   late List<TextEditingController> _timeControllers;
//   late List<TextEditingController> _dayControllers;

//   @override
//   void initState() {
//     super.initState();
//     _timeControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["time"]))
//         .toList();
//     _dayControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["day"]))
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "대화 가능 일정" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "대화 가능 일정",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 전환
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 일정 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _timeControllers.length,
//               (index) => isEditing
//                   ? _buildEditableSchedule(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticSchedule(_timeControllers[index].text,
//                       _dayControllers[index].text), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 시간 & 요일 표시 (이미지 스타일 적용)**
//   Widget _buildStaticSchedule(String time, String day) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(time, style: const TextStyle(fontSize: 14)),
//           Text(day, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableSchedule(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _timeControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: TextField(
//               controller: _dayControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 대화 가능 일정**
// // class MentorAvailableSchedule extends StatelessWidget {
// //   const MentorAvailableSchedule({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection(
// //         "대화 가능 일정", ["월 화 수 목 금 21:00 ~ 23:59", "토 15:00 ~ 23:59"]);
// //   }
// // }

// class MentorLinksSection extends StatefulWidget {
//   final List<Map<String, String>> links; // 🔹 링크 리스트 (아이콘, URL)

//   const MentorLinksSection({super.key, required this.links});

//   @override
//   _MentorLinksSectionState createState() => _MentorLinksSectionState();
// }

// class _MentorLinksSectionState extends State<MentorLinksSection> {
//   bool isEditing = false; // 🔹 편집 모드 여부
//   late List<TextEditingController> _linkControllers;

//   @override
//   void initState() {
//     super.initState();
//     _linkControllers = widget.links
//         .map((link) => TextEditingController(text: link["url"]))
//         .toList();
//   }

//   /// **📌 URL 오픈 함수**
//   Future<void> _openUrl(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("유효하지 않은 링크입니다.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "링크" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "링크",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 전환
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 링크 리스트 (편집 모드에 따라 UI 변경)
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(
//                 widget.links.length,
//                 (index) => isEditing
//                     ? _buildEditableLink(index) // 🔹 편집 모드 (TextField)
//                     : _buildStaticLink(
//                         widget.links[index]), // 🔹 일반 모드 (아이콘 클릭)
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 링크 아이콘 표시 (이미지 스타일 적용)**
//   Widget _buildStaticLink(Map<String, String> link) {
//     return GestureDetector(
//       onTap: () => _openUrl(link["url"]!),
//       child: Container(
//         margin: const EdgeInsets.only(right: 8),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.grey[300],
//           shape: BoxShape.circle,
//         ),
//         child: Image.asset(
//           link["icon"]!, // 로컬 아이콘 불러오기
//           width: 32,
//           height: 32,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }

//   /// **📌 편집 모드: URL 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableLink(int index) {
//     return Container(
//       margin: const EdgeInsets.only(right: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.grey[300],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       width: 150,
//       child: TextField(
//         controller: _linkControllers[index],
//         style: const TextStyle(fontSize: 14),
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }

// /// **📌 링크 섹션**
// // class MentorLinksSection extends StatelessWidget {
// //   const MentorLinksSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection("링크", ["🔗 Instagram"]);
// //   }
// // }

// // /// **📌 공통 섹션 UI**
// // Widget _buildSection(String title, List<String> items) {
// //   return Container(
// //     color: Colors.white,
// //     padding: const EdgeInsets.all(16),
// //     child: Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
// //         ...items.map((item) => Text(item)).toList(),
// //       ],
// //     ),
// //   );
// // }
