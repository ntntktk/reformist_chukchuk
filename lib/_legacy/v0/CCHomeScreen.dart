// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/auth_controller.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/PostItem.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/RequestsSection.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/WeeklyChallengeCard.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:logger/logger.dart';
// // import '../themes/theme_provider.dart';
// // import '../widgets/weekly_challenge_card.dart';
// // import '../widgets/requests_section.dart';
// // import '../widgets/post_item.dart';
// // import '../widgets/bottom_nav_bar.dart';

// /// **🚀 HomeScreen - 다크모드 적용**
// class CCHomeScreen extends ConsumerWidget {
//   const CCHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeState = ref.watch(themeProvider);
//     final authState = ref.watch(authControllerProvider);

//     return authState.when(
//       data: (user) {
//         if (user == null) {
//           return const Center(child: Text("로그인이 필요합니다."));
//         }
//         Logger().d("User: ${user.toJson()}");
//         return Scaffold(
//           appBar: _buildAppBar(context, ref), // ✅ AppBar
//           body: _buildBody(), // ✅ Body
//           // bottomNavigationBar: const BottomNavBar(), // ✅ Bottom Navigation
//           backgroundColor: themeState.isDarkMode ? Colors.black : Colors.white,
//         );
//       },
//       loading: () => Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text("Error: $error")),
//     );
//   }

//   /// **📌 AppBar (다크모드 토글 버튼 추가)**
//   AppBar _buildAppBar(BuildContext context, WidgetRef ref) {
//     final themeState = ref.watch(themeProvider);

//     return AppBar(
//       backgroundColor:
//           themeState.isDarkMode ? Colors.black : Colors.blue.shade300,
//       elevation: 0,
//       title: Text(
//         "CHUKCHUK",
//         // "CELPING",
//         style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: themeState.isDarkMode ? Colors.white : Colors.black),
//       ),
//       actions: [
//         IconButton(
//           icon: Icon(Icons.brightness_6,
//               color: themeState.isDarkMode ? Colors.white : Colors.black),
//           onPressed: () => ref
//               .read(themeProvider.notifier)
//               .changeTheme(!themeState.isDarkMode),
//         ),
//         IconButton(
//           icon: const Icon(Icons.notifications, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.menu, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   /// **📌 Body**
//   Widget _buildBody() {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const WeeklyChallengeCard(), // ✅ 위클리 챌린지
//           const SizedBox(height: 16),
//           RequestsSection(), // ✅ 요청 섹션
//           const SizedBox(height: 16),
//           _buildPostList(), // ✅ 게시글 리스트
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }

//   /// **📌 게시글 목록**
//   Widget _buildPostList() {
//     return Column(
//       children: const [
//         PostItem(
//           title: "어르신, 잘 지내고 계시죠? 🧑‍🦳",
//           subtitle: "입춘이지만 눈이 내리고 날은 더 추워지는...",
//           views: 94,
//           comments: 5,
//         ),
//         PostItem(
//           title: "알려드려요 이럴 땐 이렇게! 🛠️",
//           subtitle: "약 10년된 아파트로, 작년 이맘때쯤 입주하...",
//           views: 22,
//           comments: 3,
//         ),
//         PostItem(
//           title: "5분 소통, 이야기 하고 싶어요 💬",
//           subtitle: "주제 상관 없지만, 여행, 학업 등이면 좋을...",
//           views: 98,
//           comments: 10,
//         ),
//       ],
//     );
//   }
// }
