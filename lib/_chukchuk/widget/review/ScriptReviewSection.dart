import 'package:flutter/material.dart';

class ScriptReviewSection extends StatelessWidget {
  final TextEditingController controller;

  const ScriptReviewSection({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("AI 요약 스크립트 리뷰",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "AI 요약 스크립트에 대한 피드백을 남겨주세요.",
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
