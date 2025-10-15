import 'package:flutter/material.dart';
import 'dart:async';
// import 'intro_screen.dart'; // IntroScreen1이 있는 파일 import

void main() {
  runApp(ThriveApp());
}

class ThriveApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;
  double _scale = 0.8;

  @override
  void initState() {
    super.initState();
    _startAnimation();
    _navigateToNextScreen();
  }

  /// ✅ 애니메이션 시작 (Opacity & Scale)
  void _startAnimation() {
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _opacity = 1.0;
        _scale = 1.0;
      });
    });
  }

  /// ✅ 3초 후 IntroScreen1으로 이동
  void _navigateToNextScreen() {
    Future.delayed(Duration(seconds: 3), () {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => IntroScreen1()),
      // );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E3A8A), // 💙 Thrive 메인 컬러 (딥 블루)
      body: Center(
        child: AnimatedOpacity(
          duration: Duration(seconds: 1),
          opacity: _opacity,
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            curve: Curves.easeInOut,
            transform: Matrix4.identity()..scale(_scale),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ✅ Thrive 로고 (임시로 Icon 사용, 실제 로고 이미지 대체 가능)
                Icon(
                  Icons.trending_up,
                  size: 100,
                  color: Color(0xFF10B981), // 💚 Thrive 포인트 컬러 (에메랄드 그린)
                ),
                SizedBox(height: 20),
                Text(
                  "Thrive",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
