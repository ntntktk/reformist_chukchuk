import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **📌 멘토 프로필 탭 (프로필 / 리뷰)**
class MentorProfileTabs extends ConsumerWidget {
  final int selectedIndex; // 🔹 현재 선택된 탭 인덱스
  final Function(int) onTabSelected; // 🔹 탭 선택 콜백
  final int reviewCount; // 🔹 리뷰 개수

  const MentorProfileTabs({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.reviewCount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);

    return Column(
      children: [
        /// **🔹 TabBar**
        TabBar(
          isScrollable: true,
          indicatorColor: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
          indicatorWeight: 2.0,
          labelStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
          ),
          labelColor: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
          unselectedLabelColor: Colors.grey,

          /// **✅ 탭 변경 시 `onTabSelected` 콜백 호출**
          onTap: (index) => onTabSelected(index),

          tabs: [
            const Tab(text: "프로필"),
            Tab(text: "리뷰 ($reviewCount)"),
          ],
        ),
      ],
    );
  }
}

// class MentorProfileTabs extends ConsumerWidget {
//   // final TabController tabController;
//   final int reviewCount;

//   const MentorProfileTabs({
//     super.key,
//     // required this.tabController,
//     required this.reviewCount,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Column(
//       children: [
//         /// **🔹 TabBar**
//         TabBar(
//           tabAlignment: TabAlignment.start,
//           isScrollable: true,
//           // controller: tabController,
//           indicatorColor: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
//           //  Colors.black, // 선택된 탭 인디케이터 색상
//           indicatorWeight: 2.0, // 인디케이터 두께
//           labelStyle: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
//             //  Colors.black,
//           ),
//           // unselectedLabelStyle: const TextStyle(
//           //   fontSize: 16,
//           //   fontWeight: FontWeight.normal,
//           //   color: Colors.grey,
//           // ),
//           labelColor: themeRef.isDarkMode ? Colors.white : themeRef.gray500,
//           //  Colors.black, // 선택된 탭 텍스트 색상
//           unselectedLabelColor: Colors.grey, // 선택되지 않은 탭 텍스트 색상
//           tabs: [
//             const Tab(text: "프로필"),
//             Tab(text: "리뷰 ($reviewCount)"),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class MentorProfileTabs extends StatefulWidget {
//   final int selectedIndex;
//   final Function(int) onTabSelected; // 🔹 탭 선택 콜백

//   const MentorProfileTabs({
//     super.key,
//     required this.selectedIndex,
//     required this.onTabSelected,
//   });

//   @override
//   _MentorProfileTabsState createState() => _MentorProfileTabsState();
// }

// class _MentorProfileTabsState extends State<MentorProfileTabs> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// 🔹 탭 선택 영역
//         Row(
//           // mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _buildTabItem(0, "프로필"),
//             _buildTabItem(1, "리뷰"),
//           ],
//         ),
//         const Divider(height: 1, thickness: 1), // 🔹 구분선
//       ],
//     );
//   }

//   /// **📌 탭 아이템 위젯**
//   Widget _buildTabItem(int index, String title) {
//     final bool isSelected = widget.selectedIndex == index;
//     return GestureDetector(
//       onTap: () {
//         widget.onTabSelected(index); // 🔹 탭 선택 시 콜백 호출
//       },
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               color: isSelected ? Colors.black : Colors.grey,
//             ),
//           ),
//           const SizedBox(height: 4),
//           if (isSelected)
//             Container(
//               width: 50,
//               height: 2,
//               color: Colors.black, // 선택된 탭의 밑줄
//             ),
//         ],
//       ),
//     );
//   }
// }
