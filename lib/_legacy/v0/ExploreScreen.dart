// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/CelpingHome.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/RecommendationEngine.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:logger/logger.dart';

// class ExploreScreen extends ConsumerStatefulWidget {
//   const ExploreScreen({super.key});

// // class ExploreScreen extends StatefulWidget {
//   @override
//   _ExploreScreenState createState() => _ExploreScreenState();
// }

// class _ExploreScreenState extends ConsumerState<ExploreScreen> {
// // class _ExploreScreenState extends State<ExploreScreen> {
//   UserActivity userActivity = UserActivity();
//   late RecommendationEngine recommendationEngine;
//   List<ExpertModel> recommendedExperts = [];
//   // List<Map<String, dynamic>> recommendedExperts = [];
//   String recommendationReason = "";

//   // List<Map<String, dynamic>> allExperts = [
//   //   {
//   //     "name": "김철수",
//   //     "category": "IT 컨설턴트",
//   //     "rating": 4.8,
//   //     "image": "https://via.placeholder.com/150"
//   //   },
//   //   {
//   //     "name": "박지훈",
//   //     "category": "마케팅 전문가",
//   //     "rating": 4.6,
//   //     "image": "https://via.placeholder.com/150"
//   //   },
//   //   {
//   //     "name": "이영희",
//   //     "category": "디자인 컨설턴트",
//   //     "rating": 4.9,
//   //     "image": "https://via.placeholder.com/150"
//   //   },
//   //   {
//   //     "name": "최민수",
//   //     "category": "IT 컨설턴트",
//   //     "rating": 4.7,
//   //     "image": "https://via.placeholder.com/150"
//   //   },
//   // ];

//   @override
//   void initState() {
//     super.initState();
//     userActivity.loadActivity().then((_) {
//       recommendationEngine = RecommendationEngine(userActivity: userActivity);
//       setState(() {
//         // recommendedExperts = recommendationEngine.getFinalRecommendations([]);
//         // recommendationEngine.getFinalRecommendations(allExperts);
//         recommendationReason = recommendationEngine.getRecommendationReason();
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final expertState = ref.watch(expertProvider);

//     return Scaffold(
//         appBar: AppBar(title: Text("탐색 화면")),
//         body: expertState.when(
//           data: (allExperts) {
//             Logger().i("🔥 전문가 목록: ${allExperts.length}명");
//             recommendedExperts =
//                 recommendationEngine.getFinalRecommendations(allExperts);
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   _buildRecommendationReason(), // 🔹 1. 추천 이유 표시
//                   _buildRecommendedExperts(), // 🔹 2. 추천 전문가 리스트
//                 ],
//               ),
//             );
//           },
//           loading: () => CircularProgressIndicator(),
//           error: (error, stack) => Text('Error: $error'),
//         )
//         // Column(
//         //   children: [
//         //     _buildRecommendationReason(), // 🔹 1. 추천 이유 표시
//         //     _buildRecommendedExperts(), // 🔹 2. 추천 전문가 리스트
//         //   ],
//         // ),
//         );
//   }

//   /// 🔹 1. 추천 이유 표시 (시각적 피드백)
//   Widget _buildRecommendationReason() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Container(
//         width: double.infinity,
//         padding: EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.blue.shade100,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Text(
//           "🔍 $recommendationReason",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }

