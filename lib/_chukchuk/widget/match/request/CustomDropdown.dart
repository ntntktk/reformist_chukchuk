import 'package:flutter/material.dart';

/// **드롭다운 위젯**
import 'package:multi_dropdown/multi_dropdown.dart';

class CustomMultiDropdown extends StatefulWidget {
  final String label;
  final List<String> items;
  final List<String> initialValues;
  final ValueChanged<List<String>> onChanged;

  const CustomMultiDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.initialValues,
    required this.onChanged,
  });

  @override
  _CustomMultiDropdownState createState() => _CustomMultiDropdownState();
}

class _CustomMultiDropdownState extends State<CustomMultiDropdown> {
  late MultiSelectController<String> _controller;
  late List<DropdownItem<String>> dropdownItems;

  @override
  void initState() {
    super.initState();
    _controller = MultiSelectController<String>();

    dropdownItems = widget.items.map((item) {
      return DropdownItem<String>(label: item, value: item);
    }).toList();

    // 초기 선택값 설정
    _controller.setItems(dropdownItems);
    _controller
        .selectWhere((item) => widget.initialValues.contains(item.value));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[300], // 배경색 설정 (이미지 UI와 동일하게)
            borderRadius: BorderRadius.circular(6),
          ),
          child: MultiDropdown<String>(
            controller: _controller,
            items: dropdownItems,
            onSelectionChange: (selectedItems) {
              widget.onChanged(selectedItems.map((item) => item).toList());
            },
            maxSelections: widget.items.length, // 모든 항목 선택 가능
            chipDecoration: ChipDecoration(
              backgroundColor: Colors.white,
              labelStyle: const TextStyle(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
              deleteIcon: const Icon(Icons.close, size: 14),
            ),
            fieldDecoration: FieldDecoration(
              borderRadius: 8.0,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            ),
            dropdownDecoration: DropdownDecoration(
              borderRadius: BorderRadius.circular(8),
              elevation: 1.0,
              backgroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
