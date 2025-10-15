// import 'package:flutter/material.dart';

// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// import 'package:lms_app/_chukchuk/widget/history/mentor/MentorCoffeeChatTile.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'coffee_chat_tile.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';

// class MentorCoffeeChatHistoryScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   const MentorCoffeeChatHistoryScreen({super.key, required this.mentorId});

//   @override
//   _MentorCoffeeChatHistoryScreenState createState() =>
//       _MentorCoffeeChatHistoryScreenState();
// }

// class _MentorCoffeeChatHistoryScreenState
//     extends ConsumerState<MentorCoffeeChatHistoryScreen> {
//   bool isOngoingTab = true;
//   int? _selectedFilter;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref
//           .read(coffeeChatControllerProvider.notifier)
//           .getMentorChatRequests(widget.mentorId);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final coffeeChatState = ref.watch(coffeeChatControllerProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("나의 커피챗"),
//         backgroundColor: Colors.grey[200],
//         elevation: 0,
//       ),
//       body: coffeeChatState.when(
//         data: (chatData) => _buildBody(context, chatData),
//         error: (error, _) => Center(child: Text(error.toString())),
//         loading: () => const Center(child: CircularProgressIndicator()),
//       ),
//     );
//   }

//   /// **📌 바디 UI 빌드 (요청된/진행중/지난 커피챗)**
//   Widget _buildBody(context, MentorCoffeeChatState chatData) {
//     return Column(
//       children: [
//         _buildTabs(),
//         if (!isOngoingTab)
//           Expanded(child: _buildPastChats(chatData.pastSessions))
//         else
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.all(16),
//               children: [
//                 _buildRequestedChats(chatData.pendingRequests), // ✅ 요청된 커피챗
//                 _buildOngoingChats(chatData.ongoingSessions), // ✅ 진행 중 커피챗
//               ],
//             ),
//           ),
//       ],
//     );
//   }

//   /// **📌 바디 UI 빌드 (요청된/진행중/지난 커피챗)**
//   // Widget _buildBody(context, chatData) {
//   //   return Column(
//   //     children: [
//   //       _buildTabs(),
//   //       if (!isOngoingTab)
//   //         Expanded(child: _buildPastChats(chatData))
//   //       else
//   //         Expanded(
//   //           child: ListView(
//   //             padding: const EdgeInsets.all(16),
//   //             children: [
//   //               _buildRequestedChats(chatData), // 🔹 요청된 커피챗
//   //               _buildOngoingChats(chatData),
//   //             ],
//   //           ),
//   //         ),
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

//   /// **📌 요청된 커피챗 목록**
//   Widget _buildRequestedChats(List<RequestModel> pendingRequests) {
//     if (pendingRequests.isEmpty) return const SizedBox();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "요청된 커피챗",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         ...pendingRequests.map(
//           (request) => MentorCoffeeChatTile(
//             menteeName: request.userId, // ✅ RequestModel 사용
//             duration: "요청 상태",
//             date: request.createdAt.toString(),
//             isConfirmed: false,
//             onAcceptRequest: () {
//               ref
//                   .read(coffeeChatControllerProvider.notifier)
//                   .acceptCoffeeChatRequest(request.id ?? '');
//             },
//             onTimeChange: () {},
//           ),
//         ),
//       ],
//     );
//   }

//   /// **📌 요청된 커피챗 목록**
//   // Widget _buildRequestedChats(Map<String, List<CoffeeChatSession>> chatData) {
//   //   final requestedChats = chatData['pending'] ?? [];

//   //   if (requestedChats.isEmpty) return const SizedBox();

