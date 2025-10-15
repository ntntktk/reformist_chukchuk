// import 'package:flutter/material.dart';

// class CCSearchAndFilterWidget extends StatelessWidget {
//   const CCSearchAndFilterWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 10,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: "전문가와 채용 정보를 찾아보세요",
//                   hintStyle: TextStyle(
//                     color: Colors.grey.shade600,
//                     fontSize: 16,
//                   ),
//                   prefixIcon: Padding(
//                     padding: const EdgeInsets.only(left: 12, right: 8),
//                     child: Icon(Icons.search, color: Colors.brown.shade400),
//                   ),
//                   suffixIcon: Padding(
//                     padding: const EdgeInsets.only(right: 12),
//                     child: Icon(Icons.coffee, color: Colors.brown.shade300),
//                   ),
//                   border: InputBorder.none,
//                 ),
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             const SizedBox(width: 10),
//             ElevatedButton.icon(
//               onPressed: () {},
//               icon: const Icon(Icons.filter_list, size: 22),
//               label: const Text("필터", style: TextStyle(fontSize: 16)),
//               style: ElevatedButton.styleFrom(
//                 foregroundColor: Colors.white,
//                 backgroundColor: Colors.brown.shade600,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//                 elevation: 3,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // class CCSearchAndFilterWidget extends StatelessWidget {
// //   const CCSearchAndFilterWidget({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: TextField(
// //               decoration: InputDecoration(
// //                 hintText: "전문가 또는 채용 정보를 검색하세요...",
// //                 prefixIcon: const Icon(Icons.search),
// //                 border:
// //                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(width: 10),
// //           ElevatedButton.icon(
// //             onPressed: () {},
// //             icon: const Icon(Icons.filter_list),
// //             label: const Text("필터"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
