import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/widget/history/PastCoffeeChatSection.dart';
import 'package:lms_app/theme/theme_provider.dart';

class CoffeeChatTile extends ConsumerWidget {
  final String mentorName;
  final String date;
  final String duration;
  final bool isUpcoming;
  final bool showPendingTag; // ✅ 확정 대기 태그 추가

  const CoffeeChatTile({
    super.key,
    required this.mentorName,
    required this.date,
    required this.duration,
    required this.isUpcoming,
    this.showPendingTag = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// **📌 상단 (확정 대기 태그 & 더보기 버튼)**
                  Row(
                    children: [
                      if (showPendingTag)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: themeRef.gray100,
                            // Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "확정 대기",
                            style: pretendardTextTheme.labelSmall?.copyWith(
                                fontSize: 11, color: themeRef.primaryColor),
                            // TextStyle(
                            //   fontSize: 12,
                            //   color: Colors.blue,
                            // ),
                          ),
                        ),
                      // const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 8),

                  /// **📌 멘토 정보**
                  Text("$mentorName 멘토",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  _buildDetailRow("일시", date),
                  const SizedBox(height: 4),
                  _buildDetailRow("시간", duration),
                ],
              )),
              TextButton(
                onPressed: () {},
                child: Text("더보기 >",
                    style: pretendardTextTheme.labelSmall
                        ?.copyWith(fontSize: 12, color: Color(0xffB1B4B7))
                    // TextStyle(fontSize: 14),
                    ),
              ),
            ],
          ),
          // 👇 새로 추가된 하단 버튼 영역
          if (!isUpcoming)
            PastChatActionBar(
              onWriteReview: () {
                // 리뷰 작성으로 이동
              },
              onConfirmPurchase: () {
                // 구매 확정 로직
              },
            ),
        ],
      ),
    );
  }

  /// **✅ 일정 정보 Row 위젯**
  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
