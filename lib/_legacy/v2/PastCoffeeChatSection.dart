// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTile.dart';

// class PastCoffeeChatSection extends ConsumerWidget {
//   final List<CoffeeChatSession> sessions;

//   const PastCoffeeChatSection({super.key, required this.sessions});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final List<CoffeeChatSession> chatSessions =
//         sessions.isNotEmpty ? sessions : _dummyData();

//     return Column(
//       children: [
//         CoffeeChatSearchBar(
//           onSearch: (query) {
//             // ✅ 검색 기능 추가
//           },
//         ),
//         ...chatSessions.map((chat) {
//           final mentor = ref.watch(mentorProfileProvider(chat.mentorId));

//           return mentor.when(
//             data: (mentor) => Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//               child: CoffeeChatTile(
//                 mentorName: mentor?.name ?? '',
//                 date: chat.startTime,
//                 duration: "${chat.duration}분",
//                 isUpcoming: false,
//                 // showCompletedTag: chat.status == "completed", // ✅ 완료 태그 지원
//                 // showActionButtons: chat.status == "completed", // ✅ 리뷰/구매확정 버튼
//               ),
//             ),
//             loading: () => const SizedBox(),
//             error: (error, stackTrace) => const SizedBox(),
//           );
//         }).toList()
//       ],
//     );
//   }

//   /// ✅ 더미 데이터
//   List<CoffeeChatSession> _dummyData() {
//     const jsonString = '''
//     [
//       {
//         "id": "1",
//         "duration": 20,
//         "start_time": "2025-02-20T18:00:00+00",
//         "mentor_id": "닉네임 멘토",
//         "mentee_id": "user_1",
//         "status": "completed"
//       },
//       {
//         "id": "2",
//         "duration": 20,
//         "start_time": "2025-02-20T18:00:00+00",
//         "mentor_id": "닉네임 멘토",
//         "mentee_id": "user_1",
//         "status": "completed"
//       }
//     ]
//     ''';

//     final List<dynamic> parsedJson = jsonDecode(jsonString);
//     return parsedJson.map((json) => CoffeeChatSession.fromJson(json)).toList();
//   }
// }

// class CoffeeChatSearchBar extends StatelessWidget {
//   final void Function(String)? onSearch;

//   const CoffeeChatSearchBar({super.key, this.onSearch});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF2F2F2),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       height: 48,
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               onSubmitted: onSearch,
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 hintText: "IT 기업 PM 직무가 궁금하신가요?",
//                 hintStyle: TextStyle(color: Color(0xFFB1B4B7)),
//               ),
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//           const Icon(Icons.search, color: Color(0xFFB1B4B7)),
//         ],
//       ),
//     );
//   }
// }

// class PastChatActionBar extends StatelessWidget {
//   final VoidCallback onWriteReview;
//   final VoidCallback onConfirmPurchase;

//   const PastChatActionBar({
//     super.key,
//     required this.onWriteReview,
//     required this.onConfirmPurchase,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 12),
//       decoration: BoxDecoration(
//         border: Border.all(color: const Color(0xFFE0E0E0)),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: IntrinsicHeight(
//         child: Row(
//           children: [
//             _buildButton("리뷰 작성", onWriteReview),
//             Container(width: 1, color: const Color(0xFFE0E0E0)),
//             _buildButton("구매 확정", onConfirmPurchase),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildButton(String text, VoidCallback onPressed) {
//     return Expanded(
//       child: TextButton(
//         onPressed: onPressed,
//         child: Text(
//           text,
//           style: const TextStyle(fontSize: 14, color: Color(0xFF999999)),
//         ),
//       ),
//     );
//   }
// }
