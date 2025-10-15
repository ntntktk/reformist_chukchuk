// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lms_app/_legacy/_ideation/coffeechat/pages/celping_home.dart';
// import 'package:lms_app/_legacy/_ideation/gig_worker_goal_feed/gig_worker_goal_feed_widget.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/CoffeeChat.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/Community.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/DisquietCommunity.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/DoDomino.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/RollingPaper.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/Tetris.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/app/configs/colors.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/app/configs/theme.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/multi_profile.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/ui/bloc/post_cubit.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/ui/widgets/card_post.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/ui/widgets/clip_status_bar.dart';
// import 'package:lms_app/_legacy/_ideation/ui/CelpingHome.dart';
// import 'package:lms_app/_legacy/_ideation/ui/CelpingHomeRef.dart';
// import 'package:lms_app/_legacy/_ideation/ui/ExpertProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/InterestSelectionScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/QuestionDetailScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/intro/intro.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/splash/views/splash_screen.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/splash/SplashScreen.dart';

// import '../widgets/custom_app_bar.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   // const HomePage({Key? key}) : super(key: key);

//   int _selectedIndex = 0;

//   final List<Widget> _pages = [
//     // SplashScreen(),
//     // IntroScreen1(appTitle: 'Thrive', items: [
//     //   // IntroScreen1(appTitle: 'My App', items: [
//     //   IntroItem(
//     //     icon: Icons.trending_up,
//     //     description: 'Level up your skills & career growth!',
//     //     backgroundColor: Color(0xFF1E3A8A), // 딥 블루 (신뢰 & 전문성)
//     //     textColor: Colors.white,
//     //   ),
//     //   IntroItem(
//     //     icon: Icons.connect_without_contact,
//     //     description: 'Network with top experts & mentors.',
//     //     backgroundColor: Color(0xFF10B981), // 에메랄드 그린 (성장 & 연결)
//     //     textColor: Colors.black,
//     //   ),
//     //   IntroItem(
//     //     icon: Icons.lightbulb,
//     //     description: 'Gain real insights & expert knowledge.',
//     //     backgroundColor: Colors.amber,
//     //     textColor: Colors.black,
//     //   ),
//     //   IntroItem(
//     //     icon: Icons.bolt,
//     //     description: 'Take action. Make your impact.',
//     //     backgroundColor: Colors.deepOrange,
//     //     textColor: Colors.white,
//     //   ),
//     //   IntroItem(
//     //     icon: Icons.star,
//     //     description: 'Join a thriving community of doers.',
//     //     backgroundColor: Color(0xFF4B5563), // 딥 그레이 (전문성)
//     //     textColor: Colors.white,
//     //   ),
//     //   // IntroItem(
//     //   //   icon: Icons.rocket_launch,
//     //   //   description: 'Blast off into awesomeness!',
//     //   //   backgroundColor: const Color.fromARGB(255, 8, 49, 232),
//     //   //   textColor: Colors.white,
//     //   // ),
//     //   // IntroItem(
//     //   //   icon: Icons.emoji_nature,
//     //   //   description: 'Unleash your inner unicorn',
//     //   //   backgroundColor: Colors.pink,
//     //   //   textColor: Colors.black,
//     //   // ),
//     //   // IntroItem(
//     //   //   icon: Icons.brightness_7,
//     //   //   description: 'Get ready to shine bright',
//     //   //   backgroundColor: const Color.fromARGB(255, 2, 2, 2),
//     //   //   textColor: Colors.white,
//     //   // ),
//     //   // IntroItem(
//     //   //   icon: Icons.auto_awesome,
//     //   //   description: 'Become the hero of your story',
//     //   //   backgroundColor: Color(0xFFFFE5B4),
//     //   //   textColor: Colors.black,
//     //   // ),
//     //   // IntroItem(
//     //   //   icon: Icons.auto_fix_high,
//     //   //   description: 'Abracadabra! Magic awaits',
//     //   //   backgroundColor: Colors.orange,
//     //   //   textColor: Colors.white,
//     //   // ),
//     // ]),
//     ChukChukHome(),
//     // ThriveHome(),
//     // CelpingHome(),
//     // CelpingHomeScreen(),
//     ExpertProfileScreen(
//       expertId: 'null',
//       //  'expertId',
//     ),
//     QuestionDetailScreen(
//         questionId: 'questionId',
//         title: 'title',
//         content: 'content',
//         likes: 100,
//         commentsCount: 10),

