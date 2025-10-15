import 'package:flutter/material.dart';

/// **사전 질문 입력 타일**
class ScriptQuestionTile extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;

  const ScriptQuestionTile(
      {super.key, required this.hintText, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }
}
