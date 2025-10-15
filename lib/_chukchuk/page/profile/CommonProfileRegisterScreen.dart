import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/page/mentor/registration/MentorRegistrationScreen.dart';
import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
import 'package:lms_app/_chukchuk/page/profile/MentorSelectionScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/model/user.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/CustomButton.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/MentorListTile.dart';
import 'package:lms_app/_chukchuk/widget/profile/CustomLinearProgressIndicator.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/PrimaryButton.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/TitleText.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class CommonProfileRegisterScreen extends ConsumerStatefulWidget {
  const CommonProfileRegisterScreen({super.key});

  @override
  _CommonProfileRegisterScreenState createState() =>
      _CommonProfileRegisterScreenState();
}

class _CommonProfileRegisterScreenState
    extends ConsumerState<CommonProfileRegisterScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  List<String> selectedReasons = [];
  List<String> selectedJobs = [];
  List<String> selectedCompanies = [];

  void _nextPage() {
    if (_currentStep < 3) {
      // if (_currentStep < 2) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void _previousPage() {
    if (_currentStep > 0) {
      _pageController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentStep = index;
    });
  }

  /// **📌 유저 프로필 업데이트**
  Future<void> _updateUserProfile(Member user) async {
    await ref.read(authControllerProvider.notifier).updateProfileDetails(
          userIdx: user.idx ?? -1,
          interestJobs: selectedJobs,
          interestCompanies: selectedCompanies,
          networkingPreferences: selectedReasons,
        );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("프로필 등록")),
      body: Column(
        children: [
          CCLinearProgressIndicator(progress: _currentStep / 4), // 25% 진행
          // _buildProgressIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildReasonSelectionScreen(),
                _buildJobSelectionScreen(),
                _buildCompanySelectionScreen(user),
                _buildMentorRegistrationScreen(user),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// **📌 1️⃣ 어떤 이유로 첵척을 이용하시나요?**
  Widget _buildReasonSelectionScreen() {
    return _buildSelectionScreen(
      title: "어떤 이유로 척척을 이용하시나요?",
      options: ["취업", "이직", "면접", "회사생활", "커리어패스 & 진로"],
      selectedOptions: selectedReasons,
      onSelected: (value) {
        setState(() {
          selectedReasons.contains(value)
              ? selectedReasons.remove(value)
              : selectedReasons.add(value);
        });
      },
      onNext: _nextPage,
    );
  }

  /// **📌 2️⃣ 어떤 직무에 관심이 있나요?**
  Widget _buildJobSelectionScreen() {
    return _buildSelectionScreen(
      title: "어떤 직무에 대해 관심이 있나요?",
      subtitle: "커피챗을 진행하고 싶은 직무를 선택해주세요.",
      options: ["마케팅", "서비스기획", "디자인", "개발", "데이터", "영업", "전략기획", "인사", "기타"],
      selectedOptions: selectedJobs,
      onSelected: (value) {
        setState(() {
          selectedJobs.contains(value)
              ? selectedJobs.remove(value)
              : selectedJobs.add(value);
        });
      },
      onNext: _nextPage,
    );
  }

  /// **📌 3️⃣ 어떤 회사에 관심이 있나요?**
  Widget _buildCompanySelectionScreen(Member? user) {
    return _buildSelectionScreen(
        title: "어떤 회사에 대해 관심이 있나요?",
        subtitle: "커피챗을 진행하고 싶은 회사를 선택해주세요.",
        options: ["대기업", "중견기업", "중소기업", "외국계 기업", "다국적 기업", "기타"],
        selectedOptions: selectedCompanies,
        onSelected: (value) {
          setState(() {
            selectedCompanies.contains(value)
                ? selectedCompanies.remove(value)
                : selectedCompanies.add(value);
          });
        },
        onNext: _nextPage
        // () async {
        //   if (user != null) {
        //     await _updateUserProfile(user);
        //   }
        //   // MentorRegistrationScreen
        //   NextScreen.iOS(context, const CCNavigationScreen());
        // },
        // isLastStep: true,
        );
  }

  /// **📌 선택 화면 공통 위젯**
  Widget _buildSelectionScreen({
    required String title,
    String? subtitle,
    required List<String> options,
    required List<String> selectedOptions,
    required Function(String) onSelected,
    required VoidCallback onNext,
    bool isLastStep = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(subtitle, style: TextStyle(color: Colors.grey[600])),
          ],
          const SizedBox(height: 16),
          _buildGridSelection(options, selectedOptions, onSelected),
          const Spacer(),
          _buildBottomButtons(onNext, isLastStep),
        ],
      ),
    );
  }

  /// **📌 선택 옵션을 그리드 형태로 표시**
  Widget _buildGridSelection(List<String> options, List<String> selectedOptions,
      Function(String) onSelected) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1 / 1.1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final option = options[index];
        final isSelected = selectedOptions.contains(option);

        return GestureDetector(
          onTap: () => onSelected(option),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.grey[400] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(height: 6),
              Text(option, style: const TextStyle(fontSize: 14)),
            ],
          ),
        );
      },
    );
  }

  /// **📌 하단 버튼**
  Widget _buildBottomButtons(VoidCallback onNext, bool isLastStep) {
    return Column(
      children: [
        TextButton(
          onPressed: () {},
          child: const Text("일단 둘러볼게요 >", style: TextStyle(color: Colors.grey)),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: onNext,
          child: Text(isLastStep ? "완료" : "다음"),
        ),
      ],
    );
  }

  Widget _buildMentorRegistrationScreen(Member? user) {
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
          CustomButton(
              text: "맞춤 멘토 확인하기",
              onPressed: () {
                // updateUserProfile 함수 호출
                if (user != null) {
                  _updateUserProfile(user);
                }
                // MentorSelectionScreen 이동
                NextScreen.iOS(
                  context,
                  CCNavigationScreen(),
                  // const MentorSelectionScreen(),
                );
              }),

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
          CustomButton(
              text: "멘토로 등록하기",
              onPressed: () {
                // MentorRegistrationScreen 이동
                NextScreen.iOS(context, const MentorRegistrationScreen());
              }),
        ],
      ),
    );
  }
}
