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

final InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  filled: true,
  fillColor: Colors.white,
  border: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey.shade300),
    borderRadius: BorderRadius.circular(8),
  ),
  enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey.shade300),
    borderRadius: BorderRadius.circular(8),
  ),
  focusedBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: Color(0xFF1A4BFF)),
    borderRadius: BorderRadius.circular(8),
  ),
  hintStyle: const TextStyle(color: Color(0xFF9FA4B2), fontSize: 14),
  labelStyle: const TextStyle(color: Color(0xFF404452), fontSize: 14),
);

// import 'package:easy_localization/easy_localization.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
// import 'package:lms_app/firebase_options.dart';
// import 'package:lms_app/services/app_service.dart';
// import 'package:lms_app/services/hive_service.dart';
// import 'package:nb_utils/nb_utils.dart';
// import 'core/app.dart';
// import 'configs/language_config.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';

// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_web_plugins/url_strategy.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
// // import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
// // import 'flutter_flow/flutter_flow_util.dart';
// // import 'flutter_flow/nav/nav.dart';
// // import 'index.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   await EasyLocalization.ensureInitialized();
//   HiveService.initHive();
//   AppService.svgPrecacheImage();

//   // FLUTTERFLOW
//   WidgetsFlutterBinding.ensureInitialized();
//   GoRouter.optionURLReflectsImperativeAPIs = true;
//   usePathUrlStrategy();

//   await FlutterFlowTheme.initialize();

//   // PHOTO EDITOR
//   WidgetsFlutterBinding.ensureInitialized();

//   defaultSpreadRadius = 0.5;
//   defaultBlurRadius = 3.0;
//   appButtonBackgroundColorGlobal = Colors.white;

//   await initialize();

//   await Firebase.initializeApp().then((value) {
//     FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
//     // MobileAds.instance.initialize();
//   });

//   runApp(
//     ProviderScope(
//       child: EasyLocalization(
//         supportedLocales: LanguageConfig.supportedLocales,
//         path: 'assets/translations',
//         fallbackLocale: LanguageConfig.fallbackLocale,
//         startLocale: LanguageConfig.startLocale,
//         child: const MyApp(),
//       ),
//     ),
//   );
// }
