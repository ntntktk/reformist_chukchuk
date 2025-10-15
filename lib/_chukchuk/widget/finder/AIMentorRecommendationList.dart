import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
import 'package:lms_app/_chukchuk/widget/finder/AIMentorCard.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:logger/logger.dart';
import 'package:nb_utils/nb_utils.dart';

/// **AI 추천 멘토 리스트**
class AIMentorRecommendationList extends ConsumerWidget {
  const AIMentorRecommendationList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    final homeState = ref.watch(homeControllerProvider);
    final user = ref.watch(currentUserProvider);

    return homeState.when(
      data: (homeData) {
        Logger().i("🔍 현재 AI 추천 멘토 개수: ${homeData.recommendedMentors.length}");

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "AI 추천 멘토",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: themeRef.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 132,
                // 180, // ✅ 높이 고정 (UI 맞춤)
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: homeData.recommendedMentors.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final mentor = homeData.recommendedMentors[index];

                    return AIMentorCard(mentor: mentor).onTap(() {
                      // ✅ 멘토 프로필 화면으로 이동
                      NextScreen.iOS(
                        context,
                        CCMentorProfileEditScreen(
                          user: user,
                          mentorIdx: mentor.idx,
                        ),
                      );
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) => Text("❌ 오류 발생: $err"),
    );
  }
}
