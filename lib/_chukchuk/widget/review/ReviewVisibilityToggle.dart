import 'package:flutter/material.dart';

class ReviewVisibilityToggle extends StatelessWidget {
  final bool isPublic;
  final ValueChanged<bool> onToggle;

  const ReviewVisibilityToggle({
    super.key,
    required this.isPublic,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text("🔓 리뷰를 공개하시겠습니까?"),
        const Spacer(),
        Switch(
          value: isPublic,
          onChanged: onToggle,
        ),
      ],
    );
  }
}
