// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/home/HomeScreen.dart';
// import 'package:lms_app/_chukchuk/page/home/MentorHomeScreen.dart';
// import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
// import 'package:lms_app/_chukchuk/page/onboarding/OnboardingScreen.dart';
// import 'package:lms_app/_chukchuk/page/login/LoginScreen.dart';
// import 'package:lms_app/_chukchuk/page/splash/SplashScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/LoginScreen.dart';

// import 'package:logger/logger.dart';

// /// **📌 AuthChecker: 로그인 여부 확인 후 라우팅**
// class AuthChecker extends ConsumerStatefulWidget {
//   const AuthChecker({super.key});

//   @override
//   _AuthCheckerState createState() => _AuthCheckerState();
// }

// class _AuthCheckerState extends ConsumerState<AuthChecker> {
//   bool _isSplashFinished = false;

//   @override
//   void initState() {
//     super.initState();
//     _showSplashScreen();
//   }

//   /// **⏳ 3.5초 동안 스플래시 화면 유지**
//   Future<void> _showSplashScreen() async {
//     await Future.delayed(const Duration(milliseconds: 3500));
//     setState(() {
//       _isSplashFinished = true;
//     });

//     // ✅ `loadUserData()` 호출 (data 상태에서 user 확인 후 FCM 업데이트)
//     ref.read(authControllerProvider.notifier).loadUserData(context: context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authState = ref.watch(authControllerProvider);

//     // ✅ 최소 3.5초 동안 스플래시 화면 유지
//     if (!_isSplashFinished) {
//       return const SplashScreen();
//     }

//     return authState.when(
//       loading: () => const SplashScreen(), // ✅ 추가 로딩 시에도 스플래시 유지
//       error: (e, _) => Center(child: Text('❌ 오류 발생: ${e.toString()}')),
//       data: (user) {
//         Logger().i("🔥 AuthChecker: ${user?.toJson()}");

//         if (user == null) {
//           return const OnboardingScreen(); // ✅ 로그인된 경우 홈 화면으로 이동
//           // LoginScreen(); // ✅ 로그인 정보가 없으면 로그인 화면으로 이동
//         }

//         // ✅ 로그인 성공 시 FCM 토큰 업데이트
//         _updateFcmToken(user.id);

//         return const CCNavigationScreen();
//         //  OnboardingScreen(); // ✅ 로그인된 경우 홈 화면으로 이동
//       },
//     );
//   }

//   /// **✅ FCM 토큰 업데이트 (로그인 성공 후)**
//   Future<void> _updateFcmToken(String userId) async {
//     final authController = ref.read(authControllerProvider.notifier);
//     final fcmToken = await FirebaseMessaging.instance.getToken();

//     if (fcmToken != null) {
//       Logger().i("📡 FCM 토큰 업데이트: $fcmToken");
//       await authController.updateFcmToken(userId, fcmToken);
//     } else {
//       Logger().w("⚠️ FCM 토큰을 가져올 수 없음");
//     }
//   }
// }

// // class AuthChecker extends ConsumerStatefulWidget {
// //   const AuthChecker({super.key});

// //   @override
// //   _AuthCheckerState createState() => _AuthCheckerState();
// // }

// // class _AuthCheckerState extends ConsumerState<AuthChecker> {
// //   bool _isSplashFinished = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _showSplashScreen();
// //   }

// //   /// **⏳ 3.5초 동안 스플래시 화면 유지**
// //   Future<void> _showSplashScreen() async {
// //     await Future.delayed(const Duration(milliseconds: 3500));
// //     setState(() {
// //       _isSplashFinished = true;
// //     });
// //     // ✅ 로그인한 경우 FCM 토큰 최신화
// //     final authController = ref.read(authControllerProvider.notifier);
// //     final user = ref.read(currentUserProvider);
// //     Logger().i("🔥 AuthChecker: ${user?.toJson()}");

// //     if (user != null) {
// //       final fcmToken = await FirebaseMessaging.instance.getToken();
// //       if (fcmToken != null) {
// //         await authController.updateFcmToken(user.id, fcmToken);
// //       }
// //     }
// //     // ✅ `context`를 사용하여 `loadUserData()` 호출
// //     ref.read(authControllerProvider.notifier).loadUserData(context: context);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final authState = ref.watch(authControllerProvider);

// //     // ✅ 최소 3.5초 동안 스플래시 화면 유지

// //     if (!_isSplashFinished) {
// //       return const SplashScreen();
// //     }

// //     return authState.when(
// //       loading: () => const SplashScreen(), // ✅ 추가 로딩 시에도 스플래시 유지
// //       error: (e, _) => Center(child: Text('❌ 오류 발생: ${e.toString()}')),
// //       data: (user) {
// //         Logger().i("🔥 AuthChecker: ${user?.toJson()}");
// //         if (user == null) {
// //           return const LoginScreen(); // ✅ 로그인 정보가 없으면 로그인 화면으로 이동
// //         } else {
// //           return const OnboardingScreen();
// //           // const CommonProfileRegisterScreen(); // ✅ 로그인된 경우 홈 화면으로 이동
// //           // CCNavigationScreen();
// //           // CCMentorHomeScreen();
// //           // CCHomeScreen();
// //           // HomeScreen(); // ✅ 로그인된 경우 홈 화면으로 이동
// //         }
// //       },
// //     );
// //   }
// // }

// // class AuthChecker extends ConsumerWidget {
// //   const AuthChecker({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final authState = ref.watch(authControllerProvider);

// //     return authState.when(
// //       loading: () => const SplashScreen(), // ✅ 로딩 중이면 스플래시 화면 표시
// //       error: (e, _) => Center(child: Text('❌ 오류 발생: ${e.toString()}')),
// //       data: (user) {
// //         if (user == null) {
// //           return const LoginScreen(); // ✅ 로그인 정보가 없으면 로그인 화면으로 이동
// //         } else {
// //           return const HomeScreen(); // ✅ 로그인된 경우 홈 화면으로 이동
// //         }
// //       },
// //     );
// //   }
// // }
