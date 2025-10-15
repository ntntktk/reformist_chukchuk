// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/CoffeeChatScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_controller.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ReviewModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/service/expert.dart';
// import 'package:lms_app/_legacy/_ideation/ui/service/review.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/auth/auth_controller.dart';

// class ExpertProfileScreen extends ConsumerStatefulWidget {
//   final String expertId;
//   const ExpertProfileScreen({super.key, required this.expertId});
//   @override
//   _ExpertProfileScreenState createState() => _ExpertProfileScreenState();
// }

// class _ExpertProfileScreenState extends ConsumerState<ExpertProfileScreen> {
// // class ExpertProfileScreen extends ConsumerWidget {
//   // final String expertId;

//   // const _ExpertProfileScreenState({super.key, required this.expertId});

//   @override
//   Widget build(BuildContext context) {
//     // Widget build(BuildContext context, WidgetRef ref) {
//     // ✅ 전문가 프로필 정보를 가져오는 ExpertController 사용
//     final expertProfileState =
//         ref.watch(expertProfileProvider(widget.expertId));
//     Logger().i(
//         "ExpertProfileScreen: $expertProfileState expertId: ${widget.expertId}");

//     return Scaffold(
//       appBar: buildAppBar(context),
//       body: expertProfileState.when(
//         data: (expert) {
//           if (expert != null) {
//             return buildBody(context, expert);
//           } else {
//             return Center(child: Text("전문가 정보를 찾을 수 없습니다."));
//           }
//         },
//         loading: () => Center(child: CircularProgressIndicator()),
//         error: (error, stack) => Center(child: Text("전문가 정보를 불러올 수 없습니다.")),
//       ),
//     );
//   }

//   // ✅ 상단 앱 바
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       leading: IconButton(
//         icon: const Icon(Icons.arrow_back, color: Colors.black),
//         onPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }

//   // ✅ 전문가 프로필 바디
//   Widget buildBody(BuildContext context, ExpertModel expert) {
//     final userState =
//         ref.watch(userProfileProvider(expert.userId)); // ✅ 유저 정보 가져오기
//     return userState.when(
//       data: (user) {
//         if (user != null) {
//           return SingleChildScrollView(
//             child: Column(
//               children: [
//                 buildProfileSection(context, expert, user: user),
//                 buildReviewSection(context, expert),
//                 buildRecentActivitySection(context, expert),
//                 SizedBox(
//                   height: kBottomNavigationBarHeight * 2,
//                 )
//               ],
//             ),
//           );
//         } else {
//           return const Center(child: Text("유저 정보를 찾을 수 없습니다."));
//         }
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text("사용자 정보를 불러올 수 없습니다.")),
//     );
//   }

//   // ✅ 프로필 섹션
//   Widget buildProfileSection(
//     BuildContext context,
//     ExpertModel expert, {
//     UserModel? user,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue[100]!, Colors.white],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: EdgeInsets.all(3), // 테두리 두께
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.purple,
//                   Colors.pink,
//                   Colors.orange,
//                   Colors.yellow
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: CircleAvatar(
//               radius: 50,
//               backgroundColor: Colors.grey[300],
//               backgroundImage: user?.avatarUrl != null
//                   ? NetworkImage(user!.avatarUrl!)
//                   : null,
//               // expert.profileImage?.isNotEmpty == true
//               //     ? NetworkImage(expert.profileImage!)
//               //     : null,
//             ),
//           ),
//           SizedBox(height: 10),
//           Text(
//             user?.fullName ?? '',
//             // expert.name,
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 15),
//           ElevatedButton(
//             onPressed: () {
//               showBarModalBottomSheet(
//                   context: context,
//                   builder: (context) {
//                     return CoffeeChatProposalScreen(expert: expert);
//                   });
//             },
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
//             child: Text("1:1 커피챗 요청하기", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   // ✅ 최신 리뷰 섹션
//   Widget buildReviewSection(BuildContext context, ExpertModel expert) {
//     return Padding(
//       padding: EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           buildSectionHeader(context, "최신 리뷰", expert.id),
//           SizedBox(height: 10),
//           buildReviewCard("감자바우", "킴스영어 선생님을 만난 뒤로 제 인생이 달라졌습니다.", 5),
//         ],
//       ),
//     );
//   }

//   // ✅ 개별 리뷰 카드
//   Widget buildReviewCard(String reviewer, String content, int rating) {
//     return Container(
//       padding: EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.star, color: Colors.orange),
//               SizedBox(width: 5),
//               Text("$rating.0",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             ],
//           ),
//           SizedBox(height: 5),
//           Text(content, style: TextStyle(fontSize: 14)),
//           SizedBox(height: 5),
//           Text("$reviewer 님의 후기",
//               style: TextStyle(color: Colors.grey, fontSize: 12)),
//         ],
//       ),
//     );
//   }

//   // ✅ 최근 활동 섹션
//   Widget buildRecentActivitySection(BuildContext context, ExpertModel expert) {
//     return Padding(
//       padding: EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           buildSectionHeader(context, "최근 활동", expert.id),
//           // SizedBox(height: 10),
//           // buildRecentActivityItem("킴스영어", "국회는 법률에 저촉되지 아니하는 범위 안에서..."),
//         ],
//       ),
//     );
//   }

