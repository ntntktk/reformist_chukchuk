import 'package:flutter/material.dart';

class CCLinearProgressIndicator extends StatelessWidget {
  final double progress; // 진행률 (0.0 ~ 1.0)

  const CCLinearProgressIndicator({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4), // 모서리를 둥글게
      child: LinearProgressIndicator(
        value: progress, // 0.0 ~ 1.0 값으로 진행 표시
        minHeight: 6, // 높이 설정
        backgroundColor: Colors.grey[300], // 배경색
        valueColor: const AlwaysStoppedAnimation<Color>(Colors.grey), // 진행 색상
      ),
    );
  }
}
