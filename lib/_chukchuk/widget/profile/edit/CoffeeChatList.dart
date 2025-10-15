import 'package:flutter/material.dart';

class CoffeeChatList extends StatelessWidget {
  const CoffeeChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("커피챗 리스트",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              ListTile(
                title: const Text("2025년 2월 10일 18:00"),
                subtitle: const Text("멘티: ○○○"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              Divider(color: Colors.grey.shade300),
              ListTile(
                title: const Text("2025년 1월 25일 17:00"),
                subtitle: const Text("멘티: ○○○"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
