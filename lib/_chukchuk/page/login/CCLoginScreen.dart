import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/page/login/CCEmailLoginScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
import 'package:lms_app/_chukchuk/page/profile/MenteeProfileScreen.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:nb_utils/nb_utils.dart';

class CCLoginScreen extends ConsumerStatefulWidget {
  const CCLoginScreen({super.key});

  @override
  ConsumerState<CCLoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<CCLoginScreen> {
  Future<void> _handleSocialLogin(
      Future<dynamic> Function() socialLoginMethod) async {
    try {
      await socialLoginMethod();
      final authState = ref.read(authControllerProvider);
      authState.whenData((user) async {
        if (user != null) {
          final fcmToken = await FirebaseMessaging.instance.getToken();
          if (fcmToken != null) {
            await ref
                .read(authControllerProvider.notifier)
                .updateFcmToken(user.idx ?? 0, fcmToken);
          }
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => user.name == null || user.name!.isEmpty
                  ? const CCMenteeProfileScreen()
                  : const CCNavigationScreen(),
            ),
          );
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('소셜 로그인 실패: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "로그인",
          style: pretendardTextTheme.headlineSmall?.copyWith(),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
          side: BorderSide(
            color: Color(0xFFD0D3D9),
            width: 0.5,
          ),
        ),
        centerTitle: true,
        elevation: 0.5,
        // leading: BackButton(color: Colors.black),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 112.h
                  //  60,
                  ),
              Center(
                child: Image.asset(
                  'assets/images/logo_text_horiz.png',
                  width: 183.w,
                ),
                // Text(
                //   'ChukChuk.',
                //   style: TextStyle(
                //     fontSize: 36,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
              ),
              SizedBox(
                height: 21.h,
                // 8,
              ),
              Center(
                child: Text('나와 꼭 맞는 선배와의 커피챗',
                    style: pretendardTextTheme.bodyMedium?.copyWith(
                      color: themeRef.gray400,
                    )
                    // TextStyle(color: Colors.grey),
                    ),
              ),
              const SizedBox(height: 60),
              _buildSocialButton(
                label: '카카오로 시작하기',
                path: 'assets/images/ic_logo_kakao.png',
                // icon: Icons.chat_bubble_outline,
                backgroundColor: const Color(0xFFFFE812),
                textColor: Colors.black,
                onPressed: () => _handleSocialLogin(() => ref
                    .read(authControllerProvider.notifier)
                    .signInWithKakao()),
              ),
              const SizedBox(height: 12),
              _buildSocialButton(
                label: 'Apple로 시작하기',
                path: 'assets/images/ic_logo_apple.png',
                // icon: Icons.apple,
                backgroundColor: Colors.black,
                textColor: Colors.white,
                onPressed: () => _handleSocialLogin(() => ref
                    .read(authControllerProvider.notifier)
                    .signInWithApple()),
              ),
              const SizedBox(height: 12),
              _buildSocialButton(
                label: 'Google로 시작하기',
                path: 'assets/images/ic_logo_google.png',
                // icon: Icons.g_mobiledata,
                backgroundColor: Colors.white,
                textColor: Colors.black,
                border: BorderSide(color: Colors.black12),
                onPressed: () => _handleSocialLogin(() => ref
                    .read(authControllerProvider.notifier)
                    .signInWithGoogle()),
              ),
              SizedBox(
                height: 47.h,
                //  24,
              ),
              _buildEmailStartButton(),
              SizedBox(
                height: 87.h,
                // 16,
              ),
              _buildEmailLoginLink(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required String label,
    required String path,

    // required IconData icon,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onPressed,
    BorderSide? border,
  }) {
    return OutlinedButton.icon(
      icon: Image.asset(
        path,
        width: 24,
        height: 24,
      ),
      // Icon(icon, color: textColor),
      label: Text(label, style: TextStyle(color: textColor)),
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: backgroundColor,
        side: border ?? BorderSide.none,
        minimumSize: const Size.fromHeight(48),
      ),
    );
  }

  Widget _buildEmailStartButton() {
    return ElevatedButton.icon(
      onPressed: () {
        NextScreen.iOS(context, CCEmailLoginScreen());
      },
      // => print("이메일로 시작하기 클릭"),
      icon: Image.asset('assets/images/ic_email.png', width: 24),
      // Icon(Icons.email_outlined),
      label: const Text('이메일로 시작하기'),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: Colors.grey.shade100,
        foregroundColor: Colors.black87,
        minimumSize: const Size.fromHeight(50),
        elevation: 0,
      ),
    );
  }

  Widget _buildEmailLoginLink() {
    return const Center(
      child: Text(
        '이메일 로그인',
        style: TextStyle(
          decoration: TextDecoration.underline,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    ).onTap(() {
      NextScreen.iOS(context, CCEmailLoginScreen());
    });
  }
}
