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
