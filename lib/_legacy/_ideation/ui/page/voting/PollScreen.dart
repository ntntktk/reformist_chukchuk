// import 'package:flutter/material.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/ui/pages/home_page.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:nb_utils/nb_utils.dart';

// void main() {
//   runApp(const PollApp());
// }

// class PollApp extends StatelessWidget {
//   const PollApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: PollScreen(),
//     );
//   }
// }

// /// ✅ 투표 화면 (메인 UI)
// class PollScreen extends StatefulWidget {
//   @override
//   _PollScreenState createState() => _PollScreenState();
// }

// class _PollScreenState extends State<PollScreen> {
//   String? selectedOption; // 사용자가 선택한 옵션
//   bool hasVoted = false; // 투표 여부 확인

//   Map<String, double> pollResults = {
//     "A": 9,
//     "B": 29,
//     "C": 33,
//     "D": 32,
//   }; // 투표 결과 데이터

//   int likes = 2400;
//   int comments = 1800;
//   int shares = 4800;
//   bool liked = false;

//   /// ✅ 투표 제출 (선택한 옵션의 비율 증가)
//   void _submitVote() {
//     if (selectedOption == null || hasVoted) return;

//     setState(() {
//       pollResults[selectedOption!] =
//           pollResults[selectedOption]! + 5; // 투표한 옵션 5% 증가
//       hasVoted = true; // 투표 완료
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: _buildAppBar(), // ✅ 상단 앱바
//       body: _buildBody(), // ✅ 본문 UI
//     );
//   }

//   /// ✅ 상단 앱바
//   AppBar _buildAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       title: const Text(
//         "Hello, Ronald Richards 👋",
//         style: TextStyle(
//             fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//       ),
//       actions: [
//         IconButton(
//           icon: Icon(Icons.notifications_none, color: Colors.black),
//           onPressed: () {},
//         )
//       ],
//     );
//   }

//   /// ✅ 본문 UI
//   Widget _buildBody() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildActivePollCard().onTap(
//             () {
//               NextScreen.iOS(context, HomePage());
//             },
//           ), // ✅ 활성 투표 카드
//           const SizedBox(height: 20),
//           _buildLatestPolls(), // ✅ 최신 투표 리스트
//         ],
//       ),
//     );
//   }

//   /// ✅ 활성 투표 카드
//   Widget _buildActivePollCard() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.deepPurple,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text(
//                 "06 Active polls",
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white),
//               ),
//               Text("See details", style: TextStyle(color: Colors.white70)),
//             ],
//           ),
//           Icon(Icons.arrow_forward_ios, color: Colors.white)
//         ],
//       ),
//     );
//   }

//   /// ✅ 최신 투표 리스트
//   Widget _buildLatestPolls() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildPollCard(), // ✅ 개별 투표 카드
//       ],
//     );
//   }

//   /// ✅ 개별 투표 카드
//   Widget _buildPollCard() {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildUserInfo(), // ✅ 사용자 정보
//             const SizedBox(height: 10),
//             const Text("Which city is best for my next trip?",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 10),
//             _buildPollOptions(), // ✅ 투표 옵션 리스트
//             const SizedBox(height: 15),
//             _buildSubmitButton(), // ✅ 투표 제출 버튼
//             const SizedBox(height: 10),
//             _buildPollActions(), // ✅ 좋아요, 댓글, 공유 버튼
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 사용자 정보
//   Widget _buildUserInfo() {
//     return Row(
//       children: [
//         const CircleAvatar(
//             backgroundImage: AssetImage('assets/profile.jpg'), radius: 20),
//         const SizedBox(width: 10),
//         const Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Ronald Richards",
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               Text("1 hour ago",
//                   style: TextStyle(color: Colors.grey, fontSize: 12)),
//             ],
//           ),
//         ),
//         OutlinedButton(
//           onPressed: () {},
//           child: const Text("Following",
//               style: TextStyle(color: Colors.deepPurple)),
//         ),
//       ],
//     );
//   }

//   /// ✅ 투표 옵션 리스트
//   Widget _buildPollOptions() {
//     return Column(
//       children: pollResults.keys.map((option) {
//         return GestureDetector(
//           onTap: () {
//             if (!hasVoted) {
//               setState(() {
//                 selectedOption = option;
//               });
//             }
//           },
//           child: Container(
//             margin: const EdgeInsets.symmetric(vertical: 4),
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: selectedOption == option
//                   ? Colors.deepPurple.withOpacity(0.2)
//                   : Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               children: [
//                 Text(option,
//                     style: const TextStyle(fontWeight: FontWeight.bold)),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: LinearProgressIndicator(
//                     value: pollResults[option]! / 100,
//                     backgroundColor: Colors.grey[300],
//                     color: Colors.deepPurple,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Text("${pollResults[option]!.toInt()}%",
//                     style: const TextStyle(fontWeight: FontWeight.bold)),
//               ],
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }

