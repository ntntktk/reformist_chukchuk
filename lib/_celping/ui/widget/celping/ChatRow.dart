import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ChatRow extends StatelessWidget {
  final Map<String, dynamic> chatItem;
  final Function goCelperPrevP;
  final Function voiceReceive;
  final Function videoReceive;

  ChatRow({
    required this.chatItem,
    required this.goCelperPrevP,
    required this.voiceReceive,
    required this.videoReceive,
  });

  // 텍스트 복사 기능
  Future<void> copyText(BuildContext context, String text) async {
    if (text.isEmpty) return;

    Clipboard.setData(ClipboardData(text: text));
    showDialog(
      context: context,
      // navigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        title: Text('복사 완료'),
        content: Text('텍스트가 복사되었습니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('확인'),
          ),
        ],
      ),
    );
  }

  // 내 채팅 스타일 설정
  Widget mineChatType(BuildContext context, Map<String, dynamic> item) {
    switch (item['type']) {
      case 'TEXT':
        return GestureDetector(
          onTap: () => copyText(context, item['message'] ?? ''),
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.only(left: 8, right: 11),
            decoration: BoxDecoration(
              color: Color(0x26C0BA2C), // 연한 배경색
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item['message'] ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
                Text(
                  item['sendDate'] ?? '',
                  style: TextStyle(fontSize: 9, color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      case 'VOICECALLON':
        return Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.only(left: 8, right: 11),
          decoration: BoxDecoration(
            color: Color(0x7FCB33),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Icon(Icons.call, size: 20, color: Colors.white),
              SizedBox(width: 10),
              Text(
                '음성통화를 요청합니다.',
                style: TextStyle(fontSize: 12, color: Colors.white),
              ),
            ],
          ),
        );
      // 다른 타입 처리 (예: VIDEO, 파일 등)
      default:
        return SizedBox.shrink();
    }
  }

  // 상대방 채팅 스타일 설정
  Widget oppoChatType(BuildContext context, Map<String, dynamic> item) {
    switch (item['type']) {
      case 'TEXT':
        return GestureDetector(
          onTap: () => copyText(context, item['message'] ?? ''),
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.only(right: 8, left: 11),
            decoration: BoxDecoration(
              color: Color(0x263A5AFF), // 연한 배경색
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['message'] ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
                Text(
                  item['sendDate'] ?? '',
                  style: TextStyle(fontSize: 9, color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      case 'VOICECALLON':
        return Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.only(right: 8, left: 11),
          decoration: BoxDecoration(
            color: Color(0x7FCB33),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Icon(Icons.call, size: 20, color: Colors.white),
              SizedBox(width: 10),
              Text(
                '음성통화를 요청합니다.',
                style: TextStyle(fontSize: 12, color: Colors.white),
              ),
              Spacer(),
              GestureDetector(
                onTap: () => voiceReceive(),
                child: Text(
                  '수락하기',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      // 다른 타입 처리 (예: VIDEO, 파일 등)
      default:
        return SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (chatItem.isEmpty) return SizedBox.shrink();

    bool isMine = chatItem['writeCelper']['idx'] == 'currentUserIdx';

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        mainAxisAlignment:
            isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isMine)
            GestureDetector(
              onTap: () => goCelperPrevP(chatItem['myAccountIdx']),
              child: CircleAvatar(
                radius: 22,
                backgroundImage: chatItem['writeCelper']['celperFiles'] != null
                    ? NetworkImage(
                        chatItem['writeCelper']['celperFiles'][0]['url'])
                    : AssetImage('assets/images/default_avatar.png')
                        as ImageProvider,
              ),
            ),
          if (isMine) mineChatType(context, chatItem),
          if (!isMine) oppoChatType(context, chatItem),
          if (isMine)
            GestureDetector(
              onTap: () => goCelperPrevP(chatItem['writeCelper']['idx']),
              child: CircleAvatar(
                radius: 22,
                backgroundImage: chatItem['writeCelper']['celperFiles'] != null
                    ? NetworkImage(
                        chatItem['writeCelper']['celperFiles'][0]['url'])
                    : AssetImage('assets/images/default_avatar.png')
                        as ImageProvider,
              ),
            ),
        ],
      ),
    );
  }
}
