import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

/// **📌 커피챗 시간 선택 타일**
class TimeSelectionTile extends StatelessWidget {
  final String time;
  final String price;
  final bool isSelected;
  final VoidCallback onTap;

  const TimeSelectionTile({
    super.key,
    required this.time,
    required this.price,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent.withOpacity(0.2) : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.blueAccent : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              time,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              price,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
