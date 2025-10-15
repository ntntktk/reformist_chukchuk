// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:lms_app/_legacy/_ideation/coffeechat/data/provider/question_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/ExpertProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/dummy_data.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/QuestionModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ReviewModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/provider/question_provider.dart';
// import 'package:lms_app/_legacy/_ideation/ui/service/expert.dart';
// // import '../provider/question_provider.dart';
// // import '../model/QuestionModel.dart';
// // import '../service/expert_service.dart';
// // import '../model/ExpertModel.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/dummy_data.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/QuestionModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ReviewModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/provider/question_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:nb_utils/nb_utils.dart';

// const thriveBlue = Color(0xFF3B82F6);

// final questionProvider = FutureProvider<List<QuestionModel>>((ref) async {
//   return await getQuestions();
// });

// final expertProvider = FutureProvider<List<ExpertModel>>((ref) async {
//   return await getExperts();
// });

// final reviewProvider = FutureProvider<List<ReviewModel>>((ref) async {
//   return await getReviews();
// });

// Future<List<QuestionModel>> getQuestions() async {
//   QuerySnapshot snapshot =
//       await FirebaseFirestore.instance.collection('questions').get();

//   if (snapshot.docs.isEmpty) {
//     return dummyQuestions.map((q) => QuestionModel.fromJson(q)).toList();
//   }

//   return snapshot.docs.map((doc) => QuestionModel.fromFirestore(doc)).toList();
// }

// Future<List<ExpertModel>> getExperts() async {
//   QuerySnapshot snapshot =
//       await FirebaseFirestore.instance.collection('experts').get();

//   if (snapshot.docs.isEmpty) {
//     return dummyExperts.map((e) => ExpertModel.fromJson(e)).toList();
//   }

//   return snapshot.docs.map((doc) => ExpertModel.fromFirestore(doc)).toList();
// }

// Future<List<ReviewModel>> getReviews() async {
//   QuerySnapshot snapshot =
//       await FirebaseFirestore.instance.collection('reviews').get();

//   if (snapshot.docs.isEmpty) {
//     return dummyReviews.map((r) => ReviewModel.fromJson(r)).toList();
//   }

//   return snapshot.docs.map((doc) => ReviewModel.fromFirestore(doc)).toList();
// }

// class ChukChukHome extends ConsumerWidget {
// // class ThriveHome extends ConsumerWidget {
// // class CelpingHome extends ConsumerWidget {
//   const ChukChukHome({super.key});
//   // const ThriveHome({super.key});
//   // const CelpingHome({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF3F4F6),
//       appBar: buildAppBar(),
//       body: buildBody(ref),
//       bottomNavigationBar: SizedBox(
//         height: kBottomNavigationBarHeight,
//       ),
//     );
//   }

