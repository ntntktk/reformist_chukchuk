import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/home/HomeController.dart';
import 'package:lms_app/_chukchuk/widget/home/AppCategoryList.dart';
import 'package:lms_app/_chukchuk/widget/home/AppLogoList.dart';
import 'package:lms_app/_chukchuk/widget/home/CCHomePopularCoffeeChatTopics.dart';
import 'package:lms_app/_chukchuk/widget/home/CCHomeRecentMentorList.dart';
import 'package:lms_app/_chukchuk/widget/home/CategoryList.dart';
import 'package:lms_app/_chukchuk/widget/home/CustomAppBar.dart';
import 'package:lms_app/_chukchuk/widget/home/HomeChewingChatCarouselBanner.dart';
import 'package:lms_app/_chukchuk/widget/home/MentorRecommendationList.dart';
import 'package:lms_app/_chukchuk/widget/home/SearchPlaceholderWidget.dart';
import 'package:lms_app/theme/theme_provider.dart';

class CCMentorHomeScreen extends ConsumerWidget {
  const CCMentorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final themeRef = ref.watch(themeProvider);

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    final homeState = ref.watch(homeControllerProvider);

    return homeState.when(
      data: (homeData) => Scaffold(
        appBar: CCHomeAppBar(),
        // CustomAppBar(),
        backgroundColor: themeRef.isDarkMode ? Colors.black : Colors.white,

        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(),
              const CCHomeSearchPlaceholderWidget(),
              // SizedBox(height: 22 - 12),
              // CCHomeRequestFormButton(),
              // SizedBox(height: 32 - 12),
              CCCategoryGrid(),
              // CategoryList(),
              HomeChewingChatCarouselBanner(),
              SizedBox(height: 30.h),
              CCAppCategoryList(),
              // CCAppLogoList(),
              SizedBox(height: 40.h),
              // SizedBox(height: 44 - 12 - 12),
              CCHomeMentorRecommendationList(
                  mentors: homeData.recommendedMentors),
              SizedBox(
                height: 50.h,
              ),
              CCHomeRecentMentorList(mentors: homeData.recommendedMentors
                  // homeData.recentMentors,
                  ),
              SizedBox(height: 79.h),
              CCHomePopularCoffeeChatTopics(
                mentors: homeData.recommendedMentors,
              ),
            ],
          ),
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text("❌ 오류 발생: $err")),
    );
  }
}
