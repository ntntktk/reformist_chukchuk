import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/match/result/CoffeeChatRequestButton.dart';
import 'package:lms_app/_chukchuk/widget/match/result/MentorProfileCard.dart';

/// **2. 멘토 매칭 결과**
class MentorMatchResult extends StatelessWidget {
  const MentorMatchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("멘토 매칭 결과",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text("○○○ 님께 가장 잘 어울리는 멘토입니다."),
          const SizedBox(height: 15),
          MentorProfileCard(),
          const SizedBox(height: 15),
          CoffeeChatRequestButton(),
        ],
      ),
    );
  }
}