//   /// 🔹 2. 추천 전문가 리스트
//   Widget _buildRecommendedExperts() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("🔥 맞춤 추천 전문가",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Column(
//             children: recommendedExperts
//                 .map((data) => _buildAnimatedListItem(data))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **애니메이션 효과가 적용된 리스트 아이템**
//   Widget _buildAnimatedListItem(ExpertModel expert) {
//     // Widget _buildAnimatedListItem(Map<String, dynamic> expert) {
//     return TweenAnimationBuilder(
//       duration: Duration(milliseconds: 500),
//       tween: Tween<double>(begin: 0, end: 1),
//       builder: (context, double value, child) {
//         return Opacity(
//           opacity: value,
//           child: Transform.translate(
//             offset: Offset(0, (1 - value) * 20),
//             child: child,
//           ),
//         );
//       },
//       child: Card(
//         color: Colors.yellow[50],
//         elevation: 3,
//         margin: EdgeInsets.symmetric(vertical: 5),
//         child: ListTile(
//           leading: CircleAvatar(
//               backgroundImage: NetworkImage(expert.profileImage ?? ''),
//               radius: 30),
//           title: Text(expert.name,
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           // subtitle: Text(expert.category),
//           trailing: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text("⭐ ${expert.rating}",
//                   style: TextStyle(
//                       color: Colors.orange, fontWeight: FontWeight.bold)),
//               _buildRecommendationTag(expert),
//             ],
//           ),
//         ),
//         // ListTile(
//         //   leading: CircleAvatar(backgroundImage: NetworkImage(expert["image"])),
//         //   title: Text(expert["name"]),
//         //   subtitle: Text(expert["category"]),
//         //   trailing: Column(
//         //     mainAxisAlignment: MainAxisAlignment.center,
//         //     children: [
//         //       Text("⭐ ${expert["rating"]}",
//         //           style: TextStyle(
//         //               color: Colors.orange, fontWeight: FontWeight.bold)),
//         //       _buildRecommendationTag(expert),
//         //     ],
//         //   ),
//         // ),
//       ),
//     );
//   }

