// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/_chukchuk/widget/home/BannerSection.dart';
// import 'package:lms_app/_chukchuk/widget/home/CategoryList.dart';
// import 'package:lms_app/_chukchuk/widget/home/CustomAppBar.dart';
// import 'package:lms_app/_chukchuk/widget/home/HomeChewingChatCarouselBanner.dart';
// import 'package:lms_app/_chukchuk/widget/home/LatestReviewCard.dart';
// import 'package:lms_app/_chukchuk/widget/home/MentorRecommendationList.dart';
// import 'package:lms_app/_chukchuk/widget/home/MentorRequestCTA.dart';
// import 'package:lms_app/_chukchuk/widget/home/PopularMentorList.dart';
// import 'package:lms_app/_chukchuk/widget/home/RequestFormButton.dart';
// import 'package:lms_app/_chukchuk/widget/home/SearchPlaceholderWidget.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class CCMentorHomeScreen extends ConsumerWidget {
//   const CCMentorHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);
//     final themeRef = ref.watch(themeProvider);

//     if (user == null) {
//       return const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(),
//         ),
//       );
//     }
//     final homeState = ref.watch(homeControllerProvider);

//     return homeState.when(
//       data: (homeData) => Scaffold(
//         appBar: CCHomeAppBar(),
//         // CustomAppBar(),
//         backgroundColor: themeRef.isDarkMode ? Colors.black : Colors.white,

//         body: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Divider(),
//               const CCHomeSearchPlaceholderWidget(),
//               SizedBox(height: 22 - 12),

//               CCHomeRequestFormButton(),
//               SizedBox(height: 32 - 12),
//               CategoryGrid(),
//               // CategoryList(),
//               SizedBox(height: 44 - 12 - 12),

//               CCHomeMentorRecommendationList(
//                   mentors: homeData.recommendedMentors),
//               // CCHomeBannerSection(),
//               // LatestReviewCard(reviews: homeData.latestReviews),
//               // CCHomePopularMentorList(mentors: homeData.popularMentors),
//               HomeChewingChatCarouselBanner(),
//               // CCHomeMentorRequestCTA(),
//             ],
//           ),
//         ),
//       ),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (err, stack) => Center(child: Text("❌ 오류 발생: $err")),
//     );
//   }
// }

// // / **9. 하단 네비게이션 바**
// // class CustomBottomNavBar extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return BottomNavigationBar(
// //       backgroundColor: Colors.white,
// //       selectedItemColor: Colors.black,
// //       unselectedItemColor: Colors.grey,
// //       showSelectedLabels: false,
// //       items: const [
// //         BottomNavigationBarItem(icon: Icon(Icons.home), label: "홈"),
// //         BottomNavigationBarItem(icon: Icon(Icons.search), label: "멘토찾기"),
// //         BottomNavigationBarItem(icon: Icon(Icons.chat), label: "커피챗"),
// //         BottomNavigationBarItem(icon: Icon(Icons.person), label: "마이페이지"),
// //       ],
// //     );
// //   }
// // }

// // void main() {
// //   runApp(const MentorApp());
// // }

// // class MentorApp extends StatelessWidget {
// //   const MentorApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: CCMentorHomeScreen(),
// //     );
// //   }
// // }

// // Scaffold(
//     //     appBar: CCHomeAppBar(),
//     //     // bottomNavigationBar: CustomBottomNavBar(),
//     //     body: const SingleChildScrollView(
//     //       child: Column(
//     //         crossAxisAlignment: CrossAxisAlignment.start,
//     //         children: [
//     //           SearchPlaceholderWidget(),
//     //           RequestFormButton(),
//     //           CategoryList(),
//     //           MentorRecommendationList(
//     //             mentors: [],
//     //           ),
//     //           BannerSection(),
//     //           LatestReviewCard(reviews: []),
//     //           PopularMentorList(mentors: []),
//     //           MentorRequestCTA(),
//     //         ],
//     //       ),
//     //     )
//     //     // homeState.when(
//     //     //   data: (homeData) => SingleChildScrollView(
//     //     //     child: Column(
//     //     //       crossAxisAlignment: CrossAxisAlignment.start,
//     //     //       children: [
//     //     //         const SearchPlaceholderWidget(),
//     //     //         RequestFormButton(),
//     //     //         CategoryList(),
//     //     //         MentorRecommendationList(mentors: homeData.recommendedMentors),
//     //     //         BannerSection(),
//     //     //         LatestReviewCard(reviews: homeData.latestReviews),
//     //     //         PopularMentorList(mentors: homeData.popularMentors),
//     //     //         MentorRequestCTA(),
//     //     //       ],
//     //     //     ),
//     //     //   ),
//     //     //   loading: () => const Center(child: CircularProgressIndicator()),
//     //     //   error: (err, stack) => Center(child: Text("❌ 오류 발생: $err")),
//     //     // ),
//     //     );
