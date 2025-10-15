import 'package:flutter/material.dart';

/// **6. 태그 칩 위젯**
class TagChip extends StatelessWidget {
  final String label;
  const TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(label),
    );
  }
}
