// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';

// class CCAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final UserModel user;

//   const CCAppBar({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: Row(
//         children: [
//           CircleAvatar(
//               backgroundImage: NetworkImage(
//                   user.avatarUrl ?? "https://via.placeholder.com/150")),
//           const SizedBox(width: 10),
//           Text("안녕하세요, ${user.fullName}님!"),
//         ],
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }
