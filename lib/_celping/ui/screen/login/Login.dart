// import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lms_app/_data/_review/celping/celping.dart';
// import 'package:lms_app/_data/base/api.dart';
// import 'package:lms_app/_legacy/_ideation/ui/page/voting/PollScreen.dart';
// import 'package:lms_app/_ui/_review/widget/AppleLogin.dart';
// import 'package:lms_app/_ui/_review/widget/GoogleLogin.dart';
// import 'package:lms_app/_ui/_review/widget/KakaoLogin.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
// // import 'package:lms_app/_data/auth/auth_service.dart';
// // import 'package:lms_app/components/social/apple_login.dart'; // AppleLogin 컴포넌트
// // import 'package:lms_app/components/social/google_login.dart'; // GoogleLogin 컴포넌트
// // import 'package:lms_app/components/social/kakao_login.dart'; // KakaoLogin 컴포넌트

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
//   final AuthService authService = AuthService(apiClient: ApiClient());

//   bool loginBtnAble = true;

//   Future<void> onClickLogin() async {
//     setState(() {
//       loginBtnAble = false;
//     });

//     String email = _emailController.text.trim();
//     String password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       _showAlert("오류", "이메일과 비밀번호를 입력해주세요.");
//       setState(() {
//         loginBtnAble = true;
//       });
//       return;
//     }

//     try {
//       final response = await authService.login(email, password);
//       if (response != null && response.statusCode == 200) {
//         final data = response.data;
//         final accessToken = data['access_token'];
//         final refreshToken = data['refresh_token'];

//         // AccessToken 및 RefreshToken 저장
//         await _secureStorage.write(key: 'accessToken', value: accessToken);
//         await _secureStorage.write(key: 'refreshToken', value: refreshToken);

//         // 로그인 성공 후 다음 화면으로 이동
//         context.go('/Tutorial');
//         // Navigator.of(context).pushReplacementNamed('/Tutorial');
//       } else {
//         _showAlert("오류", "아이디 또는 비밀번호를 확인해주세요.");
//       }
//     } catch (e) {
//       _showAlert("오류", "로그인 중 오류가 발생했습니다.");
//       print("로그인 에러: $e");
//     } finally {
//       setState(() {
//         loginBtnAble = true;
//       });
//     }
//   }

//   void _showAlert(String title, String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             child: Text("확인"),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//     );
//   }

//   void onSocialLoginSuccess() {
//     context.go('/Tutorial');
//     // Navigator.of(context).pushReplacementNamed('/Tutorial');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 96),
//                 Text(
//                   "회원로그인",
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   "지금, 셀핑을 시작해보세요~!",
//                   style: TextStyle(fontSize: 12, color: Colors.grey),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 80),

//                 // 이메일 입력 필드
//                 TextField(
//                   controller: _emailController,
//                   decoration: InputDecoration(
//                     hintText: "이메일 주소를 입력하세요",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(32),
//                     ),
//                     filled: true,
//                     fillColor: Color(0xFFF9F9FD),
//                   ),
//                 ),
//                 SizedBox(height: 8),

//                 // 비밀번호 입력 필드
//                 TextField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     hintText: "비밀번호를 입력하세요",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(32),
//                     ),
//                     filled: true,
//                     fillColor: Color(0xFFF9F9FD),
//                   ),
//                 ),
//                 SizedBox(height: 13),

//                 // 로그인 버튼
//                 Row(
//                   children: [
//                     Expanded(
//                         child: ElevatedButton(
//                       onPressed: loginBtnAble ? onClickLogin : null,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color(0xFF6153C2),
//                         padding: EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(32),
//                         ),
//                       ),
//                       child: Text(
//                         "로그인",
//                         style: TextStyle(fontSize: 14, color: Colors.white),
//                       ),
//                     ))
//                   ],
//                 ),
//                 SizedBox(height: 17),

//                 // 비밀번호 찾기
//                 TextButton(
//                   onPressed: () => context.go('/find-password'),
//                   // Navigator.pushNamed(context, '/FindPassword'),
//                   child: Text(
//                     "비밀번호찾기",
//                     style: TextStyle(fontSize: 12, color: Colors.black),
//                   ),
//                 ),
//                 SizedBox(height: 53),

//                 // 회원가입 버튼
//                 Row(
//                   children: [
//                     Expanded(
//                         child: ElevatedButton(
//                       onPressed: () {
//                         NextScreen.iOS(context, PollScreen());
//                       },
//                       // => context.go('/Terms'),
//                       // Navigator.pushNamed(context, '/Terms'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color(0xFF6153C2),
//                         padding: EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(32),
//                         ),
//                       ),
//                       child: Text(
//                         "회원 가입",
//                         style: TextStyle(fontSize: 16, color: Colors.white),
//                       ),
//                     ))
//                   ],
//                 ),
//                 SizedBox(height: 20),

//                 // 소셜 로그인 옵션
//                 Text(
//                   "소셜 로그인 옵션",
//                   style: TextStyle(fontSize: 12, color: Colors.grey),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 16),

//                 // 소셜 로그인 버튼
//                 AppleLogin(onLoginSuccess: onSocialLoginSuccess),
//                 GoogleLogin(onLoginSuccess: onSocialLoginSuccess),
//                 KakaoLogin(onLoginSuccess: onSocialLoginSuccess),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // class LoginScreen extends StatefulWidget {
// //   @override
// //   _LoginScreenState createState() => _LoginScreenState();
// // }

