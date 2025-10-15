import 'package:flutter/material.dart';

class ChatInput extends StatefulWidget {
  final Function(Map<String, String>) addChatFnc; // 채팅 추가 함수
  final VoidCallback clickAddP; // 추가 버튼 클릭 콜백

  const ChatInput({
    Key? key,
    required this.addChatFnc,
    required this.clickAddP,
  }) : super(key: key);

  @override
  _ChatInputState createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final TextEditingController _textController =
      TextEditingController(); // 텍스트 입력 컨트롤러

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 배경
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.01,
          color: const Color(0xFF3D3D3D),
        ),
        Container(
          color: const Color(0xFF3D3D3D),
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 추가 버튼
              GestureDetector(
                onTap: widget.clickAddP,
                child: Image.asset(
                  'assets/celpingMode/chat_add.png', // 이미지 경로
                  width: 40,
                  height: 40,
                ),
              ),
              const SizedBox(width: 8),
              // 입력 박스
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: const Color(0xFFECECEE),
                      width: 1,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      // 텍스트 입력
                      Expanded(
                        child: TextField(
                          controller: _textController,
                          onChanged: (value) {
                            setState(() {});
                          },
                          maxLines: null,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      // 전송 버튼
                      GestureDetector(
                        onTap: () {
                          if (_textController.text.isEmpty) return;

                          widget.addChatFnc({
                            'type': 'TEXT',
                            'message': _textController.text,
                          });

                          _textController.clear();
                        },
                        child: Image.asset(
                          'assets/celpingMode/chat_send.png', // 이미지 경로
                          width: 32,
                          height: 32,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
