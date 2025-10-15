import 'package:flutter/material.dart';

/// **6. 최신 리뷰 섹션**
class LatestReviews extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("최신 리뷰",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("전체보기 >", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text("리뷰 내용이 들어갑니다...",
                style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}
