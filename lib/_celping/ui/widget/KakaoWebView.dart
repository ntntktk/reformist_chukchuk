// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class KakaoWebView extends StatefulWidget {
//   final Function(String accessToken, String refreshToken) onLoginSuccess;

//   const KakaoWebView({Key? key, required this.onLoginSuccess})
//       : super(key: key);

//   @override
//   _KakaoWebViewState createState() => _KakaoWebViewState();
// }

// class _KakaoWebViewState extends State<KakaoWebView> {
//   late WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();
//     // iOS 플랫폼 지원을 위해 WebView 초기화
//     if (WebView.platform is WebKitWebViewPlatform) {
//       WebView.platform = WebKitWebViewPlatform();
//     }
//   }

//   void _handleLoginProgress(String url) async {
//     final exp = "code=";
//     if (url.contains(exp)) {
//       final startIndex = url.indexOf(exp) + exp.length;
//       final requestCode = url.substring(startIndex);

//       // 토큰 요청 로직
//       await _requestToken(requestCode);
//     }
//   }

//   Future<void> _requestToken(String requestCode) async {
//     try {
//       // 카카오 로그인 API 호출
//       final kakaoLoginResponse = await kakaoLogin(requestCode);
//       final socialLoginResponse = await socialLogin(
//         socialType: 'KAKAO',
//         token: kakaoLoginResponse['access_token'] ?? '',
//       );

//       final accessToken = socialLoginResponse['access_token'];
//       final refreshToken = socialLoginResponse['refresh_token'];

//       // 사용자 정보를 SharedPreferences에 저장
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('accessToken', accessToken ?? '');
//       await prefs.setString('refreshToken', refreshToken ?? '');

//       // 로그인 성공 콜백 호출
//       widget.onLoginSuccess(accessToken ?? '', refreshToken ?? '');
//     } catch (e) {
//       print('카카오 로그인 중 오류 발생: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('로그인에 실패했습니다. 다시 시도해주세요.')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final String kakaoAuthUrl =
//         'https://kauth.kakao.com/oauth/authorize?response_type=code&client_id=fbcc90806345733e07c6a83dfb517722&redirect_uri=https://your-server-url';

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('카카오 로그인'),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//         ),
//       ),
//       body: WebView(
//         initialUrl: kakaoAuthUrl,
//         javascriptMode: JavascriptMode.unrestricted,
//         onWebViewCreated: (controller) {
//           _controller = controller;
//         },
//         navigationDelegate: (NavigationRequest request) {
//           _handleLoginProgress(request.url);
//           return NavigationDecision.navigate;
//         },
//       ),
//     );
//   }
// }

// // Mock API Calls (Replace with your actual API calls)
// Future<Map<String, String>> kakaoLogin(String requestCode) async {
//   // Replace with your actual HTTP request to exchange requestCode for tokens
//   return {
//     'access_token': 'mock_access_token',
//     'refresh_token': 'mock_refresh_token',
//   };
// }

// Future<Map<String, String>> socialLogin({
//   required String socialType,
//   required String token,
// }) async {
//   // Replace with your actual HTTP request for social login
//   return {
//     'access_token': 'mock_access_token',
//     'refresh_token': 'mock_refresh_token',
//   };
// }
