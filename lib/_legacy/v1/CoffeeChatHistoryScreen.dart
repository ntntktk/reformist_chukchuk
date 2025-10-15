// import 'package:flutter/material.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/page/coffeechat/CoffeeChatScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/page/history/PastCoffeeChatScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/history/CoffeeChatTile.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/history/ConfirmationFilterBar.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'coffee_chat_tile.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';

// class CoffeeChatHistoryScreen extends ConsumerStatefulWidget {
//   final String userId;
//   const CoffeeChatHistoryScreen({super.key, required this.userId});

//   @override
//   _CoffeeChatHistoryScreenState createState() =>
//       _CoffeeChatHistoryScreenState();
// }

// class _CoffeeChatHistoryScreenState
//     extends ConsumerState<CoffeeChatHistoryScreen> {
//   bool isOngoingTab = true;
//   int? _selectedFilter;

//   @override
//   void initState() {
//     super.initState();
//     // _fetchChatHistory();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref
//           .read(coffeeChatControllerProvider.notifier)
//           .getUserChatSessions(widget.userId);
//     });
//   }

//   /// **📌 커피챗 데이터 불러오기**
//   // void _fetchChatHistory() {
//   //   ref.read(coffeeChatControllerProvider.notifier).getUserChatHistory();
//   // }

//   @override
//   Widget build(BuildContext context) {
//     final coffeeChatState = ref.watch(coffeeChatControllerProvider);
//     final user = ref.watch(currentUserProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("나의 커피챗"),
//         backgroundColor: Colors.grey[200],
//         elevation: 0,
//         actions: [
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

//   /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
//   Widget _buildBody(
//       BuildContext context, MentorCoffeeChatState chatData, user) {
//     return Column(
//       children: [
//         _buildTabs(),
//         if (isOngoingTab)
//           _buildOngoingChatSection(chatData, user)
//         else
//           Expanded(child: _buildChatHistory(chatData)),
//       ],
//     );
//   }

//   /// **📌 진행중인 커피챗 섹션**
//   Widget _buildOngoingChatSection(MentorCoffeeChatState chatData, user) {
//     return Expanded(
//       child: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           _buildUpcomingChats(chatData.ongoingSessions, user),
//         ],
//       ),
//     );
//   }

//   /// **📌 임박한 커피챗 목록**
//   Widget _buildUpcomingChats(List<CoffeeChatSession> ongoingChats, user) {
//     if (ongoingChats.isEmpty) return const SizedBox();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "임박한 커피챗",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         const Text(
//           "커피챗 시작 30분 전부터 입장할 수 있습니다.",
//           style: TextStyle(fontSize: 14, color: Colors.grey),
//         ),
//         const SizedBox(height: 8),
//         ...ongoingChats.map(
//           (coffeeChat) => CoffeeChatTile(
//             mentorId: coffeeChat.mentorId,
//             mentorName: coffeeChat.mentorId,
//             duration: "${coffeeChat.duration}분",
//             date: coffeeChat.startTime,
//             isConfirmed: true,
//             onTimeChange: () {},
//             onEditPreQuestions: () {},
//             isUpcoming: true,
//             onEnter: () {
//               NextScreen.iOS(
//                 context,
//                 CoffeeChatScreen(
//                   menteeId: user!.id,
//                   mentorId: coffeeChat.mentorId,
//                   userId: user.id,
//                   sessionId: coffeeChat.id,
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   /// **📌 지난 커피챗 목록**
//   Widget _buildChatHistory(MentorCoffeeChatState chatData) {
//     if (chatData.pastSessions.isEmpty) return const SizedBox();

//     return ListView(
//       padding: const EdgeInsets.all(16),
//       children: chatData.pastSessions
//           .map(
//             (coffeeChat) => CoffeeChatTile(
//               mentorId: coffeeChat.mentorId,
//               mentorName: coffeeChat.mentorId,
//               duration: "${coffeeChat.duration}분",
//               date: coffeeChat.startTime,
//               isConfirmed: false,
//               onTimeChange: () {},
//               onEditPreQuestions: () {},
//               isUpcoming: false,
//             ),
//           )
//           .toList(),
//     );
//   }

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

//   /// **📌 진행중인 커피챗 섹션**
//   // Widget _buildOngoingChatSection(chatData, user) {
//   //   return Expanded(
//   //     child: ListView(
//   //       padding: const EdgeInsets.all(16),
//   //       children: [
//   //         _buildUpcomingChats(chatData, user),
//   //         _buildChatHistory(chatData),
//   //       ],
//   //     ),
//   //   );
//   // }