//   /// **추천 이유 태그 (선호 평점 기반, 카테고리 매칭 등)**
//   Widget _buildRecommendationTag(ExpertModel expert) {
//     // Widget _buildRecommendationTag(Map<String, dynamic> expert) {
//     String tag = recommendationEngine.getExpertRecommendationTag(expert);
//     return Container(
//       margin: EdgeInsets.only(top: 5),
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
//       decoration: BoxDecoration(
//         color: Colors.green[100],
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Text(tag,
//           style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
//     );
//   }
// }

// // class ExploreScreen extends StatefulWidget {
// //   final String userType; // "expert" 또는 "jobseeker" 값
// //   ExploreScreen({required this.userType});

// //   @override
// //   _ExploreScreenState createState() => _ExploreScreenState();
// // }

// // class _ExploreScreenState extends State<ExploreScreen> {
// //   String selectedCategory = "전체";
// //   List<String> categories = ["전체", "IT", "디자인", "마케팅", "기타"];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar:
// //           AppBar(title: Text(widget.userType == "expert" ? "의뢰 찾기" : "전문가 찾기")),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             _buildSearchAndFilterSection(), // 🔹 1. 검색 및 필터 바
// //             _buildCategorySelection(), // 🔹 2. 카테고리 선택 버튼
// //             _buildFeaturedSection(), // 🔹 3. 인기 전문가 / 채용 정보
// //             _buildRecommendationList(), // 🔹 4. 추천 리스트
// //             _buildRecentViewedList(), // 🔹 5. 최근 본 목록
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// 🔹 1. 검색 및 필터 바
// //   Widget _buildSearchAndFilterSection() {
// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: TextField(
// //               decoration: InputDecoration(
// //                 hintText: "검색...",
// //                 prefixIcon: Icon(Icons.search),
// //                 border:
// //                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 10),
// //           ElevatedButton.icon(
// //             onPressed: () {},
// //             icon: Icon(Icons.filter_list),
// //             label: Text("필터"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 2. 카테고리 선택 버튼
// //   Widget _buildCategorySelection() {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(horizontal: 10),
// //       child: SingleChildScrollView(
// //         scrollDirection: Axis.horizontal,
// //         child: Row(
// //           children: categories.map((category) {
// //             return Padding(
// //               padding: EdgeInsets.symmetric(horizontal: 5),
// //               child: ChoiceChip(
// //                 label: Text(category),
// //                 selected: selectedCategory == category,
// //                 onSelected: (bool selected) {
// //                   setState(() {
// //                     selectedCategory = selected ? category : "전체";
// //                   });
// //                 },
// //               ),
// //             );
// //           }).toList(),
// //         ),
// //       ),
// //     );
// //   }

// //   /// 🔹 3. 인기 전문가 / 채용 정보 섹션
// //   Widget _buildFeaturedSection() {
// //     List<Map<String, dynamic>> featuredList =
// //         widget.userType == "expert" ? featuredExperts : featuredJobs;

// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("🔥 인기 ${widget.userType == 'expert' ? '전문가' : '채용 정보'}",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           SizedBox(height: 10),
// //           SingleChildScrollView(
// //             scrollDirection: Axis.horizontal,
// //             child: Row(
// //               children: featuredList.map((data) => _buildCard(data)).toList(),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 4. 추천 리스트
// //   Widget _buildRecommendationList() {
// //     List<Map<String, dynamic>> recommendationList =
// //         widget.userType == "expert" ? expertList : jobSeekerList;

// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("🎯 추천 ${widget.userType == 'expert' ? '의뢰' : '전문가'}",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           SizedBox(height: 10),
// //           Column(
// //             children:
// //                 recommendationList.map((data) => _buildListItem(data)).toList(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 5. 최근 본 목록
// //   Widget _buildRecentViewedList() {
// //     List<Map<String, dynamic>> recentList =
// //         widget.userType == "expert" ? recentViewedExperts : recentViewedJobs;

// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("👀 최근 본 목록",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           SizedBox(height: 10),
// //           Column(
// //             children: recentList.map((data) => _buildListItem(data)).toList(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 공통 카드 UI (인기 섹션)
// //   Widget _buildCard(Map<String, dynamic> data) {
// //     return Card(
// //       margin: EdgeInsets.symmetric(horizontal: 5),
// //       child: Container(
// //         width: 150,
// //         padding: EdgeInsets.all(10),
// //         child: Column(
// //           children: [
// //             CircleAvatar(
// //                 backgroundImage: NetworkImage(data['image']), radius: 30),
// //             SizedBox(height: 5),
// //             Text(data['name'], style: TextStyle(fontWeight: FontWeight.bold)),
// //             Text(data['category']),
// //             Text("⭐ ${data['rating']}", style: TextStyle(color: Colors.orange)),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// 공통 리스트 아이템 UI (추천 & 최근 본 목록)
// //   Widget _buildListItem(Map<String, dynamic> data) {
// //     return Card(
// //       margin: EdgeInsets.symmetric(vertical: 5),
// //       child: ListTile(
// //         leading: CircleAvatar(backgroundImage: NetworkImage(data['image'])),
// //         title: Text(data['name']),
// //         subtitle: Text(data['category']),
// //         trailing: Text("⭐ ${data['rating']}"),
// //       ),
// //     );
// //   }
// // }

// // /// **더미 데이터**
// // List<Map<String, dynamic>> featuredExperts = [
// //   {
// //     "name": "정우성",
// //     "category": "IT 컨설팅",
// //     "rating": 4.9,
// //     "image": "https://via.placeholder.com/150"
// //   },
// //   {
// //     "name": "홍길동",
// //     "category": "마케팅 컨설팅",
// //     "rating": 4.7,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];

// // List<Map<String, dynamic>> featuredJobs = [
// //   {
// //     "name": "네이버 채용 공고",
// //     "category": "프론트엔드 개발자",
// //     "rating": 4.8,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];

// // List<Map<String, dynamic>> expertList = [
// //   {
// //     "name": "박민호",
// //     "category": "디자인 컨설팅",
// //     "rating": 4.6,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];

// // List<Map<String, dynamic>> jobSeekerList = [
// //   {
// //     "name": "삼성 채용 공고",
// //     "category": "백엔드 개발자",
// //     "rating": 4.7,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];

// // List<Map<String, dynamic>> recentViewedExperts = [
// //   {
// //     "name": "김철수",
// //     "category": "경영 컨설팅",
// //     "rating": 4.5,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];

// // List<Map<String, dynamic>> recentViewedJobs = [
// //   {
// //     "name": "쿠팡 채용 공고",
// //     "category": "UI/UX 디자이너",
// //     "rating": 4.6,
// //     "image": "https://via.placeholder.com/150"
// //   },
// // ];
