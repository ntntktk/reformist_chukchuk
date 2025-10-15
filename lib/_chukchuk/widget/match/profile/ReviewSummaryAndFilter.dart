import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// **📌 리뷰 평균 평점 및 정렬 필터**
class CCReviewSummaryAndFilter extends ConsumerStatefulWidget {
  const CCReviewSummaryAndFilter({super.key});

  @override
  _ReviewSummaryAndFilterState createState() => _ReviewSummaryAndFilterState();
}

class _ReviewSummaryAndFilterState
    extends ConsumerState<CCReviewSummaryAndFilter> {
  String selectedFilter = "최신순";

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// 🔹 평균 평점 및 리뷰 개수
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "4.8 ⭐",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text("13개 리뷰", style: TextStyle(color: Colors.grey)),
          ],
        ),

        /// 🔹 정렬 드롭다운
        Row(
          children: [
            const Text("정렬: "),
            DropdownButton<String>(
              value: selectedFilter,
              items: ["최신순", "별점 높은순", "별점 낮은순"]
                  .map((filter) => DropdownMenuItem(
                        value: filter,
                        child: Text(filter),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedFilter = value!;
                });
              },
            ),
          ],
        ),
      ],
    );
  }
}
