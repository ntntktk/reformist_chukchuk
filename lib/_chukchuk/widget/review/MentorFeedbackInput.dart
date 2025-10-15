import 'package:flutter/material.dart';

class MentorFeedbackInput extends StatelessWidget {
  final TextEditingController controller;

  const MentorFeedbackInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 3,
      decoration: InputDecoration(
        labelText: "멘토님께 피드백을 남겨주세요 (선택 사항)",
        border: OutlineInputBorder(),
      ),
    );
  }
}
