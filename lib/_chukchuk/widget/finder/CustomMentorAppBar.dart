import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:logger/logger.dart';

/// **📌 멘토 찾기 페이지에서 사용되는 커스텀 AppBar**
class CCMentorSearchAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onNotificationTap;

  const CCMentorSearchAppBar({
    super.key,
    required this.title,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      toolbarHeight: 90,
      title: Text(
        title,
        style: pretendardTextTheme.headlineSmall?.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
        // const TextStyle(
        //   fontSize: 22,
        //   fontWeight: FontWeight.bold,
        //   color: Colors.black,
        // ),
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: Stack(
            children: [
              Image.asset(
                'assets/images/ic_notification.png',
                height: 24,
                width: 24,
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          onPressed: () {
            Logger().i("🔔 알림 버튼 클릭");
            if (onNotificationTap != null) {
              onNotificationTap!();
            }
          },
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: _buildSearchBar(),
        ),
      ),
    );
  }

  /// **📌 검색창 UI**
  Widget _buildSearchBar() {
    return Container(
      // height: 48.h,
      // margin: const EdgeInsets.symmetric(horizontal: 16),
      // padding: const EdgeInsets.symmetric(horizontal: 16),
      // decoration: BoxDecoration(
      //   color: const Color(0xFFF2F3F5),
      //   borderRadius: BorderRadius.circular(12),
      // ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                filled: true,
                fillColor: const Color(0xFFF2F3F5),
                suffixIcon:
                    // SizedBox(
                    //   height: 24,
                    //   width: 24,
                    //   child: Image.asset(
                    //     'assets/images/ic_search.png',
                    //     // height: 12,
                    //     // width: 12,
                    //     color: Colors.grey,
                    //   ),
                    // ),
                    const Icon(Icons.search, color: Colors.grey),
                hintText: 'IT 기업 PM 직무가 궁금하신가요?',
                // ✅ 아래 두 줄 모두 필수
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(12),
                ),
                hintStyle: pretendardTextTheme.labelSmall?.copyWith(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
                // TextStyle(color: Colors.grey[500], fontSize: 14),
              ),
            ),
          ),
          // const Icon(Icons.search, color: Colors.grey),
        ],
      ),
    );
    // Container(
    //   height: 45,
    //   decoration: BoxDecoration(
    //     color: Colors.grey[200],
    //     borderRadius: BorderRadius.circular(10),
    //   ),
    //   child: const TextField(
    //     decoration: InputDecoration(
    //       hintText: "IT 기업 PM 직무가 궁금하신가요?",
    //       hintStyle: TextStyle(color: Colors.grey),
    //       border: InputBorder.none,
    //       prefixIcon: Icon(Icons.search, color: Colors.grey),
    //       contentPadding: EdgeInsets.symmetric(vertical: 10),
    //     ),
    //   ),
    // );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90 + 50);
}
