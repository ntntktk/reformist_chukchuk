import 'package:flutter/material.dart';

/// **멘토 리스트 타일**
class MentorListTile extends StatelessWidget {
  final String name;
  final bool isDisabled;

  const MentorListTile({
    super.key,
    required this.name,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? 0.5 : 1.0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          border: Border(
            bottom: BorderSide(color: Colors.black, width: isDisabled ? 0 : 1),
          ),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white,
              radius: 20,
            ),
            const SizedBox(width: 12),
            Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