//   /// ✅ Thrive 스타일 앱 바
//   AppBar buildAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       title: const Text("ChukChuk",
//           // "THRIVE",
//           style:
//               TextStyle(color: Color(0xFF3B82F6), fontWeight: FontWeight.bold)),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_none, color: Colors.black),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   /// ✅ 전체 바디 구성
//   Widget buildBody(WidgetRef ref) {
//     return RefreshIndicator(
//       onRefresh: () async {
//         ref.refresh(questionProvider);
//         ref.refresh(expertProvider);
//         ref.refresh(reviewProvider);
//       },
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(0
//             // 16,
//             ),
//         child: Column(
//           children: [
//             buildThriveSearchBar(),
//             // buildSearchBar(),
//             buildThriveCategoryChips(),
//             // buildCategoryChips(),
//             buildThriveReviewCards(),
//             SizedBox(height: 20),
//             buildCompanyAndCategorySection(),
//             buildBannerAd(),
//             buildThrivePartnerCards(),
//             buildThriveRecommendPartnerSection(),
//             buildThriveProfessoinalPartnerSection(),
//             buildThriveSearchedPartnerSection(),
//             buildThriveCoffeeChatNotesSection(),
//             buildThriveCoffeeChatReviewsSection(),
//             // buildQuestionList(ref),
//             // buildExpertList(ref),
//             // buildReviewList(ref),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 검색 바 (Thrive 스타일)
//   /// ✅ Thrive 스타일 검색 바 (이미지 UI처럼)
//   Widget buildThriveSearchBar() {
//     return Container(
//       color: thriveBlue,
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
//       child: Row(
//         children: [
//           // 🔎 검색 입력 필드
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: "회사, 직무, 학교로 검색하기",
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//                 contentPadding: const EdgeInsets.symmetric(vertical: 10),
//               ),
//             ),
//           ),

//           const SizedBox(width: 10),

//           // 📌 북마크 아이콘
//           IconButton(
//             icon: const Icon(Icons.bookmark_border, color: Colors.white),
//             onPressed: () {},
//           ),

//           // 🔔 알림 아이콘
//           IconButton(
//             icon: const Icon(Icons.notifications_none, color: Colors.white),
//             onPressed: () {},
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget buildSearchBar() {
//   //   return TextField(
//   //     decoration: InputDecoration(
//   //       hintText: "어떤 것이 궁금하세요?",
//   //       prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
//   //       border: OutlineInputBorder(
//   //         borderRadius: BorderRadius.circular(30),
//   //         borderSide: BorderSide.none,
//   //       ),
//   //       filled: true,
//   //       fillColor: Colors.white,
//   //     ),
//   //   );
//   // }

//   /// ✅ 카테고리 필터 Chips
//   /// ✅ Thrive 스타일 카테고리 필터
//   Widget buildThriveCategoryChips() {
//     final categories = ["자기계발", "투자", "부업"];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Row(
//         children: [
//           // ➕ 추가 버튼
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Icon(Icons.add, color: Colors.black, size: 20),
//           ),

//           const SizedBox(width: 8),

//           // 카테고리 칩 리스트
//           Expanded(
//             child: Wrap(
//               spacing: 8,
//               children: categories
//                   .map((category) => Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 6, horizontal: 14),
//                         decoration: BoxDecoration(
//                           color: Color(0xFFF6F6F6), // 연한 회색 배경
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(category,
//                             style: const TextStyle(
//                                 fontSize: 14, fontWeight: FontWeight.w500)),
//                       ))
//                   .toList(),
//             ),
//           ),

//           // 📌 전체보기 버튼
//           TextButton(
//             onPressed: () {},
//             child: const Text(
//               "전체보기 >",
//               style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF6366F1)), // 보라색
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget buildCategoryChips() {
//   //   final categories = ["자기계발", "투자", "부업", "전체보기"];
//   //   return Padding(
//   //     padding: const EdgeInsets.symmetric(vertical: 10),
//   //     child: Wrap(
//   //       spacing: 8,
//   //       children: categories
//   //           .map((category) => Chip(
//   //                 label: Text(category),
//   //                 backgroundColor: Colors.blueAccent.withOpacity(0.1),
//   //               ))
//   //           .toList(),
//   //     ),
//   //   );
//   // }
//   /// ✅ Thrive 스타일 리뷰 카드 섹션
//   Widget buildThriveReviewCards() {
//     final reviews = [
//       {
//         "title": "방향부터 구성까지\n포트폴리오 리뷰",
//         "icon": Icons.folder, // 폴더 아이콘
//         "gradient": [Color(0xFFE14FDA), Color(0xFF8E8DF5)]
//       },
//       {
//         "title": "합격률 100%\n이력서 리뷰 받기",
//         "icon": Icons.badge, // 이력서 아이콘
//         "gradient": [Color(0xFFE14FDA), Color(0xFF8E8DF5)]
//       }
//     ];

//     return SizedBox(
//         height: 120 + 10.0, // 10px 마진
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               ...reviews.map((review) => Expanded(
//                   child: buildReviewCard(
//                       review["title"] as String,
//                       review["icon"] as IconData,
//                       review["gradient"] as List<Color>))),
//             ],
//           ),
//         )
//         // ListView.separated(
//         //   scrollDirection: Axis.horizontal,
//         //   padding: const EdgeInsets.symmetric(horizontal: 16),
//         //   itemCount: reviews.length,
//         //   separatorBuilder: (context, index) => const SizedBox(width: 10),
//         //   itemBuilder: (context, index) {
//         //     final review = reviews[index];
//         //     return buildReviewCard(review["title"] as String,
//         //         review["icon"] as IconData, review["gradient"] as List<Color>);
//         //   },
//         // ),
//         );
//   }

//   /// ✅ 개별 리뷰 카드
//   Widget buildReviewCard(String title, IconData icon, List<Color> gradient) {
//     return Container(
//       width: 160,
//       margin: const EdgeInsets.only(right: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 네온 아이콘
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(colors: gradient),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: Colors.white, size: 28),
//           ),
//           const SizedBox(height: 10),
//           // 리뷰 제목
//           Text(
//             title,
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ 기업 & 카테고리 선택 위젯
//   Widget buildCompanyAndCategorySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         buildCompanyLogos(), // ✅ 기업 로고 리스트
//         const SizedBox(height: 16),
//         buildCategoryIcons(), // ✅ 카테고리 아이콘 리스트
//       ],
//     );
//   }

//   /// ✅ 기업 로고 리스트
//   Widget buildCompanyLogos() {
//     final companies = [
//       {
//         "name": "네이버",
//         "logo":
//             "https://i.namu.wiki/i/vdTVSuQEvML0isq41WaDP9V8UXH7fpzU79wCXaIz5k87aFNOqp7BwvBYE-xoSyRv4MgV1ukitrwUf6KgCRQlhY7sZcR6bDNXjGpZeywkD5rHS1jqdWa4sUINoAok44ukgnGSCd7eZsGILht-HSWMkA.svg"
//         // "assets/naver.png",
//       },
//       {
//         "name": "현대",
//         "logo":
//             "https://i.namu.wiki/i/hz14pcY168HHHaONVH6EEiAvEBjP62kMjwUxpnDNcQddZh7G0zB8UJ_c2yvlyC8o9vHMQK07ZGhmUt45KnyRaWK1JmsuW7VdZwfJKm8gLLmUX2s3X-Wl_BjlDLaGIQlvEefmxUqb-qeCUir6G0VdbA.svg"
//         // "assets/hyundai.png",
//       },
//       {
//         "name": "삼성",
//         "logo":
//             "https://i.namu.wiki/i/F856hoa6ZG4NVcTPeYvmKFwQlv0QmhQxjBbnqi9HkOOXFcrahi86OmllSTUt0ACXXRp1q6bFVm6fpVKd8EQ_A3OHpd5b1rctjLXrJwAlu2uX65VKJsBpLIGGLQQZHTmeqaOV9Fo1Tt-OxUoYulY5QQ.svg"
//         // "assets/samsung.png",
//       },
//       {
//         "name": "LG",
//         "logo":
//             "https://upload.wikimedia.org/wikipedia/commons/2/20/LG_symbol.svg"
//         // "assets/lg.png",
//       },
//       {
//         "name": "포스코",
//         "logo":
//             "https://i.namu.wiki/i/eBb9E3USlaza-4nrJhQ4TyMsjF4bQGmRUjF_xGnrJI-sWbUogLHbMZoNJ7UAbMU-xmueEX_RGBrhMczEyyJ7ataHljyEuJQJ9amu5m2KzFW6vGkcJvyxkaW_SiehtJLF5KqoWSJM71IycMqIw8L06Q.svg"
//         // "assets/posco.png",
//       },
//     ];

//     return SizedBox(
//         height: 80,
//         child: Row(
//           children: [
//             ...companies.map((company) => Expanded(
//                 child: buildCompanyLogo(company["name"]!, company["logo"]!))),
//           ],
//         )
//         // ListView.separated(
//         //   scrollDirection: Axis.horizontal,
//         //   padding: const EdgeInsets.symmetric(horizontal: 16),
//         //   itemCount: companies.length,
//         //   separatorBuilder: (context, index) => const SizedBox(width: 10),
//         //   itemBuilder: (context, index) {
//         //     final company = companies[index];
//         //     return buildCompanyLogo(company["name"]!, company["logo"]!);
//         //   },
//         // ),
//         );
//   }

//   /// ✅ 개별 기업 로고 아이템 (SVG 로드 지원)
//   Widget buildCompanyLogo(String name, String assetPath) {
//     return Column(
//       children: [
//         Container(
//           width: 50,
//           height: 50,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(color: Color(0xFF3B82F6), width: 2), // 파란색 테두리
//           ),
//           child: ClipOval(
//             child: SvgPicture.network(
//               assetPath,
//               fit: BoxFit.contain,
//               placeholderBuilder: (context) =>
//                   Center(child: CircularProgressIndicator()), // 로딩 중 UI
//               // errorBuilder: (context, error, stackTrace) =>
//               //     Icon(Icons.business, color: Colors.grey), // 오류 시 기본 아이콘
//             ),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
//       ],
//     );
//   }

//   /// ✅ 개별 기업 로고 아이템
//   // Widget buildCompanyLogo(String name, String assetPath) {
//   //   return Column(
//   //     children: [
//   //       Container(
//   //         width: 50,
//   //         height: 50,
//   //         decoration: BoxDecoration(
//   //           shape: BoxShape.circle,
//   //           border: Border.all(color: Color(0xFF3B82F6), width: 2), // 파란색 테두리
//   //         ),
//   //         child: ClipOval(
//   //           child: Image.network(assetPath, fit: BoxFit.cover),
//   //           // Image.asset(assetPath, fit: BoxFit.cover),
//   //         ),
//   //       ),
//   //       const SizedBox(height: 4),
//   //       Text(name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
//   //     ],
//   //   );
//   // }

//   /// ✅ 카테고리 아이콘 리스트
//   Widget buildCategoryIcons() {
//     final categories = [
//       {"name": "마케팅", "icon": Icons.campaign},
//       {"name": "서비스기획", "icon": Icons.bar_chart},
//       {"name": "디자인", "icon": Icons.brush},
//       {"name": "개발", "icon": Icons.code},
//       {"name": "데이터", "icon": Icons.show_chart},
//       {"name": "영업", "icon": Icons.business_center},
//       {"name": "전략기획", "icon": Icons.pie_chart},
//       {"name": "인사", "icon": Icons.person},
//       {"name": "금융컨설팅", "icon": Icons.account_balance},
//       {"name": "전체", "icon": Icons.check_box},
//     ];

//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 5, // 5개씩 한 줄
//         childAspectRatio: 1,
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 10,
//       ),
//       itemCount: categories.length,
//       itemBuilder: (context, index) {
//         final category = categories[index];
//         return buildCategoryItem(
//             category["name"] as String, category["icon"] as IconData);
//       },
//     );
//   }

//   Widget buildThrivePartnerCards() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "맛난두유 님에게 꼭 맞는 파트너 추천",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             "커피챗 AI가 맞춤형 커피챗 파트너를 추천해요",
//             style: TextStyle(fontSize: 14, color: Colors.grey),
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             height: 180 + 29.0 + 8, // 29px 마진
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               itemCount: partners.length,
//               separatorBuilder: (context, index) => const SizedBox(width: 10),
//               itemBuilder: (context, index) {
//                 final partner = partners[index];
//                 return buildPartnerCard(partner).onTap(() {
//                   NextScreen.iOS(
//                       context,
//                       ExpertProfileScreen(
//                         expertId: '$index',
//                       ));
//                 });
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildThriveRecommendPartnerSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // ✅ 제목 영역
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "이 분야는 어때요?",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text("전체보기 >", style: TextStyle(color: Colors.blue)),
//               ),
//             ],
//           ),
//         ),
//         // ✅ 추천 카드 리스트
//         SizedBox(
//           height: 220, // 스크롤 가능한 높이 설정
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             itemCount: recommendedUsers.length,
//             itemBuilder: (context, index) {
//               final user = recommendedUsers[index];
//               return _buildProfileCard(user);
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget buildThriveProfessoinalPartnerSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // ✅ 제목 영역
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "취업 준비 상담 전문 파트너",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text("전체보기 >", style: TextStyle(color: Colors.blue)),
//               ),
//             ],
//           ),
//         ),
//         // ✅ 추천 카드 리스트
//         SizedBox(
//           height: 220, // 수평 스크롤 가능한 높이
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             itemCount: proPartners.length,
//             itemBuilder: (context, index) {
//               final partner = partners[index];
//               return buildProPartnerCard(partner);
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget buildThriveSearchedPartnerSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // ✅ 제목 영역
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "최근 가장 조회수가 높은 파트너",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text("전체보기 >", style: TextStyle(color: Colors.blue)),
//               ),
//             ],
//           ),
//         ),
//         // ✅ 추천 카드 리스트
//         SizedBox(
//           height: 220 + 31, // 수평 스크롤 가능한 높이
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             itemCount: searchedPartners.length,
//             itemBuilder: (context, index) {
//               final partner = searchedPartners[index];
//               return buildSearchedPartnerCard(partner);
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   /// ✅ 개별 파트너 카드 UI
//   Widget buildSearchedPartnerCard(Map<String, dynamic> partner) {
//     return Container(
//       width: 160, // 원본 이미지 크기에 맞춤
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
//       margin: const EdgeInsets.only(right: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 1),
//         ],
//       ),
//       child: Column(
//         children: [
//           // ✅ 북마크 아이콘 (오른쪽 상단)
//           Align(
//             alignment: Alignment.topRight,
//             child: Icon(Icons.bookmark_border, color: Colors.grey[500]),
//           ),

//           // ✅ 프로필 이미지 (원형)
//           CircleAvatar(
//             radius: 30,
//             backgroundImage: NetworkImage(partner["profileImage"]),
//           ),
//           SizedBox(height: 8),

//           // ✅ 이름 & 회사명
//           Text(partner["name"],
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//           Text(partner["company"],
//               style: TextStyle(fontSize: 12, color: Colors.grey[600])),
//           SizedBox(height: 6),

//           // ✅ 직무
//           Text(partner["position"],
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
//           SizedBox(height: 10),

//           // ✅ 커피챗 횟수
//           Text("커피챗 ${partner["coffeeChatCount"]}회",
//               style: TextStyle(fontSize: 12, color: Colors.blueAccent)),

//           // ✅ 응답률 & 후기 개수
//           Text("응답률 ${partner["responseRate"]}% · 후기 ${partner["reviews"]}개",
//               style: TextStyle(fontSize: 12, color: Colors.grey[700])),
//           SizedBox(height: 10),

//           // ✅ 태그 리스트
//           // SingleChildScrollView(
//           //   scrollDirection: Axis.horizontal,
//           //   child: Row(
//           //     children: partner["tags"]
//           //         .map((tag) => Chip(
//           //               label: Text(tag, style: TextStyle(fontSize: 10)),
//           //               backgroundColor: Colors.blue.withOpacity(0.1),
//           //             ))
//           //         .toList(),
//           //   ),
//           // ),
//           // Wrap(
//           //   spacing: 6,
//           //   children: partner["tags"]
//           //       .map((tag) => Chip(
//           //             label: Text(tag, style: TextStyle(fontSize: 10)),
//           //             backgroundColor: Colors.blue.withOpacity(0.1),
//           //           ))
//           //       .toList(),
//           //   // tags
//           //   // .map((tag) => Container(
//           //   //       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//           //   //       decoration: BoxDecoration(
//           //   //         color: Colors.blue.withOpacity(0.1),
//           //   //         borderRadius: BorderRadius.circular(8),
//           //   //       ),
//           //   //       child: Text(
//           //   //         tag,
//           //   //         style: TextStyle(fontSize: 10, color: Colors.blue),
//           //   //       ),
//           //   // ),
//           //   // )
//           //   // .toList(),
//           // ),
//         ],
//       ),
//     );
//   }

//   /// ✅ 개별 커피챗 노트 아이템
//   Widget buildCoffeeChatNoteItem(Map<String, dynamic> note) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ✅ 노트 아이콘 (왼쪽)
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               gradient: LinearGradient(
//                 colors: [Colors.purple.shade100, Colors.purple.shade400],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),

//           // ✅ 노트 정보
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // 제목
//                 Text(note["title"],
//                     style:
//                         TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),

//                 // 작성자 정보
//                 Text(
//                   "${note["partnerType"]} | ${note["partnerCompany"]}",
//                   style: TextStyle(fontSize: 12, color: Colors.grey[700]),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ 인기 커피챗 노트 리스트 UI
//   Widget buildThriveCoffeeChatNotesSection() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Padding(
//             padding: EdgeInsets.symmetric(vertical: 10),
//             child: Text(
//               "이번주 인기 커피챗 노트",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//           const Padding(
//             padding: EdgeInsets.only(bottom: 8),
//             child: Text(
//               "인증받은 파트너들의 커리어 인사이트를 확인해 보세요",
//               style: TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//           ),
//           Column(
//             children: coffeeChatNotes
//                 .map((note) => buildCoffeeChatNoteItem(note))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ 개별 프로필 카드 위젯
//   Widget _buildProfileCard(Map<String, dynamic> user) {
//     return Container(
//       width: 180,
//       margin: EdgeInsets.only(right: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 1),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ✅ 프로필 이미지 & 이름
//             Row(
//               children: [
//                 CircleAvatar(
//                   backgroundImage: NetworkImage(user["profileImage"]),
//                   radius: 24,
//                 ),
//                 SizedBox(width: 8),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(user["name"],
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 14)),
//                     Text(user["company"],
//                         style: TextStyle(color: Colors.grey, fontSize: 12)),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 10),
//             // ✅ 직무 정보
//             Text(
//               user["position"],
//               style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
//             ),
//             SizedBox(height: 8),
//             // ✅ 커피챗 & 응답률
//             Text(
//               "커피챗 ${user["coffeeChatCount"]}회 · 응답률 ${user["responseRate"]}%\n누적 ${user["mentorships"]}개",
//               style: TextStyle(fontSize: 12, color: Colors.blueAccent),
//             ),
//             SizedBox(height: 10),
//             // ✅ 태그 리스트
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: [
//                   ...user["tags"]
//                       .map<Widget>((tag) => Chip(
//                             label: Text(tag, style: TextStyle(fontSize: 10)),
//                             backgroundColor: Colors.blue.withOpacity(0.1),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ))
//                       .toList(),
//                 ],
//               ),
//             )

//             // Wrap(
//             //   spacing: 6,
//             //   children: user["tags"]
//             //       .map<Widget>((tag) => Chip(
//             //             label: Text(tag, style: TextStyle(fontSize: 10)),
//             //             backgroundColor: Colors.blue.withOpacity(0.1),
//             //             shape: RoundedRectangleBorder(
//             //               borderRadius: BorderRadius.circular(8),
//             //             ),
//             //           ))
//             //       .toList(),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 개별 파트너 카드 UI
//   Widget buildProPartnerCard(Map<String, dynamic> partner) {
//     return Container(
//       width: 180,
//       margin: EdgeInsets.only(right: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 1),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ✅ 프로필 이미지 & 이름
//             Row(
//               children: [
//                 CircleAvatar(
//                   backgroundImage: NetworkImage(partner["profileImage"]),
//                   radius: 24,
//                 ),
//                 SizedBox(width: 8),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(partner["name"],
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 14)),
//                     Text(partner["company"],
//                         style: TextStyle(color: Colors.grey, fontSize: 12),
//                         overflow: TextOverflow.ellipsis),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 10),
//             // ✅ 직무 정보
//             Text(
//               partner["position"],
//               style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
//             ),
//             SizedBox(height: 8),
//             // ✅ 커피챗 & 응답률
//             Text(
//               "커피챗 ${partner["coffeeChatCount"]}회 · 응답률 ${partner["responseRate"]}%\n후기 ${partner["reviews"]}개",
//               style: TextStyle(fontSize: 12, color: Colors.blueAccent),
//             ),
//             SizedBox(height: 10),
//             // ✅ 태그 리스트
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: [
//                   ...partner["tags"]
//                       .map<Widget>((tag) => Container(
//                             margin: const EdgeInsets.only(right: 4),
//                             child: Chip(
//                               // padding: EdgeInsets.symmetric(
//                               //     horizontal: 8, vertical: 4),
//                               label: Text(tag, style: TextStyle(fontSize: 10)),
//                               backgroundColor: Colors.blue.withOpacity(0.1),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                           ))
//                       .toList(),
//                 ],
//               ),
//             )
//             // Wrap(
//             //   spacing: 6,
//             //   children: partner["tags"]
//             //       .map<Widget>((tag) => Chip(
//             //             label: Text(tag, style: TextStyle(fontSize: 10)),
//             //             backgroundColor: Colors.blue.withOpacity(0.1),
//             //             shape: RoundedRectangleBorder(
//             //               borderRadius: BorderRadius.circular(8),
//             //             ),
//             //           ))
//             //       .toList(),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ **파트너 카드 UI**
//   Widget buildPartnerCard(Map<String, dynamic> partner) {
//     return Container(
//       width: 160,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(15),
//         gradient: LinearGradient(
//           colors: partner["gradient"],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Align(
//             alignment: Alignment.topRight,
//             child: Icon(Icons.bookmark_border, color: Colors.white),
//           ),
//           Row(
//             children: [
//               CircleAvatar(
//                 backgroundImage: NetworkImage(partner["profileImage"]),
//                 radius: 20,
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   partner["name"],
//                   style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Text(
//             partner["company"],
//             style: const TextStyle(fontSize: 13, color: Colors.white70),
//           ),
//           Text(
//             partner["position"],
//             style: const TextStyle(fontSize: 12, color: Colors.white),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "커피챗 ${partner["coffeeChatCount"]}회",
//             style: const TextStyle(fontSize: 12, color: Colors.white),
//           ),
//           const SizedBox(height: 6),
//           Wrap(
//             spacing: 5,
//             children:
//                 partner["tags"].map<Widget>((tag) => buildTag(tag)).toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ **태그 스타일**
//   Widget buildTag(String tag) {
//     return Container(
//       margin: const EdgeInsets.only(top: 4),
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.3),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child:
//           Text(tag, style: const TextStyle(fontSize: 10, color: Colors.white)),
//     );
//   }

//   /// ✅ 개별 카테고리 아이콘 아이템
//   Widget buildCategoryItem(String name, IconData icon) {
//     return Column(
//       children: [
//         Icon(icon, size: 28, color: Color(0xFF3B82F6)), // Thrive 메인 컬러 적용
//         const SizedBox(height: 4),
//         Text(name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
//       ],
//     );
//   }

//   /// ✅ 질문 리스트 (Firestore 또는 더미 데이터 사용)
//   Widget buildQuestionList(WidgetRef ref) {
//     final questionsAsync = ref.watch(questionProvider);

//     return questionsAsync.when(
//       data: (questions) => Column(
//         children: questions.map((q) => buildQuestionItem(q)).toList(),
//       ),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
//     );
//   }

//   /// ✅ 개별 질문 아이템
//   Widget buildQuestionItem(QuestionModel question) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: ListTile(
//         title: Text(question.title,
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//         subtitle: Text("귀염수다 · ${question.createdAt.hour}시간 전"),
//         trailing: IconButton(
//           icon: const Icon(Icons.thumb_up, color: Colors.blueAccent),
//           onPressed: () {},
//         ),
//       ),
//     );
//   }

//   /// ✅ 광고 배너 (Thrive 스타일)
//   Widget buildBannerAd() {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blueAccent, Colors.lightBlueAccent],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(8
//             // 15,
//             ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: const [
//           Text("THRIVE REQUEST",
//               style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold)),
//           Icon(Icons.arrow_forward, color: Colors.white),
//         ],
//       ),
//     );
//   }

//   /// ✅ 전문가 리스트
//   Widget buildExpertList(WidgetRef ref) {
//     final expertsAsync = ref.watch(expertProvider);

//     return expertsAsync.when(
//       data: (experts) => Column(
//         children: experts.map((e) => buildExpertItem(e)).toList(),
//       ),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
//     );
//   }

//   /// ✅ 개별 전문가 아이템
//   Widget buildExpertItem(ExpertModel expert) {
//     return Container();
//     // Card(
//     //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//     //   child: ListTile(
//     //     title: Text(expert.name,
//     //         style: const TextStyle(fontWeight: FontWeight.bold)),
//     //     subtitle: Text("${expert.reviews}개 상담"),
//     //     trailing: const Icon(Icons.star, color: Colors.yellow),
//     //   ),
//     // );
//   }

//   /// ✅ 실시간 리뷰 리스트
//   Widget buildReviewList(WidgetRef ref) {
//     final reviewsAsync = ref.watch(reviewProvider);

//     return reviewsAsync.when(
//       data: (reviews) => Column(
//         children: reviews.map((r) => buildReviewItem(r)).toList(),
//       ),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
//     );
//   }

//   /// ✅ 개별 리뷰 아이템
//   Widget buildReviewItem(ReviewModel review) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: ListTile(
//         title: Text(review.reviewer,
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//         subtitle:
//             Text(review.content, maxLines: 2, overflow: TextOverflow.ellipsis),
//       ),
//     );
//   }

//   /// ✅ 개별 실시간 리뷰 아이템
//   Widget buildCoffeeChatReviewItem(Map<String, dynamic> review) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 5,
//               offset: Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ✅ 사용자 정보 및 시간
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "${review["reviewer"]} ***",
//                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                 ),
//                 Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Text(
//                     "${review["chatDuration"]} 커피챗",
//                     style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 4),

//             // ✅ 별점 및 시간
//             Row(
//               children: [
//                 Icon(Icons.star, color: Colors.orange, size: 16),
//                 Icon(Icons.star, color: Colors.orange, size: 16),
//                 Icon(Icons.star, color: Colors.orange, size: 16),
//                 Icon(Icons.star, color: Colors.orange, size: 16),
//                 Icon(Icons.star, color: Colors.orange, size: 16),
//                 const SizedBox(width: 6),
//                 Text("${review["timeAgo"]} 전", style: TextStyle(fontSize: 12)),
//               ],
//             ),
//             const SizedBox(height: 6),

//             // ✅ 리뷰 내용
//             Text(
//               review["content"],
//               style: TextStyle(fontSize: 14, color: Colors.black87),
//             ),
//             const SizedBox(height: 10),

//             // ✅ 하단 프로필 정보
//             Row(
//               children: [
//                 // ✅ 프로필 이미지
//                 ClipOval(
//                   child: Image.network(
//                     review["profileImage"],
//                     width: 36,
//                     height: 36,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 const SizedBox(width: 10),

//                 // ✅ 사용자 정보
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       review["partnerName"],
//                       style:
//                           TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                     ),
//                     Text(
//                       "${review["company"]} | ${review["position"]}",
//                       style: TextStyle(fontSize: 12, color: Colors.grey[700]),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 실시간 리뷰 리스트 UI
//   Widget buildThriveCoffeeChatReviewsSection() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Padding(
//             padding: EdgeInsets.symmetric(vertical: 10),
//             child: Text(
//               "커피챗 실시간 리뷰",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//           Column(
//             children: coffeeChatReviews
//                 .map((review) => buildCoffeeChatReviewItem(review))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // final questionProvider = FutureProvider<List<QuestionModel>>((ref) async {
// //   return await getQuestions();
// // });

// // final expertProvider = FutureProvider<List<ExpertModel>>((ref) async {
// //   return await getExperts();
// // });

// // final reviewProvider = FutureProvider<List<ReviewModel>>((ref) async {
// //   return await getReviews();
// // });

// // Future<List<QuestionModel>> getQuestions() async {
// //   QuerySnapshot snapshot =
// //       await FirebaseFirestore.instance.collection('questions').get();

// //   if (snapshot.docs.isEmpty) {
// //     return dummyQuestions.map((q) => QuestionModel.fromJson(q)).toList();
// //   }

// //   return snapshot.docs.map((doc) => QuestionModel.fromFirestore(doc)).toList();
// // }

// // Future<List<ExpertModel>> getExperts() async {
// //   QuerySnapshot snapshot =
// //       await FirebaseFirestore.instance.collection('experts').get();

// //   if (snapshot.docs.isEmpty) {
// //     return dummyExperts.map((e) => ExpertModel.fromJson(e)).toList();
// //   }

// //   return snapshot.docs.map((doc) => ExpertModel.fromFirestore(doc)).toList();
// // }

// // Future<List<ReviewModel>> getReviews() async {
// //   QuerySnapshot snapshot =
// //       await FirebaseFirestore.instance.collection('reviews').get();

// //   if (snapshot.docs.isEmpty) {
// //     return dummyReviews.map((r) => ReviewModel.fromJson(r)).toList();
// //   }

// //   return snapshot.docs.map((doc) => ReviewModel.fromFirestore(doc)).toList();
// // }

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(ref),
// //     );
// //   }

// //   /// ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.white,
// //       elevation: 0,
// //       title: const Text("CELPING",
// //           style:
// //               TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
// //       actions: [
// //         IconButton(
// //           icon: const Icon(Icons.notifications_none, color: Colors.black),
// //           onPressed: () {},
// //         ),
// //       ],
// //     );
// //   }

// //   /// ✅ 전체 바디 구성
// //   Widget buildBody(WidgetRef ref) {
// //     return RefreshIndicator(
// //       onRefresh: () async {
// //         ref.refresh(questionProvider);
// //         ref.refresh(expertProvider);
// //         ref.refresh(reviewProvider);
// //       },
// //       child: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             buildSearchBar(),
// //             buildCategoryChips(),
// //             buildQuestionList(ref),
// //             buildBannerAd(),
// //             buildExpertList(ref),
// //             buildReviewList(ref),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 검색 바
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(30),
// //             borderSide: BorderSide.none,
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 카테고리 필터 Chips
// //   Widget buildCategoryChips() {
// //     final categories = ["자기계발", "투자", "부업", "전체보기"];
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Wrap(
// //         spacing: 10,
// //         children: categories
// //             .map((category) =>
// //                 Chip(label: Text(category), backgroundColor: Colors.grey[200]))
// //             .toList(),
// //       ),
// //     );
// //   }

// //   /// ✅ 질문 리스트 (Firestore 또는 더미 데이터 사용)
// //   Widget buildQuestionList(WidgetRef ref) {
// //     final questionsAsync = ref.watch(questionProvider);

// //     return questionsAsync.when(
// //       data: (questions) => ListView.builder(
// //         shrinkWrap: true,
// //         physics: const NeverScrollableScrollPhysics(),
// //         itemCount: questions.length,
// //         itemBuilder: (context, index) {
// //           return ListTile(
// //             title: Text(questions[index].title,
// //                 style: const TextStyle(fontWeight: FontWeight.bold)),
// //             subtitle: Text("귀염수다 · ${questions[index].createdAt.hour}시간 전"),
// //             trailing: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 const Icon(Icons.thumb_up, color: Colors.blue),
// //                 Text("👍 ${questions[index].likes}"),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
// //     );
// //   }

// //   /// ✅ 광고 배너
// //   Widget buildBannerAd() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //       child: Container(
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //             color: Colors.blueAccent, borderRadius: BorderRadius.circular(10)),
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: const [
// //             Text("CELPING REQUEST",
// //                 style: TextStyle(
// //                     fontSize: 18,
// //                     color: Colors.white,
// //                     fontWeight: FontWeight.bold)),
// //             Icon(Icons.arrow_forward, color: Colors.white),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 전문가 리스트
// //   Widget buildExpertList(WidgetRef ref) {
// //     final expertsAsync = ref.watch(expertProvider);

// //     return expertsAsync.when(
// //       data: (experts) => ListView.builder(
// //         shrinkWrap: true,
// //         physics: const NeverScrollableScrollPhysics(),
// //         itemCount: experts.length,
// //         itemBuilder: (context, index) {
// //           return ListTile(
// //             title: Text(experts[index].name,
// //                 style: const TextStyle(fontWeight: FontWeight.bold)),
// //             subtitle: Text("${experts[index].reviews}개 상담"),
// //             trailing: const Icon(Icons.star, color: Colors.yellow),
// //           );
// //         },
// //       ),
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
// //     );
// //   }

// //   /// ✅ 실시간 리뷰 리스트
// //   Widget buildReviewList(WidgetRef ref) {
// //     final reviewsAsync = ref.watch(reviewProvider);

// //     return reviewsAsync.when(
// //       data: (reviews) => Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: reviews.map((review) {
// //             return Card(
// //               child: ListTile(
// //                 title: Text(review.reviewer,
// //                     style: const TextStyle(fontWeight: FontWeight.bold)),
// //                 subtitle: Text(review.content,
// //                     maxLines: 2, overflow: TextOverflow.ellipsis),
// //               ),
// //             );
// //           }).toList(),
// //         ),
// //       ),
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (_, __) => const Center(child: Text("데이터를 불러오는데 실패했습니다.")),
// //     );
// //   }
// // }

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(), // ✅ 상단 앱바
// //       body: buildBody(questions, questionNotifier), // ✅ 메인 바디
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => questionNotifier.addQuestion("새로운 질문 예시"),
// //         child: const Icon(Icons.add),
// //       ),
// //     );
// //   }

// //   /// ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.white,
// //       title: const Text(
// //         "CELPING",
// //         style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
// //       ),
// //       actions: [
// //         IconButton(
// //           icon: const Icon(Icons.notifications_none, color: Colors.black),
// //           onPressed: () {},
// //         ),
// //       ],
// //       elevation: 0,
// //     );
// //   }

// //   /// ✅ 메인 바디 (질문 리스트 & 전문가 리스트 포함)
// //   Widget buildBody(
// //       List<QuestionModel> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             buildSearchBar(), // ✅ 검색 바
// //             buildCategoryChips(), // ✅ 카테고리 필터
// //             buildQuestionList(questions, questionNotifier), // ✅ 질문 리스트
// //             buildBannerAd(), // ✅ 광고 배너
// //             buildPopularExperts(), // ✅ 인기 전문가 리스트
// //             buildRealTimeReviews(), // ✅ 실시간 리뷰 리스트
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 검색 바 UI
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(30),
// //             borderSide: BorderSide.none,
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 카테고리 필터 UI
// //   Widget buildCategoryChips() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Wrap(
// //         spacing: 10,
// //         children: [
// //           _buildChip("자기계발"),
// //           _buildChip("투자"),
// //           _buildChip("부업"),
// //           const Text("전체보기", style: TextStyle(color: Colors.blue)),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildChip(String label) {
// //     return Chip(
// //       label: Text(label),
// //       backgroundColor: Colors.grey[200],
// //     );
// //   }

// //   /// ✅ 질문 리스트 (Firestore 연동 + 레이지 로딩)
// //   Widget buildQuestionList(
// //       List<QuestionModel> questions, QuestionNotifier questionNotifier) {
// //     return ListView.builder(
// //       shrinkWrap: true,
// //       physics: const NeverScrollableScrollPhysics(),
// //       itemCount: questions.length,
// //       itemBuilder: (context, index) {
// //         final question = questions[index];
// //         return ListTile(
// //           title: Text(
// //             question.title,
// //             style: const TextStyle(fontWeight: FontWeight.bold),
// //           ),
// //           subtitle: Text("귀염수다 · ${question.createdAt.hour}시간 전"),
// //           trailing: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Icon(Icons.thumb_up, color: Colors.blue),
// //               Text("👍 ${question.likes}"),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   /// ✅ 광고 배너 UI
// //   Widget buildBannerAd() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //       child: Container(
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           color: Colors.blueAccent,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: const [
// //             Text(
// //               "CELPING REQUEST",
// //               style: TextStyle(
// //                   fontSize: 18,
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.bold),
// //             ),
// //             Icon(Icons.arrow_forward, color: Colors.white),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ 인기 전문가 리스트 (Firestore 연동)
// //   Widget buildPopularExperts() {
// //     return FutureBuilder<List<ExpertModel>>(
// //       future: ExpertFirebaseService().getExperts(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) return const CircularProgressIndicator();
// //         var experts = snapshot.data!;
// //         return Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const Text("지금 인기 있는 전문가",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               const SizedBox(height: 10),
// //               ListView.builder(
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 itemCount: experts.length,
// //                 itemBuilder: (context, index) {
// //                   return ListTile(
// //                     title: Text(experts[index].name),
// //                     subtitle: Text("${experts[index].reviews}개 상담"),
// //                     trailing: const Icon(Icons.star, color: Colors.yellow),
// //                   );
// //                 },
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   /// ✅ 실시간 리뷰 리스트
// //   Widget buildRealTimeReviews() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("실시간 리뷰",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           Container(
// //             padding: const EdgeInsets.all(16),
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.circular(10),
// //               boxShadow: [
// //                 BoxShadow(color: Colors.black12, blurRadius: 5),
// //               ],
// //             ),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 const Text("헤엄중국어",
// //                     style: TextStyle(fontWeight: FontWeight.bold)),
// //                 const Text("중국어", style: TextStyle(color: Colors.grey)),
// //                 const SizedBox(height: 5),
// //                 const Text("⭐ 5.0"),
// //                 const SizedBox(height: 5),
// //                 const Text(
// //                   "출퇴근 10분 중국어. 반신반의로 배우기 시작했지만...",
// //                   maxLines: 2,
// //                   overflow: TextOverflow.ellipsis,
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(questions, questionNotifier),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => questionNotifier.addQuestion("새로운 질문 예시"),
// //         child: Icon(Icons.add),
// //       ),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: const Text("CELPING"),
// //       actions: [
// //         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // ✅ 바디 구성 (Firestore 연동)
// //   Widget buildBody(
// //       List<QuestionModel> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             buildQuestionList(questions),
// //             buildPopularExperts(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 질문 리스트
// //   Widget buildQuestionList(List<QuestionModel> questions) {
// //     return ListView.builder(
// //       shrinkWrap: true,
// //       physics: NeverScrollableScrollPhysics(),
// //       itemCount: questions.length,
// //       itemBuilder: (context, index) {
// //         return ListTile(
// //           title: Text(questions[index].title),
// //           subtitle: Text("귀염수다 · ${questions[index].createdAt.hour}시간 전"),
// //         );
// //       },
// //     );
// //   }

// //   // ✅ 전문가 리스트 (Firestore 연동)
// //   Widget buildPopularExperts() {
// //     return FutureBuilder<List<ExpertModel>>(
// //       future: ExpertFirebaseService().getExperts(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) return CircularProgressIndicator();
// //         var experts = snapshot.data!;
// //         return ListView.builder(
// //           shrinkWrap: true,
// //           physics: NeverScrollableScrollPhysics(),
// //           itemCount: experts.length,
// //           itemBuilder: (context, index) {
// //             return ListTile(
// //               title: Text(experts[index].name),
// //               subtitle: Text("${experts[index].reviews}개 상담"),
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }
// // }

// // final questionProvider = StateNotifierProvider<QuestionNotifier, List<String>>(
// //   (ref) => QuestionNotifier(),
// // );

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(questions, questionNotifier),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => questionNotifier.addQuestion("새로운 질문 예시"),
// //         child: Icon(Icons.add),
// //       ),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: const Text("CELPING"),
// //       actions: [
// //         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // ✅ 바디 구성 (Firestore 연동 포함)
// //   Widget buildBody(List<String> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             buildSearchBar(),
// //             buildCategoryChips(),
// //             buildQuestionList(questions, questionNotifier),
// //             buildBanner(),
// //             buildPopularExperts(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 검색 바
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 카테고리 필터 Chips
// //   Widget buildCategoryChips() {
// //     final categories = ["자기계발", "투자", "부업", "전체보기"];
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 10),
// //       child: Wrap(
// //         spacing: 10,
// //         children:
// //             categories.map((category) => Chip(label: Text(category))).toList(),
// //       ),
// //     );
// //   }

// //   // ✅ Firestore에서 질문 리스트 불러오기
// //   Widget buildQuestionList(
// //       List<String> questions, QuestionNotifier questionNotifier) {
// //     return StreamBuilder<QuerySnapshot>(
// //       stream: FirebaseFirestore.instance.collection('questions').snapshots(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) {
// //           return buildLoadingIndicator();
// //         }

// //         var questionDocs = snapshot.data!.docs;
// //         return ListView.builder(
// //           shrinkWrap: true,
// //           physics: const NeverScrollableScrollPhysics(),
// //           itemCount: questionDocs.length,
// //           itemBuilder: (context, index) {
// //             var questionData = questionDocs[index];
// //             return buildQuestionItem(questionData["title"]);
// //           },
// //         );
// //       },
// //     );
// //   }

// //   // ✅ 개별 질문 아이템
// //   Widget buildQuestionItem(String title) {
// //     return ListTile(
// //       title: Text(title, overflow: TextOverflow.ellipsis),
// //       subtitle: Text("귀염수다 · ${DateTime.now().hour}시간 전"),
// //       trailing: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           const Text("25"),
// //           const Icon(Icons.chat_bubble_outline),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ Firestore에서 인기 전문가 리스트 불러오기
// //   Widget buildPopularExperts() {
// //     return StreamBuilder<QuerySnapshot>(
// //       stream: FirebaseFirestore.instance.collection('experts').snapshots(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) {
// //           return buildLoadingIndicator();
// //         }

// //         var expertDocs = snapshot.data!.docs;
// //         return Padding(
// //           padding: const EdgeInsets.all(10),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const Text("지금 인기 있는 전문가",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //               const SizedBox(height: 10),
// //               SingleChildScrollView(
// //                 scrollDirection: Axis.horizontal,
// //                 child: Row(
// //                   children: expertDocs.map((doc) {
// //                     return buildExpertCard(doc["name"], doc["reviews"]);
// //                   }).toList(),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // ✅ 개별 전문가 카드
// //   Widget buildExpertCard(String name, int reviews) {
// //     return Padding(
// //       padding: const EdgeInsets.only(right: 10),
// //       child: Container(
// //         width: 150,
// //         padding: const EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(10),
// //           color: Colors.white,
// //           boxShadow: [
// //             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const CircleAvatar(radius: 25, backgroundColor: Colors.grey),
// //             const SizedBox(height: 5),
// //             Text(name,
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Row(
// //               children: [
// //                 const Icon(Icons.star, color: Colors.orange, size: 18),
// //                 const SizedBox(width: 5),
// //                 Text("$reviews개 상담", style: const TextStyle(fontSize: 14)),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 배너
// //   Widget buildBanner() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Container(
// //         width: double.infinity,
// //         height: 100,
// //         decoration: BoxDecoration(
// //           color: Colors.blue,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         alignment: Alignment.center,
// //         child: const Text(
// //           "CELPING REQUEST",
// //           style: TextStyle(
// //               color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 로딩 인디케이터
// //   Widget buildLoadingIndicator() {
// //     return const Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Center(child: CircularProgressIndicator()),
// //     );
// //   }
// // }

// // /// ✅ Firestore와 상태 관리를 위한 Notifier
// // class QuestionNotifier extends StateNotifier<List<String>> {
// //   QuestionNotifier() : super([]) {
// //     fetchQuestions();
// //   }

// //   /// Firestore에서 질문 목록 가져오기
// //   Future<void> fetchQuestions() async {
// //     QuerySnapshot querySnapshot =
// //         await FirebaseFirestore.instance.collection('questions').get();
// //     state = querySnapshot.docs.map((doc) => doc["title"] as String).toList();
// //   }

// //   /// Firestore에 새로운 질문 추가
// //   Future<void> addQuestion(String title) async {
// //     await FirebaseFirestore.instance.collection('questions').add({
// //       "title": title,
// //       "createdAt": FieldValue.serverTimestamp(),
// //     });
// //     fetchQuestions(); // 데이터 갱신
// //   }

// //   /// 새로고침 시 데이터 다시 불러오기
// //   Future<void> refreshQuestions() async {
// //     await fetchQuestions();
// //   }

// //   /// 추가 데이터 가져오기 (무한 스크롤 대응 가능)
// //   Future<void> fetchMoreQuestions() async {
// //     // Firestore Pagination 적용 가능
// //   }
// // }

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(questions, questionNotifier),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: const Text("CELPING"),
// //       actions: [
// //         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // ✅ 바디 구성 (이미지 UI 포함)
// //   Widget buildBody(List<String> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             buildSearchBar(),
// //             buildCategoryChips(),
// //             buildQuestionList(questions, questionNotifier),
// //             buildBanner(),
// //             buildPopularExperts(),
// //             buildLiveReviews(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 검색 바
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 카테고리 필터 Chips
// //   Widget buildCategoryChips() {
// //     final categories = ["자기계발", "투자", "부업", "전체보기"];
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 10),
// //       child: Wrap(
// //         spacing: 10,
// //         children:
// //             categories.map((category) => Chip(label: Text(category))).toList(),
// //       ),
// //     );
// //   }

// //   // ✅ 질문 리스트
// //   Widget buildQuestionList(
// //       List<String> questions, QuestionNotifier questionNotifier) {
// //     return ListView.builder(
// //       shrinkWrap: true,
// //       physics: const NeverScrollableScrollPhysics(),
// //       itemCount: questions.length + 1,
// //       itemBuilder: (context, index) {
// //         if (index == questions.length) {
// //           questionNotifier.fetchMoreQuestions();
// //           return buildLoadingIndicator();
// //         }
// //         return buildQuestionItem(questions[index]);
// //       },
// //     );
// //   }

// //   // ✅ 개별 질문 아이템
// //   Widget buildQuestionItem(String title) {
// //     return ListTile(
// //       title: Text(title, overflow: TextOverflow.ellipsis),
// //       subtitle: Text("귀염수다 · ${DateTime.now().hour}시간 전"),
// //       trailing: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           const Text("25"),
// //           const Icon(Icons.chat_bubble_outline),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 배너
// //   Widget buildBanner() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Container(
// //         width: double.infinity,
// //         height: 100,
// //         decoration: BoxDecoration(
// //           color: Colors.blue,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         alignment: Alignment.center,
// //         child: const Text(
// //           "CELPING REQUEST",
// //           style: TextStyle(
// //               color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 인기 있는 전문가 리스트
// //   Widget buildPopularExperts() {
// //     final experts = [
// //       {"name": "수미영어", "reviews": 46},
// //       {"name": "킴's 잉글리쉬", "reviews": 250},
// //     ];

// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("지금 인기 있는 전문가",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           SingleChildScrollView(
// //             scrollDirection: Axis.horizontal,
// //             child: Row(
// //               children: experts
// //                   .map((expert) => buildExpertCard(expert["name"].toString()!,
// //                       int.parse(expert["reviews"].toString()!)))
// //                   .toList(),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 개별 전문가 카드
// //   Widget buildExpertCard(String name, int reviews) {
// //     return Padding(
// //       padding: const EdgeInsets.only(right: 10),
// //       child: Container(
// //         width: 150,
// //         padding: const EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(10),
// //           color: Colors.white,
// //           boxShadow: [
// //             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const CircleAvatar(radius: 25, backgroundColor: Colors.grey),
// //             const SizedBox(height: 5),
// //             Text(name,
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Row(
// //               children: [
// //                 const Icon(Icons.star, color: Colors.orange, size: 18),
// //                 const SizedBox(width: 5),
// //                 Text("$reviews개 상담", style: const TextStyle(fontSize: 14)),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 실시간 리뷰 리스트
// //   Widget buildLiveReviews() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("실시간 리뷰",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           buildReviewCard("혜영중국어", "출퇴근 10분 중국어. 반신반의로 배우기 시작했지만…", 5),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 개별 리뷰 카드
// //   Widget buildReviewCard(String author, String content, int rating) {
// //     return Container(
// //       padding: const EdgeInsets.all(10),
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(10),
// //         color: Colors.white,
// //         boxShadow: [
// //           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               const CircleAvatar(radius: 20, backgroundColor: Colors.grey),
// //               const SizedBox(width: 10),
// //               Text(author,
// //                   style: const TextStyle(
// //                       fontSize: 16, fontWeight: FontWeight.bold)),
// //             ],
// //           ),
// //           const SizedBox(height: 5),
// //           Row(
// //             children: List.generate(5, (index) {
// //               return Icon(
// //                 Icons.star,
// //                 color: index < rating ? Colors.orange : Colors.grey,
// //                 size: 18,
// //               );
// //             }),
// //           ),
// //           const SizedBox(height: 5),
// //           Text(content,
// //               style: const TextStyle(fontSize: 14),
// //               maxLines: 2,
// //               overflow: TextOverflow.ellipsis),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 로딩 인디케이터 (무한 스크롤 시)
// //   Widget buildLoadingIndicator() {
// //     return const Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Center(child: CircularProgressIndicator()),
// //     );
// //   }
// // }
