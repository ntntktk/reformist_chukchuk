import 'package:flutter/material.dart';

/// **멘토 스타일 선택 리스트**
class CustomSelectableList extends StatefulWidget {
  final String label;
  final List<String> options;
  final ValueChanged<List<String>> onChanged;

  const CustomSelectableList({
    super.key,
    required this.label,
    required this.options,
    required this.onChanged,
  });

  @override
  _CustomSelectableListState createState() => _CustomSelectableListState();
}

class _CustomSelectableListState extends State<CustomSelectableList> {
  List<String> selectedOptions = [];

  void _toggleSelection(String option) {
    setState(() {
      if (selectedOptions.contains(option)) {
        selectedOptions.remove(option);
      } else {
        selectedOptions.add(option);
      }
    });
    widget.onChanged(selectedOptions); // 변경된 리스트 전달
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Column(
          children: widget.options.map((option) {
            final isSelected = selectedOptions.contains(option);
            return GestureDetector(
              onTap: () => _toggleSelection(option),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue : Colors.white,
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(option,
                        style: TextStyle(
                          fontSize: 14,
                          color: isSelected ? Colors.white : Colors.black,
                        )),
                    if (isSelected)
                      const Icon(Icons.check, color: Colors.white),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
