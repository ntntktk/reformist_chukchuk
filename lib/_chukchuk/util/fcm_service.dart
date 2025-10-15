import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/main.dart';
import 'package:lms_app/_chukchuk/page/match/profile/MentorProfilePublicScreen.dart';
import 'package:logger/logger.dart';

/// **📌 FCM 서비스 Provider (Riverpod 사용)**
final firebaseMessagingProvider = Provider<FirebaseMessagingService>((ref) {
  return FirebaseMessagingService();
});

class FirebaseMessagingService {
  void initialize() {
    // ✅ 앱이 백그라운드 또는 종료된 상태에서 알림을 클릭한 경우
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        _handleMessage(message);
      }
    });

    // ✅ 앱이 포그라운드에서 실행 중일 때 푸시 알림을 받았을 경우
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Logger().i("📩 포그라운드 알림 수신: ${message.data}");
    });

    // ✅ 백그라운드에서 실행 중일 때 푸시 알림을 클릭했을 경우
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessage(message);
    });
  }

  void _handleMessage(RemoteMessage message) {
    Logger().i("🔔 푸시 알림 클릭 후 데이터: ${message.data}");

    if (message.data.containsKey('mentorIdx')) {
      int mentorIdx = message.data['mentorIdx'] ?? 0;
      Logger().i("🔔 멘토 ID: $mentorIdx");

      // ✅ 전역 navigatorKey를 사용하여 네비게이션 이동
      navigatorKey.currentState?.push(MaterialPageRoute(
        builder: (context) => MentorProfilePublicScreen(mentorIdx: mentorIdx),
      ));
    }
  }
}
