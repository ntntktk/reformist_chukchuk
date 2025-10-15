import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 진행중인/지난 커피챗 탭 위젯**
/// **✅ 진행중인/지난 커피챗을 위한 커스텀 `TabBar` 위젯**

class CoffeeChatTabBar extends ConsumerWidget {
  final TabController tabController;
  final void Function(int)? onTabChanged; // ✅ 콜백 추가

  const CoffeeChatTabBar({
    super.key,
    required this.tabController,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);

    return Column(
      children: [
        /// ✅ TabBar에 controller와 onTap 추가
        TabBar(
          controller: tabController,
          onTap: onTabChanged,
          indicatorPadding: EdgeInsets.zero,
          indicatorWeight: 2.h,
          indicatorColor: themeRef.primaryColor,
          indicatorSize: TabBarIndicatorSize.tab,
          labelStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          labelColor: themeRef.primaryColor,
          unselectedLabelColor: Colors.grey[400],
          tabs: const [
            Tab(text: "진행중인 커피챗"),
            Tab(text: "지난 커피챗"),
          ],
        ),

        Container(
          width: double.infinity,
          height: 2.h,
          color: Colors.grey[300],
        ),
      ],
    );
  }
}

// class CoffeeChatTabBar extends ConsumerWidget {
//   // final TabController tabController;

//   const CoffeeChatTabBar({
//     super.key,
//     // required this.tabController,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     return Column(
//       children: [
//         /// **📌 `TabBar` 커스텀**
//         TabBar(
//           // controller: tabController,
//           indicatorPadding: EdgeInsets.zero,
//           indicatorWeight: 2.h,
//           indicatorColor: themeRef.primaryColor,
//           //  Colors.blue,
//           indicatorSize: TabBarIndicatorSize.tab,
//           labelStyle: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w500,
//           ),
//           labelColor: themeRef.primaryColor,
//           //  Colors.blue,
//           unselectedLabelColor: Colors.grey[400],
//           tabs: const [
//             Tab(text: "진행중인 커피챗"),
//             Tab(text: "지난 커피챗"),
//           ],
//         ),

//         /// **📌 하단 회색 기본 선**
//         Container(
//           width: double.infinity,
//           height: 2.h,
//           color: Colors.grey[300],
//         ),
//       ],
//     );
//   }
// }

// class CoffeeChatTabBar extends StatelessWidget {
//   final bool isOngoingTab;
//   final VoidCallback onOngoingSelected;
//   final VoidCallback onPastSelected;

//   const CoffeeChatTabBar({
//     super.key,
//     required this.isOngoingTab,
//     required this.onOngoingSelected,
//     required this.onPastSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// **📌 탭 선택 텍스트**
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _buildTabItem(
//               title: "진행중인 커피챗",
//               isSelected: isOngoingTab,
//               onTap: onOngoingSelected,
//             ),
//             SizedBox(width: 24.w), // 탭 간격 조정
//             _buildTabItem(
//               title: "지난 커피챗",
//               isSelected: !isOngoingTab,
//               onTap: onPastSelected,
//             ),
//           ],
//         ),

//         /// **📌 하단 인디케이터**
//         Padding(
//           padding: EdgeInsets.only(top: 4.h),
//           child: Stack(
//             children: [
//               /// **회색 기본 선**
//               Container(
//                 width: double.infinity,
//                 height: 2.h,
//                 color: Colors.grey[300],
//               ),

//               /// **선택된 탭의 블루 인디케이터**
//               AnimatedAlign(
//                 alignment:
//                     isOngoingTab ? Alignment.centerLeft : Alignment.centerRight,
//                 duration: const Duration(milliseconds: 300),
//                 child: Container(
//                   width: 100.w,
//                   height: 2.h,
//                   color: Colors.blue,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   /// **✅ 개별 탭 아이템**
//   Widget _buildTabItem({
//     required String title,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Text(
//         title,
//         style: TextStyle(
//           fontSize: 16.sp,
//           fontWeight: FontWeight.w500,
//           color: isSelected ? Colors.blue : Colors.grey[400],
//         ),
//       ),
//     );
//   }
// }
