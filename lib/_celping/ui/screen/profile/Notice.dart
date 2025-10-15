// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/notice/notice.dart';
// // import 'package:lms_app/services/notice_service.dart'; // Custom service for notices
// // import 'package:lms_app/components/header/back_title_home.dart';
// // import 'package:lms_app/style/app_style.dart'; // Assuming your style constants are here
// // import 'package:lms_app/style/phone_style.dart';
// import 'package:nb_utils/nb_utils.dart'; // Assuming width and height are defined here

// class Notice extends StatefulWidget {
//   // final NavigationService navigation;

//   const Notice({
//     Key? key,
//     // required this.navigation,
//   }) : super(key: key);

//   @override
//   _NoticeState createState() => _NoticeState();
// }

// class _NoticeState extends State<Notice> {
//   List<dynamic> noticeList = [];
//   bool noticeLast = false;
//   int noticePage = 0;

//   @override
//   void initState() {
//     super.initState();
//     _initNotices();
//   }

//   Future<void> _initNotices() async {
//     await _getNoticeList();
//   }

//   Future<void> _getNoticeList() async {
//     final res =
//         await NoticeService(apiClient: apiClient).getNotices(noticePage);
//     setState(() {
//       noticeList = res['content'];
//       noticeLast = res['last'];
//       noticePage++;
//     });
//   }

//   Future<void> _getMoreNoticeList() async {
//     if (noticeLast) return;

//     final res =
//         await NoticeService(apiClient: apiClient).getNotices(noticePage);
//     setState(() {
//       noticeList.addAll(res['content']);
//       noticeLast = res['last'];
//       noticePage++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             BackTitleHome(
//               title: '공지사항',
//               navigation: widget.navigation,
//               resetName: 'Home',
//             ),
//             Expanded(child: buildBody()),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildBody() {
//     return Padding(
//       padding: EdgeInsets.only(top: 17 * height),
//       child: ListView.builder(
//         itemCount: noticeList.length,
//         itemBuilder: (context, index) {
//           final item = noticeList[index];
//           return _buildNoticeItem(item, context);
//         },
//         onEndReached: _getMoreNoticeList,
//         onEndReachedThreshold: 0.1,
//       ),
//     );
//   }

//   Widget _buildNoticeItem(dynamic item, BuildContext context) {
//     final width = context.width();
//     return GestureDetector(
//       onTap: () => Navigator.pushNamed(context, 'NoticeView',
//           arguments: {'notice': item}),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Flexible(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item['title'],
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w100,
//                           color: Color(0xFF2E2E2E),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         item['registerDate'].split('T')[0].replaceAll('-', '.'),
//                         style:
//                             TextStyle(fontSize: 14, color: Color(0xFF999999)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Transform.rotate(
//                   angle: -1.57,
//                   child: Icon(Icons.arrow_forward_ios, size: 24 * width),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 11),
//           Divider(color: Color(0xFFF5F5F5), thickness: 1),
//         ],
//       ),
//     );
//   }
// }
