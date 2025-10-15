// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatScreen.dart';
// import 'package:lms_app/_chukchuk/page/history/PastCoffeeChatScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/widget/history/CoffeeChatHistorySection.dart';
// import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTabBar.dart';
// import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTile.dart';
// import 'package:lms_app/_chukchuk/widget/history/ConfirmationFilterBar.dart';
// import 'package:lms_app/_chukchuk/widget/history/PastCoffeeChatSection.dart';
// import 'package:lms_app/_chukchuk/widget/history/UpcomingCoffeeChatSection.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'coffee_chat_tile.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';

// class CoffeeChatHistoryScreen extends ConsumerStatefulWidget {
//   final String userId;
//   const CoffeeChatHistoryScreen({super.key, required this.userId});

//   @override
//   _CoffeeChatHistoryScreenState createState() =>
//       _CoffeeChatHistoryScreenState();
// }

// class _CoffeeChatHistoryScreenState
//     extends ConsumerState<CoffeeChatHistoryScreen>
//     with SingleTickerProviderStateMixin {
//   bool isOngoingTab = true;
//   int? _selectedFilter;
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     // _fetchChatHistory();
//     init();
//   }

//   void init() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final chatSessions = ref
//           .read(coffeeChatControllerProvider.notifier)
//           .getUserChatSessions(widget.userId);

//       // ✅ 진행 중인 커피챗에 대해 5분 전 알림 스케줄링
//       // for (var session in chatSessions.ongoingSessions) {
//       //   _scheduleCoffeeChatReminder(session);
//       // }
//     });

//     _tabController = TabController(length: 2, vsync: this);

//     /// 현재 탭 인덱스에 따라 UI 업데이트
//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) {
//         setState(() {
//           isOngoingTab = _tabController.index == 0;
//         });
//       }
//     });
//   }

//   /// **📌 커피챗 시작 5분 전 알림 스케줄링**
//   // void _scheduleCoffeeChatReminder(CoffeeChatSession session) {
//   //   final DateTime alertTime = session.startTime.subtract(Duration(minutes: 5));

//   //   ref.read(notificationServiceProvider).scheduleMentoringReminder(alertTime);
//   // }

//   /// **📌 커피챗 데이터 불러오기**
//   // void _fetchChatHistory() {
//   //   ref.read(coffeeChatControllerProvider.notifier).getUserChatHistory();
//   // }

//   @override
//   Widget build(BuildContext context) {
//     final coffeeChatState = ref.watch(coffeeChatControllerProvider);
//     final user = ref.watch(currentUserProvider);
//     final themeRef = ref.watch(themeProvider);

