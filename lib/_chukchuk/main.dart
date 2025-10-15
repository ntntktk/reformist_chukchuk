import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/page/splash/AuthChecker.dart';
import 'package:lms_app/_chukchuk/util/constant.dart';
import 'package:lms_app/_chukchuk/util/fcm_service.dart';
import 'package:lms_app/services/notification_service.dart';
import 'package:lms_app/theme/dark_theme.dart';
import 'package:lms_app/theme/light_theme.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ TimeZone 데이터 초기화
  tz.initializeTimeZones();

  await Firebase.initializeApp();

  // 필수 권한 요청
  await _requestPermissions();

  await Supabase.initialize(
    url: Constants.supabaseUrl,
    anonKey: Constants.anonKey,
  );

  // ✅ 로컬 알림 서비스 초기화
  final notificationService = NotificationService();
  await notificationService.initLocalNotifications();

  runApp(const ProviderScope(child: ChukChukApp()));
}

/// **📌 필수 권한 요청 함수**
Future<void> _requestPermissions() async {
  await [Permission.microphone, Permission.storage].request();
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// **🚀 "척척" 앱 메인 클래스**
class ChukChukApp extends ConsumerWidget {
  const ChukChukApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    // ✅ FCM 초기화 (리버팟 사용)
    final firebaseMessagingService = ref.watch(firebaseMessagingProvider);
    firebaseMessagingService.initialize();
    // firebaseMessagingService.initialize(context);
    return ScreenUtilInit(
      designSize: const Size(375, 968),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: '척척 서비스',
        themeMode: themeRef.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        theme: lightTheme,
        darkTheme: darkTheme,
        home: const AuthChecker(),
      ),
    );
  }
}