//   /// ✅ 투표 제출 버튼
//   Widget _buildSubmitButton() {
//     return ElevatedButton(
//       onPressed: hasVoted ? null : _submitVote,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: hasVoted ? Colors.grey : Colors.deepPurple,
//         foregroundColor: Colors.white,
//         minimumSize: const Size(double.infinity, 40),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//       child: Text(hasVoted ? "Vote Submitted" : "Submit"),
//     );
//   }

//   /// ✅ 좋아요, 댓글, 공유 버튼
//   Widget _buildPollActions() {
//     return Row(
//       children: [
//         IconButton(
//           icon: Icon(liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
//               color: liked ? Colors.deepPurple : Colors.black),
//           onPressed: () {
//             setState(() {
//               liked = !liked;
//               likes += liked ? 1 : -1;
//             });
//           },
//         ),
//         Text("$likes"),
//         const SizedBox(width: 10),
//         IconButton(icon: const Icon(Icons.comment_outlined), onPressed: () {}),
//         Text("$comments"),
//         const SizedBox(width: 10),
//         IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
//         Text("$shares"),
//       ],
//     );
//   }
// }

// // void main() {
// //   runApp(const PollApp());
// // }

// // class PollApp extends StatelessWidget {
// //   const PollApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: PollScreen(),
// //     );
// //   }
// // }

// // /// ✅ 투표 화면 (메인 UI)
// // class PollScreen extends StatefulWidget {
// //   const PollScreen({super.key});

// //   @override
// //   _PollScreenState createState() => _PollScreenState();
// // }

// // class _PollScreenState extends State<PollScreen> {
// //   String? selectedOption; // 선택된 옵션
// //   Map<String, double> pollResults = {
// //     "A": 9,
// //     "B": 29,
// //     "C": 33,
// //     "D": 32,
// //   }; // 투표 결과 데이터

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: _buildAppBar(), // ✅ 상단 앱바
// //       body: _buildBody(), // ✅ 본문 UI
// //       bottomNavigationBar: _buildBottomNavBar(), // ✅ 하단 네비게이션 바
// //     );
// //   }

// //   /// ✅ 상단 앱바
// //   AppBar _buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.white,
// //       elevation: 0,
// //       title: const Text(
// //         "Hello, Ronald Richards 👋",
// //         style: TextStyle(
// //             fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
// //       ),
// //       actions: [
// //         IconButton(
// //           icon: Icon(Icons.notifications_none, color: Colors.black),
// //           onPressed: () {},
// //         )
// //       ],
// //     );
// //   }

