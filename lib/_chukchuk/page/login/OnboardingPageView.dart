import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/login/OnboardingExperienceScreen.dart';
import 'package:lms_app/_chukchuk/page/login/PurposeSelectionScreen.dart';
import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({super.key});

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  List<StatefulWidget> _pages = [];

  @override
  void initState() {
    super.initState();
    init();
  }

  init() {
    _pages = [
      // NicknameInputScreen(onNext: _nextPage),
      // ProfileImageUploadScreen(nickname: "닉네임"), // TODO: 닉네임 데이터 연결 필요
      PurposeSelectionScreen(onNext: _nextPage),
      OnboardingExperienceScreen(onNext: _nextPage),
    ];
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      // if (_currentPage < 2) {
      // if (_currentPage < 3) {
      setState(() => _currentPage++);
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // 마지막 페이지 이후 동작 (예: 홈 이동)
      NextScreen.iOS(context, CCNavigationScreen());
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      setState(() => _currentPage--);
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: _previousPage,
          style: TextButton.styleFrom(
            iconSize: 20,
          ),
        ),
        // title: const Text("온보딩"),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(16),
          ),
          side: BorderSide(
            color: Color(0xFFD0D3D9),
            width: 0.5,
          ),
        ),
      ),
      body: PageView(
        controller: _controller,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
    );
  }
}
