import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/match/MentorMatchingScreen.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';

class CCHomeRequestFormButton extends ConsumerWidget {
  const CCHomeRequestFormButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return GestureDetector(
      onTap: () {
        NextScreen.iOS(context, CCMentorMatchingScreen()); // 요청서 작성 페이지 이동
      },
      child: Container(
        width: double.infinity,
        height: 81,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/img_request_form.png'),
            fit: BoxFit.cover,
          ),
          color: themeRef.primaryBgColor,
          //  Colors.blue[50], // 연한 블루 배경
          borderRadius: BorderRadius.circular(16), // 둥근 모서리
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ✅ 텍스트 부분
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "커리어 멘토를 찾고 계신가요?", // 질문
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold, // 강조
                    color: Colors.black87,
                  ),
                ),
                // SizedBox(height: 4),
                Text(
                  "1분만에 인생 멘토를 찾아보세요", // 설명
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey, // 연한 회색
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
