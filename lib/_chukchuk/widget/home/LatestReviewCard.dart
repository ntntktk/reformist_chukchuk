import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/model/review.dart';

/// **6. 최신 후기 카드**
class LatestReviewCard extends StatelessWidget {
  final List<CoffeeChatReview> reviews;
  const LatestReviewCard({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("최신 후기",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 5,
                    spreadRadius: 1),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    CircleAvatar(backgroundColor: Colors.grey),
                    SizedBox(width: 10),
                    Text("캘리연", style: TextStyle(fontWeight: FontWeight.bold)),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(
                      5,
                      (index) => const Icon(Icons.star,
                          color: Colors.yellow, size: 18)),
                ),
                const SizedBox(height: 5),
                const Text("반백이 넘은 나이에 캘리그라피 글씨를 배우겠다고 신청을 했습니다."),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
