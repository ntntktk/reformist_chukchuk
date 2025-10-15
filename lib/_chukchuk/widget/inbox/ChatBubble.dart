import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/dm_message_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

/// **📌 채팅 버블 (일반 메시지)**
class ChatBubble extends ConsumerWidget {
  final DmMessage message;
  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return Align(
      alignment: message.senderIdx == user?.idx
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.senderIdx == user?.idx
              ? Colors.grey[700]
              : Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message.content,
          style: TextStyle(
            fontSize: 14,
            color: message.senderIdx == user?.idx ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
