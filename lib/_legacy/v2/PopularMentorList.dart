// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/model/mentor_model.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';

// /// **7. 인기 멘토 리스트 (Reddit 스타일)**
// class CCHomePopularMentorList extends StatelessWidget {
//   final List<Mentor> mentors;
//   const CCHomePopularMentorList({super.key, required this.mentors});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "🔥 지금 인기 있는 멘토",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             height: 150,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: mentors.length,
//               itemBuilder: (context, index) {
//                 final mentor = mentors[index];
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: Container(
//                     width: 160,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       border: Border.all(color: Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.2),
//                           spreadRadius: 2,
//                           blurRadius: 5,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CircleAvatar(
//                           radius: 30,
//                           backgroundImage: mentor.profileImage != null
//                               ? NetworkImage(mentor.profileImage!)
//                               : null,
//                           backgroundColor: Colors.grey.shade300,
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           mentor.name,
//                           style: const TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           "${mentor.company} | ${mentor.jobTitle}",
//                           style:
//                               const TextStyle(fontSize: 12, color: Colors.grey),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
