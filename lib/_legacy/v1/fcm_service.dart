// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/main.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/page/match/profile/MentorProfileScreen.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/utils/next_screen.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/MentorProfileScreen.dart';
// import 'package:logger/logger.dart';

// /// **📌 FCM 서비스 Provider (Riverpod 사용)**
// final firebaseMessagingProvider = Provider<FirebaseMessagingService>((ref) {
//   return FirebaseMessagingService();
// });

// class FirebaseMessagingService {
//   // final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

//   void initialize(BuildContext context) {
//     // ✅ 앱이 백그라운드 또는 종료된 상태에서 알림을 클릭한 경우
//     FirebaseMessaging.instance
//         .getInitialMessage()
//         .then((RemoteMessage? message) {
//       if (message != null) {
//         _handleMessage(message);
//         // _handleMessage(context, message);
//       }
//     });

//     // ✅ 앱이 포그라운드에서 실행 중일 때 푸시 알림을 받았을 경우
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       Logger().i("📩 포그라운드 알림 수신: ${message.data}");
//     });

//     // ✅ 백그라운드에서 실행 중일 때 푸시 알림을 클릭했을 경우
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       _handleMessage(message);
//       // _handleMessage(context, message);
//     });
//   }

//   void _handleMessage(RemoteMessage message) {
//     Logger().i("🔔 푸시 알림 클릭 후 데이터: ${message.data}");

//     if (message.data.containsKey('mentorId')) {
//       String mentorId = message.data['mentorId'];
//       Logger().i("🔔 멘토 ID: $mentorId");

//       // ✅ 전역 navigatorKey를 사용하여 네비게이션 이동
//       navigatorKey.currentState?.push(MaterialPageRoute(
//         builder: (context) => MentorProfilePublicScreen(mentorId: mentorId),
//       ));
//     }

//     // void _handleMessage(BuildContext context, RemoteMessage message) {
//     //   Logger().i("🔔 푸시 알림 클릭 후 데이터: ${message.data}");

//     //   if (message.data.containsKey('mentorId')) {
//     //     String mentorId = message.data['mentorId'];
//     //     Logger().i("🔔 멘토 ID: $mentorId");

//     //     // 현재 화면이 `null`이 아닌지 확인
//     //     if (!Navigator.of(context).mounted) {
//     //       Logger().e("❌ Navigator가 아직 초기화되지 않았습니다.");
//     //       return;
//     //     }

//     //     // ✅ 멘토 프로필 페이지로 이동 (하단 시트 대신 풀스크린)
//     //     Navigator.push(
//     //       context,
//     //       MaterialPageRoute(
//     //         builder: (context) => MentorProfilePublicScreen(mentorId: mentorId),
//     //       ),
//     //     ).then((_) {
//     //       Logger().i("🔙 멘토 프로필 페이지에서 뒤로가기");
//     //     });
//     //   }
//   }

//   // void _handleMessage(BuildContext context, RemoteMessage message) {
//   //   Logger().i("🔔 푸시 알림 클릭 후 데이터: ${message.data}");

//   //   if (message.data.containsKey('mentorId')) {
//   //     String mentorId = message.data['mentorId'];
//   //     Logger().i("🔔 멘토 ID: $mentorId");

//   //     // ✅ 멘토 프로필 페이지로 이동
//   //     showModalBottomSheet(
//   //         context: context,
//   //         builder: (context) => MentorProfilePublicScreen(mentorId: mentorId));
//   //     // NextScreen.iOS(context, MentorProfilePublicScreen(mentorId: mentorId));
//   //     // Navigator.push(
//   //     //   context,
//   //     //   MaterialPageRoute(
//   //     //     builder: (context) => MentorProfilePublicScreen(mentorId: mentorId),
//   //     //   ),
//   //     // );
//   //   }
//   // }
// }
