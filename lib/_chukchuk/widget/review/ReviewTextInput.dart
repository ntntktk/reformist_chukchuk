import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class ReviewTextInput extends StatefulWidget {
  final Map<String, String> initialAnswers; // 기존 입력값 저장
  final Function(Map<String, String>) onAnswersChanged; // 변경 감지 콜백
  final List<String> questions; // 사전 질문 리스트

  const ReviewTextInput({
    super.key,
    required this.initialAnswers,
    required this.onAnswersChanged,
    required this.questions,
  });

  @override
  _ReviewTextInputState createState() => _ReviewTextInputState();
}

class _ReviewTextInputState extends State<ReviewTextInput> {
  late Map<String, String> _answers;

  @override
  void initState() {
    super.initState();
    _answers = Map.from(widget.initialAnswers); // 초기 답변 데이터 설정
  }

  void _updateAnswer(String question, String answer) {
    setState(() {
      _answers[question] = answer;
      widget.onAnswersChanged(_answers); // 변경된 데이터 전달
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "사전 질문에 대한 답변",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Column(
          children: widget.questions.map((question) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    onChanged: (value) => _updateAnswer(question, value),
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: "답변을 입력해주세요.",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
