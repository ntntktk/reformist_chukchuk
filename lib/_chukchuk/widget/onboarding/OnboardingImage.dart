import 'package:flutter/material.dart';

/// ✅ **1. 상단 이미지 영역**
class OnboardingImage extends StatelessWidget {
  const OnboardingImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 100.0), // 상단 여백 조정
      child: Container(
        width: 250, // 이미지 크기 조정
        height: 250,
        decoration: BoxDecoration(
          color: Colors.grey[300], // Placeholder 색상
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
