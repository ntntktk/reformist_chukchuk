import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/CustomButton.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/MentorListTile.dart';

class MentorSelectionScreen extends StatelessWidget {
  const MentorSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.grey[300]),
      body: _buildBody(),
    );
  }

  /// **📌 Body 위젯 구성**
  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "맞춤 멘토를 선정했어요!",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "○○○님이 입력한 정보를 바탕으로 맞춤 멘토를 선정했습니다.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // ✅ 멘토 리스트
          const MentorListTile(name: "김지윤 멘토"),
          const MentorListTile(name: "홍자영 멘토"),
          const MentorListTile(name: "이수석 멘토", isDisabled: true),

          const SizedBox(height: 30),

          // ✅ 맞춤 멘토 확인 버튼
          CustomButton(text: "맞춤 멘토 확인하기", onPressed: () {}),

          const SizedBox(height: 40),

          // ✅ 멘토 등록 안내
          const Align(
            alignment: Alignment.center,
            child: Text(
              "멘토로 등록하고 싶다면?",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 10),

          // ✅ 멘토 등록하기 버튼
          CustomButton(text: "멘토로 등록하기", onPressed: () {}),
        ],
      ),
    );
  }
}
