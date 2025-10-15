import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorExpertiseForm.dart';

class MentorExpertiseStep extends StatelessWidget {
  final Function() onNext;
  final Function(Map<String, dynamic>) onChanged;

  const MentorExpertiseStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ElevatedButton(
        onPressed: onNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 48),
        ),
        child: const Text("다음", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: MentorExpertiseForm(
          onChanged: (field, value) {
            onChanged({field: value}); // 🔹 Map 형태로 변환하여 전달
          },
          onMentoringStyleChanged: (styles) {
            onChanged({'selectedStyles': styles}); // 🔹 선택한 스타일 저장
          },
        ),
      ),
    );
  }
}
