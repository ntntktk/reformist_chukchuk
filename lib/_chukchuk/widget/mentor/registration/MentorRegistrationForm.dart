import 'package:flutter/material.dart';

class MentorRegistrationForm extends StatelessWidget {
  const MentorRegistrationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _InputField(label: "이름"),
        _InputField(label: "직업"),
        _InputField(label: "전문 분야"),
        _InputField(label: "경력 (예: 5년 이상)"),
        _InputField(label: "소개글"),
      ],
    );
  }
}

/// **🔹 공통 입력 필드 위젯**
class _InputField extends StatelessWidget {
  final String label;

  const _InputField({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
