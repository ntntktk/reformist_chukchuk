// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/widget/finder/AIMentorRecommendationList.dart';
// import 'package:lms_app/_chukchuk/widget/finder/CustomMentorAppBar.dart';
// import 'package:lms_app/_chukchuk/widget/finder/MentorSearchResultList.dart';
// import 'package:lms_app/_chukchuk/widget/finder/SearchFilterBar.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:logger/logger.dart';

// /// **📌 멘토 검색 화면**
// class MentorSearchScreen extends ConsumerWidget {
//   const MentorSearchScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final homeState = ref.watch(homeControllerProvider);
//     final themeRef = ref.watch(themeProvider);

//     return Scaffold(
//       appBar: CCMentorSearchAppBar(
//         title: '멘토 찾기',
//         onNotificationTap: () {
//           // Navigator.push(
//           //     context,
//           //     MaterialPageRoute(
//           //         builder: (context) => NotificationScreen()));
//         },
//       ),
//       //  AppBar(title: const Text("멘토 검색")),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // const AIMentorRecommendationList(),
//             SearchFilterBar(
//               onResetFilters: () {
//                 ref.read(homeControllerProvider.notifier).resetFilters();
//               },
//               onFilterApplied: (filters) {
//                 Logger().i("🔍 필터 적용: $filters");

//                 // ✅ `Set<String>`을 `String`으로 변환 (쉼표로 연결)
//                 final convertedFilters = filters.map((key, value) {
//                   return MapEntry(key, value.isNotEmpty ? value.join(",") : "");
//                 });

//                 ref
//                     .read(homeControllerProvider.notifier)
//                     .applyFiltersAndSearch(convertedFilters);
//               },
//               // onFilterApplied: (filters) {
//               //   Logger().i("🔍 필터 적용: $filters");
//               //   ref
//               //       .read(homeControllerProvider.notifier)
//               //       .applyFiltersAndSearch(filters);
//               // },
//             ),
//             SizedBox(
//               height: 16.h,
//             ),
//             Divider(height: 4, thickness: 4, color: themeRef.gray100),
//             homeState.when(
//               data: (homeData) => MentorSearchResultList(
//                 filteredMentors: homeData.filteredMentors,
//                 onResetFilters: () {
//                   ref.read(homeControllerProvider.notifier).resetFilters();
//                 },
//               ),
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (err, stack) => Center(child: Text("❌ 오류 발생: $err")),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
