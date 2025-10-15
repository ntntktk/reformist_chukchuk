import 'package:flutter/material.dart';

class PartnerTypeSelectionList extends StatefulWidget {
  final List<String> selectedTypes;
  final ValueChanged<List<String>> onSelectionChanged;

  const PartnerTypeSelectionList({
    super.key,
    required this.selectedTypes,
    required this.onSelectionChanged,
  });

  @override
  _PartnerTypeSelectionListState createState() =>
      _PartnerTypeSelectionListState();
}

class _PartnerTypeSelectionListState extends State<PartnerTypeSelectionList> {
  final List<String> partnerTypes = [
    "따뜻한 응원과 위로를 전하는 파트너",
    "친절하게 설명해주는 파트너",
    "대화를 잘 이끌어주는 파트너",
    "방향성을 고민하고 제시해주는 파트너",
    "소견을 전달하는 파트너"
  ];

  void _toggleSelection(String type) {
    setState(() {
      if (widget.selectedTypes.contains(type)) {
        widget.selectedTypes.remove(type);
      } else if (widget.selectedTypes.length < 3) {
        widget.selectedTypes.add(type);
      }
    });
    widget.onSelectionChanged(widget.selectedTypes);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: partnerTypes.map((type) {
        final isSelected = widget.selectedTypes.contains(type);
        return GestureDetector(
          onTap: () => _toggleSelection(type),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(
                  color: isSelected ? Colors.blueAccent : Colors.grey),
              borderRadius: BorderRadius.circular(10),
              color: isSelected
                  ? Colors.blueAccent.withOpacity(0.2)
                  : Colors.white,
            ),
            child: Text(type, style: TextStyle(fontSize: 16)),
          ),
        );
      }).toList(),
    );
  }
}
