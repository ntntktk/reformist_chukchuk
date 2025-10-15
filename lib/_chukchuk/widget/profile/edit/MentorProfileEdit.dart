import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/supabase/model/user.dart';

class MentorProfileEdit extends StatelessWidget {
  final Member? user;
  const MentorProfileEdit({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("멘토 정보 수정",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: user?.mentor != null
                  ? NetworkImage(user!.mentor!.fileUrl ?? "")
                  : const AssetImage("assets/images/profile_placeholder.png")
                      as ImageProvider,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.name ?? "○○○ 멘토",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                // TODO: CC 소속 정보 추가 Career 모델 필요
                // Text(
                //   user?.role ?? "직무 정보 없음",
                //   style: const TextStyle(color: Colors.grey),
                // ),
                TextButton(onPressed: () {}, child: const Text("프로필 수정")),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
