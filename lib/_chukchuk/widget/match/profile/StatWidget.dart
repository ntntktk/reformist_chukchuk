import 'package:flutter/material.dart';

/// **🔹 [공통 커스텀 위젯] 통계 정보**
class StatWidget extends StatelessWidget {
  final String title;
  final String value;
  const StatWidget({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
