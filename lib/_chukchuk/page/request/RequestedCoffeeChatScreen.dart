import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/request/CoffeeChatProductInfo.dart';
import 'package:lms_app/_chukchuk/widget/request/PreMeetingGuideline.dart';
import 'package:lms_app/_chukchuk/widget/request/PreQuestionSection.dart';
import 'package:lms_app/_chukchuk/widget/request/ProfileCard.dart';
import 'package:lms_app/_chukchuk/widget/request/ScheduleSelection.dart';

class RequestedCoffeeChatScreen extends StatelessWidget {
  const RequestedCoffeeChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: _buildAppBar(context),
      body: _buildBody(context),
    );
  }

  /// **📌 상단 네비게이션 바**
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.grey[300],
      title: const Text(
        "커피챗 요청",
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      leading: const SizedBox(), // 좌측 빈 공간
      actions: [
        IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ],
      elevation: 0,
    );
  }

  /// **📌 커피챗 요청 화면 Body**
  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileCard(),
          const SizedBox(height: 16),
          const CoffeeChatProductInfo(),
          const SizedBox(height: 16),
          const ScheduleSelection(),
          const SizedBox(height: 16),
          const PreQuestionSection(),
          const SizedBox(height: 16),
          const PreMeetingGuideline(),
          const SizedBox(height: 16),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  /// **📌 하단 요청 버튼**
  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text("요청 거절하기"),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text("요청 수락하기", style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
