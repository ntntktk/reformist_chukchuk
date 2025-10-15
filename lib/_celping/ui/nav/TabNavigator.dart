// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'home_page.dart'; // 홈 페이지
// import 'search_page.dart'; // 검색 페이지
// import 'celping_page.dart'; // Celping 페이지
// import 'my_celping_page.dart'; // MyCelping 페이지
// import 'profile_page.dart'; // 프로필 페이지

// class TabNavigator extends StatefulWidget {
//   @override
//   _TabNavigatorState createState() => _TabNavigatorState();
// }

// class _TabNavigatorState extends State<TabNavigator> {
//   int _currentIndex = 0;

//   final List<GoRouter> _tabs = [
//     GoRouter(
//       initialLocation: '/home',
//       routes: [
//         GoRoute(
//           path: '/home',
//           builder: (context, state) => HomePage(),
//         ),
//       ],
//     ),
//     GoRouter(
//       initialLocation: '/search',
//       routes: [
//         GoRoute(
//           path: '/search',
//           builder: (context, state) => SearchPage(),
//         ),
//       ],
//     ),
//     GoRouter(
//       initialLocation: '/celping',
//       routes: [
//         GoRoute(
//           path: '/celping',
//           builder: (context, state) => CelpingPage(),
//         ),
//       ],
//     ),
//     GoRouter(
//       initialLocation: '/myCelping',
//       routes: [
//         GoRoute(
//           path: '/myCelping',
//           builder: (context, state) => MyCelpingPage(),
//         ),
//       ],
//     ),
//     GoRouter(
//       initialLocation: '/profile',
//       routes: [
//         GoRoute(
//           path: '/profile',
//           builder: (context, state) => ProfilePage(),
//         ),
//       ],
//     ),
//   ];

//   final List<String> _titles = [
//     'Home',
//     'Search',
//     'Celping',
//     'My Celping',
//     'Profile',
//   ];

//   final List<String> _lottieFiles = [
//     'assets/json/icon-home.json',
//     'assets/json/icon-celper.json',
//     'assets/json/icon-celping.json',
//     'assets/json/icon-mycelping.json',
//     'assets/json/icon-mypage.json',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: _currentIndex,
//         children: _tabs
//             .map((router) => Router(routerDelegate: router.routerDelegate))
//             .toList(),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         type: BottomNavigationBarType.fixed,
//         items: List.generate(
//           _titles.length,
//           (index) => BottomNavigationBarItem(
//             icon: Lottie.asset(
//               _lottieFiles[index],
//               width: 24,
//               height: 24,
//               repeat: false,
//               animate: _currentIndex == index,
//             ),
//             label: _titles[index],
//           ),
//         ),
//       ),
//     );
//   }
// }
