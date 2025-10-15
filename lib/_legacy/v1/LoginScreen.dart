// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// // import 'package:lms_app/auth/auth_service.dart'; // 🔥 NestJS + Supabase 연동 서비스
// import 'package:lms_app/_chukchuk/page/home/HomeScreen.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/home/MentorHomeScreen.dart';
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
//                 builder: (context) =>
//                     user.fullName == null || user.fullName!.isEmpty
//                         ? CCMenteeProfileScreen()
//                         // ProfileScreen()
//                         : CCMentorHomeScreen()
//                 //  CCHomeScreen(),
//                 ),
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
//                   // Text(isLoginMode ? "로그인" : "회원가입",
//                   //     style: Theme.of(context).textTheme.headlineSmall),
//                   // const SizedBox(height: 24),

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
//                     // const Color(0xFFB1FFC6), // ✅ Secondary 색상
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

// // class LoginScreen extends ConsumerStatefulWidget {
// //   const LoginScreen({super.key});

// //   @override
// //   _RedditStyledLoginScreenState createState() =>
// //       _RedditStyledLoginScreenState();
// // }

// // class _RedditStyledLoginScreenState extends ConsumerState<LoginScreen> {
// //   final TextEditingController emailController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //   final TextEditingController fullNameController =
// //       TextEditingController(); // For signup nickname

// //   bool isLoginMode = true; // Toggle for login/signup

