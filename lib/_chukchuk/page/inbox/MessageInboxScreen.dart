import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/inbox/MessageDetailScreen.dart';
import 'package:lms_app/_chukchuk/widget/inbox/MessageItem.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/inbox/MessageDetailScreen.dart';

class MessageInboxScreen extends StatefulWidget {
  const MessageInboxScreen({super.key});

  @override
  _MessageInboxScreenState createState() => _MessageInboxScreenState();
}

class _MessageInboxScreenState extends State<MessageInboxScreen> {
  int _selectedTab = 0; // 0: 받은 메시지, 1: 보낸 메시지, 2: 북마크된 메시지

  final List<Map<String, dynamic>> messages = [
    {
      'sender': '멘티 김지원',
      'receiver': '멘토 이현수',
      'preview': '안녕하세요! 일정 변경 가능할까요?',
      'date': '2025-02-21',
      'isUnread': true,
      'isBookmarked': false,
    },
    {
      'sender': '멘토 이현수',
      'receiver': '멘티 박지수',
      'preview': '네, 일정 조정 가능합니다!',
      'date': '2025-02-20',
      'isUnread': false,
      'isBookmarked': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("쪽지함")),
      body: Column(
        children: [
          // 📌 탭 버튼 (받은 메시지, 보낸 메시지, 북마크된 메시지)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabButton("받은 메시지", 0),
              _buildTabButton("보낸 메시지", 1),
              _buildTabButton("북마크", 2),
            ],
          ),
          const Divider(),

          // 📩 메시지 리스트
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                return MessageItem(
                  sender: message['sender'],
                  receiver: message['receiver'],
                  preview: message['preview'],
                  date: message['date'],
                  isUnread: message['isUnread'],
                  isBookmarked: message['isBookmarked'],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MessageDetailScreen(message: message),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontWeight:
                  _selectedTab == index ? FontWeight.bold : FontWeight.normal,
              color: _selectedTab == index ? Colors.black : Colors.grey,
            ),
          ),
          if (_selectedTab == index)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 3,
              width: 50,
              color: Colors.black,
            ),
        ],
      ),
    );
  }
}