//   /// **📌 임박한 커피챗 목록**
//   // Widget _buildUpcomingChats(
//   //     Map<String, List<CoffeeChatSession>> chatData, user) {
//   //   final ongoingChats = chatData['ongoing'] ?? [];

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
//   //         (coffeeChat) => CoffeeChatTile(
//   //           mentorName: coffeeChat.mentorId, // 🔹 API에서 올바른 필드 사용
//   //           duration: "${coffeeChat.duration}분",
//   //           date: coffeeChat.startTime,
//   //           isConfirmed: true,
//   //           onTimeChange: () {},
//   //           onEditPreQuestions: () {},
//   //           isUpcoming: true,
//   //           onEnter: () {
//   //             NextScreen.iOS(
//   //               context,
//   //               CoffeeChatScreen(
//   //                 menteeId: user!.id,
//   //                 mentorId: coffeeChat.mentorId,
//   //                 userId: user.id,
//   //               ),
//   //             );
//   //           },
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   /// **📌 커피챗 내역**
//   // Widget _buildChatHistory(Map<String, List<CoffeeChatSession>> chatData) {
//   //   final pastChats = chatData['past'] ?? [];

//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const SizedBox(height: 16),
//   //       const Text(
//   //         "커피챗 내역",
//   //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //       ),
//   //       ConfirmationFilterBar(
//   //         selectedFilter: _selectedFilter ?? 0,
//   //         onFilterChanged: (int newFilter) {
//   //           setState(() {
//   //             _selectedFilter = newFilter;
//   //           });
//   //         },
//   //       ),
//   //       const SizedBox(height: 8),
//   //       ...pastChats.map(
//   //         (coffeeChat) => CoffeeChatTile(
//   //           mentorName: coffeeChat.mentorId,
//   //           duration: "${coffeeChat.duration}분",
//   //           date: coffeeChat.startTime,
//   //           isConfirmed: false,
//   //           onTimeChange: () {},
//   //           onEditPreQuestions: () {},
//   //           isUpcoming: false,
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   /// **📌 커피챗 내역**
//   // Widget _buildChatHistory(chatData) {
//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const SizedBox(height: 16),
//   //       const Text(
//   //         "커피챗 내역",
//   //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //       ),
//   //       ConfirmationFilterBar(
//   //         selectedFilter: _selectedFilter ?? 0,
//   //         onFilterChanged: (int newFilter) {
//   //           setState(() {
//   //             _selectedFilter = newFilter;
//   //           });
//   //         },
//   //       ),
//   //       const SizedBox(height: 8),
//   //       ...chatData.past.map(
//   //         (coffeeChat) => CoffeeChatTile(
//   //           mentorName: coffeeChat.mentorName,
//   //           duration: coffeeChat.duration,
//   //           date: coffeeChat.date,
//   //           isConfirmed: coffeeChat.isConfirmed,
//   //           onTimeChange: () {},
//   //           onEditPreQuestions: () {},
//   //           isUpcoming: false,
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }
// }

// // class CoffeeChatHistoryScreen extends ConsumerStatefulWidget {
// //   const CoffeeChatHistoryScreen({super.key});

// //   @override
// //   _CoffeeChatHistoryScreenState createState() =>
// //       _CoffeeChatHistoryScreenState();
// // }

// // class _CoffeeChatHistoryScreenState
// //     extends ConsumerState<CoffeeChatHistoryScreen> {
// //   bool isOngoingTab = true;
// //   int? _selectedFilter;

