import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/match/result/TagChip.dart';

/// **5. 멘티 통계**
class MenteeStatistics extends StatelessWidget {
  final List<String> tags = ["BX 디자인", "대기업", "지방대"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("멘티 통계",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: tags.map((tag) => TagChip(label: tag)).toList(),
          ),
          const SizedBox(height: 5),
          const Text("키워드를 가진 멘티들과 커피챗을 진행했어요!"),
        ],
      ),
    );
  }
}
