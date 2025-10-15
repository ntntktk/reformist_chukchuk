import 'package:flutter/material.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  _TutorialScreenState createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final PageController _pageController = PageController(); // 페이지 컨트롤러
  final List<String> _tutorialImages = [
    "assets/images/tutorial/Main-Home-2.png", // 튜토리얼 이미지 경로
    "assets/images/tutorial/Celping-Mode-2.png",
  ];
  bool _endButtonVisible = false; // "다음" 버튼 표시 여부
  int _currentPage = 0; // 현재 페이지 번호

  @override
  void initState() {
    super.initState();
    // 0.5초 후 "다음" 버튼 활성화
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _endButtonVisible = true;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose(); // 페이지 컨트롤러 해제
    super.dispose();
  }

  // "다음" 버튼 클릭 이벤트
  void _onEndButtonClick() {
    if (_currentPage == 1) {
      // 마지막 페이지면 홈 화면으로 이동
      context.go('/');
      // Navigator.of(context).pushReplacementNamed('/Home');
    } else {
      // 다음 페이지로 이동
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentPage = 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen =
        MediaQuery.of(context).size.height > 812; // 화면 크기 기준 조건

    return Scaffold(
      body: Stack(
        children: [
          // 페이지 뷰
          PageView.builder(
            controller: _pageController,
            itemCount: _tutorialImages.length,
            onPageChanged: (page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return Image.asset(
                _tutorialImages[index],
                width: MediaQuery.of(context).size.width,
                height: isLargeScreen
                    ? MediaQuery.of(context).size.height
                    : 812, // 화면 크기에 따른 높이 설정
                fit: BoxFit.cover,
              );
            },
          ),
          // "다음" 버튼
          if (_endButtonVisible)
            Positioned(
              bottom: isLargeScreen ? 100 : 50, // 화면 크기에 따른 위치 조정
              right: 17,
              child: GestureDetector(
                onTap: _onEndButtonClick,
                child: Image.asset(
                  'assets/images/tutorial/right-arrow-white.png', // 화살표 이미지
                  width: 40,
                  height: 40,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
