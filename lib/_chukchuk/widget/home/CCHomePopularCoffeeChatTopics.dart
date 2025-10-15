import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/utils/next_screen.dart';

/// **📌 인기 있는 커피챗 주제**
class CCHomePopularCoffeeChatTopics extends ConsumerWidget {
  final List<Mentor> mentors;
  const CCHomePopularCoffeeChatTopics({super.key, required this.mentors});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarkStatus = ref.watch(
      mentorBookmarkStatusProvider((menteeIdx: 1, mentorIdx: 3)),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        // vertical: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 타이틀
          const Text(
            "인기있는 커피챗 주제",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          /// 🔹 가로 스크롤 가능한 카드 리스트
          SizedBox(
            height: 241.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mentors.length,
              itemBuilder: (context, index) {
                final mentor = mentors[index];
                return Consumer(
                  builder: (context, ref, _) {
                    final bookmarkAsyncValue = ref.watch(
                      mentorBookmarkStatusProvider((
                        menteeIdx: 1, // TODO: 실제 로그인 유저 ID 사용
                        mentorIdx: mentor.idx,
                      )),
                    );

                    final isBookmarked = bookmarkAsyncValue.when(
                      data: (value) => value,
                      loading: () => false,
                      error: (_, __) => false,
                    );

                    return _buildCoffeeChatCard(
                      mentor: mentor,
                      isBookmarked: isBookmarked,
                      context: context,
                    );
                  },
                );
              },
            ),
          )
          // SizedBox(
          //   height: 241.h,
          //   // 190, // ✅ 카드 높이 조정
          //   child: ListView.builder(
          //     scrollDirection: Axis.horizontal,
          //     itemCount: mentors.length,
          //     itemBuilder: (context, index) {
          //       final mentor = mentors[index];
          //       return _buildCoffeeChatCard(mentor, context);
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }

  /// **📌 개별 커피챗 카드**
  Widget _buildCoffeeChatCard({
    required Mentor mentor,
    required bool isBookmarked,
    required BuildContext context,
  }) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            NextScreen.iOS(context, const Placeholder());
          },
          child: Container(
            width: 238.w,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "🔥 대기업 인사팀 취업전략,\n합격 비법 🔥",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildTag("직무적합", Colors.grey[300]!),
                    _buildTag("취업전략", const Color(0xffD7F4DF)),
                    _buildTag("개인 맞춤", Colors.grey[300]!),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage:
                          AssetImage('assets/images/img_profile_avatar.png'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                mentor.name,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.verified,
                                  color: Colors.blue, size: 14),
                            ],
                          ),
                          Text(
                            "신입 (0-1년차)",
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey[600]),
                          ),
                          Text(
                            "${mentor.careers?.firstOrNull?.name ?? ''} · ",
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    const Text("4.8 (32)", style: TextStyle(fontSize: 12)),
                    const Spacer(),
                    const Text("47회 진행",
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ),

        /// ✅ 북마크 아이콘 (Stack 우측 상단)
        Positioned(
          top: 8,
          right: 8,
          child: Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            size: 20,
            color: isBookmarked ? Colors.blue : const Color(0xffDBDBDB),
          ),
        ),
      ],
    );
  }

  /// **📌 태그 UI (직무적합, 취업전략, 개인 맞춤)**
  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, color: Colors.black),
      ),
    );
  }
}
