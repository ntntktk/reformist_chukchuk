// import 'package:flutter/material.dart';

// class CCRecentActivityWidget extends StatelessWidget {
//   const CCRecentActivityWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, dynamic>> recentActivities = [
//       {
//         "name": "💻 삼성 채용 공고",
//         "category": "백엔드 개발자",
//         "rating": 4.7,
//         "image": "https://via.placeholder.com/150",
//         "time": "2시간 전"
//       },
//       {
//         "name": "🎨 네이버 UX 디자이너",
//         "category": "UX/UI 디자이너",
//         "rating": 4.8,
//         "image": "https://via.placeholder.com/150",
//         "time": "5시간 전"
//       },
//       {
//         "name": "📈 카카오 데이터 분석",
//         "category": "데이터 사이언티스트",
//         "rating": 4.6,
//         "image": "https://via.placeholder.com/150",
//         "time": "어제"
//       },
//     ];

//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "☕ 최근 활동",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.brown.shade800,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Column(
//             children: recentActivities
//                 .map((data) => _buildRecentActivityCard(data))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 📌 **최근 활동 카드**
//   Widget _buildRecentActivityCard(Map<String, dynamic> data) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.brown.shade50,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.brown.shade200.withOpacity(0.3),
//             blurRadius: 5,
//             spreadRadius: 2,
//             offset: const Offset(2, 3),
//           )
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             backgroundImage: NetworkImage(data['image']),
//             radius: 30,
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   data['name'],
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   data['category'],
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.brown.shade700,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     _buildRatingStars(data['rating']),
//                     const SizedBox(width: 10),
//                     Text(
//                       "⏳ ${data['time']}",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.brown.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ⭐️ 별점 그래픽
//   Widget _buildRatingStars(double rating) {
//     int fullStars = rating.floor();
//     bool hasHalfStar = (rating - fullStars) >= 0.5;
//     return Row(
//       children: List.generate(5, (index) {
//         if (index < fullStars) {
//           return const Icon(Icons.star, color: Colors.orange, size: 16);
//         } else if (hasHalfStar && index == fullStars) {
//           return const Icon(Icons.star_half, color: Colors.orange, size: 16);
//         } else {
//           return const Icon(Icons.star_border, color: Colors.orange, size: 16);
//         }
//       }),
//     );
//   }
// }

// // class CCRecentActivityWidget extends StatelessWidget {
// //   const CCRecentActivityWidget({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     List<Map<String, dynamic>> recentActivities = [
// //       {
// //         "name": "삼성 채용 공고",
// //         "category": "백엔드 개발자",
// //         "rating": 4.7,
// //         "image": "https://via.placeholder.com/150"
// //       },
// //     ];

// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("🕒 최근 활동",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           Column(
// //             children: recentActivities
// //                 .map((data) => ListTile(
// //                       leading: CircleAvatar(
// //                           backgroundImage: NetworkImage(data['image'])),
// //                       title: Text(data['name']),
// //                       subtitle: Text(data['category']),
// //                       trailing: Text("⭐ ${data['rating']}"),
// //                     ))
// //                 .toList(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