//   // ✅ 최근 활동 아이템
//   Widget buildRecentActivityItem(String author, String content) {
//     return Container(
//       padding: EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(author, style: TextStyle(fontWeight: FontWeight.bold)),
//               SizedBox(width: 5),
//               Text("프로", style: TextStyle(color: Colors.blue, fontSize: 12)),
//             ],
//           ),
//           SizedBox(height: 5),
//           Text(content, style: TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   // ✅ 섹션 헤더
//   Widget buildSectionHeader(
//       BuildContext context, String title, String expertId) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(title,
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         TextButton(
//             onPressed: () {
//               NextScreen.iOS(context, ExpertReviewsScreen(expertId: expertId));
//             },
//             child: Text("전체보기")),
//       ],
//     );
//   }
// }

// // class ExpertProfileScreen extends ConsumerWidget {
// //   final String? expertId;

// //   const ExpertProfileScreen({super.key, required this.expertId});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final expertService = ExpertProfileService();

// //     return Scaffold(
// //       appBar: buildAppBar(context),
// //       body: FutureBuilder<ExpertModel?>(
// //         // body: FutureBuilder<ExpertProfileModel?>(
// //         future: expertService.getExpertProfile(expertId),
// //         builder: (context, snapshot) {
// //           if (!snapshot.hasData)
// //             return Center(child: CircularProgressIndicator());
// //           var expert = snapshot.data!;
// //           return buildBody(context, expert);
// //         },
// //       ),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar(BuildContext context) {
// //     return AppBar(
// //       backgroundColor: Colors.white,
// //       elevation: 0,
// //       leading: IconButton(
// //         icon: const Icon(Icons.arrow_back, color: Colors.black),
// //         onPressed: () {
// //           Navigator.pop(context);
// //         },
// //         // => Navigator.pop( ),
// //       ),
// //     );
// //   }

// //   // ✅ 전문가 프로필 바디
// //   Widget buildBody(BuildContext context, ExpertModel expert) {
// //     // Widget buildBody(BuildContext context, ExpertProfileModel expert) {
// //     return SingleChildScrollView(
// //       child: Column(
// //         children: [
// //           buildProfileSection(context, expert),
// //           buildReviewSection(context, expert),
// //           buildRecentActivitySection(context, expert),
// //           SizedBox(
// //             height: kBottomNavigationBarHeight * 2,
// //           )
// //         ],
// //       ),
// //     );
// //   }

// // // ✅ 프로필 섹션 (그라데이션 테두리 추가)
// //   Widget buildProfileSection(BuildContext context, ExpertModel expert) {
// //     // Widget buildProfileSection(BuildContext context, ExpertProfileModel expert) {
// //     return Container(
// //       width: double.infinity,
// //       padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           colors: [Colors.blue[100]!, Colors.white],
// //           begin: Alignment.topCenter,
// //           end: Alignment.bottomCenter,
// //         ),
// //       ),
// //       child: Column(
// //         children: [
// //           // 🔥 인스타그램 스토리 스타일 프로필 이미지
// //           Container(
// //             padding: EdgeInsets.all(3), // 테두리 두께
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               gradient: LinearGradient(
// //                 colors: [
// //                   Colors.purple,
// //                   Colors.pink,
// //                   Colors.orange,
// //                   Colors.yellow
// //                 ], // 인스타그램 스타일 색상
// //                 begin: Alignment.topLeft,
// //                 end: Alignment.bottomRight,
// //               ),
// //             ),
// //             child: CircleAvatar(
// //               radius: 50,
// //               backgroundColor: Colors.grey[300],
// //               backgroundImage: expert.profileImage?.isNotEmpty == true
// //                   ? NetworkImage(expert.profileImage!)
// //                   : null,
// //             ),
// //           ),
// //           SizedBox(height: 10),
// //           Text(
// //             expert.company,
// //             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //           ),
// //           // SizedBox(height: 5),
// //           // Wrap(
// //           //   spacing: 10,
// //           //   children: expert.tags.map((tag) => Chip(label: Text(tag))).toList(),
// //           // ),
// //           // SizedBox(height: 10),
// //           // Text(
// //           //   expert.description,
// //           //   textAlign: TextAlign.center,
// //           //   style: TextStyle(fontSize: 16),
// //           // ),
// //           SizedBox(height: 15),
// //           ElevatedButton(
// //             onPressed: () {
// //               showBarModalBottomSheet(
// //                   context: context,
// //                   builder: (context) {
// //                     return CoffeeChatProposalScreen(
// //                       expert: expert,
// //                     );
// //                     // CoffeeChatOptionSheet();
// //                   });

// //               // NextScreen.iOS(context, CoffeeChatOptionSheet());
// //             },
// //             style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
// //             child: Text("1:1 커피챗 요청하기", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // // ✅ 프로필 섹션
// //   // Widget buildProfileSection(ExpertProfileModel expert) {
// //   //   return Container(
// //   //     width: double.infinity,
// //   //     padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
// //   //     decoration: BoxDecoration(
// //   //       gradient: LinearGradient(
// //   //         colors: [Colors.blue[100]!, Colors.white],
// //   //         begin: Alignment.topCenter,
// //   //         end: Alignment.bottomCenter,
// //   //       ),
// //   //     ),
// //   //     child: Column(
// //   //       children: [
// //   //         CircleAvatar(
// //   //           radius: 50,
// //   //           backgroundColor: Colors.grey[300],
// //   //           backgroundImage: expert.profileImageUrl.isNotEmpty
// //   //               ? NetworkImage(expert.profileImageUrl)
// //   //               : null,
// //   //         ),
// //   //         SizedBox(height: 10),
// //   //         Text(
// //   //           expert.name,
// //   //           style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //   //         ),
// //   //         SizedBox(height: 5),
// //   //         Wrap(
// //   //           spacing: 10,
// //   //           children: expert.tags.map((tag) => Chip(label: Text(tag))).toList(),
// //   //         ),
// //   //         SizedBox(height: 10),
// //   //         Text(
// //   //           expert.description,
// //   //           textAlign: TextAlign.center,
// //   //           style: TextStyle(fontSize: 16),
// //   //         ),
// //   //         SizedBox(height: 15),
// //   //         ElevatedButton(
// //   //           onPressed: () {},
// //   //           style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
// //   //           child: Text("1:1 커피챗 요청하기", style: TextStyle(color: Colors.white)),
// //   //         ),
// //   //       ],
// //   //     ),
// //   //   );
// //   // }

// //   // ✅ 최신 리뷰 섹션
// //   Widget buildReviewSection(BuildContext context, ExpertModel expert) {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           buildSectionHeader(context, "최신 리뷰", expert.id),
// //           SizedBox(height: 10),
// //           buildReviewCard("감자바우", "킴스영어 선생님을 만난 뒤로 제 인생이 달라졌습니다.", 5),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 개별 리뷰 카드
// //   Widget buildReviewCard(String reviewer, String content, int rating) {
// //     return Container(
// //       padding: EdgeInsets.all(10),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(10),
// //         boxShadow: [
// //           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               Icon(Icons.star, color: Colors.orange),
// //               SizedBox(width: 5),
// //               Text("$rating.0",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             ],
// //           ),
// //           SizedBox(height: 5),
// //           Text(content, style: TextStyle(fontSize: 14)),
// //           SizedBox(height: 5),
// //           Text("$reviewer 님의 후기",
// //               style: TextStyle(color: Colors.grey, fontSize: 12)),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 최근 활동 섹션
// //   Widget buildRecentActivitySection(BuildContext context, ExpertModel expert) {
// //     // BuildContext context, ExpertProfileModel expert) {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           buildSectionHeader(context, "최근 활동", expert.id),
// //           SizedBox(height: 10),
// //           buildRecentActivityItem("킴스영어", "국회는 법률에 저촉되지 아니하는 범위 안에서..."),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 최근 활동 아이템
// //   Widget buildRecentActivityItem(String author, String content) {
// //     return Container(
// //       padding: EdgeInsets.all(10),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(10),
// //         boxShadow: [
// //           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               Text(author, style: TextStyle(fontWeight: FontWeight.bold)),
// //               SizedBox(width: 5),
// //               Text("프로", style: TextStyle(color: Colors.blue, fontSize: 12)),
// //             ],
// //           ),
// //           SizedBox(height: 5),
// //           Text(content, style: TextStyle(fontSize: 14)),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 섹션 헤더
// //   Widget buildSectionHeader(
// //       BuildContext context, String title, String expertId) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         Text(title,
// //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //         TextButton(
// //             onPressed: () {
// //               NextScreen.iOS(context, ExpertReviewsScreen(expertId: expertId));
// //             },
// //             child: Text("전체보기")),
// //       ],
// //     );
// //   }
// // }

// /// **📌 유저 프로필을 가져오는 FutureProvider**
// final userProfileProvider =
//     FutureProvider.family<UserModel?, String>((ref, userId) async {
//   return await ref
//       .watch(authControllerProvider.notifier)
//       .fetchUserProfile(userId);
// });

// class ExpertProfileSection extends ConsumerWidget {
//   final ExpertModel expert;

//   const ExpertProfileSection({Key? key, required this.expert})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final userAsyncValue = ref.watch(userProfileProvider(expert.userId));

//     return userAsyncValue.when(
//       data: (user) => user != null
//           ? _buildProfileSection(context, user)
//           : const Center(child: Text("유저 정보를 찾을 수 없습니다.")),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text("사용자 정보를 불러올 수 없습니다.")),
//     );
//   }

//   /// ✅ **프로필 UI 빌드**
//   Widget _buildProfileSection(BuildContext context, UserModel user) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue[100]!, Colors.white],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//       child: Column(
//         children: [
//           // 🔥 인스타그램 스타일 프로필 이미지
//           Container(
//             padding: const EdgeInsets.all(3),
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.purple,
//                   Colors.pink,
//                   Colors.orange,
//                   Colors.yellow
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: CircleAvatar(
//               radius: 50,
//               backgroundColor: Colors.grey[300],
//               backgroundImage: user.avatarUrl?.isNotEmpty == true
//                   ? NetworkImage(user.avatarUrl!)
//                   : null,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(user.fullName ?? "",
//               style:
//                   const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 5),
//           // Wrap(
//           //   spacing: 10,
//           //   children: user.tags.map((tag) => Chip(label: Text(tag))).toList(),
//           // ),
//           // const SizedBox(height: 10),
//           // Text(user.description,
//           //     textAlign: TextAlign.center,
//           //     style: const TextStyle(fontSize: 16)),
//           // const SizedBox(height: 15),
//           ElevatedButton(
//             onPressed: () {
//               showBarModalBottomSheet(
//                   context: context,
//                   builder: (context) {
//                     return CoffeeChatProposalScreen(expert: expert);
//                   });
//             },
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
//             child: const Text("1:1 커피챗 요청하기",
//                 style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ExpertReviewsScreen extends ConsumerWidget {
//   final String expertId;

//   const ExpertReviewsScreen({super.key, required this.expertId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final reviewService = ReviewFirebaseService();

//     return Scaffold(
//       appBar: buildAppBar(context),
//       body: FutureBuilder<List<ReviewModel>>(
//         future: reviewService.getReviews(expertId),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData)
//             return Center(child: CircularProgressIndicator());
//           var reviews = snapshot.data!;
//           return buildReviewList(reviews);
//         },
//       ),
//     );
//   }

//   // ✅ 상단 앱 바
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           }
//           // => Navigator.pop(),
//           ),
//       title: Text("전체 리뷰", style: TextStyle(color: Colors.black)),
//     );
//   }

//   // ✅ 전체 리뷰 리스트
//   Widget buildReviewList(List<ReviewModel> reviews) {
//     return ListView.builder(
//       itemCount: reviews.length,
//       itemBuilder: (context, index) {
//         return buildReviewItem(reviews[index]);
//       },
//     );
//   }

//   // ✅ 개별 리뷰 아이템
//   Widget buildReviewItem(ReviewModel review) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//       child: Container(
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//           boxShadow: [
//             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.person, size: 30, color: Colors.grey),
//                 SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(review.reviewer,
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     Text(
//                         "${review.createdAt.year}-${review.createdAt.month}-${review.createdAt.day}",
//                         style: TextStyle(fontSize: 12, color: Colors.grey)),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 5),
//             Row(
//               children: List.generate(5, (index) {
//                 return Icon(
//                   Icons.star,
//                   color: index < review.rating ? Colors.orange : Colors.grey,
//                   size: 18,
//                 );
//               }),
//             ),
//             SizedBox(height: 5),
//             Text(review.content, style: TextStyle(fontSize: 14)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CoffeeChatOptionSheet extends StatelessWidget {
//   final ExpertModel expert;
//   // final ExpertProfileModel expert;
//   const CoffeeChatOptionSheet({super.key, required this.expert});

//   @override
//   Widget build(BuildContext context) {
//     return FractionallySizedBox(
//       heightFactor: 0.9, // 📌 전체 화면의 50% 크기로 설정 (동적 높이)
//       child: Container(
//         width: double.infinity,
//         padding: EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min, // 📌 내용 크기에 맞게 조정
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("커피챗 옵션 선택",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 5),
//             Text("원하시는 옵션을 선택해 주세요.",
//                 style: TextStyle(fontSize: 14, color: Colors.grey)),
//             SizedBox(height: 15),

//             // ✅ 스크롤 가능하도록 감싸기
//             Expanded(
//               child: MasonryGridView.count(
//                   crossAxisCount: 2,
//                   itemCount: 3,
//                   itemBuilder: (context, index) {
//                     if (index == 0) {
//                       return buildOptionTile(
//                           context, "20분", "질문 3~4개 소화 가능", "75%가 너무 짧다고 했어요.",
//                           expert: expert);
//                     } else if (index == 1) {
//                       return buildOptionTile(
//                           context, "30분", "여유롭게 추가 질문 가능", "85%가 선택",
//                           recommended: true, expert: expert);
//                     } else {
//                       return buildOptionTile(
//                           context, "20분", "질문 3~4개 소화 가능", "75%가 너무 짧다고 했어요.",
//                           expert: expert);
//                     }
//                   }),
//               //  SingleChildScrollView(
//               //   child: Column(
//               //     children: [
//               //       buildOptionTile(
//               //           context, "20분", "질문 3~4개 소화 가능", "75%가 너무 짧다고 했어요."),
//               //       buildOptionTile(context, "30분", "여유롭게 추가 질문 가능", "85%가 선택",
//               //           recommended: true),
//               //       buildOptionTile(
//               //           context, "40분", "전문적인 상담 및 깊이 있는 대화", "23% 신청"),
//               //     ],
//               //   ),
//               // ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildOptionTile(
//       BuildContext context, String title, String desc, String subtext,
//       {bool recommended = false, required ExpertModel expert}) {
//     // {bool recommended = false, required ExpertProfileModel expert}) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.pop(context);
//         Navigator.push(
//             context,
//             MaterialPageRoute(
//                 builder: (context) => ScheduleSelectionScreen(expert: expert)));
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8),
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.blue, width: 1.5),
//           borderRadius: BorderRadius.circular(10),
//           color: recommended ? Colors.green[100] : Colors.white,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title,
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             SizedBox(height: 5),
//             Text(desc, style: TextStyle(fontSize: 14)),
//             SizedBox(height: 5),
//             Text(subtext, style: TextStyle(fontSize: 12, color: Colors.grey)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // class CoffeeChatOptionSheet extends StatelessWidget {
// //   const CoffeeChatOptionSheet({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         padding: EdgeInsets.all(20),
// //         height: 350,
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("커피챗 옵션 선택",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //             SizedBox(height: 5),
// //             Text("원하시는 옵션을 선택해 주세요.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey)),
// //             SizedBox(height: 15),
// //             buildOptionTile(
// //                 context, "20분", "질문 3~4개 소화 가능", "75%가 너무 짧다고 했어요."),
// //             buildOptionTile(context, "30분", "여유롭게 추가 질문 가능", "85%가 선택",
// //                 recommended: true),
// //             buildOptionTile(context, "40분", "전문적인 상담 및 깊이 있는 대화", "23% 신청"),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget buildOptionTile(
// //       BuildContext context, String title, String desc, String subtext,
// //       {bool recommended = false}) {
// //     return GestureDetector(
// //       onTap: () {
// //         Navigator.pop(context);
// //         Navigator.push(context,
// //             MaterialPageRoute(builder: (context) => ScheduleSelectionScreen()));
// //       },
// //       child: Container(
// //         margin: EdgeInsets.symmetric(vertical: 8),
// //         padding: EdgeInsets.all(12),
// //         decoration: BoxDecoration(
// //           border: Border.all(color: Colors.blue, width: 1.5),
// //           borderRadius: BorderRadius.circular(10),
// //           color: recommended ? Colors.green[100] : Colors.white,
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(title,
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             SizedBox(height: 5),
// //             Text(desc, style: TextStyle(fontSize: 14)),
// //             SizedBox(height: 5),
// //             Text(subtext, style: TextStyle(fontSize: 12, color: Colors.grey)),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'package:flutter/material.dart';import 'package:flutter/material.dart';

// class CoffeeChatRequestScreen extends StatefulWidget {
//   final ExpertModel expert;

//   const CoffeeChatRequestScreen({super.key, required this.expert});

//   @override
//   _CoffeeChatRequestScreenState createState() =>
//       _CoffeeChatRequestScreenState();
// }

// class _CoffeeChatRequestScreenState extends State<CoffeeChatRequestScreen> {
//   String? selectedSchedule; // 사용자가 선택한 일정

//   final List<String> schedules = [
//     "9/16 (금) 오후 10:00 - 10:20",
//     "9/23 (금) 오전 6:00 - 6:20",
//     "10/7 (금) 오전 6:00 - 6:20",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: buildAppBar(),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             buildSuccessMessage(),
//             SizedBox(height: 20),
//             buildSectionTitle("파트너 정보"),
//             buildInfoCard("라인플러스 서비스기획, 토푸토푸 파트너"),
//             SizedBox(height: 20),
//             buildSectionTitle("선택 일정"),
//             buildScheduleSelection(), // ✅ 선택 가능하게 변경됨
//             Spacer(),
//             buildPaymentButton(context, widget.expert), // ✅ 선택한 일정 없으면 비활성화
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 앱 바
//   AppBar buildAppBar() {
//     return AppBar(
//       title: Text("커피챗 신청 완료"),
//       centerTitle: true,
//       backgroundColor: Colors.white,
//       elevation: 1,
//       leading: IconButton(
//         icon: Icon(Icons.arrow_back, color: Colors.black),
//         onPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }

//   /// ✅ 성공 메시지 카드
//   Widget buildSuccessMessage() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.green[100],
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.green[400]!),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(Icons.check_circle, color: Colors.green[600]),
//           SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               "탁월한 선택이십니다.\n파트너의 만족도가 매우 높은 커피챗입니다.",
//               style: TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ 섹션 제목
//   Widget buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//     );
//   }

//   /// ✅ 정보 카드 (파트너 정보)
//   Widget buildInfoCard(String info) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[100],
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.grey[300]!),
//       ),
//       child: Text(info, style: TextStyle(fontSize: 14)),
//     );
//   }

//   /// ✅ 일정 선택 UI
//   Widget buildScheduleSelection() {
//     return Column(
//       children:
//           schedules.map((schedule) => buildScheduleItem(schedule)).toList(),
//     );
//   }

//   /// ✅ 개별 일정 선택 아이템
//   Widget buildScheduleItem(String schedule) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 6),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: selectedSchedule == schedule ? Colors.blue : Colors.grey[300]!,
//           width: selectedSchedule == schedule ? 2 : 1,
//         ),
//         color: Colors.white,
//       ),
//       child: RadioListTile<String>(
//         value: schedule,
//         groupValue: selectedSchedule,
//         onChanged: (value) {
//           setState(() {
//             selectedSchedule = value;
//           });
//         },
//         title: Text(schedule, style: TextStyle(fontSize: 14)),
//         secondary: selectedSchedule == schedule
//             ? Icon(Icons.check_circle, color: Colors.blue)
//             : null,
//       ),
//     );
//   }

//   /// ✅ 결제 버튼 (선택하지 않으면 비활성화)
//   Widget buildPaymentButton(BuildContext context, ExpertModel expert) {
//     return ElevatedButton(
//       onPressed: selectedSchedule == null
//           ? null
//           : () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => PaymentScreen(
//                           expert: expert,
//                         )),
//               );
//             },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: selectedSchedule == null ? Colors.grey : Colors.blue,
//         foregroundColor: Colors.white,
//         minimumSize: Size(double.infinity, 50),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       child: Text(
//         "결제하기",
//         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }

// // class CoffeeChatRequestScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("커피챗 신청 완료")),
// //       body: Padding(
// //         padding: EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Container(
// //               width: double.infinity,
// //               padding: EdgeInsets.all(12),
// //               decoration: BoxDecoration(
// //                   color: Colors.green[100],
// //                   borderRadius: BorderRadius.circular(10)),
// //               child: Text("탁월한 선택이십니다.\n파트너의 만족도가 매우 높은 커피챗입니다.",
// //                   style: TextStyle(fontSize: 14)),
// //             ),
// //             SizedBox(height: 20),
// //             Text("파트너 정보",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Text("라인플러스 서비스기획, 토푸토푸 파트너"),
// //             SizedBox(height: 10),
// //             Text("선택 일정",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Text("9/16 (금) 오후 10:00 - 10:20"),
// //             Text("9/23 (금) 오전 6:00 - 6:20"),
// //             Text("10/7 (금) 오전 6:00 - 6:20"),
// //             SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: () {
// //                 Navigator.push(context,
// //                     MaterialPageRoute(builder: (context) => PaymentScreen()));
// //               },
// //               child: Text("결제하기"),
// //               style: ElevatedButton.styleFrom(
// //                   minimumSize: Size(double.infinity, 50)),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'package:flutter/material.dart';

// class ScheduleSelectionScreen extends StatefulWidget {
//   final ExpertModel expert;

//   const ScheduleSelectionScreen({super.key, required this.expert});

//   @override
//   _ScheduleSelectionScreenState createState() =>
//       _ScheduleSelectionScreenState();
// }

// class _ScheduleSelectionScreenState extends State<ScheduleSelectionScreen> {
//   String? firstSchedule;
//   String? secondSchedule;
//   String? thirdSchedule;

//   final List<String> availableSchedules = [
//     "9/16 (금) 오후 10:00 - 10:20",
//     "9/23 (금) 오전 6:00 - 6:20",
//     "10/7 (금) 오전 6:00 - 6:20"
//   ];

//   bool get isSelectionComplete =>
//       firstSchedule != null && secondSchedule != null && thirdSchedule != null;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: buildAppBar(),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             buildTitleSection(),
//             SizedBox(height: 10),
//             buildDropdown("첫 번째 일정 선택", (value) {
//               setState(() {
//                 firstSchedule = value;
//               });
//             }, firstSchedule),
//             buildDropdown("두 번째 일정 선택", (value) {
//               setState(() {
//                 secondSchedule = value;
//               });
//             }, secondSchedule),
//             buildDropdown("세 번째 일정 선택", (value) {
//               setState(() {
//                 thirdSchedule = value;
//               });
//             }, thirdSchedule),
//             SizedBox(height: 30),
//             buildNextButton(context, widget.expert),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 앱 바
//   AppBar buildAppBar() {
//     return AppBar(
//       title: Text("일정 선택"),
//       centerTitle: true,
//       backgroundColor: Colors.white,
//       elevation: 1,
//       leading: IconButton(
//         icon: Icon(Icons.arrow_back, color: Colors.black),
//         onPressed: () => Navigator.pop(context),
//       ),
//     );
//   }

//   /// ✅ 제목 섹션
//   Widget buildTitleSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("일정은 언제로 할까요?",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         SizedBox(height: 5),
//         Text("제안하는 3개 일정 중 파트너가 1개를 선택하여 확정합니다.",
//             style: TextStyle(fontSize: 14, color: Colors.grey)),
//       ],
//     );
//   }

//   /// ✅ 일정 선택 드롭다운
//   Widget buildDropdown(
//       String label, ValueChanged<String?> onChanged, String? selectedValue) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: DropdownButtonFormField<String>(
//         decoration: InputDecoration(
//           border: OutlineInputBorder(),
//           contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//           suffixIcon: Icon(Icons.keyboard_arrow_down),
//         ),
//         value: selectedValue,
//         items: availableSchedules
//             .map((schedule) =>
//                 DropdownMenuItem(value: schedule, child: Text(schedule)))
//             .toList(),
//         onChanged: onChanged,
//         hint: Text(label),
//       ),
//     );
//   }

//   /// ✅ 다음 버튼 (일정 3개 선택 시 활성화)
//   Widget buildNextButton(BuildContext context, ExpertModel expert) {
//     return ElevatedButton(
//       onPressed: isSelectionComplete
//           ? () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => CoffeeChatRequestScreen(
//                           expert: expert,
//                         )),
//               );
//             }
//           : null,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: isSelectionComplete ? Colors.blue : Colors.grey,
//         foregroundColor: Colors.white,
//         minimumSize: Size(double.infinity, 50),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       ),
//       child: Text(
//         "다음",
//         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }

// // class ScheduleSelectionScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("일정 선택")),
// //       body: Padding(
// //         padding: EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("일정은 언제로 할까요?",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //             SizedBox(height: 5),
// //             Text("제안하는 3개 일정 중 파트너가 1개를 선택하여 확정합니다.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey)),
// //             SizedBox(height: 10),
// //             buildDropdown("첫번째 일정 선택하기"),
// //             buildDropdown("두번째 일정 선택하기"),
// //             buildDropdown("세번째 일정 선택하기"),
// //             SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => CoffeeChatRequestScreen()));
// //               },
// //               child: Text("다음"),
// //               style: ElevatedButton.styleFrom(
// //                   minimumSize: Size(double.infinity, 50)),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget buildDropdown(String label) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8),
// //       child: DropdownButtonFormField(
// //         decoration: InputDecoration(border: OutlineInputBorder()),
// //         items: ["오후 10:00 - 10:20", "오전 6:00 - 6:20"]
// //             .map((e) => DropdownMenuItem(child: Text(e), value: e))
// //             .toList(),
// //         onChanged: (value) {},
// //         hint: Text(label),
// //       ),
// //     );
// //   }
// // }

// class PaymentScreen extends StatefulWidget {
//   final ExpertModel expert;

//   PaymentScreen({required this.expert});

//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   String? selectedPaymentMethod;
//   bool isAgreed = false;

//   final double price = 11900; // ✅ 결제 금액 (동적 할당 가능)
//   final String chatDuration = "30분"; // ✅ 커피챗 시간

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: buildAppBar(),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             buildPriceSection(), // ✅ 결제 금액
//             SizedBox(height: 20),
//             buildPaymentMethodSection(), // ✅ 결제 수단 선택
//             SizedBox(height: 20),
//             buildEmailInput(), // ✅ 이메일 입력
//             SizedBox(height: 20),
//             buildAgreementCheckbox(), // ✅ 약관 동의
//             Spacer(),
//             buildPaymentButton(context, widget.expert), // ✅ 버튼 활성/비활성 처리
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 앱 바
//   AppBar buildAppBar() {
//     return AppBar(
//       title: Text("결제 정보"),
//       centerTitle: true,
//       backgroundColor: Colors.white,
//       elevation: 1,
//       leading: IconButton(
//         icon: Icon(Icons.arrow_back, color: Colors.black),
//         onPressed: () => Navigator.pop(context),
//       ),
//     );
//   }

//   /// ✅ 결제 금액 정보
//   Widget buildPriceSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("결제 금액",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         SizedBox(height: 5),
//         Text(
//           "${price.toStringAsFixed(0)}원 (커피챗 $chatDuration)",
//           style: TextStyle(fontSize: 16),
//         ),
//       ],
//     );
//   }

//   /// ✅ 결제 수단 선택
//   Widget buildPaymentMethodSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("결제 수단",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         SizedBox(height: 10),
//         DropdownButtonFormField<String>(
//           items: ["KB Pay", "카드 결제", "네이버 페이", "카카오 페이"]
//               .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//               .toList(),
//           onChanged: (value) {
//             setState(() {
//               selectedPaymentMethod = value;
//             });
//           },
//           decoration: InputDecoration(
//             hintText: "결제 방법 선택",
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//           ),
//         ),
//       ],
//     );
//   }

//   /// ✅ 이메일 입력 필드
//   Widget buildEmailInput() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("이메일 (결제 내역 수신)",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         SizedBox(height: 5),
//         TextField(
//           keyboardType: TextInputType.emailAddress,
//           decoration: InputDecoration(
//             hintText: "이메일 주소 입력",
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//           ),
//         ),
//       ],
//     );
//   }

//   /// ✅ 약관 동의 체크박스
//   Widget buildAgreementCheckbox() {
//     return Row(
//       children: [
//         Checkbox(
//           value: isAgreed,
//           onChanged: (value) {
//             setState(() {
//               isAgreed = value!;
//             });
//           },
//         ),
//         Expanded(
//           child: Text(
//             "결제 진행 시, 이용 약관에 동의하는 것으로 간주됩니다.",
//             style: TextStyle(fontSize: 14),
//           ),
//         ),
//       ],
//     );
//   }

//   /// ✅ 결제 버튼 (결제 수단 미선택 시 비활성화)
//   Widget buildPaymentButton(BuildContext context, ExpertModel expert) {
//     return ElevatedButton(
//       onPressed: (selectedPaymentMethod == null || !isAgreed)
//           ? null
//           : () {
//               showDialog(
//                 context: context,
//                 builder: (context) => buildPaymentDialog(context, expert),
//               );
//             },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: (selectedPaymentMethod == null || !isAgreed)
//             ? Colors.grey
//             : Colors.blue,
//         foregroundColor: Colors.white,
//         minimumSize: Size(double.infinity, 50),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       child: Text(
//         "결제하기",
//         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   /// ✅ 결제 실패 다이얼로그
//   Widget buildPaymentDialog(BuildContext context, ExpertModel expert) {
//     return AlertDialog(
//       title: Row(
//         children: [
//           Icon(Icons.error_outline, color: Colors.red),
//           SizedBox(width: 10),
//           Text("결제 실패"),
//         ],
//       ),
//       content: Text("결제가 완료되지 않았습니다. 취소하시겠습니까?"),
//       actions: [
//         TextButton(
//           onPressed: () {
//             NextScreen.iOS(
//               context,
//               CoffeeChatScreen(
//                 expert: expert,
//                 //   expert: {
//                 //   'name': '김민수',
//                 // }
//               ),
//               // MyApp(),
//             );
//           },
//           //  => Navigator.pop(context),
//           child: Text("계속하기"),
//         ),
//         TextButton(
//           onPressed: () {
//             Navigator.pop(context);
//             Navigator.pop(context);
//           },
//           style: TextButton.styleFrom(foregroundColor: Colors.red),
//           child: Text("결제 취소"),
//         ),
//       ],
//     );
//   }
// }

// // class PaymentScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("결제 정보")),
// //       body: Padding(
// //         padding: EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("결제 금액",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //             Text("11,900원 (커피챗 30분)"),
// //             SizedBox(height: 20),
// //             Text("결제 수단",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             DropdownButtonFormField(
// //               items: ["KB Pay", "카드 결제"]
// //                   .map((e) => DropdownMenuItem(child: Text(e), value: e))
// //                   .toList(),
// //               onChanged: (value) {},
// //               hint: Text("결제 방법 선택"),
// //             ),
// //             SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: () {
// //                 showDialog(
// //                   context: context,
// //                   builder: (context) => AlertDialog(
// //                     title: Text("결제 실패"),
// //                     content: Text("결제가 완료되지 않았습니다. 취소하시겠습니까?"),
// //                     actions: [
// //                       TextButton(
// //                           onPressed: () => Navigator.pop(context),
// //                           child: Text("계속하기")),
// //                       TextButton(
// //                           onPressed: () => Navigator.pop(context),
// //                           child: Text("결제 취소")),
// //                     ],
// //                   ),
// //                 );
// //               },
// //               child: Text("결제하기"),
// //               style: ElevatedButton.styleFrom(
// //                   minimumSize: Size(double.infinity, 50)),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// class CoffeeChatProposalScreen extends StatelessWidget {
//   final ExpertModel expert;

//   const CoffeeChatProposalScreen({super.key, required this.expert});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text("커피챗 제안하기",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ✅ 파트너 태그 섹션
//             Text("파트너 태그",
//                 style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87)),
//             SizedBox(height: 8),
//             Wrap(
//               spacing: 6,
//               runSpacing: 6,
//               children: [
//                 "#IT기획",
//                 "#서비스기획",
//                 "#플랫폼기획",
//                 "#네이버취업",
//                 "#커리어전환",
//                 "#퍼포먼스마케팅",
//                 "#이직",
//                 "#면접"
//               ].map((tag) => buildTagChip(tag)).toList(),
//             ),
//             SizedBox(height: 20),

//             // ✅ 커피챗 이용 방법 섹션
//             Text("커피챗 이용 방법",
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black)),
//             SizedBox(height: 12),
//             buildGuideItem("01.", "궁금한 커리어의 사람에게 커피챗 제안"),
//             buildGuideItem("02.", "결제 후 파트너가 24시간 이내 일정 수락"),
//             buildGuideItem("03.", "커피챗이 확정되면 알림 발송"),
//             buildGuideItem("04.", "예약시간 30분 전 커피챗 진행 안내"),
//             buildGuideItem("05.", "커피챗 모바일 앱으로 1:1 음성 대화"),

