import 'package:flutter/material.dart';

class CelpingModeTutorial extends StatefulWidget {
  const CelpingModeTutorial({super.key});

  @override
  _CelpingModeTutorialState createState() => _CelpingModeTutorialState();
}

class _CelpingModeTutorialState extends State<CelpingModeTutorial> {
  final PageController _pageController = PageController(); // 페이지 컨트롤러
  final List<String> _tutorialImages = [
    "assets/images/tutorial/Celping-Mode-2.png" // 튜토리얼 이미지 경로
  ];
  bool _endButtonVisible = false; // 닫기 버튼 표시 여부

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _endButtonVisible = true; // 0.5초 후 닫기 버튼 활성화
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose(); // 페이지 컨트롤러 해제
    super.dispose();
  }

  void _handleBackPress() {
    Navigator.of(context).pop(); // 뒤로 가기
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width; // 화면 너비
    final screenHeight = MediaQuery.of(context).size.height; // 화면 높이

    return WillPopScope(
      onWillPop: () async {
        _handleBackPress(); // 뒤로 가기 버튼 처리
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: [
            // 스크롤 가능한 페이지 뷰
            PageView.builder(
              controller: _pageController,
              itemCount: _tutorialImages.length,
              itemBuilder: (context, index) {
                return Image.asset(
                  _tutorialImages[index],
                  width: screenWidth,
                  height: screenHeight,
                  fit: BoxFit.cover, // 이미지 크기 조정
                );
              },
            ),
            // 닫기 버튼
            if (_endButtonVisible)
              Positioned(
                bottom: 100,
                right: 17,
                child: ElevatedButton(
                  onPressed: _handleBackPress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF7380FF), // 버튼 배경색
                    shape: CircleBorder(), // 원형 버튼
                    fixedSize: Size(60, 60), // 버튼 크기
                  ),
                  child: Text(
                    "닫기",
                    style: TextStyle(color: Colors.white), // 버튼 텍스트 스타일
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
