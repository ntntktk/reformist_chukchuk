// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// // import 'back_title_home.dart'; // Replace with your actual header component import
// // import 'celper_point_management_navigator.dart'; // Replace with the correct navigator import
// // import 'package:recoil/recoil.dart'; // Replace with the correct Recoil library import

// class PointManagementView extends StatefulWidget {
//   final Function navigation;

//   const PointManagementView({Key? key, required this.navigation})
//       : super(key: key);

//   @override
//   _PointManagementViewState createState() => _PointManagementViewState();
// }

// class _PointManagementViewState extends State<PointManagementView> {
//   late String dateTime;
//   Map<String, dynamic> userInfo = {}; // Replace with your user info state logic

//   @override
//   void initState() {
//     super.initState();
//     _initializeDateTime();
//   }

//   void _initializeDateTime() {
//     final today = DateTime.now();
//     setState(() {
//       dateTime =
//           DateFormat('yyyy-MM-dd').format(today); // Format date as YYYY-MM-DD
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             BackTitleHome(
//               navigation: widget.navigation,
//               title: '셀핑이용권 관리',
//               resetName: 'Home',
//             ),
//             Expanded(
//               child: CelperPointManagementNavigator(
//                 navigation: widget.navigation,
//                 celperIdx:
//                     userInfo['idx'] ?? 0, // Replace with actual user info
//                 dateTime: dateTime,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
