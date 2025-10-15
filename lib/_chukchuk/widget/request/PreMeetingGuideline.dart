import 'package:flutter/material.dart';

class PreMeetingGuideline extends StatelessWidget {
  const PreMeetingGuideline({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        "안녕하세요? 저의 커피챗을 신청해주셔서 감사합니다.\n\n"
        "멘티님이 최대한 많은 정보를 가져갈 수 있도록 저도 최선을 다해 커피챗을 준비하겠습니다.\n\n"
        "추가적인 질문보다는 현재 자신이 제작한 포트폴리오를 저에게 설명해주시고, "
        "구체적으로 어떤 부분을 어떻게 수정하고 싶은지를 말씀해주시면 더 좋은 피드백을 드릴 수 있습니다.\n\n"
        "○○○ 멘토 드림",
        style: TextStyle(fontSize: 12),
      ),
    );
  }
}
