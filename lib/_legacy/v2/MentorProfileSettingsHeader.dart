// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/utils/next_screen.dart';

// class MentorProfileSettingsHeader extends StatelessWidget {
//   final UserModel? user;
//   final String mentorId;
//   const MentorProfileSettingsHeader(
//       {super.key, required this.user, required this.mentorId});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           const CircleAvatar(
//             radius: 40,
//             backgroundImage:
//                 AssetImage("assets/images/profile_placeholder.png"), // 프로필 이미지
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "아이디",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           const Text("소속/직무/연차",
//               style: TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 10),
//           ElevatedButton(
//             onPressed: () {
//               NextScreen.iOS(
//                   context,
//                   CCMentorProfileEditScreen(
//                     user: user,
//                     mentorId: mentorId,
//                   ));
//               // 프로필 수정 화면 이동
//             },
//             style: ElevatedButton.styleFrom(
//               minimumSize: const Size(double.infinity, 40),
//             ),
//             child: const Text("프로필 수정"),
//           ),
//         ],
//       ),
//     );
//   }
// }
