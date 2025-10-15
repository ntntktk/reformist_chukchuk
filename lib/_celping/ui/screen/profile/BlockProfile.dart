// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/celping/block.dart';
// import 'package:your_project_name/components/back_title_home.dart';
// import 'package:your_project_name/components/block_row.dart';
// import 'package:your_project_name/services/block_service.dart';

// class BlockProfile extends StatefulWidget {
//   final dynamic navigation;

//   const BlockProfile({Key? key, this.navigation}) : super(key: key);

//   @override
//   _BlockProfileState createState() => _BlockProfileState();
// }

// class _BlockProfileState extends State<BlockProfile> {
//   List<dynamic> blockList = [];
//   bool blockLast = false;
//   int blockPage = 0;

//   @override
//   void initState() {
//     super.initState();
//     getCelperBlockList();
//   }

//   Future<void> getCelperBlockList() async {
//     try {
//       final response = await BlockService(apiClient: apiClient)
//           .getCelperBlock(0, celperIdx: 1);
//       setState(() {
//         blockList = response?.data['content'];
//         blockLast = response?.data['last'];
//         blockPage = 1;
//       });
//     } catch (e) {
//       print('Error fetching block list: $e');
//     }
//   }

//   Future<void> getMoreCelperBlockList() async {
//     if (blockLast) return;

//     try {
//       final response = await BlockService(apiClient: apiClient)
//           .getCelperBlock(blockPage, celperIdx: 1);
//       setState(() {
//         blockList.addAll(response?.data['content']);
//         blockLast = response?.data['last'];
//         blockPage += 1;
//       });
//     } catch (e) {
//       print('Error fetching more block list: $e');
//     }
//   }

//   Widget buildBody() {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             BackTitleHome(
//               navigation: widget.navigation,
//               title: '차단 셀퍼 관리',
//               resetName: 'Home',
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
//               child: Text(
//                 '차단된 셀퍼는 차단여부를 알 수 없으며, 서로에게 노출 되지 않습니다',
//                 style: TextStyle(color: Colors.grey, fontSize: 12),
//               ),
//             ),
//             blockList.isEmpty
//                 ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(
//                           'assets/images/block-profile.png',
//                           width: 62,
//                           height: 62,
//                         ),
//                         const SizedBox(height: 13),
//                         const Text(
//                           '차단된 셀퍼가 없습니다.',
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(height: 16),
//                         const Text(
//                           '다시 매칭되고 싶지 않은 셀퍼가 있으면,\n해당 프로필을 클릭하셔서 ‘차단’을 누르시면 됩니다.',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.grey, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   )
//                 : Expanded(
//                     child: ListView.builder(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 10),
//                       itemCount: blockList.length,
//                       itemBuilder: (context, index) {
//                         return BlockRow(
//                           blockCelper: blockList[index],
//                           navigation: widget.navigation,
//                         );
//                       },
//                       onEndReached: getMoreCelperBlockList,
//                       onEndReachedThreshold: 0.1,
//                     ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return buildBody();
//   }
// }

// // class BlockService {
// //   static Future<Map<String, dynamic>> getCelperBlock(int page) async {
// //     // Implement API call logic here
// //     // Replace the below dummy data with actual API call
// //     return {
// //       'content': [],
// //       'last': true,
// //     };
// //   }
// // }
