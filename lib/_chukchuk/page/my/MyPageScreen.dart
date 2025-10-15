import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/profile/MentorProfileSettingsScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/widget/my/MentorBookmarkWidget.dart';
import 'package:lms_app/_chukchuk/widget/my/ProfileEditWidget.dart';
import 'package:lms_app/_chukchuk/widget/my/MessageInboxWidget.dart';
import 'package:lms_app/_chukchuk/widget/my/MentorRegistrationWidget.dart';
import 'package:lms_app/utils/next_screen.dart';

class MyPageScreen extends ConsumerWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("마이페이지"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          TextButton.icon(
            onPressed: () {
              NextScreen.iOS(context,
                  MentorProfileSettingsScreen(key: UniqueKey(), user: user));
            },
            icon: const Icon(Icons.settings),
            label: const Text("멘토 설정"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ProfileEditWidget(user: user),
            SizedBox(height: 20),
            MessageInboxWidget(),
            SizedBox(height: 20),
            MentorBookmarkWidget(), // ✅ 멘토 북마크 추가
            SizedBox(height: 20),
            MentorRegistrationWidget(),
          ],
        ),
      ),
    );
  }
}
