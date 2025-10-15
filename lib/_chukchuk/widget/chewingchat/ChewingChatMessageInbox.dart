import 'package:flutter/material.dart';

class ChewingChatMessageInbox extends StatelessWidget {
  const ChewingChatMessageInbox({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("츄잉챗 쪽지함",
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
                title: const Text("○○○ 유저"),
                subtitle: const Text("좋은 대화였습니다! 감사합니다."),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              Divider(color: Colors.grey.shade300),
              ListTile(
                title: const Text("○○○ 유저"),
                subtitle: const Text("다음에도 이야기 나눠요!"),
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
