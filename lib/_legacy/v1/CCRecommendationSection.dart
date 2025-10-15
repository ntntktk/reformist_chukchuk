// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/ExpertProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/ProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_controller.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:nb_utils/nb_utils.dart';

// class CCRecommendationSection extends ConsumerWidget {
// // class CCRecommendationSection extends StatelessWidget {
//   final String userId;
//   const CCRecommendationSection({super.key, required this.userId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final expertState = ref.watch(expertControllerProvider);

//     // List<Map<String, dynamic>> recommendations = [
//     //   {
//     //     "name": "☕ 김철수",
//     //     "category": "IT 컨설턴트",
//     //     "rating": 4.8,
//     //     "image": "https://via.placeholder.com/150"
//     //   },
//     //   {
//     //     "name": "🎨 박지훈",
//     //     "category": "마케팅 전문가",
//     //     "rating": 4.6,
//     //     "image": "https://via.placeholder.com/150"
//     //   },
//     //   {
//     //     "name": "📢 이영희",
//     //     "category": "PR 전문가",
//     //     "rating": 4.7,
//     //     "image": "https://via.placeholder.com/150"
//     //   },
//     // ];

//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "☕ 맞춤 추천 전문가",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.brown.shade800,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Container(
//             height: 180 + 20,
//             width: double.infinity,
//             child: expertState.when(
//               data: (experts) {
//                 if (experts.isEmpty) {
//                   return Center(child: Text("추천할 전문가가 없습니다."));
//                 }
//                 return ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: experts
//                       .map((expert) => RecommendationCard(expert: expert))
//                       .toList(),
//                 );
//               },
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (error, stack) {
//                 Logger().e("❌ 전문가 목록 로딩 실패: $error");
//                 return Center(child: Text("데이터를 불러올 수 없습니다."));
//               },
//             ),
//             // ListView(
//             //   scrollDirection: Axis.horizontal,
//             //   children: recommendations
//             //       .map((data) => RecommendationCard(data: data))
//             //       .toList(),
//             // ),
//           ),
//         ],
//       ),
//     );
//     // .onTap(
//     //   () {
//     //     NextScreen.iOS(
//     //       context, ExpertProfileScreen(expertId: userId),

//     //       // ProfileScreen(userId: userId),
//     //     );
//     //     print("🔍 맞춤 추천 전문가 클릭됨");
//     //   },
//     // );
//   }
// }

// class RecommendationCard extends ConsumerWidget {
//   final ExpertModel expert; // ✅ `ExpertModel` 타입으로 변경

//   const RecommendationCard({super.key, required this.expert});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final userState =
//         ref.watch(userProfileProvider(expert.userId)); // ✅ 유저 정보 가져오기

//     return Container(
//       width: 160,
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//       decoration: BoxDecoration(
//         color: Colors.brown.shade50,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.brown.shade200.withOpacity(0.3),
//             blurRadius: 6,
//             spreadRadius: 2,
//             offset: const Offset(2, 4),
//           )
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // ✅ 유저 정보 상태 체크
//             userState.when(
//               data: (user) => Column(
//                 children: [
//                   CircleAvatar(
//                     backgroundImage: NetworkImage(
//                         user?.avatarUrl ?? expert.profileImage ?? ''),
//                     radius: 35,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     user?.fullName ?? expert.name, // ✅ 유저 닉네임 또는 기본 이름
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold, fontSize: 16),
//                   ),
//                 ],
//               ),
//               loading: () => const CircularProgressIndicator(), // 로딩 상태
//               error: (error, stack) =>
//                   const Icon(Icons.error, color: Colors.red), // 에러 상태
//             ),
//             // CircleAvatar(
//             //   backgroundImage: NetworkImage(expert.profileImage ?? ''),
//             //   radius: 35,
//             // ),
//             // const SizedBox(height: 8),
//             // Text(
//             //   expert.name,
//             //   style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             // ),
//             // const SizedBox(height: 4),
//             Text(
//               expert.jobTitle,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.brown.shade700,
//               ),
//             ),
//             const SizedBox(height: 6),
//             _buildRatingStars(expert.rating ?? 0),
//           ],
//         ),
//       ),
//     ).onTap(
//       () {
//         NextScreen.iOS(
//           context,
//           ExpertProfileScreen(expertId: expert.id),
//         );
//         print("🔍 맞춤 추천 전문가 클릭됨");
//       },
//     );
//   }

