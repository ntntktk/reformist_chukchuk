import 'package:flutter/material.dart';
import 'ReviewSummary.dart';
import 'ReviewKeywords.dart';

/// **📌 리뷰 개요 (Summary + Keywords)**
class ReviewOverview extends StatelessWidget {
  final double averageRating;
  final int reviewCount;
  final List<String> keywords;

  const ReviewOverview({
    super.key,
    required this.averageRating,
    required this.reviewCount,
    required this.keywords,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReviewSummary(
          averageRating: averageRating,
          reviewCount: reviewCount,
        ),
        const SizedBox(height: 12),
        ReviewKeywords(keywords: keywords),
      ],
    );
  }
}
