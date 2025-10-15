import 'package:flutter/material.dart';

/// **📌 확정 대기 / 확정 필터 바 커스텀 위젯**
class MentorConfirmationFilterBar extends StatelessWidget {
  final int selectedFilter;
  // final String selectedFilter;
  final Function(int) onFilterChanged;
  // final Function(String) onFilterChanged;

  const MentorConfirmationFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey[100],
      child: Row(
        children: [
          Expanded(
            child: _buildFilterButton("수락 대기"),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildFilterButton("확정"),
          ),
        ],
      ),
    );
  }

  /// **📌 필터 버튼 생성**
  Widget _buildFilterButton(String label) {
    return TextButton(
      onPressed: () => onFilterChanged(label == "수락 대기" ? 0 : 1),
      style: TextButton.styleFrom(
        backgroundColor: selectedFilter == (label == "수락 대기" ? 0 : 1)
            ? Colors.black
            : Colors.grey[300],
        // selectedFilter == label ? Colors.black : Colors.grey[300],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selectedFilter == (label == "수락 대기" ? 0 : 1)
              ? Colors.white
              : Colors.black,
          // selectedFilter == label ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
