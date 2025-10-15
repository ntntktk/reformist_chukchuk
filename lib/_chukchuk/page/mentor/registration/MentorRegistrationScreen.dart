import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/mentor/registration/SimpleAuthRequestScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/BusinessCardConsentBottomSheet.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorAgreementStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorAvailabilityStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorBasicInfoStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorBusinessCardStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorCareerVerificationStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorCoffeeChatTopicStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorCompanyEmailVerifyStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorExpertiseStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorIntroStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorKeywordStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorMentoringStyleStep.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorProgressBar.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorRegistrationCompleteStep.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:logger/logger.dart';

class MentorRegistrationScreen extends ConsumerStatefulWidget {
  const MentorRegistrationScreen({super.key});

  @override
  _MentorRegistrationScreenState createState() =>
      _MentorRegistrationScreenState();
}

class _MentorRegistrationScreenState
    extends ConsumerState<MentorRegistrationScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool _isSubmitting = false;

  Map<String, dynamic> mentorData = {
    'user_id': '', // 🔹 실제 로그인한 사용자의 ID를 가져와야 함
    'company': '',
    'job_title': '',
    'experience': 0,
    'education': '',
    'skills': [],
    'mentee_feedback': [],
    'achievements': [],
    'selectedStyles': [],
    'introduction': '',
    'coffee_chat_topics': [], // ← 추가
    'keywords': [], // ✅ 여기 추가
  };

  final totalSteps = 9;
  // 10;

  void _updateMentorData(Map<String, dynamic> updatedData) {
    setState(() {
      mentorData.addAll(updatedData);
    });
    Logger().i('mentorData: $mentorData');
  }

  void _nextPage() {
    if (_currentPage < totalSteps - 1) {
      // if (_currentPage < 4) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  Future<void> _submitMentorRegistration() async {
    setState(() {
      _isSubmitting = true;
    });

    final mentorController = ref.read(mentorControllerProvider.notifier);
    await mentorController.registerMentor(
      userId: mentorData['user_id'],
      company: mentorData['company'],
      jobTitle: mentorData['job_title'],
      experience: mentorData['experience'],
      education: mentorData['education'],
      awards: mentorData['awards'],
      activities: mentorData['activities'],
      benefits: mentorData['benefits'],
    );

    setState(() {
      _isSubmitting = false;
    });

    _showDialog("멘토 등록 성공", "멘토 등록이 완료되었습니다!", true);
  }

  void _showDialog(String title, String content, bool success) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("확인"),
          ),
        ],
      ),
    );
  }

  void _showConsentModal(BuildContext context) {
    bool agreed1 = true;
    bool agreed2 = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return BusinessCardConsentBottomSheet(
              agreed1: agreed1,
              agreed2: agreed2,
              onChanged: (a1, a2) {
                setState(() {
                  agreed1 = a1;
                  agreed2 = a2;
                });
              },
              onAgree: () {
                Navigator.pop(context);
                // TODO: 다음 단계 진행
              },
            );
          },
        );
      },
    );
  }

  void showMentorAgreementModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => MentorAgreementStep(
        onSubmit: () {
          _isSubmitting ? null : _submitMentorRegistration();
        },
        onNext: _nextPage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        // centerTitle: false,
        title: Text(
          "멘토 등록",
          // "멘토 등록하기",
          style: pretendardTextTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.close),
        //     onPressed: () {
        //       Navigator.pop(context);
        //     },
        //   ),
        // ],
        leading: _currentPage > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _previousPage,
              )
            : null,
      ),
      body: Column(
        children: [
          MentorProgressBar(
            currentStep: _currentPage + 1,
            totalSteps: totalSteps,
            //  5,
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                MentorCareerVerificationStep(
                  onNext: (method) {
                    _nextPage();
                    Logger().i('Selected verification method: $method');
                    if (method == "nhis") {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        enableDrag: false,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return const FractionallySizedBox(
                            heightFactor: 0.95,
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(24)),
                              child: Material(
                                child: SimpleAuthRequestScreen(),
                              ),
                            ),
                          );
                        },
                      );
                    } else {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        enableDrag: false,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return FractionallySizedBox(
                            heightFactor: 0.95,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(24)),
                              child: Material(
                                child: MentorBusinessCardStep(
                                  onNext: () {
                                    Logger().i('📨 명함 등록 완료 후 다음 단계로 이동');
                                    Navigator.of(context).pop(); // 모달 닫기
                                    _showConsentModal(context);
                                    // TODO: 다음 페이지로 이동 또는 상태 저장
                                  },
                                  onUploadTap: () {
                                    Logger().i('📸 명함 업로드 버튼 클릭');
                                    // TODO: 갤러리 or 카메라 파일 선택 기능 연결
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                  onChanged: (userId) {
                    // Logger().i('📝 인증 방식 변경: $method');
                    _updateMentorData({'user_id': userId});
                  },
                ),

                // MentorCareerVerificationStep(
                //   onNext: (method) {
                //     Logger().i('Selected verification method: $method');
                //     if (method == "nhis") {
                //       showModalBottomSheet(
                //         context: context,
                //         isScrollControlled: true,
                //         enableDrag: false,
                //         backgroundColor: Colors.transparent,
                //         builder: (_) {
                //           return FractionallySizedBox(
                //             heightFactor: 0.95, // 화면 높이의 90%
                //             child: ClipRRect(
                //               borderRadius: const BorderRadius.vertical(
                //                   top: Radius.circular(24)),
                //               child: Material(
                //                 child: SimpleAuthRequestScreen(),
                //               ),
                //             ),
                //           );
                //         },
                //       );
                //       // _updateMentorData({'verification_method': method});
                //     } else {
                //       // 다른 인증 방법에 대한 처리
                //       // _updateMentorData({'verification_method': method});
                //     }

                //     // _nextPage();
                //   },
                //   onChanged: (userId) {
                //     _updateMentorData({'user_id': userId});
                //   },
                // ),

                MentorBasicInfoStep(
                    onNext: _nextPage, onChanged: _updateMentorData),
                MentorIntroStep(
                  onNext: _nextPage,
                  onChanged: (intro) =>
                      _updateMentorData({'introduction': intro}),
                ),
                MentorCoffeeChatTopicStep(
                  onNext: _nextPage,
                  onChanged: (topics) {
                    _updateMentorData({'coffee_chat_topics': topics});
                  },
                ),
                MentorKeywordStep(
                  // ✅ 키워드 스텝
                  onNext: _nextPage,
                  // onConfirm: _nextPage,
                  onChanged: (keywords) {
                    _updateMentorData({'keywords': keywords});
                  },
                ),
                MentorAvailabilityStep(
                  onNext: _nextPage,
                  onAvailabilityChanged: (availability) {
                    _updateMentorData({'availability': availability});
                  },
                ), // ✅ 멘토링 가능 일정 섹션 추가
                MentorAgreementStep(
                  onSubmit: () {
                    _isSubmitting ? null : _submitMentorRegistration();
                  },
                  onNext: _nextPage,
                ),
                MentorRegistrationCompleteStep(
                    // onNext: _nextPage,
                    // onChanged: (isComplete) {
                    //   _updateMentorData({'isComplete': isComplete});
                    // },
                    ),
                // MentorCompanyEmailVerifyStep(
                //     onNext: _nextPage, onChanged: _updateMentorData),
                // MentorExpertiseStep(
                //     onNext: _nextPage, onChanged: _updateMentorData),
                // MentorMentoringStyleStep(
                //     onNext: _nextPage, onChanged: _updateMentorData),

                // MentorAgreementStep(
                //   onSubmit: () {
                //     _isSubmitting ? null : _submitMentorRegistration();
                //   },
                //   onNext: _nextPage,
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
