import 'package:flutter/material.dart';

class SubmitReviewButton extends StatelessWidget {
  final VoidCallback onSubmit;

  const SubmitReviewButton({
    super.key,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onSubmit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: const Text("리뷰 제출",
            style: TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }
}
