import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/page/payment/PaymentScreen.dart';
import 'package:lms_app/_chukchuk/page/survey/PreQuestionScreen.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/_chukchuk/widget/payment/StepIndicator.dart';
import 'package:riverpod/src/common.dart';
// import 'StepIndicator.dart'; // ✅ 스텝 위젯 import

class StepScreen extends StatefulWidget {
  final AsyncValue<Mentor?> mentor;
  final List<Map<String, String>> dateTimes;
  final String duration;
  final String price;
  final void Function(dynamic data) onNext;
  const StepScreen({
    super.key,
    required this.mentor,
    required this.dateTimes,
    required this.duration,
    required this.price,
    required this.onNext,
  });

  @override
  _StepScreenState createState() => _StepScreenState();
}

class _StepScreenState extends State<StepScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  /// **📌 스텝 목록**
  final List<String> steps = ["주문 확인 및 결제", "사전질문 작성"];

  /// **🔹 다음 스텝으로 이동**
  void _nextStep() {
    if (_currentStep < steps.length - 1) {
      _pageController.animateToPage(
        _currentStep + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentStep++;
      });
    }
  }

  /// **🔹 이전 스텝으로 이동**
  void _prevStep() {
    if (_currentStep > 0) {
      _pageController.animateToPage(
        _currentStep - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentStep--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          /// **📌 상단에 `StepIndicator` 배치**
          StepIndicator(currentStep: _currentStep, steps: steps),

          /// **📌 `PageView`로 페이지 전환**
          Expanded(
            child: PageView(
              controller: _pageController,
              physics:
                  const NeverScrollableScrollPhysics(), // ✅ Swipe 막고 버튼으로만 이동
              children: [
                /// **Step 1: 주문 확인 및 결제**
                PaymentScreen(
                  onNext: widget.onNext,
                  mentor: widget.mentor,
                  dateTimes: widget.dateTimes,
                  duration: widget.duration,
                  price: widget.price,
                  onPaymentSuccess: _nextStep, // ✅ 결제 완료 시 다음 스텝으로 이동
                ),
                PreQuestionScreen(
                  onNext: (data) {
                    // _showSubmitDialog(data: data);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
