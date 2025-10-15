import 'package:flutter/material.dart';

/// **🔹 [공통 커스텀 위젯] 태그 버튼**
class TagWidget extends StatelessWidget {
  final String label;
  const TagWidget({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}
