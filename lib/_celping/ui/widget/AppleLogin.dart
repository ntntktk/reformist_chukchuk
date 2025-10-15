import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/celping/tokenConversion.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:logger/logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
// import 'package:your_project/services/auth_service.dart';

class AppleLogin extends StatelessWidget {
  // final AuthService authService;
  final VoidCallback onLoginSuccess;

  AppleLogin({
    // required this.authService,
    required this.onLoginSuccess,
  });

  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final AuthService authService = AuthService(apiClient: ApiClient());

  Future<void> signInWithApple() async {
    try {
      // Fetch Apple credentials
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      Logger().i('Apple ID Credential: $credential');

      // Perform social login through AuthService
      final socialLoginResponse = await authService.socialLogin(
          'APPLE', credential.userIdentifier ?? '');

      if (socialLoginResponse != null &&
          socialLoginResponse.statusCode == 200) {
        // Logger().i('Social Login Response: ${socialLoginResponse.data}');
        // return;
        final accessToken = socialLoginResponse.data['access_token'];
        final refreshToken = socialLoginResponse.data['refresh_token'];

        final accountInfo = conversion(accessToken);
        // Logger().i('Account Info: $accountInfo');
        // return;

        // Store tokens securely
        await _secureStorage.write(key: 'accessToken', value: accessToken);
        await _secureStorage.write(key: 'refreshToken', value: refreshToken);

        // If email or name exists, update user profile
        if (credential.email != null && credential.givenName != null) {
          Logger().i(
              'Updating user profile with email and name from Apple ID credential ... ');
          Logger().i('Email: ${credential.email}');
          Logger().i('Name: ${credential.givenName} ${credential.familyName}');
          Logger().i('${accountInfo['idx']}');

          await authService.putCelperInfoByIdx(
            accountInfo['idx'],
            // 1, // Replace '1' with actual user ID
            {
              'email': credential.email!,
              'name': credential.givenName!,
            },
          );
        }
        Logger().i(
            'Updating user profile with email and name from Apple ID credential ... ');
        Logger().i('Email: ${credential.email}');
        Logger().i('Name: ${credential.givenName} ${credential.familyName}');
        Logger().i('${accountInfo['idx']}');

        // Fetch user data
        final userResponse =
            await authService.getCelperByIdx(accountInfo['idx']);
        // .getCelperByIdx(1); // Replace '1' with actual user ID

        if (userResponse != null && userResponse.statusCode == 200) {
          print('User Info: ${userResponse.data}');
          onLoginSuccess();
        } else {
          print('Failed to fetch user data');
        }
      } else {
        print('Social login failed: ${socialLoginResponse?.data}');
      }
    } catch (error) {
      if (error is SignInWithAppleAuthorizationException &&
          error.code == AuthorizationErrorCode.canceled) {
        print('Apple login canceled by user');
      } else {
        print('Apple login error: $error');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        onPressed: () async {
          await signInWithApple();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.apple,
              color: Colors.white,
            ),
            SizedBox(width: 8),
            Text(
              'Apple로 시작하기',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class AppleLogin extends StatelessWidget {
//   final VoidCallback onLoginSuccess;
//   final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

//   AppleLogin({required this.onLoginSuccess});

//   Future<void> signInWithApple() async {
//     try {
//       final credential = await SignInWithApple.getAppleIDCredential(
//         scopes: [
//           AppleIDAuthorizationScopes.email,
//           AppleIDAuthorizationScopes.fullName,
//         ],
//       );

//       // Apple 로그인 성공 후 처리
//       print('User ID: ${credential.userIdentifier}');
//       print('Email: ${credential.email}');
//       print('Full Name: ${credential.givenName} ${credential.familyName}');

//       // Access token과 refresh token 저장
//       await _secureStorage.write(
//           key: 'accessToken', value: 'sample_access_token');
//       await _secureStorage.write(
//           key: 'refreshToken', value: 'sample_refresh_token');

//       // 성공적으로 로그인한 후 콜백 호출
//       onLoginSuccess();
//     } catch (error) {
//       if (error is SignInWithAppleAuthorizationException) {
//         if (error.code == AuthorizationErrorCode.canceled) {
//           // 사용자가 로그인을 취소한 경우 처리
//           print('Apple login canceled');
//         } else {
//           // 기타 에러 처리
//           print('Apple login error: $error');
//         }
//       } else {
//         print('Unexpected error: $error');
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Color(0xFF000000),
//           // primary: Colors.black,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(32),
//           ),
//           padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         ),
//         onPressed: () async {
//           await signInWithApple();
//         },
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               FontAwesomeIcons.apple,
//               color: Colors.white,
//             ),
//             // Image.asset(
//             //   'assets/images/apple_logo.png', // Apple 로고 경로
//             //   width: 16,
//             //   height: 16,
//             //   fit: BoxFit.contain,
//             // ),
//             SizedBox(width: 8),
//             Text(
//               'Apple로 시작하기',
//               style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
