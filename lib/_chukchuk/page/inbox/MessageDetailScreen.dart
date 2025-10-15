import 'package:flutter/material.dart';

class MessageDetailScreen extends StatelessWidget {
  final Map<String, dynamic> message;

  const MessageDetailScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final TextEditingController replyController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("쪽지 상세"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // TODO: 삭제 기능 추가
            },
          ),
          IconButton(
            icon: Icon(
              message['isBookmarked'] ? Icons.bookmark : Icons.bookmark_border,
              color: message['isBookmarked'] ? Colors.blue : Colors.grey,
            ),
            onPressed: () {
              // TODO: 북마크 기능 추가
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "From: ${message['sender']}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              message['preview'],
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            const Divider(),
            TextField(
              controller: replyController,
              decoration: const InputDecoration(
                hintText: "답장 입력...",
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // TODO: 답장 전송 기능 추가
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("전송", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