// //   Future<void> _submit() async {
// //     final authController = ref.read(authControllerProvider.notifier);
// //     if (isLoginMode) {
// //       await authController.signIn(
// //           emailController.text, passwordController.text);
// //       final authState = ref.read(authControllerProvider);
// //       authState.whenData((user) async {
// //         if (user != null) {
// //           final fcmToken = await FirebaseMessaging.instance.getToken();
// //           if (fcmToken != null) {
// //             await authController.updateFcmToken(user.id, fcmToken);
// //           }
// //           if (user.fullName == null || user.fullName!.isEmpty) {
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(
// //                   builder: (context) => ProfileScreen(
// //                       // userId: user.id,
// //                       )),
// //             );
// //           } else {
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(builder: (context) => CCHomeScreen()),
// //             );
// //           }
// //         }
// //       });
// //     } else {
// //       await authController.signUp(
// //           emailController.text, passwordController.text);
// //       final authState = ref.read(authControllerProvider);
// //       authState.whenData((user) async {
// //         if (user != null) {
// //           final fcmToken = await FirebaseMessaging.instance.getToken();
// //           if (fcmToken != null) {
// //             await authController.updateFcmToken(user.id, fcmToken);
// //           }
// //           Navigator.pushReplacement(
// //             context,
// //             MaterialPageRoute(
// //                 builder: (context) => ProfileScreen(
// //                     // userId: user.id,
// //                     )),
// //           );
// //         }
// //       });
// //     }
// //   }

// //   Future<void> _handleSocialLogin(
// //       Future<dynamic> Function() socialLoginMethod) async {
// //     try {
// //       final authController = ref.read(authControllerProvider.notifier);
// //       // Call the social login method from your controller
// //       await socialLoginMethod();
// //       final authState = ref.read(authControllerProvider);
// //       authState.whenData((user) {
// //         if (user != null) {
// //           // If user's profile isn't complete, push to ProfileScreen
// //           if (user.fullName == null || user.fullName!.isEmpty) {
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(
// //                   builder: (context) => ProfileScreen(
// //                       // userId: user.id,
// //                       )),
// //             );
// //           } else {
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(builder: (context) => CCHomeScreen()),
// //             );
// //           }
// //         }
// //       });
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text('소셜 로그인 실패: $e')),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final authState = ref.watch(authControllerProvider);
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       appBar: AppBar(
// //         backgroundColor: Colors.black,
// //         elevation: 0,
// //         centerTitle: true,
// //         title: Text(
// //           "Reddit Login",
// //           style: TextStyle(color: Colors.white),
// //         ),
// //       ),
// //       body: Container(
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Colors.red.shade400, Colors.red.shade900],
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //           ),
// //         ),
// //         child: Center(
// //           child: SingleChildScrollView(
// //             padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
// //             child: Card(
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(16.0),
// //               ),
// //               elevation: 8,
// //               child: Padding(
// //                 padding: const EdgeInsets.all(24.0),
// //                 child: Column(
// //                   mainAxisSize: MainAxisSize.min,
// //                   children: [
// //                     // Reddit-style logo placeholder
// //                     Icon(Icons.reddit, size: 64, color: Colors.orange),
// //                     SizedBox(height: 16),
// //                     Text(
// //                       isLoginMode ? "로그인" : "회원가입",
// //                       style: Theme.of(context).textTheme.headlineSmall,
// //                     ),
// //                     SizedBox(height: 24),
// //                     TextField(
// //                       controller: emailController,
// //                       decoration: InputDecoration(
// //                         labelText: "이메일",
// //                         border: OutlineInputBorder(),
// //                       ),
// //                     ),
// //                     SizedBox(height: 16),
// //                     TextField(
// //                       controller: passwordController,
// //                       decoration: InputDecoration(
// //                         labelText: "비밀번호",
// //                         border: OutlineInputBorder(),
// //                       ),
// //                       obscureText: true,
// //                     ),
// //                     SizedBox(height: 16),
// //                     if (!isLoginMode)
// //                       TextField(
// //                         controller: fullNameController,
// //                         decoration: InputDecoration(
// //                           labelText: "닉네임",
// //                           border: OutlineInputBorder(),
// //                         ),
// //                       ),
// //                     SizedBox(height: 24),
// //                     authState.when(
// //                       loading: () => CircularProgressIndicator(),
// //                       data: (user) => user != null
// //                           ? Column(
// //                               children: [
// //                                 Text("👤 유저 정보"),
// //                                 Text("이메일: ${user.email}"),
// //                                 Text("ID: ${user.id}"),
// //                               ],
// //                             )
// //                           : ElevatedButton(
// //                               onPressed: _submit,
// //                               style: ElevatedButton.styleFrom(
// //                                 backgroundColor: Colors.redAccent,
// //                                 padding: EdgeInsets.symmetric(
// //                                     horizontal: 48, vertical: 12),
// //                                 shape: RoundedRectangleBorder(
// //                                   borderRadius: BorderRadius.circular(8.0),
// //                                 ),
// //                               ),
// //                               child: Text(
// //                                 isLoginMode ? "로그인" : "회원가입",
// //                                 style: TextStyle(fontSize: 18),
// //                               ),
// //                             ),
// //                       error: (e, _) => Text('❌ 오류: ${e.toString()}'),
// //                     ),
// //                     SizedBox(height: 16),
// //                     TextButton(
// //                       onPressed: () {
// //                         setState(() {
// //                           isLoginMode = !isLoginMode;
// //                         });
// //                       },
// //                       child: Text(
// //                         isLoginMode ? "👉 회원가입 하기" : "🔄 로그인 하기",
// //                         style: TextStyle(color: Colors.redAccent),
// //                       ),
// //                     ),
// //                     Divider(height: 32, thickness: 1),
// //                     Text(
// //                       "또는 소셜 로그인",
// //                       style:
// //                           TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// //                     ),
// //                     SizedBox(height: 16),
// //                     // Google Login Button
// //                     ElevatedButton.icon(
// //                       onPressed: () async {
// //                         await _handleSocialLogin(() => ref
// //                             .read(authControllerProvider.notifier)
// //                             .signInWithGoogle());
// //                       },
// //                       icon: Icon(Icons.g_mobiledata, size: 24),
// //                       label: Text("Google로 로그인"),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blueAccent,
// //                         padding:
// //                             EdgeInsets.symmetric(horizontal: 24, vertical: 12),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(8.0),
// //                         ),
// //                       ),
// //                     ),
// //                     SizedBox(height: 16),
// //                     // Apple Login Button
// //                     ElevatedButton.icon(
// //                       onPressed: () async {
// //                         await _handleSocialLogin(() => ref
// //                             .read(authControllerProvider.notifier)
// //                             .signInWithApple());
// //                       },
// //                       icon: Icon(Icons.apple, size: 24),
// //                       label: Text("Apple로 로그인"),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.black,
// //                         padding:
// //                             EdgeInsets.symmetric(horizontal: 24, vertical: 12),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(8.0),
// //                         ),
// //                       ),
// //                     ),
// //                     SizedBox(height: 16),
// //                     // Kakao Login Button
// //                     ElevatedButton.icon(
// //                       onPressed: () async {
// //                         await _handleSocialLogin(() => ref
// //                             .read(authControllerProvider.notifier)
// //                             .signInWithKakao());
// //                       },
// //                       icon: Icon(Icons.chat,
// //                           size: 24), // Replace with Kakao icon if available
// //                       label: Text("Kakao로 로그인"),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.amber,
// //                         padding:
// //                             EdgeInsets.symmetric(horizontal: 24, vertical: 12),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(8.0),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class LoginScreen extends ConsumerStatefulWidget {
// //   const LoginScreen({super.key});

// //   @override
// //   _LoginScreenState createState() => _LoginScreenState();
// // }

// // class _LoginScreenState extends ConsumerState<LoginScreen> {
// //   final TextEditingController emailController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //   final TextEditingController fullNameController =
// //       TextEditingController(); // 닉네임 (회원가입 전용)

// //   bool isLoginMode = true; // 🔄 로그인/회원가입 전환
// //   Future<void> _submit() async {
// //     final authController = ref.read(authControllerProvider.notifier);

// //     if (isLoginMode) {
// //       // 🔥 로그인 요청
// //       await authController.signIn(
// //           emailController.text, passwordController.text);

// //       // 로그인 성공 후 이동 처리
// //       final authState = ref.read(authControllerProvider);
// //       authState.whenData((user) {
// //         if (user != null) {
// //           if (user.fullName == null || user.fullName!.isEmpty) {
// //             // 닉네임이 없으면 프로필 등록 화면으로 이동
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(
// //                   builder: (context) => ProfileScreen(userId: user.id)),
// //             );
// //           } else {
// //             // 프로필이 있으면 홈 화면으로 이동
// //             Navigator.pushReplacement(
// //               context,
// //               MaterialPageRoute(
// //                 builder: (context) => CCHomeScreen(),
// //                 // HomeScreen(),
// //               ),
// //             );
// //           }
// //         }
// //       });
// //     } else {
// //       // 🔥 회원가입 요청
// //       await authController.signUp(
// //           emailController.text, passwordController.text);

// //       // 회원가입 후 자동으로 프로필 등록 화면으로 이동
// //       final authState = ref.read(authControllerProvider);
// //       authState.whenData((user) {
// //         if (user != null) {
// //           Navigator.pushReplacement(
// //             context,
// //             MaterialPageRoute(
// //                 builder: (context) => ProfileScreen(userId: user.id)),
// //           );
// //         }
// //       });
// //     }
// //   }
// //   // Future<void> _submit() async {
// //   //   final authController = ref.read(authControllerProvider.notifier);
// //   //   if (isLoginMode) {
// //   //     await authController.signIn(
// //   //         emailController.text, passwordController.text);
// //   //   } else {
// //   //     await authController.signUp(
// //   //         emailController.text, passwordController.text);
// //   //   }
// //   // }

// //   @override
// //   Widget build(BuildContext context) {
// //     final authState = ref.watch(authControllerProvider);

// //     return Scaffold(
// //       appBar: AppBar(title: const Text("🔑 로그인 / 회원가입")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           children: [
// //             TextField(
// //                 controller: emailController,
// //                 decoration: InputDecoration(labelText: '이메일')),
// //             TextField(
// //                 controller: passwordController,
// //                 decoration: InputDecoration(labelText: '비밀번호'),
// //                 obscureText: true),

// //             if (!isLoginMode) // 회원가입 모드일 때만 닉네임 입력
// //               TextField(
// //                   controller: fullNameController,
// //                   decoration: InputDecoration(labelText: '닉네임')),

// //             const SizedBox(height: 16),

// //             authState.when(
// //               loading: () => CircularProgressIndicator(),
// //               data: (user) => user != null
// //                   ? Column(
// //                       children: [
// //                         Text("👤 유저 정보"),
// //                         Text("이메일: ${user.email}"),
// //                         Text("ID: ${user.id}"),
// //                       ],
// //                     )
// //                   : ElevatedButton(
// //                       onPressed: _submit,
// //                       child: Text(isLoginMode ? "로그인" : "회원가입"),
// //                     ),
// //               error: (e, _) => Text('❌ 오류: ${e.toString()}'),
// //             ),

// //             const SizedBox(height: 16),

// //             // 🔄 로그인 / 회원가입 전환 버튼
// //             TextButton(
// //               onPressed: () {
// //                 setState(() {
// //                   isLoginMode = !isLoginMode;
// //                 });
// //               },
// //               child: Text(isLoginMode ? "👉 회원가입 하기" : "🔄 로그인 하기"),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class LoginScreen extends ConsumerStatefulWidget {
// //   const LoginScreen({super.key});

// //   @override
// //   _LoginScreenState createState() => _LoginScreenState();
// // }

// // class _LoginScreenState extends ConsumerState<LoginScreen> {
// //   final TextEditingController emailController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();

// //   Future<void> _login() async {
// //     final authController = ref.read(authControllerProvider.notifier);
// //     await authController.signIn(emailController.text, passwordController.text);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final authState = ref.watch(authControllerProvider);

// //     return Scaffold(
// //       appBar: AppBar(title: const Text("로그인")),
// //       body: Column(
// //         children: [
// //           TextField(
// //               controller: emailController,
// //               decoration: InputDecoration(labelText: 'Email')),
// //           TextField(
// //               controller: passwordController,
// //               decoration: InputDecoration(labelText: 'Password'),
// //               obscureText: true),
// //           // ElevatedButton(onPressed: _login, child: Text("로그인"))
// //           authState.when(
// //             loading: () {
// //               print("⏳ 로그인 요청 진행 중...");
// //               return CircularProgressIndicator();
// //             },
// //             data: (user) {
// //               print("✅ 로그인 성공: ${user?.toJson()}");
// //               return user != null
// //                   ? Column(
// //                       children: [
// //                         Text("👤 유저 정보"),
// //                         Text("이메일: ${user.email}"),
// //                         Text("ID: ${user.id}"),
// //                       ],
// //                     )
// //                   : ElevatedButton(onPressed: _login, child: Text("로그인"));
// //             },
// //             // Text("로그인 필요"),
// //             // data: (user) {
// //             //   print("✅ 로그인 성공: $user");
// //             //   return ElevatedButton(onPressed: _login, child: Text("로그인"));
// //             // },
// //             error: (e, stackTrace) {
// //               print("❌ 오류 발생: ${e.toString()}");
// //               print(stackTrace);
// //               return Text('❌ 오류: ${e.toString()}');
// //             },
// //           )
// //           // authState.when(
// //           //   loading: () => CircularProgressIndicator(),
// //           //   data: (user) =>
// //           //       ElevatedButton(onPressed: _login, child: Text("로그인")),
// //           //   error: (e, _) => Text('❌ 오류: ${e.toString()}'),
// //           // ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class LoginScreen extends StatefulWidget {
// //   const LoginScreen({Key? key}) : super(key: key);

// //   @override
// //   _LoginScreenState createState() => _LoginScreenState();
// // }

// // class _LoginScreenState extends State<LoginScreen> {
// //   final TextEditingController _emailController = TextEditingController();
// //   final TextEditingController _passwordController = TextEditingController();
// //   bool _isLoading = false;
// //   String? _errorMessage;

// //   Future<void> _login() async {
// //     setState(() {
// //       _isLoading = true;
// //       _errorMessage = null;
// //     });

// //     final email = _emailController.text.trim();
// //     final password = _passwordController.text.trim();

// //     try {
// //       final user = await AuthService().signIn(email, password);
// //       if (user != null) {
// //         // ✅ 로그인 성공 시 홈으로 이동
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (context) => HomeScreen()),
// //         );
// //       }
// //     } catch (error) {
// //       setState(() {
// //         _errorMessage = error.toString();
// //       });
// //     } finally {
// //       setState(() {
// //         _isLoading = false;
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("로그인")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             TextField(
// //               controller: _emailController,
// //               decoration: const InputDecoration(labelText: "이메일"),
// //               keyboardType: TextInputType.emailAddress,
// //             ),
// //             TextField(
// //               controller: _passwordController,
// //               decoration: const InputDecoration(labelText: "비밀번호"),
// //               obscureText: true,
// //             ),
// //             const SizedBox(height: 20),
// //             if (_errorMessage != null)
// //               Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
// //             ElevatedButton(
// //               onPressed: _isLoading ? null : _login,
// //               child: _isLoading ? CircularProgressIndicator() : Text("로그인"),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
