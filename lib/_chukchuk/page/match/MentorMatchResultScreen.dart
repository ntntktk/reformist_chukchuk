import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/supabase/api/expert/expert_controller.dart';
import 'package:lms_app/_chukchuk/widget/home/CustomAppBar.dart';
import 'package:lms_app/_chukchuk/widget/home/LatestReviewCard.dart';
import 'package:lms_app/_chukchuk/widget/match/result/MenteeStatistics.dart';
import 'package:lms_app/_chukchuk/widget/match/result/MentorMatchResult.dart';

void main() {
  runApp(const MentorMatchApp());
}

class MentorMatchApp extends StatelessWidget {
  const MentorMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MentorMatchResultScreen(),
    );
  }
}

class MentorMatchResultScreen extends StatelessWidget {
  const MentorMatchResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CCHomeAppBar(),
      // CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MentorMatchResult(),
            MenteeStatistics(),
            LatestReviewCard(
              reviews: [],
            ),
            // MentorRecommendationList(),
          ],
        ),
      ),
    );
  }
}
