// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CCMentorProfileAppBar.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CoffeeChatButton.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorAvailableSchedule.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorCareerSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorCoffeeChatTopics.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorFeatures.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorIntroSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorKeywordSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorLinksSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorProfileHeader.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorProfileProgress.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorProfileTabs.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorRecommendationSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorReviewsSection.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class CCMentorProfileEditScreen extends ConsumerWidget {
//   final UserModel? user;
//   final String? mentorId;
//   const CCMentorProfileEditScreen(
//       {super.key, required this.user, required this.mentorId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     final mentorAsyncValue = ref.watch(mentorProfileProvider(user!.id));
//     return mentorAsyncValue.when(data: (mentor) {
//       return DefaultTabController(
//           length: 2,
//           child: Scaffold(
//             // backgroundColor: Colors.grey[200], // 배경색
//             appBar: CCMentorProfileAppBar(
//               mentorName: mentor?.name ?? '',
//               onMorePressed: () {
//                 // 더보기 버튼 클릭 시 메뉴 표시
//                 showModalBottomSheet(
//                   context: context,
//                   builder: (context) {
//                     return Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         ListTile(
//                           title: const Text("프로필 삭제"),
//                           onTap: () {
//                             // 프로필 삭제 로직
//                             Navigator.pop(context);
//                           },
//                         ),
//                         ListTile(
//                           title: const Text("프로필 복사"),
//                           onTap: () {
//                             // 프로필 복사 로직
//                             Navigator.pop(context);
//                           },
//                         ),
//                       ],
//                     );
//                   },
//                 );
//               },
//             ),
//             // AppBar(
//             //   title: const Text("멘토 프로필"),
//             //   backgroundColor: Colors.white,
//             //   elevation: 0,
//             //   actions: [
//             //     IconButton(
//             //       icon: const Icon(Icons.more_vert, color: Colors.black),
//             //       onPressed: () {},
//             //     ),
//             //   ],
//             // ),
//             bottomNavigationBar: CCCoffeeChatButton(
//               mentorId: mentor?.id ?? '',
//               //  mentorId,
//               userId: user?.id ?? '',
//             ),
//             body: MentorProfileBody(
//               user: user,
//               mentor: mentor,
//             ),
//           ));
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
//   int selectedIndex = 0; // 🔹 현재 선택된 탭 (0: 프로필, 1: 리뷰)