// //   /// ✅ 본문 UI
// //   Widget _buildBody() {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           _buildActivePollCard(), // ✅ 활성 투표 카드
// //           const SizedBox(height: 20),
// //           _buildLatestPolls(), // ✅ 최신 투표 리스트
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 활성 투표 카드
// //   Widget _buildActivePollCard() {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.deepPurple,
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: const [
// //               Text(
// //                 "06 Active polls",
// //                 style: TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.white),
// //               ),
// //               Text("See details", style: TextStyle(color: Colors.white70)),
// //             ],
// //           ),
// //           Icon(Icons.arrow_forward_ios, color: Colors.white)
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 최신 투표 리스트
// //   Widget _buildLatestPolls() {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         _buildPollCard(), // ✅ 개별 투표 카드
// //       ],
// //     );
// //   }

// //   /// ✅ 개별 투표 카드
// //   Widget _buildPollCard() {
// //     return Card(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //       elevation: 2,
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _buildUserInfo(), // ✅ 사용자 정보
// //             const SizedBox(height: 10),
// //             const Text("Which city is best for my next trip?",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             const SizedBox(height: 10),
// //             _buildPollOptions(), // ✅ 투표 옵션 리스트
// //             const SizedBox(height: 15),
// //             _buildSubmitButton(), // ✅ 투표 제출 버튼
// //             const SizedBox(height: 10),
// //             _buildPollActions(), // ✅ 좋아요, 댓글, 공유 버튼
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 사용자 정보
// //   Widget _buildUserInfo() {
// //     return Row(
// //       children: [
// //         const CircleAvatar(
// //             backgroundImage: AssetImage('assets/profile.jpg'), radius: 20),
// //         const SizedBox(width: 10),
// //         const Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text("Ronald Richards",
// //                   style: TextStyle(fontWeight: FontWeight.bold)),
// //               Text("1 hour ago",
// //                   style: TextStyle(color: Colors.grey, fontSize: 12)),
// //             ],
// //           ),
// //         ),
// //         OutlinedButton(
// //           onPressed: () {},
// //           child: const Text("Following",
// //               style: TextStyle(color: Colors.deepPurple)),
// //         ),
// //       ],
// //     );
// //   }

// //   /// ✅ 투표 옵션 리스트
// //   Widget _buildPollOptions() {
// //     return Column(
// //       children: pollResults.keys.map((option) {
// //         return GestureDetector(
// //           onTap: () {
// //             setState(() {
// //               selectedOption = option;
// //             });
// //           },
// //           child: Container(
// //             margin: const EdgeInsets.symmetric(vertical: 4),
// //             padding: const EdgeInsets.all(12),
// //             decoration: BoxDecoration(
// //               color: selectedOption == option
// //                   ? Colors.deepPurple.withOpacity(0.2)
// //                   : Colors.grey[200],
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //             child: Row(
// //               children: [
// //                 Text(option,
// //                     style: const TextStyle(fontWeight: FontWeight.bold)),
// //                 const SizedBox(width: 10),
// //                 Expanded(
// //                   child: LinearProgressIndicator(
// //                     value: pollResults[option]! / 100,
// //                     backgroundColor: Colors.grey[300],
// //                     color: Colors.deepPurple,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 10),
// //                 Text("${pollResults[option]!.toInt()}%",
// //                     style: const TextStyle(fontWeight: FontWeight.bold)),
// //               ],
// //             ),
// //           ),
// //         );
// //       }).toList(),
// //     );
// //   }

// //   /// ✅ 투표 제출 버튼
// //   Widget _buildSubmitButton() {
// //     return ElevatedButton(
// //       onPressed: selectedOption == null ? null : () {},
// //       style: ElevatedButton.styleFrom(
// //         backgroundColor: Colors.deepPurple,
// //         foregroundColor: Colors.white,
// //         minimumSize: const Size(double.infinity, 40),
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //       ),
// //       child: const Text("Submit"),
// //     );
// //   }

// //   /// ✅ 좋아요, 댓글, 공유 버튼
// //   Widget _buildPollActions() {
// //     return Row(
// //       children: [
// //         IconButton(
// //             icon: const Icon(Icons.thumb_up_alt_outlined), onPressed: () {}),
// //         const Text("2.4k"),
// //         const SizedBox(width: 10),
// //         IconButton(icon: const Icon(Icons.comment_outlined), onPressed: () {}),
// //         const Text("1.8k"),
// //         const SizedBox(width: 10),
// //         IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
// //         const Text("4.8k"),
// //       ],
// //     );
// //   }

// //   /// ✅ 하단 네비게이션 바
// //   Widget _buildBottomNavBar() {
// //     return BottomNavigationBar(
// //       currentIndex: 0,
// //       selectedItemColor: Colors.deepPurple,
// //       items: const [
// //         BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
// //         BottomNavigationBarItem(icon: Icon(Icons.poll), label: "Polls"),
// //         BottomNavigationBarItem(
// //             icon: Icon(Icons.add_circle, size: 36), label: ""),
// //         BottomNavigationBarItem(icon: Icon(Icons.insights), label: "Insights"),
// //         BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
// //       ],
// //     );
// //   }
// // }
