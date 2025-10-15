// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/model/mentor_model.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';

// class AIMentorCard extends StatelessWidget {
//   final Mentor mentor;

//   const AIMentorCard({super.key, required this.mentor});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 102,
//       height: 132,
//       // 120, // ✅ 아이템 크기 조정
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.grey[200],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           // 프로필 이미지
//           Container(
//             width: 57,
//             height: 57,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white, // 기본 배경
//             ),
//             child: mentor.profileImage != null
//                 ? ClipOval(
//                     child: Image.network(
//                       mentor.profileImage!,
//                       width: 60,
//                       height: 60,
//                       fit: BoxFit.cover,
//                     ),
//                   )
//                 : const Icon(Icons.person, size: 40, color: Colors.grey),
//           ),
//           const SizedBox(height: 8),
//           // 멘토 이름
//           Text(
//             mentor.name ?? "익명 멘토",
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 4),
//           // 멘토 소속 및 직무
//           Text(
//             "${mentor.company ?? "소속 없음"}, ${mentor.jobTitle ?? "직무 정보 없음"}",
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(fontSize: 12, color: Colors.grey),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }
