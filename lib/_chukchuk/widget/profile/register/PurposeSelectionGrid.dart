import 'package:flutter/material.dart';

class PurposeSelectionGrid extends StatefulWidget {
  final List<String> selectedPurposes;
  final ValueChanged<List<String>> onSelectionChanged;

  const PurposeSelectionGrid({
    super.key,
    required this.selectedPurposes,
    required this.onSelectionChanged,
  });

  @override
  _PurposeSelectionGridState createState() => _PurposeSelectionGridState();
}

class _PurposeSelectionGridState extends State<PurposeSelectionGrid> {
  final List<String> purposes = [
    "이직 준비",
    "취업 준비",
    "면접 대비",
    "커리어 방향 찾기",
    "공고·JD 문의",
    "업계 동향 파악"
  ];

  void _toggleSelection(String purpose) {
    setState(() {
      if (widget.selectedPurposes.contains(purpose)) {
        widget.selectedPurposes.remove(purpose);
      } else if (widget.selectedPurposes.length < 2) {
        widget.selectedPurposes.add(purpose);
      }
    });
    widget.onSelectionChanged(widget.selectedPurposes);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: purposes.map((purpose) {
        final isSelected = widget.selectedPurposes.contains(purpose);
        return ChoiceChip(
          label: Text(purpose),
          selected: isSelected,
          onSelected: (_) => _toggleSelection(purpose),
          selectedColor: Colors.blueAccent,
          backgroundColor: Colors.grey[300],
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        );
      }).toList(),
    );
  }
}
