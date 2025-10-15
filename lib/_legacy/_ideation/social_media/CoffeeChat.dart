import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '';

// void main() {
//   runApp(CoffeeChatApp());
// }
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class CoffeeChatScreen extends StatelessWidget {
  const CoffeeChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: 0,
        ),
        body: buildBody(),
      ),
    );
  }
}

// 전체 바디 구성
Widget buildBody() {
  return SingleChildScrollView(
    child: Column(
      children: [
        buildSearchBar(),
        buildTabBar(),
        buildCategoryGrid(),
        buildCategorySection(),
        buildPartnerRecommendations(),
      ],
    ),
  );
}

// 검색 바
Widget buildSearchBar() {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    color: Colors.deepPurpleAccent,
    child: Column(
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: "회사, 직무, 학교를 검색하기",
            hintStyle: TextStyle(color: Colors.white70),
            prefixIcon: Icon(Icons.search, color: Colors.white),
            filled: true,
            fillColor: Colors.white.withOpacity(0.2),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    ),
  );
}

// 탭 바
Widget buildTabBar() {
  return TabBar(
    labelColor: Colors.purple,
    unselectedLabelColor: Colors.grey,
    indicatorColor: Colors.purple,
    tabs: [
      Tab(text: "추천"),
      Tab(text: "프로페셔널 리뷰"),
      Tab(text: "채용"),
      Tab(text: "이벤트"),
    ],
  );
}

// 카테고리 그리드
Widget buildCategoryGrid() {
  final List<Map<String, String>> categories = [
    {
      'icon':
          "https://tse1.mm.bing.net/th?id=OIP.qi-yJO7vvlf0DGQ3zU_6-wHaEc&w=284&h=284&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/2/2e/Naver_Logotype.svg',
      'name': '네이버'
    },
    {
      'icon':
          "https://tse4.mm.bing.net/th?id=OIP.RV9nZlyskl5yXxJwhDgiIQHaED&w=259&h=259&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/2/24/Samsung_Logo.svg',
      'name': '삼성'
    },
    {
      'icon':
          "https://live.lge.co.kr/wp-content/uploads/2023/08/cropped-siteicon.png",
      // "https://tse4.mm.bing.net/th?id=OIP.xnCmeIubOmmCx9j5jcAd4QHaEK&w=266&h=266&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/5/5c/LG_logo_%282015%29.svg',
      'name': 'LG'
    },
    {
      'icon':
          "https://tse2.mm.bing.net/th?id=OIP.eRyJzwroH31TFNItq4XkTgHaEK&w=266&h=266&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/4/4c/Hyundai_logo.svg',
      'name': '현대'
    },
    {
      'icon':
          "https://tse3.mm.bing.net/th?id=OIP.kRzkg1pMZA5FB9f4kZ10JQHaE7&w=315&h=315&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/8/8e/Kakao_logo.svg',
      'name': '카카오'
    },
    {
      'icon':
          "https://tse4.mm.bing.net/th?id=OIP.YcbOaIE_coGCoqUlBJ_diwHaFK&w=330&h=330&c=7",
      // 'icon': 'https://upload.wikimedia.org/wikipedia/commons/8/8d/SK_logo.svg',
      'name': 'SK'
    },
    {
      'icon':
          "https://tse3.mm.bing.net/th?id=OIP.iIe6BzMH3JhOhNA9yV3H3wHaC8&w=188&h=188&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/4/41/LINE_Corporation_logo.svg',
      'name': '라인'
    },
    {
      'icon':
          "https://tse3.mm.bing.net/th?id=OIP.2HAyBNVVfzlIfejhs4wNdAHaEK&w=266&h=266&c=7",
      // 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Coupang_logo.svg',
      'name': '쿠팡'
    },
  ];

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: MasonryGridView.count(
      crossAxisCount: 4,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 4,
      //   mainAxisSpacing: 20,
      //   crossAxisSpacing: 20,
      // ),
      // SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 4,
      //   mainAxisSpacing: 20,
      //   crossAxisSpacing: 20,
      // ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: NetworkImage(categories[index]['icon']!),
            ),
            SizedBox(height: 8),
            Text(
              categories[index]['name']!,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    ),
  );
}

