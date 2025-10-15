import 'package:flutter/material.dart';
import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';

class AudioControlSection extends StatelessWidget {
  final AgoraService agoraService;
  final VoidCallback onEndChat;

  const AudioControlSection({
    super.key,
    required this.agoraService,
    required this.onEndChat,
  });

  void showMoreOptionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 상단 타이틀 + 닫기 버튼
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '더보기',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 0),

              /// 커피챗 가이드
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('커피챗 가이드'),
                tileColor: const Color(0xffF1F4F6),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: 가이드 화면으로 이동
                },
              ),

              /// 신고하기
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('신고하기'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: 신고하기 동작
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = const TextStyle(
      fontSize: 13,
      color: Colors.grey,
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 음소거 버튼
          StreamBuilder<bool>(
            stream: agoraService.muteStatusStream,
            initialData: false,
            builder: (context, snapshot) {
              final isMuted = snapshot.data ?? false;
              return GestureDetector(
                onTap: () => agoraService.toggleMute(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.mic,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isMuted ? "음소거 해제" : "음소거",
                      style: textStyle,
                    ),
                  ],
                ),
              );
            },
          ),

          // 스피커 버튼
          StreamBuilder<bool>(
            stream: agoraService.speakerStatusStream,
            initialData: false,
            builder: (context, snapshot) {
              final isSpeakerOn = snapshot.data ?? false;
              return GestureDetector(
                onTap: () => agoraService.toggleSpeaker(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.volume_up,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isSpeakerOn ? "스피커 끄기" : "스피커",
                      style: textStyle,
                    ),
                  ],
                ),
              );
            },
          ),

          // 더보기 버튼 (임시 메뉴 아이콘)
          GestureDetector(
            onTap: () {
              // TODO: 더보기 메뉴 오픈
              showMoreOptionsBottomSheet(context);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.more_vert, color: Colors.grey),
                const SizedBox(height: 4),
                Text("더보기", style: textStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