//   /// ⭐ 별점 표시
//   Widget _buildRatingStars(double rating) {
//     int fullStars = rating.floor();
//     bool hasHalfStar = (rating - fullStars) >= 0.5;
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(5, (index) {
//         if (index < fullStars) {
//           return const Icon(Icons.star, color: Colors.orange, size: 18);
//         } else if (hasHalfStar && index == fullStars) {
//           return const Icon(Icons.star_half, color: Colors.orange, size: 18);
//         } else {
//           return const Icon(Icons.star_border, color: Colors.orange, size: 18);
//         }
//       }),
//     );
//   }
// }

// // class RecommendationCard extends StatelessWidget {
// //   final Map<String, dynamic> data;

// //   const RecommendationCard({super.key, required this.data});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 160,
// //       margin: const EdgeInsets.symmetric(horizontal: 8),
// //       decoration: BoxDecoration(
// //         color: Colors.brown.shade50,
// //         borderRadius: BorderRadius.circular(20),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.brown.shade200.withOpacity(0.3),
// //             blurRadius: 6,
// //             spreadRadius: 2,
// //             offset: const Offset(2, 4),
// //           )
// //         ],
// //       ),
// //       child: Padding(
// //         padding: const EdgeInsets.all(12),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             CircleAvatar(
// //               backgroundImage: NetworkImage(data['image']),
// //               radius: 35,
// //             ),
// //             const SizedBox(height: 8),
// //             Text(
// //               data['name'],
// //               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //             ),
// //             const SizedBox(height: 4),
// //             Text(
// //               data['category'],
// //               style: TextStyle(
// //                 fontSize: 14,
// //                 color: Colors.brown.shade700,
// //               ),
// //             ),
// //             const SizedBox(height: 6),
// //             _buildRatingStars(data['rating']),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ⭐ 별점을 그래픽으로 표현하는 함수
// //   Widget _buildRatingStars(double rating) {
// //     int fullStars = rating.floor();
// //     bool hasHalfStar = (rating - fullStars) >= 0.5;
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: List.generate(5, (index) {
// //         if (index < fullStars) {
// //           return const Icon(Icons.star, color: Colors.orange, size: 18);
// //         } else if (hasHalfStar && index == fullStars) {
// //           return const Icon(Icons.star_half, color: Colors.orange, size: 18);
// //         } else {
// //           return const Icon(Icons.star_border, color: Colors.orange, size: 18);
// //         }
// //       }),
// //     );
// //   }
// // }

// // class CCRecommendationSection extends StatelessWidget {
// //   const CCRecommendationSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     List<Map<String, dynamic>> recommendations = [
// //       {
// //         "name": "김철수",
// //         "category": "IT 컨설턴트",
// //         "rating": 4.8,
// //         "image": "https://via.placeholder.com/150"
// //       },
// //       {
// //         "name": "박지훈",
// //         "category": "마케팅 전문가",
// //         "rating": 4.6,
// //         "image": "https://via.placeholder.com/150"
// //       },
// //     ];

// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("🔍 맞춤 추천",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           Container(
// //             height: 150,
// //             width: double.infinity,
// //             padding: const EdgeInsets.symmetric(horizontal: 10),
// //             margin: const EdgeInsets.only(bottom: 10),
// //             child: SingleChildScrollView(
// //               scrollDirection: Axis.horizontal,
// //               child: Row(
// //                 children: recommendations
// //                     .map((data) => RecommendationCard(data: data))
// //                     .toList(),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class RecommendationCard extends StatelessWidget {
// //   final Map<String, dynamic> data;

// //   const RecommendationCard({super.key, required this.data});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Card(
// //       margin: const EdgeInsets.symmetric(horizontal: 5),
// //       child: Container(
// //         width: 150,
// //         padding: const EdgeInsets.all(10),
// //         child: Column(
// //           children: [
// //             CircleAvatar(
// //                 backgroundImage: NetworkImage(data['image']), radius: 30),
// //             const SizedBox(height: 5),
// //             Text(data['name'],
// //                 style: const TextStyle(fontWeight: FontWeight.bold)),
// //             Text(data['category']),
// //             Text("⭐ ${data['rating']}",
// //                 style: const TextStyle(color: Colors.orange)),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
