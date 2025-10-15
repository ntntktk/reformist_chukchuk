import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:lms_app/utils/next_screen.dart';

class HomeChewingChatCarouselBanner extends ConsumerStatefulWidget {
  const HomeChewingChatCarouselBanner({super.key});

  @override
  _CCHomeMentorCarouselState createState() => _CCHomeMentorCarouselState();
}

class _CCHomeMentorCarouselState
    extends ConsumerState<HomeChewingChatCarouselBanner> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _titles = [
    "친구들은 어떻게 취준하고 있을까?",
    "나에게 맞는 커리어 방향은?",
    "멘토에게 직접 질문해보세요!",
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _currentPage = (_currentPage + 1) % _titles.length;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
      _startAutoSlide();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // NextScreen.iOS(context, MentorMatchingScreen());
      },
      child: Container(
        width: double.infinity,
        height: 80,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2533), // ✅ 어두운 네이비 배경
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _titles.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return _buildCarouselItem(_titles[index]);
                    },
                  ),
                ),
                Image.asset(
                  'assets/images/img_chewing_chat.png', // ✅ 애셋 이미지 적용
                  width: 70,
                  height: 70,
                ),
              ],
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: _buildIndicator(),
            ),
          ],
        ),
      ),
    );
  }

  /// **📌 개별 슬라이드 아이템**
  Widget _buildCarouselItem(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "츄잉챗", // ✅ 서브타이틀
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.white),
            children: [
              if (title.contains("친구"))
                const TextSpan(
                  text: "친구",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber, // ✅ 강조 텍스트
                  ),
                ),
              TextSpan(text: title.replaceFirst("친구", "")), // 나머지 텍스트
            ],
          ),
        ),
      ],
    );
  }

  /// **📌 숫자형 인디케이터**
  Widget _buildIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "${_currentPage + 1}/${_titles.length}",
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
