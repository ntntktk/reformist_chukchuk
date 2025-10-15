import 'package:flutter/material.dart';

/// **🔹 [공통 커스텀 위젯] 커리어 패스 스텝**
class CareerStep extends StatelessWidget {
  final String label;
  const CareerStep({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}
