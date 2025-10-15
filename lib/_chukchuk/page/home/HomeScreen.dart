// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/v0/ExpertRegistrationScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_chukchuk/widget/CCAppBar.dart';
// import 'package:lms_app/_chukchuk/widget/CCRecentActivityWidget.dart';
// import 'package:lms_app/_chukchuk/widget/CCRecommendationSection.dart';
// import 'package:lms_app/_chukchuk/widget/CCSearchAndFilterWidget.dart';
// import 'package:lms_app/_chukchuk/widget/CategoryShortcutsWidget.dart';
// import 'package:lms_app/_chukchuk/widget/EventBannerWidget.dart';
// import 'package:logger/logger.dart';

// class CCHomeScreen extends ConsumerWidget {
//   const CCHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final authState = ref.watch(authControllerProvider);

//     return authState.when(
//       data: (user) {
//         if (user == null) {
//           return const Center(child: Text("로그인이 필요합니다."));
//         }
//         Logger().d("User: ${user.toJson()}");

//         return Scaffold(
//           appBar: CCAppBar(user: user), // 🔹 사용자 맞춤 인사 메시지
//           floatingActionButton: FloatingActionButton(
//             onPressed: () {
//               // Navigator.push(
//               //   context,
//               //   MaterialPageRoute(
//               //       builder: (context) => ExpertRegistrationScreen(
//               //             userId: user.id,
//               //           )),
//               // );
//             },
//             child: Icon(Icons.add),
//           ),
//           body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 CCSearchAndFilterWidget(), // 🔹 검색창 & 필터 버튼
//                 CCCategoryShortcutsWidget(), // 🔹 카테고리 바로가기 버튼
//                 // CCRecommendationSection(
//                 //   userId: user.id,
//                 // ), // 🔹 맞춤 추천
//                 CCRecentActivityWidget(), // 🔹 최근 활동
//                 CCEventBannerWidget(), // 🔹 공지사항 및 이벤트 배너
//               ],
//             ),
//           ),
//           // bottomNavigationBar: const BottomNavigationWidget(), // 🔹 하단 네비게이션 바
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text("Error: $error")),
//     );
//   }
// }
