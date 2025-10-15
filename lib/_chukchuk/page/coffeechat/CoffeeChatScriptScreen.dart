import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/coffeechat/AIScriptTile.dart';
import 'package:lms_app/_chukchuk/widget/coffeechat/ScriptQuestionTile.dart';
import 'package:lms_app/screens/quiz_lesson/question_tile.dart';
// import 'ai_script_tile.dart';
// import 'question_tile.dart';

class CoffeeChatScriptScreen extends StatelessWidget {
  const CoffeeChatScriptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController q1Controller = TextEditingController();
    TextEditingController q2Controller = TextEditingController();
    TextEditingController q3Controller = TextEditingController();
    TextEditingController q4Controller = TextEditingController();
    TextEditingController q5Controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("커피챗 상세"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 멘토 정보
            Row(
              children: [
                const CircleAvatar(radius: 32, backgroundColor: Colors.grey),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("○○○멘토",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        Chip(label: const Text("Coupang Korea")),
                        const SizedBox(width: 4),
                        Chip(label: const Text("프로덕트 디자이너")),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 커피챗 시간
            const Text("시간  20분"),
            const Text("일시  2025년 2월 20일 18:00"),
            const SizedBox(height: 12),

            // 리뷰 및 구매확정 버튼
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("리뷰작성"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("구매확정"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // AI 요약 스크립트
            const Text(
              "AI 요약 스크립트",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            AIScriptTile(
              question: "Q1. 취직을 얼마나, 어떻게 준비하셨는지? 전략이 궁금함.",
              answer: "대학생 때는 취업에 관심이 없었음. 야에 놀기만 하다가...",
            ),
            const SizedBox(height: 8),
            const Text("AI 스크립트 추가 예정...",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 24),

            // 사전 질문
            const Text(
              "사전 질문",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ScriptQuestionTile(
                hintText: "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요.",
                controller: q1Controller),
            ScriptQuestionTile(hintText: "Q2.", controller: q2Controller),
            ScriptQuestionTile(hintText: "Q3.", controller: q3Controller),
            ScriptQuestionTile(hintText: "Q4.", controller: q4Controller),
            ScriptQuestionTile(hintText: "Q5.", controller: q5Controller),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