// //   @override
// //   Widget build(BuildContext context) {
// //     final homeState = ref.watch(homeControllerProvider);
// //     final user = ref.watch(currentUserProvider);

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("나의 커피챗"),
// //         backgroundColor: Colors.grey[200],
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.notifications),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: homeState.when(
// //         data: (homeData) => _buildBody(context, homeData, user),
// //         error: (error, _) => Center(child: Text(error.toString())),
// //         loading: () => const Center(child: CircularProgressIndicator()),
// //       ),
// //     );
// //   }

// //   /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
// //   Widget _buildBody(context, homeData, user) {
// //     return Column(
// //       children: [
// //         _buildTabs(),
// //         if (isOngoingTab) _buildOngoingChatSection(homeData, user),
// //         if (!isOngoingTab) Expanded(child: PastCoffeeChatScreen()),
// //       ],
// //     );
// //   }

// //   /// **📌 상단 탭 UI**
// //   Widget _buildTabs() {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: TextButton(
// //             onPressed: () => setState(() => isOngoingTab = true),
// //             style: TextButton.styleFrom(
// //               backgroundColor: isOngoingTab ? Colors.black : Colors.transparent,
// //             ),
// //             child: Text(
// //               "진행중인 커피챗",
// //               style:
// //                   TextStyle(color: isOngoingTab ? Colors.white : Colors.black),
// //             ),
// //           ),
// //         ),
// //         Expanded(
// //           child: TextButton(
// //             onPressed: () => setState(() => isOngoingTab = false),
// //             style: TextButton.styleFrom(
// //               backgroundColor:
// //                   !isOngoingTab ? Colors.black : Colors.transparent,
// //             ),
// //             child: Text(
// //               "지난 커피챗",
// //               style:
// //                   TextStyle(color: !isOngoingTab ? Colors.white : Colors.black),
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **📌 진행중인 커피챗 섹션**
// //   Widget _buildOngoingChatSection(homeData, user) {
// //     return Expanded(
// //       child: ListView(
// //         padding: const EdgeInsets.all(16),
// //         children: [
// //           _buildUpcomingChats(homeData, user),
// //           _buildChatHistory(homeData),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 임박한 커피챗 목록**
// //   Widget _buildUpcomingChats(homeData, user) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Text(
// //           "임박한 커피챗",
// //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),
// //         const Text(
// //           "커피챗 시작 30분 전부터 입장할 수 있습니다.",
// //           style: TextStyle(fontSize: 14, color: Colors.grey),
// //         ),
// //         const SizedBox(height: 8),
// //         ...homeData.matchedMentors.map(
// //           (coffeeChat) => CoffeeChatTile(
// //             mentorName: coffeeChat.name,
// //             duration: "20분",
// //             date: "2025년 2월 20일 18:00",
// //             isConfirmed: true,
// //             onTimeChange: () {},
// //             onEditPreQuestions: () {},
// //             isUpcoming: true,
// //             onEnter: () {
// //               NextScreen.iOS(
// //                 context,
// //                 CoffeeChatScreen(
// //                   menteeId: user!.id,
// //                   mentorId: coffeeChat.id,
// //                   userId: user.id,
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **📌 커피챗 내역**
// //   Widget _buildChatHistory(homeData) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const SizedBox(height: 16),
// //         const Text(
// //           "커피챗 내역",
// //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //         ),
// //         ConfirmationFilterBar(
// //           selectedFilter: _selectedFilter ?? 0,
// //           onFilterChanged: (int newFilter) {
// //             setState(() {
// //               _selectedFilter = newFilter;
// //             });
// //           },
// //         ),
// //         const SizedBox(height: 8),
// //         ...homeData.matchedMentors.map(
// //           (coffeeChat) => CoffeeChatTile(
// //             mentorName: coffeeChat.name,
// //             duration: "20분",
// //             date: "2025년 2월 5일 18:00",
// //             isConfirmed: false,
// //             onTimeChange: () {},
// //             onEditPreQuestions: () {},
// //             isUpcoming: false,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class CoffeeChatHistoryScreen extends ConsumerStatefulWidget {
// //   const CoffeeChatHistoryScreen({super.key});

// //   @override
// //   _CoffeeChatHistoryScreenState createState() =>
// //       _CoffeeChatHistoryScreenState();
// // }

// // class _CoffeeChatHistoryScreenState
// //     extends ConsumerState<CoffeeChatHistoryScreen> {
// //   bool isOngoingTab = true;

// //   int? _selectedFilter; // 진행 중인 커피챗 탭 여부
// //   // String? _selectedFilter; // 진행 중인 커피챗 탭 여부

// //   @override
// //   Widget build(BuildContext context) {
// //     final mentorController = ref.read(mentorControllerProvider.notifier);
// //     final homeState = ref.watch(homeControllerProvider);
// //     final user = ref.watch(currentUserProvider);

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("나의 커피챗"),
// //         backgroundColor: Colors.grey[200],
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.notifications),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: homeState.when(
// //         data: (homeData) => Column(
// //           children: [
// //             // 탭 UI
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: TextButton(
// //                     onPressed: () => setState(() => isOngoingTab = true),
// //                     style: TextButton.styleFrom(
// //                       backgroundColor:
// //                           isOngoingTab ? Colors.black : Colors.transparent,
// //                     ),
// //                     child: Text(
// //                       "진행중인 커피챗",
// //                       style: TextStyle(
// //                           color: isOngoingTab ? Colors.white : Colors.black),
// //                     ),
// //                   ),
// //                 ),
// //                 Expanded(
// //                   child: TextButton(
// //                     onPressed: () => setState(() => isOngoingTab = false),
// //                     style: TextButton.styleFrom(
// //                       backgroundColor:
// //                           !isOngoingTab ? Colors.black : Colors.transparent,
// //                     ),
// //                     child: Text(
// //                       "지난 커피챗",
// //                       style: TextStyle(
// //                           color: !isOngoingTab ? Colors.white : Colors.black),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             if (isOngoingTab)
// //               Expanded(
// //                 child: ListView(
// //                   padding: const EdgeInsets.all(16),
// //                   children: [
// //                     // 진행 중인 커피챗
// //                     if (isOngoingTab)
// //                       Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           const Text(
// //                             "임박한 커피챗",
// //                             style: TextStyle(
// //                                 fontSize: 18, fontWeight: FontWeight.bold),
// //                           ),
// //                           const SizedBox(height: 8),
// //                           const Text(
// //                             "커피챗 시작 30분 전부터 입장할 수 있습니다.",
// //                             style: TextStyle(fontSize: 14, color: Colors.grey),
// //                           ),
// //                           const SizedBox(height: 8),
// //                           ...homeData.
// //                               // recommendedMentors
// //                               matchedMentors
// //                               .map(
// //                             (coffeeChat) => CoffeeChatTile(
// //                               mentorName: coffeeChat.name,
// //                               duration: "20분",
// //                               date: "2025년 2월 20일 18:00",
// //                               isConfirmed: true,
// //                               onTimeChange: () {},
// //                               onEditPreQuestions: () {},
// //                               isUpcoming: true,
// //                               onEnter: () {
// //                                 // ✅ **커피챗 입장 액션 추가**
// //                                 NextScreen.iOS(
// //                                     context,
// //                                     CoffeeChatScreen(
// //                                       menteeId: user!.id,
// //                                       // homeData.menteeId,
// //                                       mentorId: coffeeChat.id,
// //                                       userId: user.id,
// //                                     ));
// //                               },
// //                             ),
// //                           )
// //                         ],
// //                       ),

// //                     // 커피챗 내역
// //                     if (isOngoingTab)
// //                       Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           const SizedBox(height: 16),
// //                           const Text(
// //                             "커피챗 내역",
// //                             style: TextStyle(
// //                                 fontSize: 18, fontWeight: FontWeight.bold),
// //                           ),
// //                           // ✅ **커스텀 필터 바 적용**
// //                           ConfirmationFilterBar(
// //                             selectedFilter: _selectedFilter ?? 0,
// //                             onFilterChanged: (int newFilter) {
// //                               // onFilterChanged: (String newFilter) {
// //                               setState(() {
// //                                 _selectedFilter = newFilter;
// //                               });
// //                             },
// //                           ),
// //                           const SizedBox(height: 8),
// //                           ...homeData.
// //                               // recommendedMentors
// //                               matchedMentors
// //                               .map(
// //                             (coffeeChat) => CoffeeChatTile(
// //                               mentorName: coffeeChat.name,
// //                               duration: "20분",
// //                               date: "2025년 2월 5일 18:00",
// //                               isConfirmed: false,
// //                               onTimeChange: () {},
// //                               onEditPreQuestions: () {},
// //                               isUpcoming: false,
// //                             ),
// //                           )
// //                         ],
// //                       ),
// //                   ],
// //                 ),
// //               ),
// //             if (!isOngoingTab) Expanded(child: PastCoffeeChatScreen()),
// //           ],
// //         ),
// //         error: (error, _) => Center(child: Text(error.toString())),
// //         loading: () => const Center(child: CircularProgressIndicator()),
// //       ),
// //     );
// //   }
// // }

// // class CoffeeChatHistoryScreen extends StatefulWidget {
// //   const CoffeeChatHistoryScreen({super.key});

// //   @override
// //   _CoffeeChatHistoryScreenState createState() =>
// //       _CoffeeChatHistoryScreenState();
// // }

// // class _CoffeeChatHistoryScreenState extends State<CoffeeChatHistoryScreen> {
// //   bool isOngoingTab = true;

// //   int? _selectedFilter; // 진행 중인 커피챗 탭 여부
// //   // String? _selectedFilter; // 진행 중인 커피챗 탭 여부

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("나의 커피챗"),
// //         backgroundColor: Colors.grey[200],
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.notifications),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           // 탭 UI
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: TextButton(
// //                   onPressed: () => setState(() => isOngoingTab = true),
// //                   style: TextButton.styleFrom(
// //                     backgroundColor:
// //                         isOngoingTab ? Colors.black : Colors.transparent,
// //                   ),
// //                   child: Text(
// //                     "진행중인 커피챗",
// //                     style: TextStyle(
// //                         color: isOngoingTab ? Colors.white : Colors.black),
// //                   ),
// //                 ),
// //               ),
// //               Expanded(
// //                 child: TextButton(
// //                   onPressed: () => setState(() => isOngoingTab = false),
// //                   style: TextButton.styleFrom(
// //                     backgroundColor:
// //                         !isOngoingTab ? Colors.black : Colors.transparent,
// //                   ),
// //                   child: Text(
// //                     "지난 커피챗",
// //                     style: TextStyle(
// //                         color: !isOngoingTab ? Colors.white : Colors.black),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           if (isOngoingTab)
// //             Expanded(
// //               child: ListView(
// //                 padding: const EdgeInsets.all(16),
// //                 children: [
// //                   // 진행 중인 커피챗
// //                   if (isOngoingTab)
// //                     Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const Text(
// //                           "임박한 커피챗",
// //                           style: TextStyle(
// //                               fontSize: 18, fontWeight: FontWeight.bold),
// //                         ),
// //                         const SizedBox(height: 8),
// //                         const Text(
// //                           "커피챗 시작 30분 전부터 입장할 수 있습니다.",
// //                           style: TextStyle(fontSize: 14, color: Colors.grey),
// //                         ),
// //                         const SizedBox(height: 8),
// //                         CoffeeChatTile(
// //                           mentorName: "○○○ 멘토",
// //                           duration: "20분",
// //                           date: "2025년 2월 20일 18:00",
// //                           isConfirmed: true,
// //                           onTimeChange: () {},
// //                           onEditPreQuestions: () {},
// //                           isUpcoming: false,
// //                         ),
// //                         CoffeeChatTile(
// //                           mentorName: "○○○ 멘토",
// //                           duration: "20분",
// //                           date: "2025년 2월 20일 18:00",
// //                           isConfirmed: true,
// //                           onTimeChange: () {},
// //                           onEditPreQuestions: () {},
// //                           isUpcoming: true,
// //                           onEnter: () {
// //                             // ✅ **커피챗 입장 액션 추가**
// //                             NextScreen.iOS(context, CoffeeChatScreen());
// //                           },
// //                         ),
// //                       ],
// //                     ),

// //                   // 커피챗 내역
// //                   if (isOngoingTab)
// //                     Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const SizedBox(height: 16),
// //                         const Text(
// //                           "커피챗 내역",
// //                           style: TextStyle(
// //                               fontSize: 18, fontWeight: FontWeight.bold),
// //                         ),
// //                         // ✅ **커스텀 필터 바 적용**
// //                         ConfirmationFilterBar(
// //                           selectedFilter: _selectedFilter ?? 0,
// //                           onFilterChanged: (int newFilter) {
// //                             // onFilterChanged: (String newFilter) {
// //                             setState(() {
// //                               _selectedFilter = newFilter;
// //                             });
// //                           },
// //                         ),
// //                         const SizedBox(height: 8),
// //                         CoffeeChatTile(
// //                           mentorName: "○○○ 멘토",
// //                           duration: "20분",
// //                           date: "2025년 2월 5일 18:00",
// //                           isConfirmed: false,
// //                           onTimeChange: () {},
// //                           onEditPreQuestions: () {},
// //                           isUpcoming: false,
// //                         ),
// //                         CoffeeChatTile(
// //                           mentorName: "○○○ 멘토",
// //                           duration: "20분",
// //                           date: "2025년 2월 5일 18:00",
// //                           isConfirmed: false,
// //                           onTimeChange: () {},
// //                           onEditPreQuestions: () {},
// //                           isUpcoming: false,
// //                         ),
// //                       ],
// //                     ),
// //                 ],
// //               ),
// //             ),
// //           if (!isOngoingTab) Expanded(child: PastCoffeeChatScreen()),
// //         ],
// //       ),
// //       // bottomNavigationBar: BottomNavigationBar(
// //       //   currentIndex: 2,
// //       //   selectedItemColor: Colors.black,
// //       //   unselectedItemColor: Colors.grey,
// //       //   items: const [
// //       //     BottomNavigationBarItem(icon: Icon(Icons.home), label: "홈"),
// //       //     BottomNavigationBarItem(icon: Icon(Icons.search), label: "멘토찾기"),
// //       //     BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "커피챗"),
// //       //     BottomNavigationBarItem(icon: Icon(Icons.person), label: "마이페이지"),
// //       //   ],
// //       //   onTap: (index) {
// //       //     // 네비게이션 탭 변경 처리
// //       //   },
// //       // ),
// //     );
// //   }
// // }
