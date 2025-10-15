import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/match/MentorMatchResultScreen.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:nb_utils/nb_utils.dart';

/// **매칭 버튼 위젯**
class CustomMatchButton extends StatelessWidget {
  final Future<Null> Function() onPressed;
  const CustomMatchButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        onPressed: onPressed,
        child: const Text("매칭하기"),
      ),
    );
  }
}
