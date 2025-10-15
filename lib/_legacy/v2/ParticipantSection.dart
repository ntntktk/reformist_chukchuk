// import 'dart:async';

// import 'package:flutter/material.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ParticipantCard.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class ParticipantSection extends ConsumerStatefulWidget {
//   final bool isMentor;
//   final String mentorId;
//   final String menteeId;
//   final AgoraService agoraService;

//   const ParticipantSection({
//     super.key,
//     required this.isMentor,
//     required this.mentorId,
//     required this.menteeId,
//     required this.agoraService,
//   });

//   @override
//   ConsumerState<ParticipantSection> createState() => _ParticipantSectionState();
// }

// class _ParticipantSectionState extends ConsumerState<ParticipantSection> {
//   late StreamSubscription<Set<int>> _subscription;
//   int connectedUserCount = 1; // 기본: 나 혼자 있음

//   @override
//   void initState() {
//     _subscription = widget.agoraService.remoteUserStream.listen((remoteUsers) {
//       setState(() {
//         connectedUserCount = 1 + remoteUsers.length;
//       });
//     });
//     super.initState();
//   }

//   @override
//   void dispose() {
//     _subscription.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     // 입장 여부 확인
//     // agoraService.engine;
//     // final bothJoined = isMentor && isMentee;
//     final bothJoined = connectedUserCount >= 2;
//     final themeRef = ref.watch(themeProvider);
//     if (bothJoined) {
//       return Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(
//             child: ParticipantCard(
//               profileLetter: "신",
//               name: "닉네임 멘토",
//               isSelected: widget.isMentor,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: ParticipantCard(
//               profileLetter: "김",
//               name: "닉네임 멘티",
//               isSelected: !widget.isMentor,
//             ),
//           ),
//         ],
//       );
//     } else {
//       final name = widget.isMentor ? "닉네임 멘토" : "닉네임 멘티";
//       final profileLetter = widget.isMentor ? "신" : "김";

//       return Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 24),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           children: [
//             CircleAvatar(
//               radius: 30,
//               backgroundColor: Colors.grey[400],
//               child: Text(
//                 profileLetter,
//                 style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               name,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Text.rich(
//               TextSpan(
//                 children: [
//                   const TextSpan(
//                     text: "Tip ",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       decoration: TextDecoration.underline,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   TextSpan(
//                     text: " 커피챗은 조용한 공간에서 진행하는걸 추천드려요",
//                     style: pretendardTextTheme.labelLarge?.copyWith(
//                       color: themeRef.gray300,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     // if (bothJoined) {
//     //   // 두 명 모두 입장한 경우: 좌우 배치
//     //   return Row(
//     //     mainAxisAlignment: MainAxisAlignment.center,
//     //     children: [
//     //       Expanded(
//     //         child: ParticipantCard(
//     //           profileLetter: "신",
//     //           name: "닉네임 멘토",
//     //           isSelected: isMentor,
//     //         ),
//     //       ),
//     //       const SizedBox(width: 16),
//     //       Expanded(
//     //         child: ParticipantCard(
//     //           profileLetter: "김",
//     //           name: "닉네임 멘티",
//     //           isSelected: isMentee,
//     //         ),
//     //       ),
//     //     ],
//     //   );
//     // } else {
//     //   // 한 명만 입장한 경우: 중앙 정렬된 단일 카드
//     //   final name = isMentor ? "닉네임 멘토" : "닉네임 멘티";
//     //   final profileLetter = isMentor ? "신" : "김";

//     //   return Container(
//     //     width: double.infinity,
//     //     margin: const EdgeInsets.symmetric(horizontal: 0),
//     //     // margin: const EdgeInsets.symmetric(horizontal: 24),
//     //     padding: const EdgeInsets.symmetric(vertical: 24),
//     //     decoration: BoxDecoration(
//     //       color: Colors.white,
//     //       borderRadius: BorderRadius.circular(16),
//     //     ),
//     //     child: Column(
//     //       children: [
//     //         CircleAvatar(
//     //           radius: 30,
//     //           backgroundColor: Colors.grey[400],
//     //           child: Text(
//     //             profileLetter,
//     //             style: const TextStyle(
//     //                 fontSize: 24,
//     //                 fontWeight: FontWeight.bold,
//     //                 color: Colors.white),
//     //           ),
//     //         ),
//     //         const SizedBox(height: 12),
//     //         Text(
//     //           name,
//     //           style: const TextStyle(
//     //             fontSize: 16,
//     //             fontWeight: FontWeight.bold,
//     //           ),
//     //         ),
//     //         const SizedBox(height: 12),
//     //         Text.rich(
//     //           TextSpan(
//     //             children: [
//     //               TextSpan(
//     //                 text: "Tip ",
//     //                 style: TextStyle(
//     //                   fontWeight: FontWeight.bold,
//     //                   decoration: TextDecoration.underline,
//     //                   color: Colors.grey,
//     //                 ),
//     //               ),
//     //               TextSpan(
//     //                   text: " 커피챗은 조용한 공간에서 진행하는걸 추천드려요",
//     //                   style: pretendardTextTheme.labelLarge?.copyWith(
//     //                     color: themeRef.gray300,
//     //                     fontSize: 14,
//     //                   )
//     //                   //  TextStyle(color: Colors.grey),
//     //                   ),
//     //             ],
//     //           ),
//     //         ),
//     //       ],
//     //     ),
//     //   );
//     // }
//   }
// }

// // class ParticipantSection extends ConsumerWidget {
// //   final bool isMentor;
// //   final bool isMentee;

// //   const ParticipantSection({
// //     super.key,
// //     required this.isMentor,
// //     required this.isMentee,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     // 입장 여부 확인
// //     final bothJoined = isMentor && isMentee;

// //     if (bothJoined) {
// //       // 두 명 모두 입장한 경우: 좌우 배치
// //       return Row(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Expanded(
// //             child: ParticipantCard(
// //               profileLetter: "신",
// //               name: "닉네임 멘토",
// //               isSelected: isMentor,
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Expanded(
// //             child: ParticipantCard(
// //               profileLetter: "김",
// //               name: "닉네임 멘티",
// //               isSelected: isMentee,
// //             ),
// //           ),
// //         ],
// //       );
// //     } else {
// //       // 한 명만 입장한 경우: 중앙 정렬된 단일 카드
// //       final name = isMentor ? "닉네임 멘토" : "닉네임 멘티";
// //       final profileLetter = isMentor ? "신" : "김";

// //       return Container(
// //         margin: const EdgeInsets.symmetric(horizontal: 24),
// //         padding: const EdgeInsets.symmetric(vertical: 24),
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.circular(16),
// //         ),
// //         child: Column(
// //           children: [
// //             CircleAvatar(
// //               radius: 30,
// //               backgroundColor: Colors.grey[400],
// //               child: Text(
// //                 profileLetter,
// //                 style: const TextStyle(
// //                     fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             Text(
// //               name,
// //               style: const TextStyle(
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             const Text.rich(
// //               TextSpan(
// //                 children: [
// //                   TextSpan(
// //                     text: "Tip ",
// //                     style: TextStyle(
// //                       fontWeight: FontWeight.bold,
// //                       decoration: TextDecoration.underline,
// //                       color: Colors.grey,
// //                     ),
// //                   ),
// //                   TextSpan(
// //                     text: "커피챗은 조용한 공간에서 진행하는걸 추천드려요",
// //                     style: TextStyle(color: Colors.grey),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       );
// //     }
// //   }
// // }
