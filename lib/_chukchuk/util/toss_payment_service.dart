import 'package:tosspayments_widget_sdk_flutter/model/payment_info.dart';
import 'package:tosspayments_widget_sdk_flutter/model/payment_widget_options.dart';
import 'package:tosspayments_widget_sdk_flutter/payment_widget.dart';
import 'package:tosspayments_widget_sdk_flutter/widgets/agreement.dart';
import 'package:tosspayments_widget_sdk_flutter/widgets/payment_method.dart';
import 'package:logger/logger.dart';

/// **🚀 Toss Payments 결제 서비스 클래스**
class TossPaymentService {
  late PaymentWidget _paymentWidget;
  PaymentMethodWidgetControl? _paymentMethodWidgetControl;
  AgreementWidgetControl? _agreementWidgetControl;

  /// **✅ Toss Payments 초기화**
  void initialize({required String clientKey, required String customerKey}) {
    _paymentWidget =
        PaymentWidget(clientKey: clientKey, customerKey: customerKey);

    // 결제 수단 위젯 렌더링
    _paymentWidget
        .renderPaymentMethods(
      selector: 'methods',
      amount: Amount(
          value: 0, currency: Currency.KRW, country: "KR"), // 초기 결제 금액 0원
    )
        .then((control) {
      _paymentMethodWidgetControl = control;
    });

    // 약관 동의 위젯 렌더링
    _paymentWidget.renderAgreement(selector: 'agreement').then((control) {
      _agreementWidgetControl = control;
    });

    Logger().i("✅ Toss Payments Initialized");
  }

  /// **✅ 결제 요청**
  Future<bool> requestPayment({
    required String orderId,
    required String orderName,
    required int amount,
  }) async {
    try {
      final paymentResult = await _paymentWidget.requestPayment(
        paymentInfo: PaymentInfo(orderId: orderId, orderName: orderName),
      );

      if (paymentResult.success != null) {
        Logger().i("✅ 결제 성공: ${paymentResult.success}");
        return true;
      } else if (paymentResult.fail != null) {
        Logger().e("❌ 결제 실패: ${paymentResult.fail}");
        return false;
      }
    } catch (e) {
      Logger().e("⛔ 결제 중 오류 발생: $e");
    }
    return false;
  }

  /// **✅ 선택한 결제 수단 가져오기**
  Future<String?> getSelectedPaymentMethod() async {
    final selectedPaymentMethod =
        await _paymentMethodWidgetControl?.getSelectedPaymentMethod();
    Logger().i(
        "✅ 선택한 결제 수단: ${selectedPaymentMethod?.method} ${selectedPaymentMethod?.easyPay?.provider ?? ''}");
    return selectedPaymentMethod?.method;
  }

  /// **✅ 약관 동의 상태 가져오기**
  Future<bool> isAgreementAccepted() async {
    final agreementStatus = await _agreementWidgetControl?.getAgreementStatus();
    Logger().i("✅ 약관 동의 상태: ${agreementStatus?.agreedRequiredTerms}");
    return agreementStatus?.agreedRequiredTerms ?? false;
  }

  /// **✅ 결제 금액 변경**
  Future<void> updatePaymentAmount(int amount) async {
    await _paymentMethodWidgetControl?.updateAmount(amount: amount);
    Logger().i("✅ 결제 금액이 ${amount}원으로 변경됨");
  }
}