//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: false,
//         title: Text(
//           "커피챗 내역",
//           style: pretendardTextTheme.headlineLarge?.copyWith(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//           ),
//           // "나의 커피챗",
//         ),
//         backgroundColor: themeRef.whiteColor,
//         //  Colors.grey[200],
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Stack(
//               children: [
//                 Image.asset('assets/images/ic_notification.png', width: 24),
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
//           // IconButton(
//           //   icon: const Icon(Icons.refresh),
//           //   onPressed: _fetchChatHistory, // 🔹 데이터 새로고침 기능 추가
//           // ),
//         ],
//       ),
//       body: coffeeChatState.when(
//         data: (chatData) => _buildBody(context, chatData, user),
//         error: (error, _) => Center(child: Text(error.toString())),
//         loading: () => const Center(child: CircularProgressIndicator()),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
//   Widget _buildBody(
//       BuildContext context, MentorCoffeeChatState chatData, user) {
//     return SingleChildScrollView(
//       child: SizedBox(
//         // height: MediaQuery.of(context).size.height + 172,
//         child: Column(
//           children: [
//             Divider(),
//             CoffeeChatTabBar(
//               tabController: _tabController,
//               onTabChanged: (index) {
//                 setState(() {
//                   isOngoingTab = index == 0;
//                 });
//               },
//               // tabController: TabController(length: 2, vsync: this),
//               // isOngoingTab: isOngoingTab,
//               // onOngoingSelected: () => setState(() => isOngoingTab = true),
//               // onPastSelected: () => setState(() => isOngoingTab = false),
//             ),
//             // _buildTabs(),
//             if (isOngoingTab)
//               _buildOngoingChatSection(chatData, user)
//             else
//               PastCoffeeChatSection(
//                 sessions: chatData.pastSessions,
//               ),
//             // _buildChatHistory(chatData),
//             // Expanded(child: _buildChatHistory(chatData)),

//             /// **📌 내역 섹션 추가**
//             if (isOngoingTab)
//               CoffeeChatHistorySection(sessions: chatData.pastSessions),
//           ],
//         ),
//       ),
//     );
//     // DefaultTabController(
//     //     length: 2,
//     //     child: SingleChildScrollView(
//     //       child: SizedBox(
//     //         // height: MediaQuery.of(context).size.height + 172,
//     //         child: Column(
//     //           children: [
//     //             Divider(),
//     //             CoffeeChatTabBar(
//     //               tabController: _tabController,
//     //               onTabChanged: (index) {
//     //                 setState(() {
//     //                   isOngoingTab = index == 0;
//     //                 });
//     //               },
//     //               // tabController: TabController(length: 2, vsync: this),
//     //               // isOngoingTab: isOngoingTab,
//     //               // onOngoingSelected: () => setState(() => isOngoingTab = true),
//     //               // onPastSelected: () => setState(() => isOngoingTab = false),
//     //             ),
//     //             // _buildTabs(),
//     //             if (isOngoingTab)
//     //               _buildOngoingChatSection(chatData, user)
//     //             else
//     //               _buildChatHistory(chatData),
//     //             // Expanded(child: _buildChatHistory(chatData)),

//     //             /// **📌 내역 섹션 추가**
//     //             CoffeeChatHistorySection(sessions: chatData.pastSessions),
//     //           ],
//     //         ),
//     //       ),
//     //     ));
//   }

//   /// **📌 진행중인 커피챗 섹션**
//   Widget _buildOngoingChatSection(MentorCoffeeChatState chatData, user) {
//     return _buildUpcomingChats(chatData.ongoingSessions, user);
//     // Expanded(
//     //   child: ListView(
//     //     padding: const EdgeInsets.all(16),
//     //     children: [
//     //       _buildUpcomingChats(chatData.ongoingSessions, user),
//     //     ],
//     //   ),
//     // );
//   }

//   /// **📌 임박한 커피챗 목록**
//   Widget _buildUpcomingChats(List<CoffeeChatSession> ongoingChats, user) {
//     if (ongoingChats.isEmpty) return const SizedBox();

//     return UpcomingCoffeeChatSection(
//       upcomingChats: ongoingChats
//           .map((coffeeChat) {
//             final mentor =
//                 ref.watch(mentorProfileProvider(coffeeChat.mentorId));
//             return mentor.when(
//               data: (mentor) => {
//                 "mentor": mentor?.name ?? "멘토",
//                 "date": coffeeChat.startTime, // ✅ `timestamptz` 변환 지원
//                 "duration": "${coffeeChat.duration}분",
//               },
//               loading: () => null,
//               error: (error, _) => null,
//             );
//           })
//           .where((chat) => chat != null)
//           .cast<Map<String, String>>()
//           .toList(), // ✅ null 제거

//       /// **📌 커피챗 입장 버튼 클릭 시 이동**
//       onEnterChat: () {
//         NextScreen.iOS(
//           context,
//           CoffeeChatScreen(
//             menteeId: user!.id,
//             mentorId: ongoingChats.first.mentorId,
//             userId: user.id,
//             sessionId: ongoingChats.first.id,
//           ),
//         );
//       },
//     );
//   }

//   // /// **📌 임박한 커피챗 목록**
//   // Widget _buildUpcomingChats(List<CoffeeChatSession> ongoingChats, user) {
//   //   if (ongoingChats.isEmpty) return const SizedBox();

//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const Text(
//   //         "임박한 커피챗",
//   //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //       ),
//   //       const SizedBox(height: 8),
//   //       const Text(
//   //         "커피챗 시작 30분 전부터 입장할 수 있습니다.",
//   //         style: TextStyle(fontSize: 14, color: Colors.grey),
//   //       ),
//   //       const SizedBox(height: 8),
//   //       ...ongoingChats.map(
//   //         (coffeeChat) {
//   //           final mentor =
//   //               ref.watch(mentorProfileProvider(coffeeChat.mentorId));
//   //           return mentor.when(
//   //             data: (mentor) => CoffeeChatTile(
//   //               // mentorId: coffeeChat.mentorId,
//   //               mentorName: mentor?.name ?? "",
//   //               duration: "${coffeeChat.duration}분",
//   //               date: coffeeChat.startTime,
//   //               // isConfirmed: true,
//   //               // onTimeChange: () {},
//   //               // onEditPreQuestions: () {},
//   //               isUpcoming: true,
//   //               onEnter: () {
//   //                 NextScreen.iOS(
//   //                   context,
//   //                   CoffeeChatScreen(
//   //                     menteeId: user!.id,
//   //                     mentorId: coffeeChat.mentorId,
//   //                     userId: user.id,
//   //                     sessionId: coffeeChat.id,
//   //                   ),
//   //                 );
//   //               },
//   //             ),
//   //             loading: () => const SizedBox(),
//   //             error: (error, _) => const SizedBox(),
//   //           );
//   //           //  CoffeeChatTile(
//   //           //   // mentorId: coffeeChat.mentorId,
//   //           //   mentorName: coffeeChat.mentorId,
//   //           //   duration: "${coffeeChat.duration}분",
//   //           //   date: coffeeChat.startTime,
//   //           //   // isConfirmed: true,
//   //           //   // onTimeChange: () {},
//   //           //   // onEditPreQuestions: () {},
//   //           //   isUpcoming: true,
//   //           //   onEnter: () {
//   //           //     NextScreen.iOS(
//   //           //       context,
//   //           //       CoffeeChatScreen(
//   //           //         menteeId: user!.id,
//   //           //         mentorId: coffeeChat.mentorId,
//   //           //         userId: user.id,
//   //           //         sessionId: coffeeChat.id,
//   //           //       ),
//   //           //     );
//   //           //   },
//   //           // );
//   //         },
//   //       ),
//   //     ],
//   //   );
//   // }

//   /// **📌 지난 커피챗 목록**
//   // Widget _buildChatHistory(MentorCoffeeChatState chatData) {
//   //   // if (chatData.pastSessions.isEmpty) return const SizedBox();

//   //   return ListView(
//   //     shrinkWrap: true,
//   //     padding: const EdgeInsets.all(16),
//   //     children: chatData.ongoingSessions.map(
//   //       // chatData.pastSessions.map(
//   //       (coffeeChat) {
//   //         final mentor = ref.watch(mentorProfileProvider(coffeeChat.mentorId));

//   //         return mentor.when(
//   //           data: (mentor) => CoffeeChatTile(
//   //             // mentorId: coffeeChat.mentorId,
//   //             mentorName: mentor?.name ?? "",
//   //             duration: "${coffeeChat.duration}분",
//   //             date: coffeeChat.startTime,
//   //             // isConfirmed: false,
//   //             // onTimeChange: () {},
//   //             // onEditPreQuestions: () {},
//   //             isUpcoming: false,
//   //           ),
//   //           loading: () => const SizedBox(),
//   //           error: (error, _) => const SizedBox(),
//   //         );
//   //         //  CoffeeChatTile(
//   //         //   // mentorId: coffeeChat.mentorId,
//   //         //   mentorName: coffeeChat.mentorId,
//   //         //   duration: "${coffeeChat.duration}분",
//   //         //   date: coffeeChat.startTime,
//   //         //   // isConfirmed: false,
//   //         //   // onTimeChange: () {},
//   //         //   // onEditPreQuestions: () {},
//   //         //   isUpcoming: false,
//   //         // );
//   //       },
//   //     ).toList(),
//   //   );
//   // }

//   /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
//   // Widget _buildBody(context, chatData, user) {
//   //   return Column(
//   //     children: [
//   //       _buildTabs(),
//   //       if (isOngoingTab) _buildOngoingChatSection(chatData, user),
//   //       if (!isOngoingTab) Expanded(child: PastCoffeeChatScreen()),
//   //     ],
//   //   );
//   // }

//   /// **📌 상단 탭 UI**
//   Widget _buildTabs() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextButton(
//             onPressed: () => setState(() => isOngoingTab = true),
//             style: TextButton.styleFrom(
//               backgroundColor: isOngoingTab ? Colors.black : Colors.transparent,
//             ),
//             child: Text(
//               "진행중인 커피챗",
//               style:
//                   TextStyle(color: isOngoingTab ? Colors.white : Colors.black),
//             ),
//           ),
//         ),
//         Expanded(
//           child: TextButton(
//             onPressed: () => setState(() => isOngoingTab = false),
//             style: TextButton.styleFrom(
//               backgroundColor:
//                   !isOngoingTab ? Colors.black : Colors.transparent,
//             ),
//             child: Text(
//               "지난 커피챗",
//               style:
//                   TextStyle(color: !isOngoingTab ? Colors.white : Colors.black),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
