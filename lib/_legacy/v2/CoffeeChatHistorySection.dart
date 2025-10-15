// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTile.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// /// **✅ 커피챗 내역 위젯 섹션**
// class CoffeeChatHistorySection extends ConsumerStatefulWidget {
//   final List<CoffeeChatSession> sessions;

//   const CoffeeChatHistorySection({super.key, required this.sessions});

//   @override
//   _CoffeeChatHistorySectionState createState() =>
//       _CoffeeChatHistorySectionState();
// }

// class _CoffeeChatHistorySectionState
//     extends ConsumerState<CoffeeChatHistorySection>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   bool showCancelledOnly = false; // ✅ 취소 내역 필터 상태

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final List<CoffeeChatSession> allSessions = widget.sessions.isNotEmpty
//         ? widget.sessions
//         : _dummyData(); // ✅ 더미 데이터 사용

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// 📌 상단 제목 + 필터 버튼
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               const Text(
//                 "커피챗 내역",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const Spacer(),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),

//         /// 📌 탭바
//         TabBar(
//           controller: _tabController,
//           labelColor: Colors.black,
//           unselectedLabelColor: Colors.grey,
//           indicatorColor: Colors.black,
//           indicatorSize: TabBarIndicatorSize.tab,
//           labelStyle: pretendardTextTheme.bodyMedium?.copyWith(),
//           tabs: const [
//             Tab(text: "확정 대기"),
//             Tab(text: "확정"),
//           ],
//         ),
//         const SizedBox(height: 12),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             /// ✅ 취소 내역 버튼
//             if (!showCancelledOnly)
//               TextButton.icon(
//                 onPressed: () => setState(() => showCancelledOnly = true),
//                 icon: const Icon(Icons.close, size: 14, color: Colors.grey),
//                 label:
//                     const Text("취소 내역", style: TextStyle(color: Colors.grey)),
//                 style: TextButton.styleFrom(
//                   backgroundColor: Colors.grey.shade200,
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               )
//             // TextButton(
//             //     style: TextButton.styleFrom(
//             //       // backgroundColor: Colors.grey.shade200,
//             //       padding: const EdgeInsets.symmetric(horizontal: 12),
//             //       shape: RoundedRectangleBorder(
//             //         side: BorderSide(color: Colors.grey.shade200),
//             //         borderRadius: BorderRadius.circular(4),
//             //       ),
//             //     ),
//             //     onPressed: () => setState(() => showCancelledOnly = true),
//             //     child: Row(
//             //       children: [
//             //         Text("취소 내역", style: TextStyle(color: Colors.grey)),
//             //         Icon(Icons.close, size: 14, color: Colors.grey),
//             //       ],
//             //     )
//             //     // const Text("취소 내역 ❌"),
//             //     )
//             else
//               TextButton(
//                   style: TextButton.styleFrom(
//                     // backgroundColor: Colors.grey.shade200,
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     shape: RoundedRectangleBorder(
//                       side: BorderSide(color: Colors.grey.shade200),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   onPressed: () => setState(() => showCancelledOnly = false),
//                   child: Row(
//                     children: [
//                       Text("취소 내역", style: TextStyle(color: Colors.grey)),
//                       Icon(Icons.close, size: 14, color: Colors.grey),
//                     ],
//                   )
//                   // const Text("취소 내역 ❌"),
//                   ),
//             SizedBox(width: 24),
//           ],
//         ),

//         /// 📌 탭별 콘텐츠
//         SizedBox(
//           height: 400,
//           child: TabBarView(
//             controller: _tabController,
//             children: [
//               _buildChatList(
//                 _filterSessions(allSessions, "pending"),
//               ),
//               _buildChatList(
//                 _filterSessions(allSessions, "confirmed"),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   /// ✅ 상태별 세션 필터링 + 취소 여부 적용
//   List<CoffeeChatSession> _filterSessions(
//       List<CoffeeChatSession> sessions, String status) {
//     return sessions.where((chat) {
//       if (showCancelledOnly) {
//         return chat.status == "cancelled";
//       } else {
//         return chat.status == status;
//       }
//     }).toList();
//   }

// // class _CoffeeChatHistorySectionState
// //     extends ConsumerState<CoffeeChatHistorySection>
// //     with SingleTickerProviderStateMixin {
// //   late TabController _tabController;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: 2, vsync: this);
// //   }

// //   @override
// //   void dispose() {
// //     _tabController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final List<CoffeeChatSession> chatSessions = widget.sessions.isNotEmpty
// //         ? widget.sessions
// //         : _dummyData(); // ✅ 더미 데이터 사용

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         /// **📌 내역 섹션 제목**
// //         const Padding(
// //           padding: EdgeInsets.symmetric(horizontal: 16),
// //           child: Text(
// //             "커피챗 내역",
// //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //           ),
// //         ),
// //         const SizedBox(height: 8),

// //         /// **📌 탭바**
// //         TabBar(
// //           controller: _tabController,
// //           labelColor: Colors.black,
// //           unselectedLabelColor: Colors.grey,
// //           indicatorColor: Colors.black,
// //           indicatorSize: TabBarIndicatorSize.tab,
// //           labelStyle: pretendardTextTheme.bodyMedium?.copyWith(),
// //           // const TextStyle(fontWeight: FontWeight.bold),
// //           tabs: const [
// //             Tab(text: "확정 대기"),
// //             Tab(text: "확정"),
// //           ],
// //         ),
// //         const SizedBox(height: 12),

// //         /// **📌 탭바 뷰**
// //         SizedBox(
// //           height: 400, // 고정 높이 설정
// //           child: TabBarView(
// //             controller: _tabController,
// //             children: [
// //               /// 🔹 `확정 대기` 리스트
// //               _buildChatList(chatSessions
// //                   .where((chat) => chat.status == "pending")
// //                   .toList()),

// //               /// 🔹 `확정` 리스트
// //               _buildChatList(chatSessions
// //                   .where((chat) => chat.status == "confirmed")
// //                   .toList()),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **✅ 커피챗 리스트 빌드**
// //   Widget _buildChatList(List<CoffeeChatSession> sessions) {
// //     if (sessions.isEmpty) {
// //       return const Center(
// //         child: Text("커피챗 내역이 없습니다.",
// //             style: TextStyle(fontSize: 14, color: Colors.grey)),
// //       );
// //     }

// //     return ListView.builder(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       itemCount: sessions.length,
// //       itemBuilder: (context, index) {
// //         final chat = sessions[index];
// //         final mentor = ref.watch(mentorProfileProvider(chat.mentorId));

// //         return mentor.when(
// //           data: (mentor) {
// //             return Padding(
// //               padding: const EdgeInsets.symmetric(vertical: 6),
// //               child: CoffeeChatTile(
// //                 mentorName: mentor?.name ?? '',
// //                 date: chat.startTime,
// //                 duration: "${chat.duration}분",
// //                 isUpcoming: chat.status == "upcoming",
// //                 showPendingTag: chat.status == "pending", // ✅ `확정 대기` 태그 표시 여부
// //               ),
// //             );
// //           },
// //           loading: () => const Center(child: CircularProgressIndicator()),
// //           error: (error, stackTrace) => const Center(
// //             child: Text("멘토 정보를 불러오지 못했습니다.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey)),
// //           ),
// //         );
// //         Padding(
// //           padding: const EdgeInsets.symmetric(vertical: 6),
// //           child: CoffeeChatTile(
// //             mentorName: chat.mentorId,
// //             date: chat.startTime,
// //             duration: "${chat.duration}분",
// //             isUpcoming: chat.status == "upcoming",
// //             showPendingTag: chat.status == "pending", // ✅ `확정 대기` 태그 표시 여부
// //           ),
// //         );
// //       },
// //     );
// //   }

//   /// **📌 더미 데이터**
//   List<CoffeeChatSession> _dummyData() {
//     const jsonString = '''
//     [
//       {
//         "id": "1",
//         "duration": 20,
//         "start_time": "2025-02-20T18:00:00+00",
//         "mentor_id": "닉네임 멘토",
//         "mentee_id": "user_1",
//         "status": "pending"
//       },
//       {
//         "id": "2",
//         "duration": 20,
//         "start_time": "2025-02-20T18:00:00+00",
//         "mentor_id": "닉네임 멘토",
//         "mentee_id": "user_1",
//         "status": "pending"
//       },
//       {
//         "id": "3",
//         "duration": 30,
//         "start_time": "2025-02-19T16:30:00+00",
//         "mentor_id": "닉네임 멘토",
//         "mentee_id": "user_1",
//         "status": "confirmed"
//       }
//     ]
//     ''';

//     final List<dynamic> parsedJson = jsonDecode(jsonString);
//     return parsedJson.map((json) => CoffeeChatSession.fromJson(json)).toList();
//   }

//   Widget _buildChatList(List<CoffeeChatSession> filterSessions) {
//     if (filterSessions.isEmpty) {
//       return const Center(
//         child: Text("커피챗 내역이 없습니다.",
//             style: TextStyle(fontSize: 14, color: Colors.grey)),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       itemCount: filterSessions.length,
//       itemBuilder: (context, index) {
//         final chat = filterSessions[index];
//         final mentor = ref.watch(mentorProfileProvider(chat.mentorId));

//         return mentor.when(
//           data: (mentor) {
//             return Padding(
//               padding: const EdgeInsets.symmetric(vertical: 6),
//               child: CoffeeChatTile(
//                 mentorName: mentor?.name ?? '',
//                 date: chat.startTime,
//                 duration: "${chat.duration}분",
//                 isUpcoming: true,
//                 // chat.status == "upcoming",
//                 showPendingTag: chat.status == "pending", // ✅ `확정 대기` 태그 표시 여부
//               ),
//             );
//           },
//           loading: () => const Center(child: CircularProgressIndicator()),
//           error: (error, stackTrace) => const Center(
//             child: Text("멘토 정보를 불러오지 못했습니다.",
//                 style: TextStyle(fontSize: 14, color: Colors.grey)),
//           ),
//         );
//       },
//     );
//   }
// }