//     InterestSelectionScreen(),
//     // DisquietCommunityScreen(),
//     TetrisScreen(),
//     // CoffeeChatScreen(),
//     MultiProfileCarouselScreen(),
//     DoDominoScreen(),
//     AziteCommunityPage(),
//     // AziteRedditStyleCommunityPage(),
//     // CommunityPage(),
//     // TODO:
//     // HomeScreen(),
//     RollingPaperScreen(),
//     GigWorkerGoalFeedWidget(),
//     // DiscoverScreen(),
//     // InboxScreen(),
//     // ProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         statusBarIconBrightness: Brightness.dark,
//       ),
//     );
//     return Scaffold(
//       body: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           _pages[_selectedIndex],
//           // SingleChildScrollView(
//           //   child: Padding(
//           //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
//           //     child: Column(
//           //       children: [
//           //         const SizedBox(height: 12),
//           //         _buildCustomAppBar(context),
//           //         const SizedBox(height: 18),
//           //         BlocProvider(
//           //           create: (context) => PostCubit()..getPosts(),
//           //           child: BlocBuilder<PostCubit, PostState>(
//           //             builder: (context, state) {
//           //               if (state is PostError) {
//           //                 return Center(child: Text(state.message));
//           //               } else if (state is PostLoaded) {
//           //                 return Column(
//           //                   children: state.posts
//           //                       .map((post) => GestureDetector(
//           //                             child: CardPost(post: post),
//           //                           ))
//           //                       .toList(),
//           //                 );
//           //               } else {
//           //                 return const Center(
//           //                     child: CircularProgressIndicator());
//           //               }
//           //             },
//           //           ),
//           //         ),
//           //       ],
//           //     ),
//           //   ),
//           // ),
//           _buildBackgroundGradient(),
//           Positioned(
//             bottom: 91,
//             child: Transform.rotate(
//               angle: 11,
//               child: ClipPath(
//                 clipper: ClipStatusBar(),
//                 child: Container(
//                   height: 110,
//                   width: 40,
//                   color: AppColors.blackColor,
//                   child: const Icon(
//                     Icons.add,
//                     size: 24,
//                     color: AppColors.whiteColor,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           _buildBottomNavBar(),
//         ],
//       ),
//     );
//   }

//   Container _buildBottomNavBar() {
//     return Container(
//       width: double.infinity,
//       height: 110,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       margin: const EdgeInsets.only(right: 24, left: 24, bottom: 16),
//       decoration: BoxDecoration(
//         color: AppColors.whiteColor,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           _buildItemBottomNavBar(
//             "assets/images/ic_home.png",
//             "Home",
//             0,
//           ),
//           _buildItemBottomNavBar(
//             "assets/images/ic_discorvery.png",
//             "Discover",
//             1,
//           ),
//           _buildItemBottomNavBar(
//             "assets/images/ic_inbox.png",
//             "Inbox",
//             2,
//           ),
//           _buildItemBottomNavBar(
//             "assets/images/ic_profile.png",
//             "Profile",
//             3,
//           ),
//           // _buildItemBottomNavBar("assets/images/ic_home.png", "Home", true),
//           // _buildItemBottomNavBar(
//           //     "assets/images/ic_discorvery.png", "Discover", false),
//           // _buildItemBottomNavBar("assets/images/ic_inbox.png", "Inbox", false),
//           // _buildItemBottomNavBar(
//           //     "assets/images/ic_profile.png", "Profile", false),
//         ],
//       ),
//     );
//   }

//   Widget _buildItemBottomNavBar(String icon, String title, int index) {
//     bool isSelected = _selectedIndex == index;
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedIndex = index;
//         });
//       },
//       child: Container(
//         width: 70,
//         height: 70,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(24),
//           color: isSelected ? AppColors.whiteColor : Colors.transparent,
//           boxShadow: [
//             if (isSelected)
//               BoxShadow(
//                 color: AppColors.blackColor.withOpacity(0.1),
//                 blurRadius: 35,
//                 offset: const Offset(0, 10),
//               ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               icon,
//               width: 24,
//               height: 24,
//               color: isSelected ? AppColors.purpleColor : AppColors.blackColor,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: AppTheme.blackTextStyle.copyWith(
//                 fontWeight: AppTheme.bold,
//                 fontSize: 12,
//                 color:
//                     isSelected ? AppColors.purpleColor : AppColors.blackColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   // _buildItemBottomNavBar(String icon, String title, bool selected) {
//   //   return Container(
//   //     width: 70,
//   //     height: 70,
//   //     decoration: BoxDecoration(
//   //       borderRadius: BorderRadius.circular(24),
//   //       color: selected ? AppColors.whiteColor : Colors.transparent,
//   //       boxShadow: [
//   //         if (selected)
//   //           BoxShadow(
//   //             color: AppColors.blackColor.withOpacity(0.1),
//   //             blurRadius: 35,
//   //             offset: const Offset(0, 10),
//   //           ),
//   //       ],
//   //     ),
//   //     child: Column(
//   //       mainAxisAlignment: MainAxisAlignment.center,
//   //       children: [
//   //         Image.asset(
//   //           icon,
//   //           width: 24,
//   //           height: 24,
//   //           color: selected ? AppColors.purpleColor : AppColors.blackColor,
//   //         ),
//   //         const SizedBox(height: 4),
//   //         Text(
//   //           title,
//   //           style: AppTheme.blackTextStyle.copyWith(
//   //             fontWeight: AppTheme.bold,
//   //             fontSize: 12,
//   //             color: selected ? AppColors.purpleColor : AppColors.blackColor,
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }

