import 'package:flutter/material.dart';

class ScheduleManager extends StatelessWidget {
  const ScheduleManager({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("커피챗 일정 관리",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {},
          child: const Text("일정 등록하기"),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () {},
          child: const Text("일정 변경하기"),
        ),
      ],
    );
  }
}
