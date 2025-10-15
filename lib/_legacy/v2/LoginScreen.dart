// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// // import 'package:lms_app/auth/auth_service.dart'; // 🔥 NestJS + Supabase 연동 서비스
// import 'package:lms_app/_chukchuk/page/home/HomeScreen.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/home/MentorHomeScreen.dart';
// import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MenteeProfileScreen.dart';
// import 'package:lms_app/_legacy/v0/ProfileScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

// /// **📌 LoginScreen: 사용자 로그인 및 회원가입 화면**
// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController fullNameController =
//       TextEditingController(); // 회원가입 시 닉네임

//   bool isLoginMode = true; // 로그인/회원가입 모드 토글

//   /// **🚀 로그인 또는 회원가입 처리**
//   Future<void> _submit() async {
//     final authController = ref.read(authControllerProvider.notifier);

//     if (isLoginMode) {
//       await authController.signIn(
//           emailController.text, passwordController.text);
//     } else {
//       await authController.signUp(
//           emailController.text, passwordController.text);
//     }

//     final authState = ref.read(authControllerProvider);
//     authState.whenData((user) async {
//       if (user != null) {
//         final fcmToken = await FirebaseMessaging.instance.getToken();
//         if (fcmToken != null) {
//           await authController.updateFcmToken(user.id, fcmToken);
//         }
//         // 프로필 정보가 없으면 ProfileScreen으로 이동
//         if (user.fullName == null || user.fullName!.isEmpty) {
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => CCMenteeProfileScreen()
//                   // ProfileScreen(),
//                   ));
//         } else {
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => CCMentorHomeScreen()
//                   // CCHomeScreen(),
//                   ));
//         }
//       }
//     });
//   }

//   /// **🚀 소셜 로그인 처리**
//   Future<void> _handleSocialLogin(
//       Future<dynamic> Function() socialLoginMethod) async {
//     try {
//       await socialLoginMethod();
//       final authState = ref.read(authControllerProvider);
//       authState.whenData((user) {
//         if (user != null) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   user.fullName == null || user.fullName!.isEmpty
//                       ? CCMenteeProfileScreen()
//                       : CCNavigationScreen(),
//               // CCMentorHomeScreen(),
//             ),
//           );
//         }
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('소셜 로그인 실패: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authState = ref.watch(authControllerProvider);

//     return Scaffold(
//       backgroundColor: const Color(0xFF1D4EF0), // ✅ Primary 색상
//       appBar: AppBar(
//         toolbarHeight: 120,
//         backgroundColor: const Color(0xFF1D4EF0),
//         elevation: 0,
//         centerTitle: true,
//         title: Image.asset('assets/images/logo.png', width: 120), // ✅ 로고 이미지
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
//           child: Card(
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16.0)),
//             elevation: 8,
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Image.asset(
//                     'assets/images/logo_typo.png',
//                     width: 120,
//                     // 80,
//                   ), // ✅ 로고 아이콘
//                   const SizedBox(height: 16),

//                   // 이메일 입력
//                   TextField(
//                     controller: emailController,
//                     decoration: const InputDecoration(
//                         labelText: "이메일", border: OutlineInputBorder()),
//                   ),
//                   const SizedBox(height: 16),

//                   // 비밀번호 입력
//                   TextField(
//                     controller: passwordController,
//                     decoration: const InputDecoration(
//                         labelText: "비밀번호", border: OutlineInputBorder()),
//                     obscureText: true,
//                   ),
//                   const SizedBox(height: 16),

//                   // 회원가입 시 닉네임 입력 추가
//                   if (!isLoginMode)
//                     TextField(
//                       controller: fullNameController,
//                       decoration: const InputDecoration(
//                           labelText: "닉네임", border: OutlineInputBorder()),
//                     ),
//                   const SizedBox(height: 24),

//                   authState.when(
//                     loading: () => const CircularProgressIndicator(),
//                     data: (user) => ElevatedButton(
//                       onPressed: _submit,
//                       style: ElevatedButton.styleFrom(
//                         foregroundColor: Colors.white,
//                         backgroundColor:
//                             const Color(0xFF1D4EF0), // ✅ Primary 색상
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 48, vertical: 12),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8.0)),
//                       ),
//                       child: Text(isLoginMode ? "로그인" : "회원가입",
//                           style: const TextStyle(fontSize: 18)),
//                     ),
//                     error: (e, _) => Text('❌ 오류: ${e.toString()}'),
//                   ),

//                   const SizedBox(height: 16),

//                   // 로그인/회원가입 전환 버튼
//                   TextButton(
//                     onPressed: () => setState(() => isLoginMode = !isLoginMode),
//                     child: Text(
//                       isLoginMode ? "👉 회원가입 하기" : "🔄 로그인 하기",
//                       style: const TextStyle(color: Color(0xFF1D4EF0)),
//                     ),
//                   ),

//                   const Divider(height: 32, thickness: 1),
//                   const Text("또는 소셜 로그인",
//                       style:
//                           TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//                   const SizedBox(height: 16),

//                   // Google 로그인 버튼
//                   _buildSocialLoginButton(
//                     onPressed: () => _handleSocialLogin(() => ref
//                         .read(authControllerProvider.notifier)
//                         .signInWithGoogle()),
//                     icon: Icons.g_mobiledata,
//                     label: "Google로 로그인",
//                     color: Colors.white,
//                     // Colors.blueAccent,
//                   ),

//                   // Apple 로그인 버튼
//                   _buildSocialLoginButton(
//                     onPressed: () => _handleSocialLogin(() => ref
//                         .read(authControllerProvider.notifier)
//                         .signInWithApple()),
//                     icon: Icons.apple,
//                     label: "Apple로 로그인",
//                     color: Colors.black,
//                   ),

//                   // Kakao 로그인 버튼
//                   _buildSocialLoginButton(
//                     onPressed: () => _handleSocialLogin(() => ref
//                         .read(authControllerProvider.notifier)
//                         .signInWithKakao()),
//                     icon: Icons.chat,
//                     label: "Kakao로 로그인",
//                     color: Colors.amberAccent,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// **📌 소셜 로그인 버튼 공통 위젯**
//   Widget _buildSocialLoginButton(
//       {required VoidCallback onPressed,
//       required IconData icon,
//       required String label,
//       required Color color}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: ElevatedButton.icon(
//         onPressed: onPressed,
//         icon: Icon(icon, size: 24),
//         label: Text(label),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
//         ),
//       ),
//     );
//   }
// }
