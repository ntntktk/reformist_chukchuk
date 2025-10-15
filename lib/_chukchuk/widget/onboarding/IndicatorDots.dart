import 'package:flutter/material.dart';

/// ✅ **3. 인디케이터 (슬라이드 가능)**
class IndicatorDots extends StatelessWidget {
  final int currentPage;

  const IndicatorDots({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 12 : 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: currentPage == index ? Colors.black54 : Colors.grey[300],
          ),
        );
      }),
    );
  }
}
