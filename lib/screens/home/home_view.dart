import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_features/gpt_chat/screens/chatting_screen.dart';
import 'package:lms_app/_features/photo_editor/screens/SplashScreen.dart';
import 'package:lms_app/_flutterflow/components/loginscreen_widget.dart';
import 'package:lms_app/_flutterflow/components/main_screen_widget.dart';
import 'package:lms_app/_flutterflow/components/my_page.dart';
import 'package:lms_app/_legacy/_ideation/dynamic_quote_builder/dynamic_quote_builder_widget.dart';
import 'package:lms_app/_legacy/_ideation/gig_worker_goal_feed/gig_worker_goal_feed_widget.dart';
import 'package:lms_app/_legacy/_ideation/gig_worker_project_calendar/gig_worker_project_calendar_widget.dart';
import 'package:lms_app/_legacy/_ideation/goal_tracker_board/goal_tracker_board_widget.dart';
import 'package:lms_app/_legacy/_ideation/multi_talent_engagement_dashboard/multi_talent_engagement_dashboard_widget.dart';
import 'package:lms_app/_legacy/_ideation/skill_connect_community_hub/skill_connect_community_hub_widget.dart';
import 'package:lms_app/_celping/ui/screen/login/Login.dart';
import 'package:lms_app/screens/home/home_bottom_bar.dart';
import 'package:lms_app/screens/tabs/home_tab/home_tab.dart';
import 'package:lms_app/screens/tabs/profile_tab/profile_tab.dart';
import 'package:lms_app/screens/tabs/search_tab/search_tab.dart';
import '../tabs/my_courses_tab/my_courses_tab.dart';

final homeTabControllerProvider =
    StateProvider<PageController>((ref) => PageController(initialPage: 0));

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabController = ref.watch(homeTabControllerProvider);
    return Scaffold(
        bottomNavigationBar: const BottomBar(),
        body: PageView(
          allowImplicitScrolling: true,
          controller: tabController,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            // LoginScreen(),
            GigWorkerGoalFeedWidget(),
            // GigWorkerProjectCalendarWidget(),
            // GoalTrackerBoardWidget(),
            DynamicQuoteBuilderWidget(),
            // SkillConnectCommunityHubWidget(),
            MultiTalentEngagementDashboardWidget(),

            MainScreenWidget(),
            // HomeTab(),
            // SplashScreen(),
            ChattingScreen(),
            // SearchTab(),
            MyCoursesTab(),
            MyPageWidget(),
            // ProfileTab(),
          ],
        ));
  }
}
