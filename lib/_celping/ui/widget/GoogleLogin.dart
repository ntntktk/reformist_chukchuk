import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class GoogleLogin extends StatelessWidget {
  final VoidCallback onLoginSuccess;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  GoogleLogin({required this.onLoginSuccess});

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    clientId:
        '538523268900-1f0l6201iikikumre9ns3723itp5rijk.apps.googleusercontent.com', // Google Web Client ID
    scopes: ['email', 'profile'],
  );

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // 사용자가 로그인 취소
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final String? idToken = googleAuth.idToken;
      final String? accessToken = googleAuth.accessToken;

      print('Google ID Token: $idToken');
      print('Google Access Token: $accessToken');

      // 서버와 소셜 로그인 통합 처리 (예시)
      final socialType = 'GOOGLE';
      final token = idToken;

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
    } catch (error) {
      print('Google Sign-In Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          // primary: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          side: BorderSide(color: Colors.black26),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        onPressed: signInWithGoogle,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.google,
              color: Colors.red,
            ),
            // Image.asset(
            //   'assets/images/google_logo.png', // Google 로고 경로
            //   width: 16,
            //   height: 16,
            //   fit: BoxFit.contain,
            // ),
            SizedBox(width: 8),
            Text(
              'Google로 시작하기',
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
