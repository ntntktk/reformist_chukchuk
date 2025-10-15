import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentoringStyleSelection.dart';

class MentorMentoringStyleStep extends StatelessWidget {
  final Function() onNext;
  final Function(Map<String, dynamic>) onChanged;

  const MentorMentoringStyleStep(
      {super.key, required this.onNext, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ElevatedButton(
        onPressed: onNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 48),
        ),
        child: const Text("다음", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: MentoringStyleSelection(
          selectedStyles: [],
          onSelectionChanged: (styles) {
            onChanged({'selectedStyles': styles});
          },
        ),
      ),
    );
  }
}