//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const Text(
//   //         "요청된 커피챗",
//   //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //       ),
//   //       const SizedBox(height: 8),
//   //       ...requestedChats.map(
//   //         (coffeeChat) => MentorCoffeeChatTile(
//   //           menteeName: coffeeChat.menteeId,
//   //           duration: "${coffeeChat.duration}분",
//   //           date: coffeeChat.startTime,
//   //           isConfirmed: false,
//   //           onAcceptRequest: () {
//   //             ref
//   //                 .read(coffeeChatControllerProvider.notifier)
//   //                 .acceptCoffeeChatRequest(coffeeChat.id);
//   //           },
//   //           onTimeChange: () {},
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   /// **📌 진행중인 커피챗 목록**
//   Widget _buildOngoingChats(List<CoffeeChatSession> ongoingChats) {
//     if (ongoingChats.isEmpty) return const SizedBox();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 16),
//         const Text(
//           "진행 중 커피챗",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         ...ongoingChats.map(
//           (coffeeChat) => MentorCoffeeChatTile(
//             menteeName: coffeeChat.menteeId,
//             duration: "${coffeeChat.duration}분",
//             date: coffeeChat.startTime,
//             isConfirmed: true,
//             onTimeChange: () {},
//             onAcceptRequest: () {
//               ref
//                   .read(coffeeChatControllerProvider.notifier)
//                   .acceptCoffeeChatRequest(coffeeChat.id);
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   /// **📌 지난 커피챗 목록**
//   Widget _buildPastChats(List<CoffeeChatSession> pastChats) {
//     if (pastChats.isEmpty) return const SizedBox();

//     return ListView(
//       padding: const EdgeInsets.all(16),
//       children: pastChats
//           .map(
//             (coffeeChat) => MentorCoffeeChatTile(
//               menteeName: coffeeChat.menteeId,
//               duration: "${coffeeChat.duration}분",
//               date: coffeeChat.startTime,
//               isConfirmed: true,
//               onTimeChange: () {},
//               onAcceptRequest: () {
//                 ref
//                     .read(coffeeChatControllerProvider.notifier)
//                     .acceptCoffeeChatRequest(coffeeChat.id);
//               },
//             ),
//           )
//           .toList(),
//     );
//   }

//   /// **📌 진행중인 커피챗 목록**
//   // Widget _buildOngoingChats(Map<String, List<CoffeeChatSession>> chatData) {
//   //   final ongoingChats = chatData['ongoing'] ?? [];

//   //   if (ongoingChats.isEmpty) return const SizedBox();

//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const SizedBox(height: 16),
//   //       const Text(
//   //         "진행 중 커피챗",
//   //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //       ),
//   //       const SizedBox(height: 8),
//   //       ...ongoingChats.map(
//   //         (coffeeChat) => MentorCoffeeChatTile(
//   //           menteeName: coffeeChat.menteeId,
//   //           duration: "${coffeeChat.duration}분",
//   //           date: coffeeChat.startTime,
//   //           isConfirmed: true,
//   //           onTimeChange: () {},
//   //           onAcceptRequest: () {
//   //             ref
//   //                 .read(coffeeChatControllerProvider.notifier)
//   //                 .acceptCoffeeChatRequest(coffeeChat.id);
//   //           },
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   /// **📌 지난 커피챗 목록**
//   // Widget _buildPastChats(Map<String, List<CoffeeChatSession>> chatData) {
//   //   final pastChats = chatData['past'] ?? [];

//   //   return ListView(
//   //     padding: const EdgeInsets.all(16),
//   //     children: pastChats
//   //         .map(
//   //           (coffeeChat) => MentorCoffeeChatTile(
//   //             menteeName: coffeeChat.menteeId,
//   //             duration: "${coffeeChat.duration}분",
//   //             date: coffeeChat.startTime,
//   //             isConfirmed: true,
//   //             onTimeChange: () {},
//   //             onAcceptRequest: () {
//   //               ref
//   //                   .read(coffeeChatControllerProvider.notifier)
//   //                   .acceptCoffeeChatRequest(coffeeChat.id);
//   //             },
//   //           ),
//   //         )
//   //         .toList(),
//   //   );
//   // }
// }

// // class MentorCoffeeChatHistoryScreen extends ConsumerStatefulWidget {
// //   final String userId;
// //   const MentorCoffeeChatHistoryScreen({super.key, required this.userId});

// //   @override
// //   _CoffeeChatHistoryScreenState createState() =>
// //       _CoffeeChatHistoryScreenState();
// // }

