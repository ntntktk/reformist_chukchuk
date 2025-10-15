import 'package:flutter/material.dart';

class ScriptReviewButtons extends StatelessWidget {
  final String? selectedOption;
  final ValueChanged<String> onOptionSelected;

  const ScriptReviewButtons({
    super.key,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("📄 AI 요약 스크립트는 도움이 되었나요?", style: TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ["정확했어요", "보통이에요", "부정확했어요"]
              .map((option) => ChoiceChip(
                    label: Text(option),
                    selected: selectedOption == option,
                    onSelected: (selected) {
                      if (selected) {
                        onOptionSelected(option);
                      }
                    },
                  ))
              .toList(),
        ),
      ],
    );
  }
}
