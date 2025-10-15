import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/utils/next_screen.dart';

class ProfileEditWidget extends ConsumerWidget {
  final Member? user;
  const ProfileEditWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
        future: ref
            .watch(mentorControllerProvider.notifier)
            .fetchMentorsByUserId(user!.idx ?? 0),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text("오류가 발생했습니다"));
          }
          final mentors = snapshot.data ?? [];
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: user != null
                ? _buildUserProfile(context, user!, mentors: mentors)
                : _buildPlaceholder(),
          );
        });
  }

  /// ✅ **유저 정보가 있을 때 프로필 표시**
  Widget _buildUserProfile(BuildContext context, Member user,
      {required List<Mentor> mentors}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("프로필 수정",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Row(
          children: [
            CircleAvatar(
              radius: 40,
              // TODO: CC 멘토/멘티 구분 로직 추가
              backgroundImage: user.mentee != null
                  ? NetworkImage(user.mentee!.fileUrl ?? "")
                  : const AssetImage("assets/images/profile_placeholder.png")
                      as ImageProvider,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.name ?? "사용자 이름 없음",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  // TODO: CC 소속 정보 추가 Career 모델 필요
                  // Text(user.role ?? "직업 정보 없음",
                  //     style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  TextButton(
                    onPressed: () {
                      NextScreen.iOS(
                          context,
                          CCMentorProfileEditScreen(
                            user: user,
                            mentorIdx:
                                mentors.isNotEmpty ? mentors.first.idx : null,
                          ));
                    },
                    child: const Text("프로필 수정"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// ✅ **유저 정보가 없을 때 플레이스홀더 표시**
  Widget _buildPlaceholder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("로그인이 필요합니다",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Row(
          children: [
            const CircleAvatar(radius: 40, backgroundColor: Colors.grey),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("사용자 정보 없음",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const Text("로그인 후 프로필을 설정하세요",
                      style: TextStyle(fontSize: 14, color: Colors.grey)),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: 로그인 화면으로 이동
                    },
                    child: const Text("로그인"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
