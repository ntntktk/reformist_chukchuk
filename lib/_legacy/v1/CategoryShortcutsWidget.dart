// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';

// class CCCategoryShortcutsWidget extends StatelessWidget {
//   const CCCategoryShortcutsWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<String> categories = ["☕ IT", "🎨 디자인", "📢 마케팅", "💰 금융", "✨ 기타"];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: categories.map((category) {
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 6),
//               child: ElevatedButton(
//                 onPressed: () {},
//                 child: Text(
//                   category,
//                   style: const TextStyle(fontSize: 16),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   foregroundColor: Colors.brown.shade800,
//                   backgroundColor: Colors.brown.shade100,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   elevation: 2,
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
