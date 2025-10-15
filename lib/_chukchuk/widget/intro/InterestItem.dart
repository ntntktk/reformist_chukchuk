import 'package:flutter/material.dart';

/// **📌 개별 관심 항목 위젯**
class InterestItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  InterestItem(
      {required this.title, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 90,
            decoration: BoxDecoration(
              color: isSelected ? Colors.blueAccent : Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.blueAccent : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
