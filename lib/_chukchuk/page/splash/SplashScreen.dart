import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/login/CCLoginScreen.dart';
import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

import 'package:lms_app/_chukchuk/page/login/LoginScreen.dart';

/// **📌 SplashScreen: 앱 실행 시 보여지는 초기 로딩 화면**
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _waitAndNavigate();
  }

  /// ⏳ 최소 2초 대기 후 유저 상태 확인하여 화면 전환
  Future<void> _waitAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));

    final authController = ref.read(authControllerProvider.notifier);
    await authController.loadUserData(
      context: context,
    );

    final user = ref.read(authControllerProvider).value;

    if (_navigated) return;

    if (user != null) {
      _navigate(const CCNavigationScreen());
    } else {
      _navigate(CCLoginScreen()
          // const LoginScreen(),
          );
    }
  }

  void _navigate(Widget nextScreen) {
    if (!_navigated) {
      _navigated = true;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => nextScreen),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ 로고
            Image(
              image: AssetImage('assets/images/logo.png'),
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 24),
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text(
              "앱을 불러오는 중...",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
