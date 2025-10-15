import 'package:flutter/material.dart';

class AgreementCheckboxList extends StatelessWidget {
  final bool isAllChecked;
  final List<bool> agreements;
  final ValueChanged<bool?> onToggleAll;
  final void Function(int, bool?) onToggleSingle; // ✅ Fixed here!

  const AgreementCheckboxList({
    super.key,
    required this.isAllChecked,
    required this.agreements,
    required this.onToggleAll,
    required this.onToggleSingle, // ✅ Fixed here!
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(value: isAllChecked, onChanged: onToggleAll),
            const Text("모든 약관에 동의합니다."),
          ],
        ),
        Column(
          children: List.generate(agreements.length, (index) {
            return Row(
              children: [
                Checkbox(
                  value: agreements[index],
                  onChanged: (value) =>
                      onToggleSingle(index, value), // ✅ Fixed here!
                ),
                Text("약관 ${index + 1} (필수)"),
              ],
            );
          }),
        ),
      ],
    );
  }
}
