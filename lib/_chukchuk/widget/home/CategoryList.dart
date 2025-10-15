import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';

class CCCategoryGrid extends StatelessWidget {
  const CCCategoryGrid({super.key});

  final List<Map<String, String>> categories = const [
    {"title": "개발", "icon": "assets/images/ic_category_dev.svg"},
    {"title": "서비스기획", "icon": "assets/images/ic_category_service.svg"},
    {"title": "디자인", "icon": "assets/images/ic_category_design.svg"},
    {"title": "마케팅", "icon": "assets/images/ic_category_marketing.svg"},
    {"title": "AI/데이터", "icon": "assets/images/ic_category_ai.svg"},
    {"title": "인사", "icon": "assets/images/ic_category_hr.svg"},
    {"title": "영업", "icon": "assets/images/ic_category_sales.svg"},
    {"title": "전체보기", "icon": "assets/images/ic_category_all.svg"},
    // {"title": "개발", "icon": "assets/images/ic_hr.png"},
    // {"title": "서비스기획", "icon": "assets/images/ic_strategy.png"},
    // {"title": "디자인", "icon": "assets/images/ic_sales.png"},
    // {"title": "마케팅", "icon": "assets/images/ic_production.png"},
    // {"title": "AI/데이터", "icon": "assets/images/ic_data.png"},
    // {"title": "인사", "icon": "assets/images/ic_marketing.png"},
    // {"title": "영업", "icon": "assets/images/ic_design.png"},
    // // {"title": "서비스", "icon": "assets/images/ic_service.png"},
    // // {"title": "개발", "icon": "assets/images/ic_dev.png"},
    // {"title": "전체보기", "icon": "assets/images/ic_all.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: MasonryGridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(), // 스크롤 방지 (부모 위젯에 맞춤)
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
        ),
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        padding: const EdgeInsets.all(0),
        // gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //   crossAxisCount: 4, // ✅ 4열 그리드
        //   // 5, // ✅ 5열 그리드
        //   childAspectRatio: 1, // 정사각형 비율
        //   crossAxisSpacing: 20,
        //   mainAxisSpacing: 20,
        // ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return _buildCategoryItem(categories[index]);
        },
      ),
    );
  }

  /// **📌 카테고리 아이템**
  Widget _buildCategoryItem(Map<String, String> category) {
    return GestureDetector(
      onTap: () {
        // ✅ 카테고리 클릭 액션 추가 가능
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (category["icon"]!.contains("svg"))
            SvgPicture.asset(
              category["icon"]!, // 아이콘 이미지
              width: 48, // 이미지 크기
              height: 48,
              fit: BoxFit.contain,
            )
          else
            Image.asset(
              category["icon"]!, // 아이콘 이미지
              width: 24, // 이미지 크기
              height: 24,
              fit: BoxFit.contain,
            ),
          const SizedBox(height: 8),
          Text(
            category["title"]!,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}
