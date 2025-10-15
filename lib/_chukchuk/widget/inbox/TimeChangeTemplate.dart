import 'package:flutter/material.dart';

/// **📌 시간 변경 템플릿 위젯**
class TimeChangeTemplate extends StatelessWidget {
  const TimeChangeTemplate({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
              "안녕하세요? ○○○ 멘토입니다.\n개인 사정으로 인해 시간을 낼 수 없어 이번 주 월요일에 진행하기로 한 커피챗 시간 변경 요청드립니다.\n원하는 시간대를 선택해주시면 감사하겠습니다."),
          const SizedBox(height: 8),
          Column(
            children: List.generate(
              3,
              (index) => RadioListTile(
                title: Text("2/${18 + index} 12:00"),
                value: index,
                groupValue: 0, // 선택된 값
                onChanged: (value) {},
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text("메시지 보내기"),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("수락하기"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
