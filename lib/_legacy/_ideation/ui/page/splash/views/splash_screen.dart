// // import 'package:coffee_splashscreen/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/intro/intro.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/splash/constants.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:lottie/lottie.dart';
// import 'package:nb_utils/nb_utils.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({Key? key}) : super(key: key);

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _coffeeController;
//   bool copAnimated = false;
//   bool animateCafeText = false;

//   @override
//   void initState() {
//     super.initState();
//     _coffeeController = AnimationController(vsync: this);
//     _coffeeController.addListener(() {
//       if (_coffeeController.value > 0.7) {
//         _coffeeController.stop();
//         copAnimated = true;
//         setState(() {});
//         Future.delayed(const Duration(seconds: 1), () {
//           animateCafeText = true;
//           setState(() {});
//         });
//       }
//     });
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _coffeeController.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     var screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: cafeBrown,
//       body: Stack(
//         children: [
//           // White Container top half
//           AnimatedContainer(
//             duration: const Duration(seconds: 1),
//             height: copAnimated ? screenHeight / 1.9 : screenHeight,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(
//                   bottom: Radius.circular(copAnimated ? 40.0 : 0.0)),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Visibility(
//                   visible: !copAnimated,
//                   child: Lottie.asset(
//                     'assets/coffeesplash.json',
//                     controller: _coffeeController,
//                     onLoaded: (composition) {
//                       _coffeeController
//                         ..duration = composition.duration
//                         ..forward();
//                     },
//                   ),
//                 ),
//                 Visibility(
//                   visible: copAnimated,
//                   child: Image.asset(
//                     'assets/coffeepic2.png',
//                     height: 190.0,
//                     width: 190.0,
//                   ),
//                 ),
//                 Center(
//                   child: AnimatedOpacity(
//                     opacity: animateCafeText ? 1 : 0,
//                     duration: const Duration(seconds: 1),
//                     child: Text('T H R I V E',
//                         // 'C A F É',
//                         style: GoogleFonts.aclonica(
//                             fontSize: 50.0, color: cafeBrown)
//                         //  TextStyle(fontSize: 50.0, color: cafeBrown),
//                         ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Text bottom part
//           Visibility(visible: copAnimated, child: const _BottomPart()),
//         ],
//       ),
//     );
//   }
// }

// class _BottomPart extends StatelessWidget {
//   const _BottomPart({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.bottomCenter,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 40.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Grow. Connect. Thrive.',

//               // 'Find The Best Coffee for You',
//               style: TextStyle(
//                   fontSize: 27.0,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white),
//             ),
//             const SizedBox(height: 30.0),
//             Text(
//               'Unlock your full potential with AI-powered networking, mentorship, and career insights.',
//               // 'Lorem ipsum dolor sit amet, adipiscing elit. '
//               // 'Nullam pulvinar dolor sed enim eleifend efficitur.',
//               style: TextStyle(
//                 fontSize: 15.0,
//                 color: Colors.white.withOpacity(0.8),
//                 height: 1.5,
//               ),
//             ),
//             const SizedBox(height: 50.0),
//             Align(
//               alignment: Alignment.centerRight,
//               child: Container(
//                 height: 85.0,
//                 width: 85.0,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.white, width: 2.0),
//                 ),
//                 child: const Icon(
//                   Icons.chevron_right,
//                   size: 50.0,
//                   color: Colors.white,
//                 ).onTap(() {
//                   NextScreen.iOS(
//                       context,
//                       IntroScreen1(appTitle: 'Thrive', items: [
//                         // IntroScreen1(appTitle: 'My App', items: [
//                         IntroItem(
//                           icon: Icons.trending_up,
//                           description: 'Level up your skills & career growth!',
//                           backgroundColor: Color(0xFF1E3A8A), // 딥 블루 (신뢰 & 전문성)
//                           textColor: Colors.white,
//                         ),
//                         IntroItem(
//                           icon: Icons.connect_without_contact,
//                           description: 'Network with top experts & mentors.',
//                           backgroundColor:
//                               Color(0xFF10B981), // 에메랄드 그린 (성장 & 연결)
//                           textColor: Colors.white,
//                           // textColor: Colors.black,
//                         ),
//                         IntroItem(
//                           icon: Icons.lightbulb,
//                           description: 'Gain real insights & expert knowledge.',
//                           backgroundColor: Colors.amber,
//                           textColor: Colors.black,
//                         ),
//                         IntroItem(
//                           icon: Icons.bolt,
//                           description: 'Take action. Make your impact.',
//                           backgroundColor: Colors.deepOrange,
//                           textColor: Colors.white,
//                         ),
//                         IntroItem(
//                           icon: Icons.star,
//                           description: 'Join a thriving community of doers.',
//                           backgroundColor: Color(0xFF4B5563), // 딥 그레이 (전문성)
//                           textColor: Colors.white,
//                         ),
//                       ]));
//                   // Navigator.push(
//                   //   context,
//                   //   MaterialPageRoute(
//                   //     builder: (context) => const HomeScreen(),
//                   //   ),
//                   // );
//                 }),
//               ),
//             ),
//             const SizedBox(height: 50.0 + kBottomNavigationBarHeight + 20.0),
//           ],
//         ),
//       ),
//     );
//   }
// }
