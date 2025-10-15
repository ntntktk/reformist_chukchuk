import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/InputField.dart';

// MentorCompanyEmailVerifyStep.dart
class MentorCompanyEmailVerifyStep extends StatefulWidget {
  final Function() onNext;
  final Function(Map<String, dynamic>) onChanged;

  const MentorCompanyEmailVerifyStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  State<MentorCompanyEmailVerifyStep> createState() =>
      _MentorCompanyEmailVerifyStepState();
}

class _MentorCompanyEmailVerifyStepState
    extends State<MentorCompanyEmailVerifyStep> {
  String email = "";
  String code = "";
  bool emailSent = false;

  void _sendVerification() async {
    // TODO: API 연동
    setState(() {
      emailSent = true;
    });
  }

  void _verifyCode() async {
    // TODO: 코드 검증 후 onNext 호출
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("멘토 등록하기")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: InputField(
                    label: "회사 이메일",
                    hint: "회사 이메일을 입력해주세요",
                    onChanged: (val) => email = val,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _sendVerification,
                  child: const Text("인증하기"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (emailSent)
              InputField(
                label: "인증코드",
                hint: "인증코드를 입력해주세요",
                onChanged: (val) => code = val,
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: emailSent ? _verifyCode : null,
              child: const Text("다음"),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: widget.onNext,
              child: const Text("회사 이메일 없이 가입하기"),
            )
          ],
        ),
      ),
    );
  }
}
