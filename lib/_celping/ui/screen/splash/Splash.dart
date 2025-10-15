import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 배경 이미지
          Positioned.fill(
            child: Image.asset(
              "assets/splash/splash-bg.png",
              fit: BoxFit.cover,
            ),
          ),

          // 메인 콘텐츠
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 로고 이미지
                Image.asset(
                  'assets/splash/log-dark.png',
                  width: MediaQuery.of(context).size.width * 0.6,
                  height: MediaQuery.of(context).size.height * 0.2,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 12),

                // 슬로건 텍스트
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "행복해지는 ",
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: "셀핑 ",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: "라이프~!",
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // 하단 저작권 텍스트
          Positioned(
            bottom: 57,
            left: 32,
            right: 32,
            child: Text(
              "copyrights reformist 2022 \nall rights reserved.",
              style: TextStyle(
                fontSize: 9,
                color: Colors.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
