import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/SelectableTag.dart';

class KeywordTagSection extends StatelessWidget {
  final String title;
  final List<String> tags;
  final List<String> selectedTags;
  final Function(String) onTap;

  const KeywordTagSection({
    super.key,
    required this.title,
    required this.tags,
    required this.selectedTags,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, height: 2)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tags.map((tag) {
            final selected = selectedTags.contains(tag);
            return SelectableTag(
              label: tag,
              selected: selected,
              onTap: () => onTap(tag),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
