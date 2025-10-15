import 'package:flutter/material.dart';

/// **지난 커피챗 내역을 표시하는 위젯**
class PastCoffeeChatTile extends StatelessWidget {
  final String mentorName;
  final String duration;
  final String date;
  final bool isCompleted;
  final VoidCallback onWriteReview;
  final VoidCallback onConfirmPurchase;

  const PastCoffeeChatTile({
    super.key,
    required this.mentorName,
    required this.duration,
    required this.date,
    required this.isCompleted,
    required this.onWriteReview,
    required this.onConfirmPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: isCompleted ? Colors.grey[300] : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (isCompleted)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text("완료",
                      style: TextStyle(fontSize: 12, color: Colors.black)),
                ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text("더보기 >",
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
              ),
            ],
          ),
          Text(mentorName,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text("시간  $duration", style: const TextStyle(fontSize: 14)),
          Text("일시  $date", style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 8),
          if (!isCompleted) // 완료된 커피챗은 버튼 숨김
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onWriteReview,
                    child: const Text("리뷰 작성하기"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onConfirmPurchase,
                    child: const Text("구매 확정하기"),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
