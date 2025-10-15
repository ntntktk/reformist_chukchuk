import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/chewingchat/ChewingChatScreen.dart';
import 'package:lms_app/_chukchuk/page/inbox/MessageInboxScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

class MentorProfileSettingsSections extends StatelessWidget {
  const MentorProfileSettingsSections({super.key});

  Widget _buildSection(BuildContext context, String title, List<String> items) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Column(
            children: items.map((item) {
              return ListTile(
                title: Text(item, style: const TextStyle(fontSize: 14)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  if (item == "커피챗 목록") {
                    // 커피챗 목록 화면 이동
                  } else if (item == "내가 남긴 리뷰") {
                    // 내가 남긴 리뷰 화면 이동
                  } else if (item == "츄잉챗 목록") {
                    // 츄잉챗 목록 화면 이동
                    NextScreen.iOS(
                      context,
                      ChewingChatScreen(),
                    );
                  } else if (item == "관심 인물") {
                    // 관심 인물 화면 이동
                  } else if (item == "최근 본 게시물") {
                    // 최근 본 게시물 화면 이동
                  } else if (item == "내가 쓴 게시글 목록 (댓글 포함)") {
                    // 내가 쓴 게시글 목록 화면 이동
                  } else if (item == "내가 속한 커뮤니티 목록") {
                    // 내가 속한 커뮤니티 목록 화면 이동
                  } else if (item == "자주하는 질문") {
                    // 자주하는 질문 화면 이동
                  } else if (item == "1:1 문의하기") {
                    // 1:1 문의하기 화면 이동
                  } else if (item == "약관 및 정책") {
                    // 약관 및 정책 화면 이동
                  } else if (item == "쪽지함") {
                    // 쪽지함 화면 이동
                    NextScreen.iOS(context, const MessageInboxScreen());
                  }

                  // 각 항목에 맞는 화면 이동 처리
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _buildSection(context, "마이커피챗",
            ["커피챗 목록", "내가 남긴 리뷰", "츄잉챗 목록", "관심 인물", "최근 본 게시물"]),
        _buildSection(
            context, "커뮤니티", ["내가 쓴 게시글 목록 (댓글 포함)", "내가 속한 커뮤니티 목록", "쪽지함"]),
        _buildSection(context, "고객지원", ["자주하는 질문", "1:1 문의하기", "약관 및 정책"]),
      ],
    );
  }
}
