import 'package:flutter/material.dart';

/// **사전 질문을 표시하는 위젯**
class QuestionTile extends StatelessWidget {
  final String question;

  const QuestionTile({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        question,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
