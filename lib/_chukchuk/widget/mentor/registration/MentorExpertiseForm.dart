import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/InputField.dart';

class MentorExpertiseForm extends StatefulWidget {
  final Function(String, String) onChanged;
  final Function(List<String>) onMentoringStyleChanged; // 🔹 추가됨

  const MentorExpertiseForm({
    super.key,
    required this.onChanged,
    required this.onMentoringStyleChanged, // 🔹 필수 매개변수로 지정
  });

  @override
  _MentorExpertiseFormState createState() => _MentorExpertiseFormState();
}

class _MentorExpertiseFormState extends State<MentorExpertiseForm> {
  List<String> selectedStyles = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "전문 분야 및 활동",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        // 🏆 전문 분야 입력
        InputField(
          label: "전문 분야",
          onChanged: (value) => widget.onChanged('expertise', value),
        ),

        // 📝 소개글 입력
        InputField(
          label: "소개글",
          onChanged: (value) => widget.onChanged('introduction', value),
        ),

        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 16),

        // 🌐 포트폴리오 / 소셜미디어 입력 필드
        const Text(
          "포트폴리오 및 소셜미디어",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        InputField(
          label: "포트폴리오 URL",
          onChanged: (value) => widget.onChanged('portfolio', value),
        ),
        InputField(
          label: "LinkedIn / Twitter / 블로그 URL",
          onChanged: (value) => widget.onChanged('social', value),
        ),
      ],
    );
  }
}
