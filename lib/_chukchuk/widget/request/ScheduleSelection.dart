import 'package:flutter/material.dart';

class ScheduleSelection extends StatelessWidget {
  const ScheduleSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("일정",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child:
                  const Text("전체 커피챗 일정 보기 >", style: TextStyle(fontSize: 12)),
            ),
          ),
          Column(
            children: List.generate(3, (index) {
              return ListTile(
                leading: Radio(value: index, groupValue: 0, onChanged: (_) {}),
                title: Text("2/${18 + index} 12:00",
                    style: const TextStyle(fontSize: 14)),
              );
            }),
          ),
        ],
      ),
    );
  }
}
