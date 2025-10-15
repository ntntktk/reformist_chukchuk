import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart'; // Kakao SDK 사용

class KakaoLogin extends StatelessWidget {
  final VoidCallback onLoginSuccess;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  KakaoLogin({required this.onLoginSuccess});

  Future<void> signInWithKakaoAsync(BuildContext context) async {
    try {
      // Kakao 로그인
      if (await isKakaoTalkInstalled()) {
        await UserApi.instance.loginWithKakaoTalk();
      } else {
        await UserApi.instance.loginWithKakaoAccount();
      }

      // 사용자 정보 가져오기
      User user = await UserApi.instance.me();
      AccessTokenInfo tokenInfo = await UserApi.instance.accessTokenInfo();

      print('Kakao User ID: ${user.id}');
      print('Access Token Expires In: ${tokenInfo.expiresIn} seconds');

      // Access Token 직접 사용
      String? accessToken =
          (await TokenManagerProvider.instance.manager.getToken())?.accessToken;
      print('Access Token: $accessToken');
    } catch (e) {
      print('Kakao Login Error: $e');
      // 오류 처리
    }
  }

  // Future<void> signInWithKakaoAsync(BuildContext context) async {
  //   try {
  //     // Kakao 로그인
  //     if (await isKakaoTalkInstalled()) {
  //       // KakaoTalk 앱으로 로그인
  //       await UserApi.instance.loginWithKakaoTalk();
  //     } else {
  //       // Kakao 계정으로 로그인
  //       await UserApi.instance.loginWithKakaoAccount();
  //     }

  //     // 사용자 정보 가져오기
  //     User user = await UserApi.instance.me();
  //     String? accessToken = AccessTokenStore.instance.accessToken;

  //     // 디버그 로그 출력
  //     print('Kakao User ID: ${user.id}');
  //     print('Access Token: $accessToken');

  //     // Access token 저장
  //     await _secureStorage.write(key: 'accessToken', value: accessToken);

  //     // 로그인 성공 콜백 호출
  //     onLoginSuccess();
  //   } catch (e) {
  //     print('Kakao Login Error: $e');
  //     _showErrorDialog(context, '로그인 실패', '카카오 로그인 중 문제가 발생했습니다.');
  //   }
  // }

  void _showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('확인'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.yellow,
          // primary: Color(0xFFFFD335), // Kakao 버튼 색상
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        onPressed: () => signInWithKakaoAsync(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.comment,
              color: Colors.black,
            ),
            // Image.asset(
            //   'assets/images/kakao_logo.png', // Kakao 로고 경로
            //   width: 16,
            //   height: 16,
            //   fit: BoxFit.contain,
            // ),
            SizedBox(width: 8),
            Text(
              '카카오로 시작하기',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