// // class _CoffeeChatHistoryScreenState
// //     extends ConsumerState<MentorCoffeeChatHistoryScreen> {
// //   bool isOngoingTab = true;
// //   int? _selectedFilter;

// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       ref
// //           .read(coffeeChatControllerProvider.notifier)
// //           .getUserChatSessions(widget.userId);
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final coffeeChatState = ref.watch(coffeeChatControllerProvider);
// //     final user = ref.watch(currentUserProvider);

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("나의 커피챗"),
// //         backgroundColor: Colors.grey[200],
// //         elevation: 0,
// //         actions: [
// //           // IconButton(
// //           //   icon: const Icon(Icons.refresh),
// //           //   onPressed: _fetchChatHistory, // 🔹 데이터 새로고침 기능 추가
// //           // ),
// //         ],
// //       ),
// //       body: coffeeChatState.when(
// //         data: (chatData) => _buildBody(context, chatData, user),
// //         error: (error, _) => Center(child: Text(error.toString())),
// //         loading: () => const Center(child: CircularProgressIndicator()),
// //       ),
// //     );
// //   }

// //   /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
// //   Widget _buildBody(context, chatData, user) {
// //     return Column(
// //       children: [
// //         _buildTabs(),
// //         if (isOngoingTab) _buildOngoingChatSection(chatData, user),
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
// //   Widget _buildOngoingChatSection(chatData, user) {
// //     return Expanded(
// //       child: ListView(
// //         padding: const EdgeInsets.all(16),
// //         children: [
// //           _buildUpcomingChats(chatData, user),
// //           _buildChatHistory(chatData),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 임박한 커피챗 목록**
// //   Widget _buildUpcomingChats(
// //       Map<String, List<CoffeeChatSession>> chatData, user) {
// //     final ongoingChats = chatData['ongoing'] ?? [];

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
// //         ...ongoingChats.map(
// //           (coffeeChat) => MentorCoffeeChatTile(
// //             menteeName: coffeeChat.menteeId,
// //             // mentorName: coffeeChat.mentorId, // 🔹 API에서 올바른 필드 사용
// //             duration: "${coffeeChat.duration}분",
// //             date: coffeeChat.startTime,
// //             isConfirmed: true,
// //             onTimeChange: () {},
// //             onAcceptRequest: () {
// //               // ` ref
// //               //     .read(coffeeChatControllerProvider.notifier)
// //               //     .acceptCoffeeChatRequest(coffeeChat.id); // 🔹 커피챗 수락 API 호출
// //             },
// //             // onEditPreQuestions: () {},
// //             // isUpcoming: true,
// //             // onEnter: () {
// //             //   NextScreen.iOS(
// //             //     context,
// //             //     CoffeeChatScreen(
// //             //       menteeId: user!.id,
// //             //       mentorId: coffeeChat.mentorId,
// //             //       userId: user.id,
// //             //     ),
// //             //   );
// //             // },
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **📌 커피챗 내역**
// //   Widget _buildChatHistory(Map<String, List<CoffeeChatSession>> chatData) {
// //     final pastChats = chatData['past'] ?? [];

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const SizedBox(height: 16),
// //         const Text(
// //           "커피챗 내역",
// //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //         ),
// //         MentorConfirmationFilterBar(
// //           selectedFilter: _selectedFilter ?? 0,
// //           onFilterChanged: (int newFilter) {
// //             setState(() {
// //               _selectedFilter = newFilter;
// //             });
// //           },
// //         ),
// //         const SizedBox(height: 8),
// //         ...pastChats.map(
// //           (coffeeChat) => MentorCoffeeChatTile(
// //             menteeName: coffeeChat.menteeId,
// //             // mentorName: coffeeChat.mentorId,
// //             duration: "${coffeeChat.duration}분",
// //             date: coffeeChat.startTime,
// //             isConfirmed: false,
// //             onTimeChange: () {},
// //             onAcceptRequest: () {},
// //             // onEditPreQuestions: () {},
// //             // isUpcoming: false,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
