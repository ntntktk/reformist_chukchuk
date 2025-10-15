import 'package:flutter/material.dart';

/// **📌 리뷰 태그 선택 위젯**
class ReviewTagSelection extends StatefulWidget {
  final List<String> initialTags;
  final Function(Set<String>) onTagsChanged;

  const ReviewTagSelection({
    super.key,
    this.initialTags = const [],
    required this.onTagsChanged,
  });

  @override
  _ReviewTagSelectionState createState() => _ReviewTagSelectionState();
}

class _ReviewTagSelectionState extends State<ReviewTagSelection> {
  final List<String> _tags = [
    "멘토님이 친절해요",
    "질문에 대한 답변이 구체적이에요",
    "도움이 많이 됐어요",
    "취업 전략이 유용했어요",
    "시간 관리가 효율적이었어요",
  ];

  Set<String> _selectedTags = {};

  @override
  void initState() {
    super.initState();
    _selectedTags = Set.from(widget.initialTags);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: _tags.map((tag) {
        final isSelected = _selectedTags.contains(tag);
        return ChoiceChip(
          label: Text(tag),
          selected: isSelected,
          onSelected: (bool selected) {
            setState(() {
              if (selected) {
                _selectedTags.add(tag);
              } else {
                _selectedTags.remove(tag);
              }
              widget.onTagsChanged(_selectedTags);
            });
          },
          selectedColor: Colors.blue.shade100,
          backgroundColor: Colors.grey.shade200,
          labelStyle: TextStyle(
            color: isSelected ? Colors.blue : Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }
}
