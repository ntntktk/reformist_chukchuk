// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';

// class MenteeDashboard extends StatelessWidget {
//   final UserModel? user;
//   const MenteeDashboard({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: const Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("멘티 분석 대시보드",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // TODO: CC - Change the text to use the user data
//               // Text("진행한 커피챗: ${user?.coffeeChats ?? 0}회",
//               //     style: const TextStyle(fontSize: 16)),
//               // Text("북마크한 멘티: ${user?.bookmarkedMentees ?? 0}명",
//               //     style: const TextStyle(fontSize: 16)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
