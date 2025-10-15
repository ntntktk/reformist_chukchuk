import 'package:flutter/material.dart';

/// **📌 리뷰 키워드**
class ReviewKeywords extends StatelessWidget {
  final List<String> keywords;

  const ReviewKeywords({
    super.key,
    required this.keywords,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: keywords
              .map((keyword) => Chip(
                    label: Text(keyword, style: const TextStyle(fontSize: 14)),
                    backgroundColor: Colors.grey[200],
                  ))
              .toList(),
        ),
        const SizedBox(height: 8),
        const Text(
          "관심 키워드를 선택한 멘티들과 커피챗을 진행했어요!",
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}
