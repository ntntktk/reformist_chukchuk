import 'package:flutter/material.dart';

/// **📌 리뷰 요약 (별점 & 진행 바)**
class ReviewSummary extends StatelessWidget {
  final double averageRating;
  final int reviewCount;

  const ReviewSummary({
    super.key,
    required this.averageRating,
    required this.reviewCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300, blurRadius: 4, spreadRadius: 1),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **⭐ 별점 & 리뷰 개수**
          Row(
            children: [
              Text(
                averageRating.toStringAsFixed(1),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 4),
              ..._buildStars(averageRating),
              const SizedBox(width: 4),
              Text("($reviewCount)",
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),

          const SizedBox(height: 10),

          /// **📊 진행 바 (멘토 평가)**
          _buildProgressBar("커피챗은", "유용해요", 90),
          _buildProgressBar("멘토님은", "준비를 많이 해오세요", 90),
        ],
      ),
    );
  }

  /// **📊 진행 바 UI**
  Widget _buildProgressBar(String title, String label, int percent) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(width: 6),
          Text(label,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const Spacer(),
          SizedBox(
            width: 100,
            child: LinearProgressIndicator(
              value: percent / 100,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),
          const SizedBox(width: 6),
          Text("$percent%",
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  /// **⭐ 별점 표시**
  List<Widget> _buildStars(double rating) {
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    return List.generate(
          fullStars,
          (index) => const Icon(Icons.star, color: Colors.amber, size: 20),
        ) +
        (hasHalfStar
            ? [const Icon(Icons.star_half, color: Colors.amber, size: 20)]
            : []);
  }
}
