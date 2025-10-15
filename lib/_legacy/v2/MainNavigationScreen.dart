// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatScreen.dart';
// import 'package:lms_app/_chukchuk/page/finder/MentorFinderScreen.dart';
// import 'package:lms_app/_chukchuk/page/history/CoffeeChatHistoryScreen.dart';
// import 'package:lms_app/_chukchuk/page/history/mentor/MentorCoffeeChatHistoryScreen.dart';
// import 'package:lms_app/_chukchuk/page/home/MentorHomeScreen.dart';
// import 'package:lms_app/_chukchuk/page/my/MyPageScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MenteeProfileScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorMenteeProfileTabs.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

// class CCNavigationScreen extends ConsumerStatefulWidget {
//   const CCNavigationScreen({super.key});

//   @override
//   _MainNavigationScreenState createState() => _MainNavigationScreenState();
// }

// class _MainNavigationScreenState extends ConsumerState<CCNavigationScreen> {
//   final PageController _pageController = PageController();
//   int _currentIndex = 0;

//   void _onItemTapped(int index) {
//     setState(() {
//       _currentIndex = index;
//       _pageController.animateToPage(index,
//           duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final user = ref.watch(currentUserProvider);
//     if (user == null) {
//       return const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(),
//         ),
//       );
//     }
//     return Scaffold(
//       body: PageView(
//         controller: _pageController,
//         physics: const NeverScrollableScrollPhysics(), // 스와이프 방지
//         children: [
//           CCMentorHomeScreen(),
//           // HomeScreen(),
//           MentorSearchScreen(),
//           false
//               ? MentorCoffeeChatHistoryScreen(mentorIdx: user.idx ?? 0)
//               : CoffeeChatHistoryScreen(
//                   userIdx: user.idx ?? 0,
//                 ),
//           // CoffeeChatScreen(),
//           CCMentorMenteeProfileScreen(user: user)
//           // CCMenteeProfileScreen(),
//           // MyPageScreen(),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: _onItemTapped,
//         selectedItemColor: Colors.black, // 선택된 아이콘 색상
//         unselectedItemColor: Colors.grey, // 비활성화 아이콘 색상
//         showSelectedLabels: true,
//         showUnselectedLabels: true,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Image(
//                 image: AssetImage('assets/images/ic_nav_home.png'),
//                 width: 24,
//                 height: 24),
//             //  Icon(Icons.home),
//             label: "홈",
//           ),
//           BottomNavigationBarItem(
//             icon: Image(
//                 image: AssetImage('assets/images/ic_nav_search.png'),
//                 width: 24,
//                 height: 24),
//             // Icon(Icons.search),
//             label: "멘토찾기",
//           ),
//           BottomNavigationBarItem(
//             icon: Image(
//                 image: AssetImage('assets/images/ic_nav_coffeechat.png'),
//                 width: 24,
//                 height: 24),
//             // Icon(
//             //   Icons.chat,
//             //   // Icons.emoji_events,
//             // ),
//             label: "커피챗 내역",
//             // "커피챗",
//           ),
//           BottomNavigationBarItem(
//             icon: Image(
//                 image: AssetImage('assets/images/ic_nav_mypage.png'),
//                 width: 24,
//                 height: 24),
//             // Stack(
//             //   children: [
//             //     const Icon(Icons.person),
//             //     Positioned(
//             //       right: 0,
//             //       top: 0,
//             //       child: Container(
//             //         width: 8,
//             //         height: 8,
//             //         decoration: BoxDecoration(
//             //           color: Colors.red,
//             //           shape: BoxShape.circle,
//             //         ),
//             //       ),
//             //     ),
//             //   ],
//             // ),
//             label: "마이페이지",
//           ),
//         ],
//       ),
//     );
//   }
// }
