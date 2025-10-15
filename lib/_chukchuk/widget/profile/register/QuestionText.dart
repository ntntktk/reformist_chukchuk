import 'package:flutter/material.dart';

class QuestionText extends StatelessWidget {
  final String text;

  const QuestionText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