// // class _LoginScreenState extends State<LoginScreen> {
// //   // 상태 관리 변수
// //   final TextEditingController _emailController = TextEditingController();
// //   final TextEditingController _passwordController = TextEditingController();
// //   bool loginBtnAble = true;
// //   int advIndex = 0;
// //   bool firstStart = true;

// //   // 로그인 버튼 클릭
// //   Future<void> onClickLogin() async {
// //     setState(() {
// //       loginBtnAble = false;
// //     });

// //     String email = _emailController.text.trim();
// //     String password = _passwordController.text.trim();

// //     if (email.isEmpty || password.isEmpty) {
// //       _showAlert("오류", "이메일과 비밀번호를 입력해주세요.");
// //       setState(() {
// //         loginBtnAble = true;
// //       });
// //       return;
// //     }

// //     try {
// //       // 네트워크 요청 시뮬레이션
// //       await Future.delayed(Duration(seconds: 2));
// //       // 로그인 성공 시 다음 화면으로 이동
// //       Navigator.of(context).pushReplacementNamed('/Tutorial');
// //     } catch (e) {
// //       _showAlert("오류", "아이디 또는 비밀번호를 확인해주세요.");
// //     } finally {
// //       setState(() {
// //         loginBtnAble = true;
// //       });
// //     }
// //   }

// //   // 알림창 표시
// //   void _showAlert(String title, String message) {
// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: Text(title),
// //         content: Text(message),
// //         actions: [
// //           TextButton(
// //             child: Text("확인"),
// //             onPressed: () => Navigator.pop(context),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Stack(
// //           children: [
// //             // 메인 콘텐츠
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 32.0),
// //               child: SingleChildScrollView(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     SizedBox(height: 96),
// //                     Text(
// //                       "회원로그인",
// //                       style:
// //                           TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
// //                       textAlign: TextAlign.center,
// //                     ),
// //                     SizedBox(height: 8),
// //                     Text(
// //                       "지금, 셀핑을 시작해보세요~!",
// //                       style: TextStyle(fontSize: 12, color: Colors.grey),
// //                       textAlign: TextAlign.center,
// //                     ),
// //                     SizedBox(height: 80),

// //                     // 이메일 입력 필드
// //                     TextField(
// //                       controller: _emailController,
// //                       decoration: InputDecoration(
// //                         hintText: "이메일 주소를 입력하세요",
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(32),
// //                         ),
// //                         filled: true,
// //                         fillColor: Color(0xFFF9F9FD),
// //                       ),
// //                     ),
// //                     SizedBox(height: 8),

// //                     // 비밀번호 입력 필드
// //                     TextField(
// //                       controller: _passwordController,
// //                       obscureText: true,
// //                       decoration: InputDecoration(
// //                         hintText: "비밀번호를 입력하세요",
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(32),
// //                         ),
// //                         filled: true,
// //                         fillColor: Color(0xFFF9F9FD),
// //                       ),
// //                     ),
// //                     SizedBox(height: 13),

// //                     // 로그인 버튼
// //                     ElevatedButton(
// //                       onPressed: loginBtnAble ? onClickLogin : null,
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Color(0xFF6153C2),
// //                         // primary: Color(0xFF6153C2),
// //                         padding: EdgeInsets.symmetric(vertical: 16),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(32),
// //                         ),
// //                       ),
// //                       child: Text(
// //                         "로그인",
// //                         style: TextStyle(fontSize: 14, color: Colors.white),
// //                       ),
// //                     ),
// //                     SizedBox(height: 17),

// //                     // 비밀번호 찾기
// //                     TextButton(
// //                       onPressed: () =>
// //                           Navigator.pushNamed(context, '/FindPassword'),
// //                       child: Text(
// //                         "비밀번호찾기",
// //                         style: TextStyle(fontSize: 12, color: Colors.black),
// //                       ),
// //                     ),
// //                     SizedBox(height: 53),

// //                     // 회원가입 버튼
// //                     ElevatedButton(
// //                       onPressed: () => Navigator.pushNamed(context, '/Terms'),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Color(0xFF6153C2),
// //                         // primary: Color(0xFF6153C2),
// //                         padding: EdgeInsets.symmetric(vertical: 16),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(32),
// //                         ),
// //                       ),
// //                       child: Text(
// //                         "회 원 가 입",
// //                         style: TextStyle(fontSize: 16, color: Colors.white),
// //                       ),
// //                     ),
// //                     SizedBox(height: 20),

// //                     // 추가 로그인 옵션 (예: 소셜 로그인)
// //                     Text(
// //                       "소셜 로그인 옵션",
// //                       style: TextStyle(fontSize: 12, color: Colors.grey),
// //                       textAlign: TextAlign.center,
// //                     ),
// //                     // 소셜 로그인 버튼 (예시)
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         IconButton(
// //                           icon: Icon(Icons.login),
// //                           onPressed: () {}, // 카카오 로그인
// //                         ),
// //                         IconButton(
// //                           icon: Icon(Icons.login),
// //                           onPressed: () {}, // 구글 로그인
// //                         ),
// //                         IconButton(
// //                           icon: Icon(Icons.login),
// //                           onPressed: () {}, // 애플 로그인
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
