// import 'package:flutter/material.dart';

// class CCCategoryGrid extends StatelessWidget {
//   const CCCategoryGrid({super.key});

//   final List<Map<String, String>> categories = const [
//     {"title": "개발", "icon": "assets/images/ic_hr.png"},
//     {"title": "서비스기획", "icon": "assets/images/ic_strategy.png"},
//     {"title": "디자인", "icon": "assets/images/ic_sales.png"},
//     {"title": "마케팅", "icon": "assets/images/ic_production.png"},
//     {"title": "AI/데이터", "icon": "assets/images/ic_data.png"},
//     {"title": "인사", "icon": "assets/images/ic_marketing.png"},
//     {"title": "영업", "icon": "assets/images/ic_design.png"},
//     // {"title": "서비스", "icon": "assets/images/ic_service.png"},
//     // {"title": "개발", "icon": "assets/images/ic_dev.png"},
//     {"title": "전체보기", "icon": "assets/images/ic_all.png"},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(), // 스크롤 방지 (부모 위젯에 맞춤)
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 4, // ✅ 4열 그리드
//           // 5, // ✅ 5열 그리드
//           childAspectRatio: 1, // 정사각형 비율
//           crossAxisSpacing: 20,
//           mainAxisSpacing: 20,
//         ),
//         itemCount: categories.length,
//         itemBuilder: (context, index) {
//           return _buildCategoryItem(categories[index]);
//         },
//       ),
//     );
//   }

//   /// **📌 카테고리 아이템**
//   Widget _buildCategoryItem(Map<String, String> category) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ 카테고리 클릭 액션 추가 가능
//       },
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             category["icon"]!, // 아이콘 이미지
//             width: 24, // 이미지 크기
//             height: 24,
//             fit: BoxFit.contain,
//           ),
//           const SizedBox(height: 8),
//           Text(
//             category["title"]!,
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: Colors.grey[700],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 Reddit 스타일 카테고리 리스트 (2줄 그리드, 가로 스크롤)**
// // class CategoryList extends StatelessWidget {
// //   const CategoryList({super.key});

// //   final List<Map<String, dynamic>> categories = const [
// //     {"title": "디자인", "icon": Icons.brush},
// //     {"title": "개발", "icon": Icons.code},
// //     {"title": "마케팅", "icon": Icons.trending_up},
// //     {"title": "데이터", "icon": Icons.bar_chart},
// //     {"title": "기획", "icon": Icons.lightbulb},
// //     {"title": "금융", "icon": Icons.attach_money},
// //     {"title": "헬스케어", "icon": Icons.health_and_safety},
// //     {"title": "교육", "icon": Icons.school},
// //     {"title": "음악", "icon": Icons.music_note},
// //     {"title": "게임", "icon": Icons.videogame_asset},
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return SizedBox(
// //       height: 180, // 2줄 그리드 높이 조정
// //       child: SizedBox(
// //         // width: 700, // 전체 그리드 너비 조정 (스크롤 고려)
// //         child: GridView.count(
// //           scrollDirection: Axis.horizontal,
// //           crossAxisCount: 2, // 📌 2줄 배치
// //           childAspectRatio: 1, // 정사각형 비율
// //           mainAxisSpacing: 10,
// //           crossAxisSpacing: 10,
// //           shrinkWrap: true,
// //           // physics: const NeverScrollableScrollPhysics(), // 내부 스크롤 방지
// //           children: categories
// //               .map((category) => _buildCategoryCard(category))
// //               .toList(),
// //         ),
// //       ),
// //     );
// //   }

// //   /// **📌 카테고리 카드**
// //   Widget _buildCategoryCard(Map<String, dynamic> category) {
// //     return Card(
// //       elevation: 3,
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //       child: InkWell(
// //         onTap: () {
// //           // ✅ 카테고리 선택 시 액션 추가 가능
// //         },
// //         borderRadius: BorderRadius.circular(12),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Icon(category["icon"], size: 30, color: Colors.blueAccent),
// //             const SizedBox(height: 8),
// //             Text(
// //               category["title"],
// //               style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class CategoryList extends StatelessWidget {
// //   const CategoryList({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return SizedBox(
// //       height: 100,
// //       child: ListView.builder(
// //         scrollDirection: Axis.horizontal,
// //         itemCount: 6,
// //         itemBuilder: (context, index) {
// //           return Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 8.0),
// //             child: Column(
// //               children: [
// //                 Container(
// //                   width: 70,
// //                   height: 70,
// //                   color: Colors.grey[300],
// //                 ),
// //                 const SizedBox(height: 5),
// //                 const Text("디자인"),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
