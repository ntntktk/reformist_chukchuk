// import 'package:flutter/material.dart';
// // import 'package:your_project_name/components/header/back_title_home.dart';
// // import 'package:your_project_name/navigator/top_navigator.dart';
// // import 'package:your_project_name/state/recoil/celper_info.dart';
// // import 'package:flutter_recoil/flutter_recoil.dart';

// class Follow extends StatefulWidget {
//   final Map<String, dynamic>? routeParams;
//   final Function? navigation;

//   const Follow({Key? key, this.routeParams, this.navigation}) : super(key: key);

//   @override
//   _FollowState createState() => _FollowState();
// }

// class _FollowState extends State<Follow> {
//   late int celperIdx;
//   late String? navigationTo;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize celperIdx from route params or Recoil state
//     celperIdx = widget.routeParams?['celperIdx'] ?? Recoil.read(celperInfo).idx;
//     navigationTo = widget.routeParams?['to'];
//     debugPrint('celperIdx: $celperIdx');
//   }

//   // Build the main body
//   Widget buildBody(BuildContext context) {
//     return Column(
//       children: [
//         // Back title header
//         BackTitleHome(
//           navigation: widget.navigation,
//           title: '팔로우', // "Follow"
//           resetName: 'Home',
//         ),
//         // Top navigation for Follow section
//         Expanded(
//           child: FollowNavigator(
//             navigation: widget.navigation,
//             celperIdx: celperIdx,
//             to: navigationTo,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       top: true,
//       child: Scaffold(
//         body: buildBody(context),
//       ),
//     );
//   }
// }
