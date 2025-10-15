import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FacebookLogin extends StatelessWidget {
  final VoidCallback onLoginSuccess;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  FacebookLogin({required this.onLoginSuccess});

  Future<void> signInWithFacebook() async {
    try {
      // Facebook 로그인 요청
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['public_profile', 'email'],
      );

      if (result.status == LoginStatus.success) {
        // Facebook 인증 성공
        final AccessToken accessToken = result.accessToken!;
        print('Facebook Access Token: ${accessToken.token}');

        // 사용자 정보 가져오기
        final userData = await FacebookAuth.instance.getUserData(
          fields: 'name,email,picture',
        );
        print('Facebook User Data: $userData');

        // 서버와 소셜 로그인 통합 처리 (예시)
        final socialType = 'FACEBOOK';
        final token = accessToken.token;

        // 실제 API 호출 로직 추가 필요
        // final response = await socialLogin({socialType: socialType, token: token});
        // final accountInfo = response.data;

        // Access token 저장
        await _secureStorage.write(
            key: 'accessToken', value: 'sample_access_token');
        await _secureStorage.write(
            key: 'refreshToken', value: 'sample_refresh_token');

        // 로그인 성공 후 콜백 호출
        onLoginSuccess();
      } else if (result.status == LoginStatus.cancelled) {
        // 로그인 취소
        print('Facebook login cancelled');
      } else {
        // 로그인 실패
        print('Facebook login failed: ${result.message}');
      }
    } catch (e) {
      print('Facebook login error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF1877F2),
          // primary: Color(0xFF1877F2), // Facebook Blue
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        onPressed: () async {
          await signInWithFacebook();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/facebook_logo.png', // Facebook 로고 경로
              width: 16,
              height: 16,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 8),
            Text(
              'Facebook으로 시작하기',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
