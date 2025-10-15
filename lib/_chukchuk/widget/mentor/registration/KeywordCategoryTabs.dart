import 'package:flutter/material.dart';

class KeywordCategoryTabs extends StatelessWidget {
  final List<String> categories;

  const KeywordCategoryTabs({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: categories
          .map(
            (cat) => Chip(
              label: Text(cat),
              backgroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFFE5E7EB)),
              labelStyle: const TextStyle(fontWeight: FontWeight.w500),
            ),
          )
          .toList(),
    );
  }
}
