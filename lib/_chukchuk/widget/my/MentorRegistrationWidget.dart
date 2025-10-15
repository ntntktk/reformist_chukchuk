import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/mentor/registration/MentorRegistrationScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

class MentorRegistrationWidget extends StatelessWidget {
  const MentorRegistrationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("멘토 등록",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("멘토 등록을 통해 다른 유저들에게 도움을 줄 수 있습니다.",
              style: TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                NextScreen.iOS(context, MentorRegistrationScreen());
              },
              child: const Text("멘토 등록하기"),
            ),
          ),
        ],
      ),
    );
  }
}
