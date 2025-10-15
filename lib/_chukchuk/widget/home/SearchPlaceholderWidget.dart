import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/search_page.dart';
import 'package:lms_app/screens/search/search_view.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:nb_utils/nb_utils.dart';

class CCHomeSearchPlaceholderWidget extends ConsumerWidget {
  final double height;
  final double width;

  const CCHomeSearchPlaceholderWidget({
    super.key,
    this.height = 48.0, // 검색창 높이
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      width: width,
      height: height,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), // 📌 둥근 모서리
          color: themeRef.greyBgColor
          //  Colors.grey[200], // 📌 연한 회색 배경
          ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "어떤 멘토와 이야기 하고 싶나요?", // 플레이스홀더 텍스트
            style: TextStyle(
              color: themeRef.greyColor,
              //  Colors.grey, // 연한 회색 텍스트
              fontSize: 16,
            ),
          ),
          Icon(
            Icons.search,
            color: themeRef.iconColor,
            //  Colors.grey, // 돋보기 아이콘 색상
            size: 24,
          ),
        ],
      ),
    ).onTap(
      () {
        NextScreen.iOS(context, SearchScreen()); // 검색 화면으로 이동
      },
    );
  }
}
