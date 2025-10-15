import 'package:flutter/material.dart';

/// **📌 앱 로고 리스트 위젯**
class CCAppCategoryList extends StatelessWidget {
  const CCAppCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          AppLogoItem(
            path: 'assets/images/ic_cat_matching.png',
            // icon: Icons.thumb_up_alt,
            label: '멘토 매칭',
            backgroundColor: Color(0xFFE5E9FF),
            iconColor: Color(0xFF5B70D9),
          ),
          AppLogoItem(
            path: 'assets/images/ic_cat_search.png',
            // icon: Icons.search,
            label: '멘토 찾기',
            backgroundColor: Color(0xFFEAEFFF),
            iconColor: Color(0xFF3F51B5),
          ),
          AppLogoItem(
            path: 'assets/images/ic_cat_rank.png',
            // icon: Icons.circle, // 커스텀 아이콘이 필요한 경우 대체 필요
            label: '네카라쿠배',
            backgroundColor: Color(0xFFE5E9FF),
            iconColor: Color(0xFF5B70D9),
          ),
          AppLogoItem(
            path: 'assets/images/ic_cat_ai.png',
            // icon: Icons.apartment,
            label: 'AI 기업',
            backgroundColor: Color(0xFFF1F3F4),
            iconColor: Color(0xFF666666),
          ),
          AppLogoItem(
            path: 'assets/images/ic_cat_hot.png',
            // icon: Icons.lightbulb_outline,
            label: '핫스타트업',
            backgroundColor: Color(0xFFE7E9FC),
            iconColor: Color(0xFF6B6ECF),
          ),
        ],
      ),
    );
  }
}

/// **📌 개별 앱 로고 아이템 위젯**
class AppLogoItem extends StatelessWidget {
  final String path;
  final String label;
  final Color backgroundColor;
  final Color iconColor;

  const AppLogoItem({
    super.key,
    required this.path,
    required this.label,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor,
          ),
          child: Image.asset(
            path,
            fit: BoxFit.cover,
          ),
          // Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
      ],
    );
  }
}
