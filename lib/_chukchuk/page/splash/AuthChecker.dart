import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
import 'package:lms_app/_chukchuk/page/onboarding/OnboardingScreen.dart';
import 'package:lms_app/_chukchuk/page/splash/SplashScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

import 'package:logger/logger.dart';

/// **📌 AuthChecker: 로그인 여부 및 역할 기반으로 라우팅**
class AuthChecker extends ConsumerStatefulWidget {
  const AuthChecker({super.key});

  @override
  ConsumerState<AuthChecker> createState() => _AuthCheckerState();
}

class _AuthCheckerState extends ConsumerState<AuthChecker> {
  bool _isSplashFinished = false;

  @override
  void initState() {
    super.initState();
    _startSplashDelay();
  }

  /// **⏳ 스플래시 화면 최소 3.5초 유지 후 사용자 정보 로드**
  Future<void> _startSplashDelay() async {
    await Future.delayed(const Duration(milliseconds: 3500));
    if (!mounted) return;
    setState(() => _isSplashFinished = true);
    ref.read(authControllerProvider.notifier).loadUserData(context: context);
  }

  /// **📡 FCM 토큰 업데이트 (로그인 성공 시 호출)**
  Future<void> _updateFcmToken(int userIdx) async {
    final fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken != null) {
      Logger().i("📡 FCM 토큰 업데이트: $fcmToken");
      await ref
          .read(authControllerProvider.notifier)
          .updateFcmToken(userIdx, fcmToken);
    } else {
      Logger().w("⚠️ FCM 토큰을 가져올 수 없음");
    }
  }

  /// **🚦 역할 기반 라우팅 처리**
  Widget _routeByUserRole(dynamic user) {
    Logger().i("🔥 AuthChecker: ${user?.toJson()}");

    if (user == null) {
      return const OnboardingScreen(); // 로그인 X
    }

    // FCM 업데이트
    if (user.idx != null) _updateFcmToken(user.idx!);

    // 역할 기반으로 향후 라우팅 추가 가능
    // 예시: user.roles.contains('mentor') ? MentorHome() : MenteeHome()
    return const CCNavigationScreen(); // 현재 공용 홈
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    if (!_isSplashFinished) return const SplashScreen();

    return authState.when(
      loading: () => const SplashScreen(),
      error: (e, _) => Center(child: Text('❌ 오류 발생: ${e.toString()}')),
      data: (user) => _routeByUserRole(user),
    );
  }
}
