import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/_chukchuk/widget/home/SquareMentorCard.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **📌 맞춤 멘토 추천 리스트**
class CCHomeMentorRecommendationList extends ConsumerWidget {
  final List<Mentor> mentors;
  const CCHomeMentorRecommendationList({super.key, required this.mentors});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 타이틀 + "전체보기" 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${user?.name} 님 맞춤 멘토",
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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

          /// 🔹 멘토 리스트 (가로 스크롤)
          SizedBox(
            height: 224 + 1,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mentors.length,
              itemBuilder: (context, index) {
                return SquareMentorCard(mentor: mentors[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
