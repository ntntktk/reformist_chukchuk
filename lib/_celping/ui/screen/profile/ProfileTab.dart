// import 'package:flutter/material.dart';
// // import 'package:your_app/services/celping_service.dart'; // Import your service
// // import 'package:your_app/components/view_profile_simple_info.dart'; // Import your component
// // import 'package:your_app/components/view_wave.dart'; // Import your component
// // import 'package:your_app/components/view_count.dart'; // Import your component
// import 'package:hive/hive.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'dart:convert';

// import 'package:lms_app/_data/_review/celping/celping.dart';

// class ProfileTab extends StatefulWidget {
//   final dynamic navigation;
//   final dynamic route;

//   const ProfileTab({Key? key, required this.navigation, required this.route})
//       : super(key: key);

//   @override
//   _ProfileTabState createState() => _ProfileTabState();
// }

// class _ProfileTabState extends State<ProfileTab> {
//   bool processing = false;
//   bool scrolled = false;
//   bool another = false;
//   dynamic celper;
//   bool baseRefresh = false;
//   bool imgRefresh = false;

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     await _getCelper();
//     if (widget.route['params'] != null) {
//       setState(() {
//         another = true;
//       });
//     }
//   }

//   Future<void> _getCelper() async {
//     dynamic idx = widget.route['params']?['another']?['idx'];
//     if (idx == null) {
//       // Retrieve user info from storage if no idx is provided
//       final userInfo = await getStoredUserInfo();
//       // CelpingService.getStoredUserInfo();
//       idx = userInfo['idx'];
//       setState(() {
//         another = false;
//       });
//     }

//     final response =
//         await AuthService(apiClient: apiClient).getCelperByIdx(idx);
//     // CelpingService.getCelperByIdx(idx);
//     if (response?.data['idx'] == idx) {
//       setState(() {
//         celper = response?.data;
//       });
//     }
//   }

//   void _scrollEvent(ScrollNotification scrollNotification) {
//     setState(() {
//       scrolled = scrollNotification.metrics.pixels > 20;
//     });
//   }

//   Widget buildBody() {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           if (celper != null)
//             ViewProfileSimpleInfo(celperInfo: celper, scrolled: scrolled),
//           const ViewWave(),
//           if (celper != null) ViewCount(celperInfos: celper),
//           const SizedBox(height: 16),
//           _buildButtons(),
//         ],
//       ),
//     );
//   }

//   Widget _buildButtons() {
//     return Column(
//       children: [
//         _buildButton(
//           text: '프로필 보기',
//           backgroundColor: const Color(0xFF736BAF),
//           textColor: Colors.white,
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('ProfileView');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '기본정보 수정',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation
//                 .pushNamed('ModifyDefaultInfo', arguments: {'celper': celper});
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '요청서 템플릿 관리',
//           textColor: const Color(0xFF28A745),
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation
//                 .pushNamed('Template', arguments: {'celper': celper});
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 20),
//         _buildButton(
//           text: '셀핑 이용권 관리',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('PointManagementView');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '셀퍼 차단 관리',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('BlockProfile');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '공지사항',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('Notice');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '고객센터',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('CustomCenter');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         _buildButton(
//           text: '앱 설정',
//           onPressed: () {
//             if (processing) return;
//             setState(() => processing = true);
//             widget.navigation.pushNamed('Setting');
//             Future.delayed(const Duration(milliseconds: 1000), () {
//               setState(() => processing = false);
//             });
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buildButton({
//     required String text,
//     Color backgroundColor = const Color(0xFFF5F5F5),
//     Color textColor = const Color(0xFF2E2E2E),
//     required VoidCallback onPressed,
//   }) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: backgroundColor,
//         foregroundColor: textColor,
//         // primary: backgroundColor,
//         // onPrimary: textColor,
//         minimumSize: const Size.fromHeight(46),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
//       ),
//       onPressed: onPressed,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(text,
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           const Icon(Icons.arrow_forward_ios, size: 16),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('마이페이지'),
//         backgroundColor: const Color(0xFF736BAF),
//         centerTitle: true,
//       ),
//       body: buildBody(),
//     );
//   }

//   Future<Map<String, dynamic>?> getUserInfo() async {
//     try {
//       final box = await Hive.openBox('userBox');
//       final userInfoString = box.get('userInfo');
//       if (userInfoString != null) {
//         return jsonDecode(userInfoString);
//       }
//       return null;
//     } catch (e) {
//       print("Error retrieving userInfo: $e");
//       return null;
//     }
//   }

//   getStoredUserInfo() async {}
// }
