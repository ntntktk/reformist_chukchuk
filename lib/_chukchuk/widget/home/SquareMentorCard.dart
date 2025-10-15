import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:lms_app/_chukchuk/page/match/profile/MentorProfilePublicScreen.dart';

/// **📌 정사각형 스타일 멘토 카드**
class SquareMentorCard extends ConsumerWidget {
  final Mentor mentor;
  const SquareMentorCard({super.key, required this.mentor});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final bookmarkStatus = ref.watch(
      mentorBookmarkStatusProvider((
        menteeIdx: user?.idx ?? 0, // TODO: 실제 로그인 유저 ID 사용
        mentorIdx: mentor.idx,
      )),
    );

    bool isBookmarked = bookmarkStatus.when(
      data: (value) => value,
      loading: () => false,
      error: (_, __) => false,
    );

    return GestureDetector(
      onTap: () {
        // ✅ 멘토 클릭 시 상세 페이지 이동
        NextScreen.iOS(
            context, MentorProfilePublicScreen(mentorIdx: mentor.idx));
      },
      child: Container(
        width: 206, // ✅ 카드 너비 조정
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
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileSection(mentor),
                const SizedBox(height: 8),

                /// 🔹 멘토 이름
                Text(
                  mentor.name,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),

                /// 🔹 회사 및 직무
                Text(
                  "${mentor.careers?.firstOrNull?.name} · ",
                  // "${mentor.company} · ${mentor.jobTitle}",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                /// 🔹 연차
                Text(
                  "신입(0-1년차)",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),

                /// 🔹 태그 (예: 취업전략, 시스클립트)
                Row(
                  children: [
                    _buildTag("취업전략", const Color(0xffD7F4DF)), // ✅ 초록색 태그
                    const SizedBox(width: 4),
                    _buildTag("시스클립트", Colors.grey[300]!),
                  ],
                ),
                const SizedBox(height: 6),

                /// 🔹 평점 & 리뷰 수
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      "4.8 (32)",
                      style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                    ),
                    const Spacer(),
                    const Text(
                      "47회 커피챗 진행",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),

            /// 🔹 북마크 아이콘 (우측 상단)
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
            // Positioned(
            //   top: 0,
            //   right: 0,
            //   child: Icon(
            //     mentor.isBookmarked == true
            //         ? Icons.bookmark
            //         : Icons.bookmark_border,
            //     size: 20,
            //     color: mentor.isBookmarked == true
            //         ? Colors.blue
            //         : const Color(0xffDBDBDB),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  /// **📌 프로필 이미지 & 상태 뱃지**
  Widget _buildProfileSection(Mentor mentor) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundImage:
              AssetImage('assets/images/img_profile_avatar.png'), // ✅ 기본 이미지
        ),
        Positioned(
          top: 5,
          right: 5,
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Colors.blue, // ✅ 온라인 상태 표시
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }

  /// **📌 태그 UI (취업전략, 시스클립트)**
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