//   _buildBackgroundGradient() => Container(
//         width: double.infinity,
//         height: 150,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(colors: [
//             AppColors.whiteColor.withOpacity(0),
//             AppColors.whiteColor.withOpacity(0.8),
//           ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
//         ),
//       );

//   CustomAppBar _buildCustomAppBar(BuildContext context) {
//     return CustomAppBar(
//       child: Row(
//         children: [
//           const SizedBox(width: 8),
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.blackColor.withOpacity(0.2),
//                   blurRadius: 35,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Image.asset(
//               'assets/images/ic_logo.png',
//               width: 40,
//               height: 40,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Image.asset("assets/images/ic_notification.png",
//               width: 24, height: 24),
//           const SizedBox(width: 12),
//           Image.asset("assets/images/ic_search.png", width: 24, height: 24),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(35),
//               color: AppColors.backgroundColor,
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 32,
//                   height: 32,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: AppColors.whiteColor,
//                       width: 1,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.blackColor.withOpacity(0.1),
//                         blurRadius: 10,
//                         offset: const Offset(0, 10),
//                       ),
//                     ],
//                     image: const DecorationImage(
//                       fit: BoxFit.cover,
//                       image: AssetImage(
//                         "assets/images/img_profile.jpeg",
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   "Sajon.co",
//                   style: AppTheme.blackTextStyle
//                       .copyWith(fontWeight: AppTheme.bold, fontSize: 12),
//                 ),
//                 const SizedBox(width: 2),
//                 Image.asset(
//                   "assets/images/ic_checklist.png",
//                   width: 16,
//                 ),
//                 const SizedBox(width: 4),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// // 개별 화면 페이지 예제
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
//         child: Column(
//           children: [
//             const SizedBox(height: 12),
//             _buildCustomAppBar(context),
//             const SizedBox(height: 18),
//             BlocProvider(
//               create: (context) => PostCubit()..getPosts(),
//               child: BlocBuilder<PostCubit, PostState>(
//                 builder: (context, state) {
//                   if (state is PostError) {
//                     return Center(child: Text(state.message));
//                   } else if (state is PostLoaded) {
//                     return Column(
//                       children: state.posts
//                           .map((post) => GestureDetector(
//                                 child: CardPost(post: post),
//                               ))
//                           .toList(),
//                     );
//                   } else {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//     // Center(child: Text("Home Screen", style: TextStyle(fontSize: 24)));
//   }

//   Widget _buildCustomAppBar(BuildContext context) {
//     return CustomAppBar(
//       child: Row(
//         children: [
//           const SizedBox(width: 8),
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.blackColor.withOpacity(0.2),
//                   blurRadius: 35,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Image.asset(
//               'assets/images/ic_logo.png',
//               width: 40,
//               height: 40,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Image.asset("assets/images/ic_notification.png",
//               width: 24, height: 24),
//           const SizedBox(width: 12),
//           Image.asset("assets/images/ic_search.png", width: 24, height: 24),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(35),
//               color: AppColors.backgroundColor,
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 32,
//                   height: 32,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: AppColors.whiteColor,
//                       width: 1,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.blackColor.withOpacity(0.1),
//                         blurRadius: 10,
//                         offset: const Offset(0, 10),
//                       ),
//                     ],
//                     image: const DecorationImage(
//                       fit: BoxFit.cover,
//                       image: AssetImage(
//                         "assets/images/img_profile.jpeg",
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   "Sajon.co",
//                   style: AppTheme.blackTextStyle
//                       .copyWith(fontWeight: AppTheme.bold, fontSize: 12),
//                 ),
//                 const SizedBox(width: 2),
//                 Image.asset(
//                   "assets/images/ic_checklist.png",
//                   width: 16,
//                 ),
//                 const SizedBox(width: 4),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// class DiscoverScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//         child: Text("Discover Screen", style: TextStyle(fontSize: 24)));
//   }
// }

// class InboxScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text("Inbox Screen", style: TextStyle(fontSize: 24)));
//   }
// }

// class ProfileScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//         child: Text("Profile Screen", style: TextStyle(fontSize: 24)));
//   }
// }
