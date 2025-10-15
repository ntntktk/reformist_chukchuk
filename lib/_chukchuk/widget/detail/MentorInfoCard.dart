import 'package:flutter/material.dart';

/// **멘토 정보를 표시하는 카드 위젯**
class MentorInfoCard extends StatelessWidget {
  final String mentorName;
  final String company;
  final String position;
  final int duration;
  final String date;
  final bool isConfirmed;

  const MentorInfoCard({
    super.key,
    required this.mentorName,
    required this.company,
    required this.position,
    required this.duration,
    required this.date,
    this.isConfirmed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey[400],
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mentorName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    _Tag(company),
                    _Tag(position),
                  ],
                ),
              ],
            ),
            const Spacer(),
            if (!isConfirmed)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "확정 대기",
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _InfoRow(label: "시간", value: "$duration분"),
        _InfoRow(label: "일시", value: date),
      ],
    );
  }
}

/// **태그 스타일 위젯**
class _Tag extends StatelessWidget {
  final String text;
  const _Tag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6, top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}

/// **정보 표시용 위젯**
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("$label  ",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