//             Spacer(),

//             // ✅ 커피챗 제안 버튼 (아래 배치)
//             Padding(
//               padding: EdgeInsets.only(bottom: 16),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // 커피챗 옵션 선택 바텀시트 표시
//                     showModalBottomSheet(
//                       context: context,
//                       shape: RoundedRectangleBorder(
//                         borderRadius:
//                             BorderRadius.vertical(top: Radius.circular(20)),
//                       ),
//                       builder: (context) => CoffeeChatOptionSheet(
//                         expert: expert,
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     textStyle:
//                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   child: Text("커피챗 제안하기"),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ✅ 태그 스타일
//   Widget buildTagChip(String tag) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Text(tag, style: TextStyle(fontSize: 12, color: Colors.black87)),
//     );
//   }

//   // ✅ 커피챗 이용 방법 리스트 스타일
//   Widget buildGuideItem(String step, String text) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(step,
//               style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blue)),
//           SizedBox(width: 6),
//           Expanded(
//             child: Text(text,
//                 style: TextStyle(fontSize: 14, color: Colors.black87)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // // ✅ 커피챗 옵션 선택 바텀시트 (임시 코드)
// // class CoffeeChatOptionSheet extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       height: 250,
// //       padding: EdgeInsets.all(16),
// //       child: Center(child: Text("커피챗 옵션 선택 UI (구현 예정)", style: TextStyle(fontSize: 16))),
// //     );
// //   }
// // }

