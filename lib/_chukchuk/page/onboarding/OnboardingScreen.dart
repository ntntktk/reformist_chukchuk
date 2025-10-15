import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/onboarding/AuthButtons.dart';
import 'package:lms_app/_chukchuk/widget/onboarding/IndicatorDots.dart';
import 'package:lms_app/_chukchuk/widget/onboarding/OnboardingImage.dart';
import 'package:lms_app/_chukchuk/widget/onboarding/OnboardingText.dart';

void main() {
  runApp(const OnboardingApp());
}

class OnboardingApp extends StatelessWidget {
  const OnboardingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "어디서도 못듣는 정보를 얻고 싶다면\n척척에서 요청해보세요",
      "subtitle": "취업, 이직, N잡, 부업에 대한 찐 정보는 척척에서!",
    },
    {
      "title": "경험을 나누고\n멘토와 연결되어 보세요",
      "subtitle": "직무, 업계 정보를 정확하게 전달받을 수 있어요.",
    },
    {
      "title": "척척이 도와줄게요!",
      "subtitle": "나에게 맞는 멘토를 찾아주는 스마트한 매칭 시스템.",
    },
  ];

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: onboardingData.length,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: 100),
                    const OnboardingImage(),
                    OnboardingText(
                      title: onboardingData[index]["title"]!,
                      subtitle: onboardingData[index]["subtitle"]!,
                    ),
                    IndicatorDots(currentPage: _currentPage),
                    const SizedBox(height: 100),
                  ],
                );
              },
            ),
          ),
          AuthButtons(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   return const Scaffold(
  //     backgroundColor: Colors.white,
  //     body: Column(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         OnboardingImage(),
  //         OnboardingText(),
  //         IndicatorDots(),
  //         AuthButtons(),
  //         SizedBox(height: 20), // 하단 여백 조정
  //       ],
  //     ),
  //   );
  // }
}
