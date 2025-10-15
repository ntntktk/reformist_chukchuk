import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **1. 네비게이션 바**

class CCHomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const CCHomeAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider); // 📌 테마 프로바이더

    return AppBar(
      toolbarHeight: 57,
      automaticallyImplyLeading: false, // 뒤로 가기 버튼 숨김
      backgroundColor: themeRef.whiteColor,
      elevation: 0,
      // 1, // 📌 부드러운 그림자 효과
      title: Row(
        children: [
          Image.asset(
            'assets/images/logo_typo_vert.png',
            height: 41,
            width: 46,
          ),
        ],
      ),
      centerTitle: false, // 📌 좌측 정렬 (Reddit 스타일)
      actions: [
        Stack(
          children: [
            IconButton(
              icon: Image.asset(
                'assets/images/ic_notification.png',
                height: 24,
                width: 24,
              ),
              onPressed: () {
                // TODO: 알림 페이지 이동
              },
            ),
            Positioned(
              right: 9,
              top: 9,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.red, // 🔴 빨간색 뱃지
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
