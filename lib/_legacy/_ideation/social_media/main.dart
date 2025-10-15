// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:lms_app/_legacy/_ideation/clubhouse/main.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/multi_profile.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/ui/pages/home_page.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/app/configs/theme.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/app/resources/constant/named_routes.dart';
// // import 'package:lms_app/_legacy/_ideation/social_media/ui/pages/profile_page.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/splash/views/splash_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   await oneSignal();
//   runApp(const ProviderScope(child: MyApp()));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Social Media App',
//       theme: AppTheme.lightTheme,
//       debugShowCheckedModeBanner: false,
//       onGenerateRoute: (RouteSettings settings) {
//         switch (settings.name) {
//           case NamedRoutes.homeScreen:
//             return MaterialPageRoute(
//               builder: (context) => HomePage(),
//             );
//           case NamedRoutes.profileScreen:
//             return MaterialPageRoute(
//               builder: (context) => const MultiProfileCarouselScreen(),
//               // const ProfilePage(),
//             );
//           default:
//             return MaterialPageRoute(
//               builder: (context) => const SplashScreen(),
//               // const HomePage(),
//             );
//         }
//       },
//     );
//   }
// }
