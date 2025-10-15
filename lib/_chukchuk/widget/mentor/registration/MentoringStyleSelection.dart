import 'package:flutter/material.dart';

class MentoringStyleSelection extends StatefulWidget {
  final List<String> selectedStyles;
  final Function(List<String>) onSelectionChanged;

  const MentoringStyleSelection({
    super.key,
    required this.selectedStyles,
    required this.onSelectionChanged,
  });

  @override
  _MentoringStyleSelectionState createState() =>
      _MentoringStyleSelectionState();
}

class _MentoringStyleSelectionState extends State<MentoringStyleSelection> {
  List<String> mentoringStyles = [
    "구체적인 피드백 제공",
    "자율적으로 탐색 유도",
    "실전 경험 중심",
    "로드맵 기반 가이드",
    "마음가짐/동기부여 중점",
    "기술적 조언 위주"
  ];

  List<String> selectedStyles = [];

  @override
  void initState() {
    super.initState();
    selectedStyles = List.from(widget.selectedStyles);
  }

  void _toggleSelection(String style) {
    setState(() {
      if (selectedStyles.contains(style)) {
        selectedStyles.remove(style);
      } else {
        selectedStyles.add(style);
      }
    });
    widget.onSelectionChanged(selectedStyles);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: mentoringStyles.map((style) {
        bool isSelected = selectedStyles.contains(style);
        return ChoiceChip(
          label: Text(style),
          selected: isSelected,
          onSelected: (_) => _toggleSelection(style),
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
