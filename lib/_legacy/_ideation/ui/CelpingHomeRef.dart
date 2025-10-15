// import 'package:flutter/material.dart';
// import 'dart:async';

// class CelpingHomeScreen extends StatefulWidget {
//   const CelpingHomeScreen({super.key});

//   @override
//   _CelpingHomeScreenState createState() => _CelpingHomeScreenState();
// }

// class _CelpingHomeScreenState extends State<CelpingHomeScreen>
//     with SingleTickerProviderStateMixin {
//   final ScrollController _scrollController = ScrollController();
//   List<String> _partnerList = [];
//   bool _isLoading = false;
//   bool _hasMoreData = true;
//   int _page = 1;
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _fetchPartners();
//     _scrollController.addListener(_onScroll);
//     _tabController = TabController(length: 4, vsync: this);
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >=
//             _scrollController.position.maxScrollExtent - 200 &&
//         !_isLoading &&
//         _hasMoreData) {
//       _fetchPartners();
//     }
//   }

//   Future<void> _fetchPartners({bool isRefresh = false}) async {
//     if (isRefresh) {
//       setState(() {
//         _partnerList.clear();
//         _page = 1;
//       });
//     }

//     setState(() => _isLoading = true);
//     await Future.delayed(Duration(seconds: 2));
//     List<String> newPartners =
//         List.generate(10, (index) => "파트너 ${_page * 10 + index + 1}");

//     setState(() {
//       if (newPartners.isEmpty) {
//         _hasMoreData = false;
//       } else {
//         _partnerList.addAll(newPartners);
//         _page++;
//       }
//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: buildAppBar(),
//       body: Column(
//         children: [
//           buildTabBar(),
//           Expanded(
//             child: RefreshIndicator(
//               onRefresh: () => _fetchPartners(isRefresh: true),
//               child: ListView(
//                 controller: _scrollController,
//                 children: [
//                   buildCategorySection(),
//                   buildBanner(),
//                   buildPartnerSection(),
//                   buildRecentReviews(),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: buildBottomNavBar(),
//     );
//   }

//   // 📌 상단 앱바 (검색창 포함)
//   AppBar buildAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       title: TextField(
//         decoration: InputDecoration(
//           hintText: "회사, 직무, 학교로 검색하기",
//           prefixIcon: Icon(Icons.search),
//           filled: true,
//           fillColor: Colors.grey[200],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: Icon(Icons.notifications_outlined, color: Colors.black),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   // 📌 탭바
//   Widget buildTabBar() {
//     return TabBar(
//       controller: _tabController,
//       labelColor: Colors.blue,
//       unselectedLabelColor: Colors.black54,
//       indicatorColor: Colors.blue,
//       tabs: [
//         Tab(text: "추천"),
//         Tab(text: "포트폴리오 리뷰"),
//         Tab(text: "이력서"),
//         Tab(text: "이벤트"),
//       ],
//     );
//   }

//   // 📌 카테고리 버튼 섹션
//   Widget buildCategorySection() {
//     List<String> categories = [
//       "네이버",
//       "삼성",
//       "LG",
//       "포스코",
//       "UI",
//       "데이터",
//       "마케팅",
//       "금융"
//     ];

//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Wrap(
//         spacing: 10,
//         runSpacing: 10,
//         children: categories
//             .map((name) =>
//                 Chip(label: Text(name), backgroundColor: Colors.blue[50]))
//             .toList(),
//       ),
//     );
//   }

//   // 📌 배너 광고
//   Widget buildBanner() {
//     return Container(
//       margin: EdgeInsets.all(16),
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.green[100],
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Text("12월 원격커피챗 참여하기",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset("assets/payhere.png", height: 30),
//               SizedBox(width: 10),
//               Image.asset("assets/scatter_lab.png", height: 30),
//               SizedBox(width: 10),
//               Image.asset("assets/gcoo.png", height: 30),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // 📌 추천 파트너 섹션
//   Widget buildPartnerSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: EdgeInsets.all(16),
//           child: Text("이 분야는 어때요?",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         ),
//         ListView.builder(
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           itemCount: _partnerList.length,
//           itemBuilder: (context, index) {
//             return buildPartnerCard(_partnerList[index]);
//           },
//         ),
//       ],
//     );
//   }

//   // 📌 실시간 리뷰 섹션
//   Widget buildRecentReviews() {
//     return Padding(
//       padding: EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("커피챗 실시간 리뷰",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           Card(
//             margin: EdgeInsets.symmetric(vertical: 10),
//             child: ListTile(
//               leading: CircleAvatar(backgroundColor: Colors.blue),
//               title: Text("K**"),
//               subtitle: Text("너무 깊은 조언과 방향제시를 해주셔서 감사합니다."),
//               trailing: Text("★★★★★"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 📌 파트너 카드 UI
//   Widget buildPartnerCard(String name) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: ListTile(
//         leading: CircleAvatar(radius: 30, backgroundColor: Colors.blue),
//         title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
//         subtitle: Text("전문가 분야 | 상담 가능"),
//       ),
//     );
//   }

//   // 📌 바텀 네비게이션 바
//   Widget buildBottomNavBar() {
//     return BottomNavigationBar(
//       items: [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: "홈"),
//         BottomNavigationBarItem(icon: Icon(Icons.coffee), label: "나의 커피챗"),
//         BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "더보기"),
//       ],
//     );
//   }
// }
