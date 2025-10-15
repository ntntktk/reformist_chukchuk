// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';

// /// **📌 SplashScreen: 앱 실행 시 보여지는 로딩 화면**

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

// import 'package:lms_app/_chukchuk/page/login/LoginScreen.dart';

// /// **📌 SplashScreen: 앱 실행 시 보여지는 로딩 화면**
// class SplashScreen extends ConsumerStatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends ConsumerState<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateToNextScreen();
//   }

//   /// **🚀 앱 상태 확인 후 자동으로 화면 전환**
//   Future<void> _navigateToNextScreen() async {
//     await Future.delayed(const Duration(seconds: 2)); // ✅ 2초 대기

//     final authState = ref.read(authControllerProvider);
//     authState.whenData((user) {
//       if (user != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const CCNavigationScreen()
//               // CCMentorHomeScreen()
//               // CCHomeScreen()
//               // HomeScreen(),
//               ),
//         );
//       } else {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const LoginScreen()),
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.blueAccent, // ✅ 배경색 설정
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               'assets/images/logo.png', // ✅ 로고 이미지
//               width: 150,
//               height: 150,
//               fit: BoxFit.contain,
//             ),
//             const SizedBox(height: 24),
//             const CircularProgressIndicator(color: Colors.white), // ✅ 로딩 인디케이터
//             const SizedBox(height: 16),
//             const Text(
//               "앱을 불러오는 중...",
//               style: TextStyle(color: Colors.white, fontSize: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **📌 SplashScreen: Lottie 애니메이션을 사용한 풀스크린 스플래시 화면**
// // class SplashScreen extends ConsumerStatefulWidget {
// //   const SplashScreen({super.key});

// //   @override
// //   _SplashScreenState createState() => _SplashScreenState();
// // }

// // class _SplashScreenState extends ConsumerState<SplashScreen> {
// //   @override
// //   void initState() {
// //     super.initState();
// //     // _navigateToNextScreen();
// //   }

// //   // /// **🚀 앱 상태 확인 후 자동으로 화면 전환**
// //   // Future<void> _navigateToNextScreen() async {
// //   //   await Future.delayed(const Duration(seconds: 3)); // ✅ 3초 대기 (애니메이션 재생)

// //   //   final authState = ref.read(authControllerProvider);
// //   //   authState.whenData((user) {
// //   //     if (user != null) {
// //   //       Navigator.pushReplacement(
// //   //         context,
// //   //         MaterialPageRoute(builder: (context) => const HomeScreen()),
// //   //       );
// //   //     } else {
// //   //       Navigator.pushReplacement(
// //   //         context,
// //   //         MaterialPageRoute(builder: (context) => const LoginScreen()),
// //   //       );
// //   //     }
// //   //   });
// //   // }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.blueAccent, // ✅ 배경색
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Lottie.asset(
// //               'assets/animations/splash.json', // ✅ Lottie 애니메이션 파일
// //               width: 200,
// //               repeat: false, // ✅ 한 번만 재생
// //             ),
// //             const SizedBox(height: 16),
// //             const Text(
// //               "앱을 불러오는 중...",
// //               style: TextStyle(color: Colors.white, fontSize: 16),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // class SplashScreen extends StatelessWidget {
// // //   const SplashScreen({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.blueAccent, // ✅ 배경색 설정
// // //       body: Center(
// // //         child: Column(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             Image.asset('assets/logo.png', width: 120), // ✅ 로고 이미지
// // //             const SizedBox(height: 16),
// // //             const CircularProgressIndicator(color: Colors.white), // ✅ 로딩 인디케이터
// // //             const SizedBox(height: 16),
// // //             const Text(
// // //               "앱을 불러오는 중...",
// // //               style: TextStyle(color: Colors.white, fontSize: 16),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
