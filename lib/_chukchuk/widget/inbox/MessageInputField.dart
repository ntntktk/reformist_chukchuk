import 'package:flutter/material.dart';

/// **📌 메시지 입력 필드**
class MessageInputField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const MessageInputField(
      {super.key, required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[700],
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "메시지 입력하기",
                filled: true,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ),
          FloatingActionButton(
            onPressed: onSend,
            mini: true,
            child: const Icon(Icons.arrow_upward),
          ),
        ],
      ),
    );
  }
}
