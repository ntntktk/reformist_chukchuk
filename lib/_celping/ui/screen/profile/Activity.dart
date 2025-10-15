// import 'package:flutter/material.dart';
// // import 'package:your_project_name/components/middle_activity_list.dart';
// // import 'package:your_project_name/components/back_title_home.dart';

// class LargeActivity extends StatefulWidget {
//   final dynamic navigation;
//   final dynamic route;

//   const LargeActivity({Key? key, this.navigation, this.route})
//       : super(key: key);

//   @override
//   _LargeActivityState createState() => _LargeActivityState();
// }

// class _LargeActivityState extends State<LargeActivity> {
//   List<String> addKeyWord = [];

//   @override
//   void initState() {
//     super.initState();
//     initializeKeyWords();
//   }

//   void initializeKeyWords() {
//     // 초기 키워드 설정 로직
//     setState(() {
//       addKeyWord = ['키워드1', '키워드2']; // 예시 키워드
//     });
//   }

//   void toggleKeyWord(String keyword) {
//     setState(() {
//       if (addKeyWord.contains(keyword)) {
//         addKeyWord.remove(keyword);
//       } else {
//         if (addKeyWord.length >= 10) {
//           addKeyWord.removeAt(0);
//         }
//         addKeyWord.add(keyword);
//       }
//     });
//   }

//   Widget buildBody() {
//     return DefaultTabController(
//       length: 12, // 탭 개수
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('셀핑활동분야 선택'),
//           bottom: TabBar(
//             isScrollable: true,
//             tabs: List.generate(12, (index) => Tab(text: '탭 $index')), // 탭 제목
//           ),
//         ),
//         body: TabBarView(
//           children: List.generate(
//               12,
//               (index) => MiddleActivityList(
//                     // 예시 화면
//                     activityName: '활동 $index',
//                     addKeyWord: addKeyWord,
//                     toggleKeyWord: toggleKeyWord,
//                   )),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: buildBody(),
//       ),
//     );
//   }
// }
