import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **📌 멘토 프로필 편집 화면의 커스텀 AppBar**
class CCMentorProfileAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  final String? mentorName;
  final VoidCallback? onMorePressed;

  const CCMentorProfileAppBar({
    super.key,
    this.mentorName,
    this.onMorePressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return AppBar(
      backgroundColor: themeRef.whiteColor,
      // themeRef.isDarkMode ? Colors.black : themeRef.primaryColor,
      foregroundColor: themeRef.isDarkMode ? Colors.white : Colors.white,
      elevation: 0,

      leading: IconButton(
        icon: SvgPicture.asset(
          'assets/images/ic_back.svg',
          width: 24,
          height: 24,
        ),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      actions: [
        IconButton(
          icon: SvgPicture.asset(
            'assets/images/ic_more.svg',
            width: 24,
            height: 24,
          ),
          // Icon(
          //   Icons.more_vert,
          //   color: themeRef.blackColor,
          // ),
          onPressed: onMorePressed,
        ),
      ],
    );
  }
}