//   @override
//   Widget build(BuildContext context) {
//     final themeRef = ref.watch(themeProvider);
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           CCMentorProfileEditHeader(
//             user: widget.user,
//             mentor: widget.mentor,
//           ), // 🔹 프로필 헤더
//           const SizedBox(height: 10),
//           // MentorProfileProgress(
//           //   progress: 1.0,
//           //   onProgressUpdated: (progress) {
//           //     // ✅ 프로필 진행도 업데이트 로직 추가 (예: API 호출)
//           //     print("🔄 새 진행도: $progress");
//           //   },
//           // ), // 🔹 프로필 진행도
//           // const SizedBox(height: 10),

//           /// 🔹 프로필 & 리뷰 탭
//           /// **🔹 프로필 & 리뷰 탭**
//           MentorProfileTabs(
//             selectedIndex: selectedIndex,
//             reviewCount: 13,
//             onTabSelected: (index) {
//               setState(() {
//                 selectedIndex = index; // ✅ 선택된 탭 변경 (리뷰 탭 활성화 가능)
//               });
//             },
//           ),
//           // MentorProfileTabs(
//           //   reviewCount: 13,
//           //   // selectedIndex: selectedIndex,
//           //   // onTabSelected: (index) {
//           //   //   setState(() {
//           //   //     selectedIndex = index;
//           //   //   });
//           //   // },
//           // ),

//           /// 🔹 선택된 탭에 따른 UI 변경
//           selectedIndex == 0
//               ? _buildProfileSection(mentor: widget.mentor, theme: themeRef)
//               : MentorReviewsSection(mentorId: widget.mentor!.id),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileSection({
//     MentorModel? mentor,
//     required ThemeProviderState theme,
//   }) {
//     final careersAsyncValue = ref.watch(mentorCareersProvider(mentor!.id));
//     return Column(
//       children: [
//         SizedBox(
//           height: 24.h,
//         ),

//         SizedBox(
//           height: 10.h,
//         ),

//         /// **🔹 멘토 특징 (Mentor Features)**
//         MentorFeatures(
//           features: ["높은 응답률", "4.5점 이상", "AI 스크립트"], // 동적 데이터로 변경 가능
//         ),
//         MentorIntroSection(
//           introText:
//               "안녕하세요! 저는 이오컴퍼니에서 인사팀장으로 근무하고 있는 고멘토입니다. 인사 분야에 대한 전문적인 조언을 드릴 수 있어요.",
//           onIntroUpdated: (newText) {
//             // ✅ 소개글 업데이트 로직 추가 (예: API 호출)
//             print("🔄 새 소개글: $newText");
//           },
//         ), // 🔹 소개글 섹션
//         SizedBox(
//           height: 16.h,
//         ),
//         Divider(
//           height: 1,
//           thickness: 4,
//           color: theme.isDarkMode ? Colors.grey[700] : theme.gray100,
//         ),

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
//             onCareersUpdated: (newCareers) {
//               // ✅ 경력 업데이트 로직 추가 (예: API 호출)
//               print("🔄 새 경력: $newCareers");
//             },
//           ),
//           loading: () => const CircularProgressIndicator(), // 데이터 로딩 중
//           error: (error, _) => Text("❌ 경력 정보를 불러오는 중 오류 발생: $error"),
//         ),
//         SizedBox(
//           height: 16.h,
//         ),
//         Divider(
//           height: 1,
//           thickness: 4,
//           color: theme.isDarkMode ? Colors.grey[700] : theme.gray100,
//         ),
//         SizedBox(
//           height: 32.h,
//         ),

//         // MentorCareerSection(
//         //   mentorId: widget.mentor!.id,
//         //   careers: [
//         //     {"company": "이오컴퍼니", "status": "현직", "duration": "1년 9개월"},
//         //     {"company": "서린컴퍼니", "status": "퇴사", "duration": "1년 3개월"},
//         //   ],
//         // ), // 🔹 경력 섹션
//         // MentorKeywordSection(
//         //   keywords: [
//         //     "적극적인 멘토",
//         //     "취업전략",
//         //     "개인별 맞춤 전략",
//         //   ],
//         //   onKeywordsUpdated: (newKeywords) {
//         //     // ✅ 키워드 업데이트 로직 추가 (예: API 호출)
//         //     print("🔄 새 키워드: $newKeywords");
//         //   },
//         // ), // 🔹 대표 키워드 섹션

//         MentorCoffeeChatTopics(
//           topics: [
//             "취업 준비",
//             "이직 상담",
//             "인사 업무",
//           ],
//           onTopicsUpdated: (newTopics) {
//             // ✅ 커피챗 주제 업데이트 로직 추가 (예: API 호출)
//             print("🔄 새 커피챗 주제: $newTopics");
//           },
//         ), // 🔹 추천 커피챗 주제
//         SizedBox(
//           height: 16.h,
//         ),
//         Divider(
//           height: 1,
//           thickness: 4,
//           color: theme.isDarkMode ? Colors.grey[700] : theme.gray100,
//         ),

//         SizedBox(
//           height: 32.h,
//         ),

//         /// **🔹 이런 멘티들이 들으면 좋아요 (✅ 추가됨)**
//         MentorRecommendationSection(
//           recommendations: [
//             "인사팀에 들어가고 싶은데 어떻게 준비해야 하는지 막막한 분",
//             "채용 담당자로서 성장하고 싶은 분",
//             "기업별 인사 전략을 알고 싶은 분",
//           ],
//         ),
//         SizedBox(
//           height: 16.h,
//         ),
//         Divider(
//           height: 1,
//           thickness: 4,
//           color: theme.isDarkMode ? Colors.grey[700] : theme.gray100,
//         ),
//         SizedBox(
//           height: 32.h,
//         ),
//         MentorAvailableSchedule(
//           schedules: [
//             {"date": "2025-02-20", "time": "18:00"},
//             {"date": "2025-02-21", "time": "19:00"},
//             {"date": "2025-02-22", "time": "20:00"},
//           ],
//           onSchedulesUpdated: (newSchedules) {
//             // ✅ 일정 업데이트 로직 추가 (예: API 호출)
//             print("🔄 새 일정: $newSchedules");
//           },
//         ), // 🔹 대화 가능 일정
//         MentorLinksSection(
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
//           onLinksUpdated: (newLinks) {
//             // ✅ 링크 업데이트 로직 추가 (예: API 호출)
//             print("🔄 새 링크: $newLinks");
//           },
//         ), // 🔹 링크 섹션
//       ],
//     );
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

// /// **📌 소개글 섹션**
// // class MentorIntroSection extends StatelessWidget {
// //   const MentorIntroSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return _buildSection(
// //         "소개글", ["이오컴퍼니 인사팀 소속 홍길동입니다.", "시간에 대한 정보를 적거나 자기소개를 작성하세요."]);
// //   }
// // }
