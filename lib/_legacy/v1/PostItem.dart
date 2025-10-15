// import 'package:flutter/material.dart';

// /// **📝 개별 게시글 아이템**
// class PostItem extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final int views;
//   final int comments;

//   const PostItem({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.views,
//     required this.comments,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//       subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
//       trailing: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(Icons.visibility, size: 16, color: Colors.grey),
//           Text(" $views  "),
//           Icon(Icons.comment, size: 16, color: Colors.grey),
//           Text(" $comments"),
//         ],
//       ),
//     );
//   }
// }
