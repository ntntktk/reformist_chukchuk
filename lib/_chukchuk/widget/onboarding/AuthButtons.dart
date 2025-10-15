import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/login/CCLoginScreen.dart';
import 'package:lms_app/_chukchuk/page/profile/CommonProfileRegisterScreen.dart';
import 'package:lms_app/_chukchuk/page/login/LoginScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

/// ✅ **4. 로그인 & 회원가입 버튼**
class AuthButtons extends StatelessWidget {
  const AuthButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.85,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              // 로그인 로직 추가
              NextScreen.iOS(context, CommonProfileRegisterScreen());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[300],
            ),
            child: const Text(
              "로그인",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () {
            // 회원가입 로직 추가
            NextScreen.iOS(context, CCLoginScreen()
                // LoginScreen(),
                );
          },
          child: const Text(
            "회원가입",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }
}
