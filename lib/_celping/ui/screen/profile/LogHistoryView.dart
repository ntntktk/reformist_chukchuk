// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/history/celperHistory.dart';
// // import 'package:your_project/services/celper_history_service.dart';
// // import 'package:your_project/components/header/back_title_home.dart';

// class LogHistoryView extends StatefulWidget {
//   final Function? navigation;

//   const LogHistoryView({Key? key, this.navigation}) : super(key: key);

//   @override
//   _LogHistoryViewState createState() => _LogHistoryViewState();
// }

// class _LogHistoryViewState extends State<LogHistoryView> {
//   List<dynamic> historyList = [];
//   bool historyLast = false;
//   int historyPage = 0;

//   @override
//   void initState() {
//     super.initState();
//     init();
//   }

//   // Initialize the history data
//   Future<void> init() async {
//     await getHistories();
//   }

//   // Fetch the first page of history data
//   Future<void> getHistories() async {
//     try {
//       final res = await CelperHistoryService(apiClient: apiClient)
//           .getProfileNameHistory(0, 20);
//       // CelperHistoryService.getProfileNameHistory(0);
//       if (res != null) {
//         setState(() {
//           historyList = res.data['content'];
//           historyLast = res.data['last'];
//           historyPage = 1;
//         });
//       }
//     } catch (e) {
//       print('Error fetching history: $e');
//     }
//   }

//   // Fetch additional history data for pagination
//   Future<void> getMoreHistories() async {
//     if (historyLast) return;

//     try {
//       final res = await CelperHistoryService(apiClient: apiClient)
//           .getProfileNameHistory(historyPage, 20);
//       if (res != null) {
//         setState(() {
//           historyList.addAll(res.data['content']);
//           historyLast = res.data['last'];
//           historyPage += 1;
//         });
//       }
//     } catch (e) {
//       print('Error fetching more history: $e');
//     }
//   }

//   // Build the main body
//   Widget buildBody(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             BackTitleHome(
//               navigation: widget.navigation,
//               title: 'Log History',
//               resetName: 'Home',
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 36, left: 40),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     '회원님의 닉네임 변경이력입니다.',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.blue, // Adjust color as needed
//                     ),
//                   ),
//                   const SizedBox(height: 29),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: historyList.length,
//                       itemBuilder: (context, index) {
//                         final item = historyList[index];
//                         final registerDate = item['registerDate'].split('T');
//                         final date = registerDate[0];
//                         final time = registerDate[1].substring(0, 5);

//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 16),
//                           child: Row(
//                             children: [
//                               Text(
//                                 '$date $time',
//                                 style: const TextStyle(fontSize: 14),
//                               ),
//                               const SizedBox(width: 22),
//                               Text(
//                                 item['profileName'],
//                                 style: const TextStyle(fontSize: 14),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                       controller: ScrollController()
//                         ..addListener(() {
//                           if (!historyLast &&
//                               ScrollController().position.extentAfter < 500) {
//                             getMoreHistories();
//                           }
//                         }),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return buildBody(context);
//   }
// }
