import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/widget/payment/AgreementSection.dart';
import 'package:lms_app/_chukchuk/widget/payment/CouponSection.dart';
import 'package:lms_app/_chukchuk/widget/payment/FinalAmountBox.dart';
import 'package:lms_app/_chukchuk/widget/payment/NoticeSection.dart';
import 'package:lms_app/_chukchuk/widget/payment/PaymentButton.dart';
import 'package:lms_app/_chukchuk/widget/payment/PaymentSummarySection.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:riverpod/src/common.dart';

import 'package:riverpod/riverpod.dart';
import 'package:tosspayments_widget_sdk_flutter/model/payment_info.dart';
import 'package:tosspayments_widget_sdk_flutter/payment_widget.dart';
import 'package:logger/logger.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  final void Function(Map<String, String>) onNext;
  final List<Map<String, String>> dateTimes; // ✅ 개별 (날짜, 시간) 조합 리스트
  // final List<Map<String, dynamic>> dateTimes; // ✅ 여러 개의 날짜와 시간
  final String duration;
  final String price;
  final AsyncValue<Mentor?> mentor;
  final VoidCallback onPaymentSuccess; // ✅ 결제 성공 시 호출할 콜백

  const PaymentScreen({
    super.key,
    required this.onNext,
    required this.dateTimes,
    required this.duration,
    required this.price,
    required this.mentor,
    required this.onPaymentSuccess, // ✅ 스텝 이동을 위한 콜백 추가
  });

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  bool isAllChecked = false;
  final List<bool> agreements = [false, false, false];

  late PaymentWidget _paymentWidget;

  @override
  void initState() {
    super.initState();
    _initializePayment();
  }

  /// **✅ Toss Payments 위젯 초기화**
  void _initializePayment() {
    _paymentWidget = PaymentWidget(
      clientKey: "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm",
      customerKey: "a1b2c3d4e5f67890",
    );

    Logger().i("✅ Toss Payments Initialized with amount: ${widget.price}");
  }

  /// **✅ 결제 요청**
  Future<void> _processPayment() async {
    try {
      final paymentResult = await _paymentWidget.requestPayment(
        paymentInfo: PaymentInfo(
          orderId: "order_${DateTime.now().millisecondsSinceEpoch}",
          orderName: "${widget.dateTimes} 커피챗 결제",
        ),
      );

      if (paymentResult.success != null) {
        Logger().i("✅ 결제 성공: ${paymentResult.success}");

        // ✅ 결제 성공 시 다음 스텝으로 이동
        widget.onPaymentSuccess();

        widget.onNext({
          "payment_status": "completed",
          "payment_amount": widget.price,
        });
      } else {
        Logger().e("❌ 결제 실패: ${paymentResult.fail}");
        _showErrorDialog("결제가 실패했습니다. 다시 시도해주세요.");
      }
    } catch (e) {
      Logger().e("⛔ 결제 중 오류 발생: $e");
      _showErrorDialog("결제 중 오류가 발생했습니다.");
    }
    // ✅ 디버그: 결제 성공 여부와 상관없이 다음 스텝으로 이동
    widget.onPaymentSuccess();
  }

  /// **🚨 오류 다이얼로그**
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("결제 오류"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("확인"),
            ),
          ],
        );
      },
    );
  }

  /// **📌 약관 전체 동의 토글**
  void _toggleAll(bool? value) {
    setState(() {
      isAllChecked = value!;
      for (int i = 0; i < agreements.length; i++) {
        agreements[i] = value;
      }
    });
  }

  /// **📌 개별 약관 동의 토글**
  void _toggleSingle(int index, bool? value) {
    setState(() {
      agreements[index] = value!;
      isAllChecked = agreements.every((element) => element);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildBody(),
    );
  }

  /// **📌 `buildBody()` 분리 (코드 가독성 개선)**
  Widget buildBody() {
    Logger().i(
        "✅ PaymentScreen: ${widget.dateTimes}, ${widget.duration}, ${widget.price}");
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// **📌 결제 요약 섹션**
            /// **📌 결제 요약 섹션 (선택한 날짜-시간 반영)**
            PaymentSummarySection(
              mentor: widget.mentor,
              dateTimes: widget.dateTimes, // ✅ 선택한 (날짜, 시간) 조합 전달
              duration: widget.duration, // ✅ 선택한 상담 시간 전달
              price: widget.price, // ✅ 선택한 가격 전달
            ),

            SizedBox(height: 32.h
                //  20,
                ),

            /// **📌 주의사항**
            const NoticeSection(),

            SizedBox(
              height: 48.h,
              //  20,
            ),

            /// **📌 쿠폰 할인**
            const CouponSection(),

            SizedBox(
              height: 28.h,
              // 20,
            ),

            /// **📌 최종 결제 금액**
            FinalAmountBox(
                amount:
                    int.parse(widget.price == "가격 없음" ? "0" : widget.price)),

            SizedBox(height: 16.h),
            Divider(
              color: themeRef.gray100,
              thickness: 4,
            ),
            SizedBox(
              height: 40.h,
            ),

            /// **📌 약관 동의**
            AgreementSection(
              isAllChecked: isAllChecked,
              agreements: agreements,
              toggleAll: _toggleAll,
              toggleSingle: _toggleSingle,
            ),

            /// **📌 결제 버튼**
            PaymentButton(
              isAllChecked: isAllChecked,
              price: widget.price,
              onProcessPayment: _processPayment,
            ),
          ],
        ),
      ),
    );
  }
}
