// MentorCareerVerificationStep.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/supabase/api/verification/career_verification_controller.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/CareerOptionSelectorSection.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/TitleSection.dart';
import 'package:logger/logger.dart';

// import 'components/CareerOptionSelectorSection.dart';
// import 'components/TitleSection.dart';

class MentorCareerVerificationStep extends ConsumerStatefulWidget {
  final Function(String) onNext;
  final Function(String) onChanged;

  const MentorCareerVerificationStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  ConsumerState<MentorCareerVerificationStep> createState() =>
      _MentorCareerVerificationStepState();
}

class _MentorCareerVerificationStepState
    extends ConsumerState<MentorCareerVerificationStep> {
  String? selectedMethod;

  void _selectMethod(String method) {
    setState(() {
      selectedMethod = method;
    });
    widget.onChanged(method); // 🔥 추가
  }

  @override
  Widget build(BuildContext context) {
    final isNextEnabled = selectedMethod != null;

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("멘토 등록"),
      //   centerTitle: true,
      //   leading: const BackButton(),
      // ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleSection(),
          SizedBox(
            height: 59.h,
          ),
          CareerOptionSelectorSection(
            selectedMethod: selectedMethod,
            onSelect: _selectMethod,
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed:
              isNextEnabled ? () => widget.onNext(selectedMethod!) : null,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isNextEnabled ? const Color(0xFF1A4BFF) : Colors.grey.shade300,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text("다음"),
        ),
        // 안쪽 버튼 or 입력 완료 시점에서 실행
        //     ElevatedButton(
        //   onPressed: () async {
        //     try {
        //       final result = await ref
        //           .read(careerVerificationControllerProvider)
        //           .startAuth(
        //             name: nameController.text,
        //             birthDate: '19900101',
        //             phone: '01012345678',
        //             authType: 0, // 예: 카카오
        //           );

        //       final txId = result['ResultData']['TxId'];
        //       Logger().i('✅ 간편 인증 시작됨: $txId');

        //       // 이후 인증 진행 페이지 이동 또는 결과 대기 로직...
        //     } catch (e) {
        //       Logger().e("⛔ 인증 요청 실패: $e");
        //       ScaffoldMessenger.of(context).showSnackBar(
        //         SnackBar(content: Text("인증 요청에 실패했습니다. 다시 시도해주세요.")),
        //       );
        //     }
        //   },
        //   child: const Text("간편 인증 요청"),
        // )
      ),
    );
  }
}
