import 'package:flutter/material.dart';

class MessageItem extends StatelessWidget {
  final String sender;
  final String receiver;
  final String preview;
  final String date;
  final bool isUnread;
  final bool isBookmarked;
  final VoidCallback onTap;

  const MessageItem({
    super.key,
    required this.sender,
    required this.receiver,
    required this.preview,
    required this.date,
    required this.isUnread,
    required this.isBookmarked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        isUnread ? Icons.mark_email_unread : Icons.email,
        color: isUnread ? Colors.red : Colors.grey,
      ),
      title: Text(
        sender,
        style: TextStyle(
          fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        preview,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: isBookmarked ? Colors.blue : Colors.grey,
          ),
        ],
      ),
    );
  }
}
