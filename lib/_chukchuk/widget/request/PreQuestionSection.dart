import 'package:flutter/material.dart';

class PreQuestionSection extends StatelessWidget {
  const PreQuestionSection({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> questions = [
      "Q1. 포트폴리오 퀄리티가 얼마나 좋아야 하나요?",
      "Q2. 네이버 프로덕트 디자이너의 일하는 방식이 궁금해요",
      "Q3. IT 대기업 프로덕트 디자이너의 연봉이 궁금해요",
      "Q4.",
      "Q5."
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("사전질문",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Column(
            children: questions.map((q) {
              return Container(
                padding: const EdgeInsets.all(8),
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(q, style: const TextStyle(fontSize: 14)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
