import 'package:flutter/material.dart';

class ChewingChatMatch extends StatelessWidget {
  const ChewingChatMatch({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("비슷한 유저 추천",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
                    const SizedBox(height: 6),
                    const Text("○○○ 유저"),
                    TextButton(onPressed: () {}, child: const Text("매칭 요청")),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
                    const SizedBox(height: 6),
                    const Text("○○○ 유저"),
                    TextButton(onPressed: () {}, child: const Text("매칭 요청")),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
