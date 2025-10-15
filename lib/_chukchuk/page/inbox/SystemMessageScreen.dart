import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/dm_message_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/model/message.dart';
import 'package:lms_app/_chukchuk/widget/inbox/ChatBubble.dart';
import 'package:lms_app/_chukchuk/widget/inbox/MessageInputField.dart';
import 'package:lms_app/_chukchuk/widget/inbox/SystemMessageBubble.dart';
import 'package:lms_app/_chukchuk/widget/inbox/TimeChangeTemplate.dart';

class CCMessageScreen extends ConsumerStatefulWidget {
  final int currentUserIdx; // 현재 로그인한 유저 idx
  final int otherMemberIdx; // 상대방 닉네임
  final List<DmMessage> initialMessages; // 서버에서 불러온 메시지

  const CCMessageScreen({
    super.key,
    required this.currentUserIdx,
    required this.otherMemberIdx,
    required this.initialMessages,
  });

  @override
  _MessageScreenState createState() => _MessageScreenState();
}

class _MessageScreenState extends ConsumerState<CCMessageScreen> {
  final TextEditingController _controller = TextEditingController();
  late List<DmMessage> messages;

  @override
  void initState() {
    super.initState();
    messages = widget.initialMessages;
  }

  void _sendMessage() {
    if (_controller.text.trim().isNotEmpty) {
      final newMessage = DmMessage(
        idx: messages.length + 1,
        dmRoomIdx: 1, // 임시
        senderIdx: widget.currentUserIdx,
        content: _controller.text.trim(),
        isRead: false,
        registerDate: DateTime.now(),
      );

      setState(() {
        messages.add(newMessage);
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ref
            .watch(authControllerProvider.notifier)
            .fetchUserProfile(widget.otherMemberIdx ?? 0),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            final otherMember = snapshot.data;
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  otherMember?.name ?? "닉네임",
                  // widget.otherMemberIdx,
                ),
                backgroundColor: Colors.grey[300],
                elevation: 0,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              body: Column(
                children: [
                  TimeChangeTemplate(),
                  Expanded(
                    child: MessageBody(
                      messages: messages,
                      currentUserIdx: widget.currentUserIdx,
                    ),
                  ),
                  MessageInputField(
                      controller: _controller, onSend: _sendMessage),
                ],
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        });
  }
}

class MessageBody extends StatelessWidget {
  final List<DmMessage> messages;
  final int currentUserIdx;
  const MessageBody({
    super.key,
    required this.messages,
    required this.currentUserIdx,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        if (false) {
          // if (message.isSystem) {
          return SystemMessageBubble(message: message);
        } else {
          return ChatBubble(
            message: message,
            // isMine: message.isMine(currentUserIdx),
          );
        }
      },
    );
  }
}

// class CCMessageScreen extends ConsumerStatefulWidget {
//   const CCMessageScreen({super.key});

//   @override
//   _MessageScreenState createState() => _MessageScreenState();
// }

// class _MessageScreenState extends ConsumerState<CCMessageScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final List<DmMessage> messages = [
//     DmMessage(
//         sender: "닉네임",
//         text:
//             "안녕하세요? 닉네임입니다.\n개인사정으로 인해 시간을 낼 수 없어서 이번 주 월요일에 진행하기로 한 커피챗 시간 변경 요청드립니다.\n원하는 시간대를 선택해주시면 감사하겠습니다.",
//         isMine: false),
//     DmMessage(
//         sender: "김멘티",
//         text:
//             "안녕하세요? 김멘티입니다.\n해당 시간 모두 제가 가능한 시간이 아니라서 죄송합니다. 혹시 다른 시간 가능하실까요?",
//         isMine: true),
//     DmMessage(text: "김멘티님이 시간 변경을 수락하였습니다.", isSystem: true),
//     DmMessage(text: "커피챗 시간이 2/18 12:00로 변경되었습니다.", isSystem: true),
//   ];

//   void _sendMessage() {
//     if (_controller.text.trim().isNotEmpty) {
//       setState(() {
//         messages
//             .add(DmMessage(sender: "나", text: _controller.text, isMine: true));
//       });
//       _controller.clear();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("닉네임"),
//         backgroundColor: Colors.grey[300],
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.close),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           TimeChangeTemplate(), // 🔹 시간 변경 템플릿 추가
//           Expanded(
//               child: MessageBody(messages: messages)), // 🔹 채팅 메시지 & 시스템 메시지 표시
//           MessageInputField(
//               controller: _controller, onSend: _sendMessage), // 🔹 입력 필드
//         ],
//       ),
//     );
//   }
// }

// /// **📌 채팅 메시지 리스트**
// class MessageBody extends StatelessWidget {
//   final List<DmMessage> messages;
//   const MessageBody({super.key, required this.messages});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: messages.length,
//       itemBuilder: (context, index) {
//         final message = messages[index];
//         if (message.isSystem) {
//           return SystemMessageBubble(message: message); // 🔹 시스템 메시지 처리
//         } else {
//           return ChatBubble(message: message); // 🔹 일반 메시지 처리
//         }
//       },
//     );
//   }
// }