// 섹션을 구성하는 위젯 함수
Widget buildCategorySection() {
  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.campaign, 'label': '마케팅'},
    {'icon': Icons.bar_chart, 'label': '서비스기획'},
    {'icon': Icons.brush, 'label': '디자인'},
    {'icon': Icons.code, 'label': '개발'},
    {'icon': Icons.analytics, 'label': '데이터'},
    {'icon': Icons.business_center, 'label': '영업'},
    {'icon': Icons.pie_chart, 'label': '전략기획'},
    {'icon': Icons.person, 'label': '인사'},
    {'icon': Icons.account_balance, 'label': '금융컨설팅'},
    {'icon': Icons.check_circle, 'label': '전체'},
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    child: MasonryGridView.count(
      crossAxisCount: 5,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      // GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 5, // 5개씩 정렬
      //   mainAxisSpacing: 20,
      //   crossAxisSpacing: 20,
      // ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                categories[index]['icon'],
                color: Colors.blueAccent,
                size: 32,
              ),
            ),
            SizedBox(height: 8),
            Text(
              categories[index]['label'],
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        );
      },
    ),
  );
}

// 추천 파트너 섹션
Widget buildPartnerRecommendations() {
  final List<Map<String, String>> partners = [
    {
      'image':
          "https://tse3.mm.bing.net/th?id=OIP.yD31zsWpZQxQPkgKNxCQZgHaGq&w=426&h=426&c=7",
      //  'https://via.placeholder.com/150',
      'name': '내커리어캐치',
    },
    {
      'image':
          "https://tse4.mm.bing.net/th?id=OIP.i439ZGccl6VjSqdDmW3sLwHaD_&w=255&h=255&c=7",
      //  'https://via.placeholder.com/150',
      'name': '러닝솔루션',
    },
    {
      'image':
          "https://tse4.mm.bing.net/th?id=OIP.B6rPpTrJ06Kz7EDVC3fcFwHaE8&w=316&h=316&c=7",
      //  'https://via.placeholder.com/150',
      'name': '커리어잡',
    },
    {
      'image':
          "https://tse1.mm.bing.net/th?id=OIP.U75I5wpymofgXTnj7MY-hgHaGk&w=420&h=420&c=7",
      //  'https://via.placeholder.com/150',
      'name': '잡서치',
    },
  ];

  return Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "전문가와 함께하는 커피챗",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: partners.map((partner) {
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        partner['image']!,
                        height: 100,
                        fit: BoxFit.contain,
                        // BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        partner['name']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    ),
  );
}

// class CoffeeChatScreen extends StatelessWidget {
//   const CoffeeChatScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 4,
//       child: Scaffold(
//         // appBar: AppBar(
//         //   title: Text("커피챗"),
//         //   backgroundColor: Colors.purple,
//         // ),
//         body: buildBody(),
//       ),
//     );
//   }
// }

// // 전체 바디 구성
// Widget buildBody() {
//   return ListView(
//     children: [
//       buildHeader(),
//       buildSearchBar(),
//       buildTabBar(),
//       buildCategoryGrid(),
//       buildPartnerRecommendations(),
//     ],
//   );
// }

// // 헤더 섹션
// Widget buildHeader() {
//   return Container(
//     padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//         colors: [Colors.purple, Colors.deepPurpleAccent],
//       ),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "새로운 커리어 경험의 연결, 커피챗",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(
//           "APP OF THE DAY 🌟",
//           style: TextStyle(
//             color: Colors.white70,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     ),
//   );
// }

// // 검색 바
// Widget buildSearchBar() {
//   return Padding(
//     padding: EdgeInsets.all(16),
//     child: TextField(
//       decoration: InputDecoration(
//         hintText: "회사, 직무, 학교 검색하기...",
//         prefixIcon: Icon(Icons.search, color: Colors.grey),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     ),
//   );
// }

// // 탭 바
// Widget buildTabBar() {
//   return TabBar(
//     labelColor: Colors.purple,
//     unselectedLabelColor: Colors.grey,
//     indicatorColor: Colors.purple,
//     tabs: [
//       Tab(text: "추천"),
//       Tab(text: "프로페셔널 리뷰"),
//       Tab(text: "채용"),
//       Tab(text: "이벤트"),
//     ],
//   );
// }

// // 카테고리 그리드 (네트워크 이미지)
// Widget buildCategoryGrid() {
//   final List<Map<String, String>> categories = [
    // {
    //   'icon':
    //       "https://tse1.mm.bing.net/th?id=OIP.qi-yJO7vvlf0DGQ3zU_6-wHaEc&w=284&h=284&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/2/2e/Naver_Logotype.svg',
    //   'name': '네이버'
    // },
    // {
    //   'icon':
    //       "https://tse4.mm.bing.net/th?id=OIP.RV9nZlyskl5yXxJwhDgiIQHaED&w=259&h=259&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/2/24/Samsung_Logo.svg',
    //   'name': '삼성'
    // },
    // {
    //   'icon':
    //       "https://tse4.mm.bing.net/th?id=OIP.xnCmeIubOmmCx9j5jcAd4QHaEK&w=266&h=266&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/5/5c/LG_logo_%282015%29.svg',
    //   'name': 'LG'
    // },
    // {
    //   'icon':
    //       "https://tse2.mm.bing.net/th?id=OIP.eRyJzwroH31TFNItq4XkTgHaEK&w=266&h=266&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/4/4c/Hyundai_logo.svg',
    //   'name': '현대'
    // },
    // {
    //   'icon':
    //       "https://tse3.mm.bing.net/th?id=OIP.kRzkg1pMZA5FB9f4kZ10JQHaE7&w=315&h=315&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/8/8e/Kakao_logo.svg',
    //   'name': '카카오'
    // },
    // {
    //   'icon':
    //       "https://tse4.mm.bing.net/th?id=OIP.YcbOaIE_coGCoqUlBJ_diwHaFK&w=330&h=330&c=7",
    //   // 'icon': 'https://upload.wikimedia.org/wikipedia/commons/8/8d/SK_logo.svg',
    //   'name': 'SK'
    // },
    // {
    //   'icon':
    //       "https://tse3.mm.bing.net/th?id=OIP.iIe6BzMH3JhOhNA9yV3H3wHaC8&w=188&h=188&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/4/41/LINE_Corporation_logo.svg',
    //   'name': '라인'
    // },
    // {
    //   'icon':
    //       "https://tse3.mm.bing.net/th?id=OIP.2HAyBNVVfzlIfejhs4wNdAHaEK&w=266&h=266&c=7",
    //   // 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Coupang_logo.svg',
    //   'name': '쿠팡'
    // },
//   ];

//   //  [
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '네이버'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '삼성'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': 'LG'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '현대'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '카카오'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': 'SK'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '라인'},
//   //   {'icon': 'https://via.placeholder.com/150', 'name': '쿠팡'},
//   // ];

