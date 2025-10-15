// import 'package:flutter/material.dart';
// import 'package:your_project_name/components/back_title_home.dart';
// import 'package:your_project_name/components/view_read_alarm.dart';

// class Alarm extends StatefulWidget {
//   final dynamic navigation;
//   final dynamic route;

//   const Alarm({Key? key, this.navigation, this.route}) : super(key: key);

//   @override
//   _AlarmState createState() => _AlarmState();
// }

// class _AlarmState extends State<Alarm> {
//   @override
//   void initState() {
//     super.initState();
//     // 초기화 로직 추가 가능
//   }

//   Widget buildBody() {
//     return Column(
//       children: [
//         BackTitleHome(
//           navigation: widget.navigation,
//           title: '알림',
//           resetName: 'Home',
//         ),
//         Expanded(
//           child: ViewReadAlarm(
//             celperIdx: 1, // 사용자 ID를 여기에 대체 필요
//             navigation: widget.navigation,
//           ),
//         ),
//       ],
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
