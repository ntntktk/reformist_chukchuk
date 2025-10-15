import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/constants/app_constants.dart';
import 'package:lms_app/screens/notifications/custom_notification_details.dart';
import 'package:lms_app/services/hive_service.dart';
import 'package:lms_app/services/sp_service.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:lms_app/screens/notifications/notification_dialog.dart';
import 'package:lms_app/utils/snackbars.dart';
import 'package:logger/logger.dart';
import '../models/notification_model.dart';
import '../screens/notifications/notification_permisson_dialog.dart';

import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

final nProvider = StateProvider<bool>((ref) => false);

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    final InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        Logger().i("🔔 알림 클릭됨: ${response.payload}");
      },
    );

    Logger().i("✅ 로컬 알림 초기화 완료");
  }

  Future<bool?> _checkPermisson() async {
    bool? accepted;
    await _fcm
        .getNotificationSettings()
        .then((NotificationSettings settings) async {
      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        accepted = true;
      } else {
        accepted = false;
      }
    });
    return accepted;
  }

  Future _subscribe() async {
    await _fcm.subscribeToTopic(notificationTopicForAll);
  }

  Future _unsubscribe() async {
    await _fcm.unsubscribeFromTopic(notificationTopicForAll);
  }

  Future checkNotificationSubscription(WidgetRef ref) async {
    final bool value = await SPService().getNotificationSubscription();
    if (value) {
      await _subscribe();
      ref.read(nProvider.notifier).update((state) => true);
    } else {
      await _unsubscribe();
      ref.read(nProvider.notifier).update((state) => false);
    }
  }

  void handleSubscription(context, bool newValue, WidgetRef ref) async {
    if (newValue) {
      final bool? accepted = await _checkPermisson();
      if (accepted != null && accepted) {
        ref.read(nProvider.notifier).update((state) => true);
        openSnackbar(context, 'notifications-enabled'.tr());
        await _subscribe();
        await SPService().setNotificationSubscription(newValue);
      } else {
        openNotificationPermissionDialog(context);
      }
    } else {
      ref.read(nProvider.notifier).update((state) => false);
      openSnackbar(context, 'notifications-disabled'.tr());
      await _unsubscribe();
      await SPService().setNotificationSubscription(newValue);
    }
  }

  Future _handleNotificationPermission(WidgetRef ref) async {
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission');
      ref.read(nProvider.notifier).update((state) => true);
      SPService().setNotificationSubscription(true);
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      debugPrint('User granted provisional permission');
    } else {
      debugPrint('User declined or has not accepted permission');
    }
  }

  Future initFirebasePushNotification(
      BuildContext context, WidgetRef ref) async {
    await _handleNotificationPermission(ref);

    RemoteMessage? initialMessage = await _fcm.getInitialMessage();
    debugPrint('inittal message : $initialMessage');
    if (initialMessage != null) {
      await HiveService().saveNotificationData(initialMessage).then((value) {
        if (!context.mounted) return;
        _navigateToDetailsScreen(context, initialMessage);
      });
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('onMessage: ${message.data}');
      await HiveService().saveNotificationData(message).then((value) {
        if (!context.mounted) return;
        _openNotificationDialog(context, message);
      });
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      debugPrint('onMessageOppn: ${message.data}');
      await HiveService().saveNotificationData(message).then((value) {
        if (!context.mounted) return;
        _navigateToDetailsScreen(context, message);
      });
    });
  }

  Future<void> scheduleMentoringReminder(DateTime sessionTime) async {
    final DateTime alertTime = sessionTime.subtract(const Duration(minutes: 5));
    final scheduledDate = tz.TZDateTime.from(alertTime, tz.local);
    final now = tz.TZDateTime.now(tz.local);

    // ✅ 디버그 모드인지 확인
    const bool isDebugMode = !bool.fromEnvironment("dart.vm.product");

    // ✅ 과거 시간인지 체크
    if (scheduledDate.isBefore(now)) {
      if (isDebugMode) {
        // 🚀 디버그 모드에서는 1분 뒤로 설정
        final DateTime debugAlertTime = now.add(const Duration(minutes: 1));
        Logger().w("🐛 디버그 모드: 과거 시간 감지, 1분 뒤로 재설정 (시간: $debugAlertTime)");
        _scheduleNotification(debugAlertTime);
      } else {
        Logger().w("🚨 커피챗 알림 예약 실패: 과거 시간입니다. (시간: $scheduledDate)");
      }
      return;
    }

    Logger().i("📌 커피챗 시작 5분 전 알림 스케줄링: $scheduledDate");
    _scheduleNotification(scheduledDate);
  }

  /// **📌 iOS/Android에 따라 알림 예약 실행**
  Future<void> _scheduleNotification(DateTime scheduledDate) async {
    if (Platform.isIOS) {
      Logger().i("📌 iOS 로컬 알림 스케줄링 시작");
      await _localNotifications.zonedSchedule(
        0,
        "☕ 커피챗 시작 5분 전!",
        "곧 커피챗이 시작됩니다. 준비하세요!",
        tz.TZDateTime.from(scheduledDate, tz.local),
        const NotificationDetails(
          iOS: DarwinNotificationDetails(),
          android: AndroidNotificationDetails(
            'coffeechat_alert',
            'CoffeeChat Reminder',
            importance: Importance.max,
            priority: Priority.high,
            ticker: 'ticker',
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      Logger().i("📌 iOS 로컬 알림 스케줄링 완료");
    } else {
      await Future.delayed(scheduledDate.difference(DateTime.now()), () async {
        _sendNotification();
      });
    }
  }

  // Future<void> scheduleMentoringReminder(DateTime sessionTime) async {
  //   final DateTime alertTime = sessionTime.subtract(const Duration(minutes: 5));
  //   final scheduledDate = tz.TZDateTime.from(alertTime, tz.local);

  //   // ✅ 과거 시간인지 체크
  //   if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
  //     Logger().w("🚨 커피챗 알림 예약 실패: 과거 시간입니다. (시간: $scheduledDate)");
  //     return; // ❌ 알림 예약하지 않음
  //   }

  //   Logger().i("📌 커피챗 시작 5분 전 알림 스케줄링: $scheduledDate");

  //   if (Platform.isIOS) {
  //     Logger().i("📌 iOS 로컬 알림 스케줄링 시작");
  //     await _localNotifications.zonedSchedule(
  //       0,
  //       "☕ 커피챗 시작 5분 전!",
  //       "곧 커피챗이 시작됩니다. 준비하세요!",
  //       scheduledDate,
  //       const NotificationDetails(
  //         iOS: DarwinNotificationDetails(),
  //         android: AndroidNotificationDetails(
  //           'coffeechat_alert',
  //           'CoffeeChat Reminder',
  //           importance: Importance.max,
  //           priority: Priority.high,
  //           ticker: 'ticker',
  //         ),
  //       ),
  //       androidScheduleMode: AndroidScheduleMode.alarmClock,
  //       uiLocalNotificationDateInterpretation:
  //           UILocalNotificationDateInterpretation.absoluteTime,
  //     );
  //     Logger().i("📌 iOS 로컬 알림 스케줄링 완료");
  //   } else {
  //     await Future.delayed(alertTime.difference(DateTime.now()), () async {
  //       _sendNotification();
  //     });
  //   }
  // }

  // Future<void> scheduleMentoringReminder(DateTime sessionTime) async {
  //   final DateTime alertTime = sessionTime.subtract(const Duration(minutes: 5));
  //   final scheduledDate = tz.TZDateTime.from(alertTime, tz.local);
  //   Logger().i("📌 커피챗 시작 5분 전 알림 스케줄링: $scheduledDate");
  //   if (Platform.isIOS) {
  //     Logger().i("📌 iOS 로컬 알림 스케줄링 시작");
  //     // ✅ iOS → 로컬 알림 스케줄링
  //     await _localNotifications.zonedSchedule(
  //       0,
  //       "☕ 커피챗 시작 5분 전!",
  //       "곧 커피챗이 시작됩니다. 준비하세요!",
  //       scheduledDate,
  //       const NotificationDetails(
  //         iOS: DarwinNotificationDetails(),
  //         android: AndroidNotificationDetails(
  //           'coffeechat_alert',
  //           'CoffeeChat Reminder',
  //           importance: Importance.max,
  //           priority: Priority.high,
  //           ticker: 'ticker',
  //         ),
  //       ),
  //       androidScheduleMode: AndroidScheduleMode.alarmClock,
  //       uiLocalNotificationDateInterpretation:
  //           UILocalNotificationDateInterpretation.absoluteTime,
  //     );
  //     Logger().i("📌 iOS 로컬 알림 스케줄링 완료");
  //   } else {
  //     // ✅ Android → FirebaseMessaging 방식 유지
  //     await Future.delayed(alertTime.difference(DateTime.now()), () async {
  //       _sendNotification();
  //     });
  //   }
  // }

  /// **📌 즉시 푸시 알림 전송**
  Future<void> _sendNotification() async {
    const NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        'coffeechat_alert',
        'CoffeeChat Reminder',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
      ),
      iOS: DarwinNotificationDetails(),
    );

    await _localNotifications.show(
      0,
      "☕ 커피챗 시작 5분 전!",
      "곧 커피챗이 시작됩니다. 준비하세요!",
      details,
    );
  }

  Future _openNotificationDialog(context, RemoteMessage message) async {
    final NotificationModel notificationModel =
        NotificationModel.fromRemoteMessage(message);
    notificationDialog(context, notificationModel);
  }

  _navigateToDetailsScreen(context, RemoteMessage message) async {
    final NotificationModel notification =
        NotificationModel.fromRemoteMessage(message);
    HiveService().setNotificationRead(notification);
    NextScreen.normal(
        context, CustomNotificationDeatils(notificationModel: notification));
  }
}