//   return Padding(
//     padding: EdgeInsets.all(16),
//     child: MasonryGridView.count(
//       crossAxisCount: 4,
//       // 2, // 컬럼 수
//       mainAxisSpacing: 16,
//       crossAxisSpacing: 16,
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       itemCount: categories.length,
//       itemBuilder: (context, index) {
//         return Column(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: AspectRatio(
//                 aspectRatio: 1,
//                 child: Image.network(
//                   categories[index]['icon']!,
//                   height: 100,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               categories[index]['name']!,
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         );
//       },
//     ),

//     // GridView.builder(
//     //   shrinkWrap: true,
//     //   physics: NeverScrollableScrollPhysics(),
//     //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//     //     crossAxisCount: 4,
//     //     mainAxisSpacing: 16,
//     //     crossAxisSpacing: 16,
//     //   ),
//     //   itemCount: categories.length,
//     //   itemBuilder: (context, index) {
//     //     return Column(
//     //       children: [
//     //         CircleAvatar(
//     //           radius: 28,
//     //           backgroundImage: NetworkImage(categories[index]['icon']!),
//     //         ),
//     //         SizedBox(height: 8),
//     //         Text(
//     //           categories[index]['name']!,
//     //           style: TextStyle(fontSize: 12),
//     //           textAlign: TextAlign.center,
//     //         ),
//     //       ],
//     //     );
//     //   },
//     // ),
//   );
// }

// // 추천 파트너 섹션 (네트워크 이미지)
// Widget buildPartnerRecommendations() {
//   final List<Map<String, String>> partners = [
//     {
//       'image':
//           "https://tse3.mm.bing.net/th?id=OIP.yD31zsWpZQxQPkgKNxCQZgHaGq&w=426&h=426&c=7",
//       // 'https://via.placeholder.com/150',
//       'name': '내커리어캐치',
//     },
//     {
//       'image':
//           "https://tse4.mm.bing.net/th?id=OIP.i439ZGccl6VjSqdDmW3sLwHaD_&w=255&h=255&c=7",
//       // 'https://via.placeholder.com/150',
//       'name': '러닝솔루션',
//     },
//     {
//       'image':
//           "https://tse4.mm.bing.net/th?id=OIP.B6rPpTrJ06Kz7EDVC3fcFwHaE8&w=316&h=316&c=7",
//       // 'https://via.placeholder.com/150',
//       'name': '커리어잡',
//     },
//     {
//       'image':
//           "https://tse1.mm.bing.net/th?id=OIP.U75I5wpymofgXTnj7MY-hgHaGk&w=420&h=420&c=7",
//       // 'https://via.placeholder.com/150',
//       'name': '잡서치',
//     },
//   ];

