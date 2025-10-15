import 'package:flutter/material.dart';

class MentorProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const MentorProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: currentStep / totalSteps,
      minHeight: 5,
      backgroundColor: Colors.grey[300],
      color: Colors.blueAccent,
    );
  }
}