// // class CoffeeChatProposalScreen extends StatelessWidget {
// //   const CoffeeChatProposalScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("커피챗 제안")),
// //       body: Padding(
// //         padding: EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // ✅ 파트너 태그 섹션
// //             Text("파트너 태그",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             SizedBox(height: 5),
// //             Wrap(
// //               spacing: 6,
// //               children: [
// //                 "#IT기획",
// //                 "#서비스기획",
// //                 "#플랫폼기획",
// //                 "#네이버취업",
// //                 "#커리어전환",
// //                 "#퍼포먼스마케팅",
// //                 "#이직",
// //                 "#면접"
// //               ]
// //                   .map((tag) =>
// //                       Chip(label: Text(tag, style: TextStyle(fontSize: 12))))
// //                   .toList(),
// //             ),
// //             SizedBox(height: 20),

// //             // ✅ 커피챗 이용 방법 섹션
// //             Text("커피챗 이용 방법",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             SizedBox(height: 10),
// //             buildGuideText("01. 궁금한 커리어의 사람에게 커피챗 제안"),
// //             buildGuideText("02. 결제 후 파트너가 24시간 이내 일정 수락"),
// //             buildGuideText("03. 커피챗이 확정되면 알림 발송"),
// //             buildGuideText("04. 예약시간 30분 전 커피챗 진행 안내"),
// //             buildGuideText("05. 커피챗 모바일 앱으로 1:1 음성 대화"),

// //             Spacer(),

// //             // ✅ 커피챗 제안 버튼
// //             ElevatedButton(
// //               onPressed: () {
// //                 // 커피챗 옵션 선택 화면으로 이동
// //                 showModalBottomSheet(
// //                   context: context,
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius:
// //                         BorderRadius.vertical(top: Radius.circular(20)),
// //                   ),
// //                   builder: (context) => CoffeeChatOptionSheet(),
// //                 );
// //               },
// //               child: Text("커피챗 제안하기",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.blue,
// //                 foregroundColor: Colors.white,
// //                 minimumSize: Size(double.infinity, 50),
// //                 shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(10)),
// //               ),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 커피챗 이용 방법 리스트 스타일
// //   Widget buildGuideText(String text) {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(vertical: 3),
// //       child: Text(text, style: TextStyle(fontSize: 14)),
// //     );
// //   }
// // }