//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: Text(
//           "추천 파트너",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//       ),
//       SizedBox(height: 16),
//       SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: partners.map((partner) {
//             return Container(
//               width: 150,
//               margin: EdgeInsets.only(left: 16),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade300,
//                     blurRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Image.network(partner['image']!, height: 80),
//                   Padding(
//                     padding: EdgeInsets.all(8),
//                     child: Text(
//                       partner['name']!,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     ],
//   );
// }

// class CoffeeChatScreen extends StatelessWidget {
//   const CoffeeChatScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 4,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text("커피챗"),
//           backgroundColor: Colors.purple,
//         ),
//         body: buildBody(),
//       ),
//     );
//   }
// }

// // Main body builder
// Widget buildBody() {
//   return ListView(
//     children: [
//       buildHeader(),
//       buildSearchBar(),
//       buildTabBar(),
//       buildCategoryGrid(),
//       buildPartnerRecommendations(),
//     ],
//   );
// }

// // Header Section
// Widget buildHeader() {
//   return Container(
//     padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//         colors: [Colors.purple, Colors.deepPurpleAccent],
//       ),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "새로운 커리어 경험의 연결, 커피챗",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(
//           "APP OF THE DAY 🌟",
//           style: TextStyle(
//             color: Colors.white70,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     ),
//   );
// }

// // Search Bar
// Widget buildSearchBar() {
//   return Padding(
//     padding: EdgeInsets.all(16),
//     child: TextField(
//       decoration: InputDecoration(
//         hintText: "회사, 직무, 학교 검색하기...",
//         prefixIcon: Icon(Icons.search, color: Colors.grey),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     ),
//   );
// }

// // Tab Bar Section
// Widget buildTabBar() {
//   return TabBar(
//     labelColor: Colors.purple,
//     unselectedLabelColor: Colors.grey,
//     indicatorColor: Colors.purple,
//     tabs: [
//       Tab(text: "추천"),
//       Tab(text: "프로페셔널 리뷰"),
//       Tab(text: "채용"),
//       Tab(text: "이벤트"),
//     ],
//   );
// }

// // Category Grid
// Widget buildCategoryGrid() {
//   final categories = [
//     {'icon': 'assets/naver.png', 'name': '네이버'},
//     {'icon': 'assets/samsung.png', 'name': '삼성'},
//     {'icon': 'assets/lg.png', 'name': 'LG'},
//     {'icon': 'assets/hyundai.png', 'name': '현대'},
//   ];

//   return Padding(
//     padding: EdgeInsets.all(16),
//     child: GridView.builder(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 4,
//         mainAxisSpacing: 16,
//         crossAxisSpacing: 16,
//       ),
//       itemCount: categories.length,
//       itemBuilder: (context, index) {
//         return Column(
//           children: [
//             CircleAvatar(
//               radius: 28,
//               backgroundImage: AssetImage(categories[index]['icon']!),
//             ),
//             SizedBox(height: 8),
//             Text(
//               categories[index]['name']!,
//               style: TextStyle(fontSize: 12),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         );
//       },
//     ),
//   );
// }

// // Partner Recommendations
// Widget buildPartnerRecommendations() {
//   final partners = [
//     {'image': 'assets/partner1.png', 'name': '내커리어캐치'},
//     {'image': 'assets/partner2.png', 'name': '러닝솔루션'},
//   ];

//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: Text(
//           "추천 파트너",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//       ),
//       SizedBox(height: 16),
//       SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: partners.map((partner) {
//             return Container(
//               width: 150,
//               margin: EdgeInsets.only(left: 16),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade300,
//                     blurRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Image.asset(partner['image']!, height: 80),
//                   Padding(
//                     padding: EdgeInsets.all(8),
//                     child: Text(
//                       partner['name']!,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     ],
//   );
// }
