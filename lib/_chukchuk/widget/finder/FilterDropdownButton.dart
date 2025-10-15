import 'package:flutter/material.dart';

/// **📌 드롭다운 필터 버튼**
class FilterDropdownButton extends StatefulWidget {
  final String label;
  final List<String> options;
  final ValueChanged<String> onSelected;

  const FilterDropdownButton({
    super.key,
    required this.label,
    required this.options,
    required this.onSelected,
  });

  @override
  _FilterDropdownButtonState createState() => _FilterDropdownButtonState();
}

class _FilterDropdownButtonState extends State<FilterDropdownButton> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: DropdownButton<String>(
          value: selectedValue,
          hint: Text(widget.label),
          icon: const Icon(Icons.keyboard_arrow_down, size: 16),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue;
            });
            if (newValue != null) {
              widget.onSelected(newValue);
            }
          },
          items: widget.options
              .map((String option) => DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  ))
              .toList(),
        ),
      ),
    );
  }
}

// class FilterDropdownButton extends StatelessWidget {
//   final String label;

//   const FilterDropdownButton({super.key, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: Colors.grey[300],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Text(label),
//           const Icon(Icons.keyboard_arrow_down, size: 16),
//         ],
//       ),
//     );
//   }
// }
