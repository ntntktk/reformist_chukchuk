import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';

import 'RecentMentorCard.dart'; // 📌 멘토 카드 위젯 분리

/// **📌 방금 취뽀한 선배 리스트**
class CCHomeRecentMentorList extends ConsumerWidget {
  final List<Mentor> mentors;
  const CCHomeRecentMentorList({super.key, required this.mentors});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      decoration: const BoxDecoration(color: Color(0xffF9FBFD)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 타이틀 + "전체보기" 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "방금 취뽀한 선배",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    // ✅ 전체보기 기능 추가 가능
                  },
                  child: Text("전체보기 >",
                      style: TextStyle(color: themeRef.primaryColor)),
                ),
              ],
            ),
            const SizedBox(height: 10),

            /// 🔹 멘토 리스트 (세로 스크롤)
            Column(
              children: mentors
                  .map((mentor) => RecentMentorCard(mentor: mentor))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
