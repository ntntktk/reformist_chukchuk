import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:lms_app/_features/photo_editor/screens/DashboardScreen.dart';

class SplashScreen extends StatefulWidget {
  static String tag = '/SplashScreen';

  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    init();
  }

  Future<void> init() async {
    setStatusBarColor(Colors.transparent);
    await 2.seconds.delay;
    DashboardScreen().launch(context, isNewTask: true);
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.network(
        'https://www.google.com/images/branding/googlelogo/1x/googlelogo_color_272x92dp.png',
        // 'images/app_logo.png',
        height: 120,
      ).center(),
    );
  }
}
