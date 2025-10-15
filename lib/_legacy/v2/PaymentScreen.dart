// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/widget/payment/AgreementCheckboxTile.dart';
// import 'package:lms_app/_chukchuk/widget/payment/AgreementSection.dart';
// import 'package:lms_app/_chukchuk/widget/payment/CouponSection.dart';
// import 'package:lms_app/_chukchuk/widget/payment/FinalAmountBox.dart';
// import 'package:lms_app/_chukchuk/widget/payment/NoticeSection.dart';
// import 'package:lms_app/_chukchuk/widget/payment/PaymentButton.dart';
// import 'package:lms_app/_chukchuk/widget/payment/PaymentSummarySection.dart';
// import 'package:lms_app/_chukchuk/widget/payment/PaymentSummaryTile.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:riverpod/src/common.dart';

// import 'package:riverpod/riverpod.dart';
// import 'package:tosspayments_widget_sdk_flutter/model/payment_info.dart';
// import 'package:tosspayments_widget_sdk_flutter/model/payment_widget_options.dart';
// import 'package:tosspayments_widget_sdk_flutter/payment_widget.dart';
// import 'package:tosspayments_widget_sdk_flutter/widgets/agreement.dart';
// import 'package:tosspayments_widget_sdk_flutter/widgets/payment_method.dart';
// import 'package:logger/logger.dart';

// class PaymentScreen extends ConsumerStatefulWidget {
//   final void Function(Map<String, String>) onNext;
//   final List<Map<String, String>> dateTimes; // ✅ 개별 (날짜, 시간) 조합 리스트
//   // final List<Map<String, dynamic>> dateTimes; // ✅ 여러 개의 날짜와 시간
//   final String duration;
//   final String price;
//   final AsyncValue<MentorModel?> mentor;
//   final VoidCallback onPaymentSuccess; // ✅ 결제 성공 시 호출할 콜백

//   const PaymentScreen({
//     super.key,
//     required this.onNext,
//     required this.dateTimes,
//     required this.duration,
//     required this.price,
//     required this.mentor,
//     required this.onPaymentSuccess, // ✅ 스텝 이동을 위한 콜백 추가
//   });

//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
// // class PaymentScreen extends StatefulWidget {
// //   final void Function(Map<String, String>) onNext;
// //   final String time;
// //   final String price;
// //   final AsyncValue<MentorModel?> mentor;
// //   final String date;

// //   const PaymentScreen({
// //     super.key,
// //     required this.onNext,
// //     required this.time,
// //     required this.price,
// //     required this.mentor,
// //     required this.date,
// //   });

// //   @override
// //   _PaymentScreenState createState() => _PaymentScreenState();
// // }

// class _PaymentScreenState extends ConsumerState<PaymentScreen> {
//   bool isAllChecked = false;
//   final List<bool> agreements = [false, false, false];

//   late PaymentWidget _paymentWidget;

//   @override
//   void initState() {
//     super.initState();
//     _initializePayment();
//   }

//   /// **✅ Toss Payments 위젯 초기화**
//   void _initializePayment() {
//     _paymentWidget = PaymentWidget(
//       clientKey: "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm",
//       customerKey: "a1b2c3d4e5f67890",
//     );

//     Logger().i("✅ Toss Payments Initialized with amount: ${widget.price}");
//   }

//   /// **✅ 결제 요청**
//   Future<void> _processPayment() async {
//     try {
//       final paymentResult = await _paymentWidget.requestPayment(
//         paymentInfo: PaymentInfo(
//           orderId: "order_${DateTime.now().millisecondsSinceEpoch}",
//           orderName: "${widget.dateTimes} 커피챗 결제",
//         ),
//       );

//       if (paymentResult.success != null) {
//         Logger().i("✅ 결제 성공: ${paymentResult.success}");

//         // ✅ 결제 성공 시 다음 스텝으로 이동
//         widget.onPaymentSuccess();

//         widget.onNext({
//           "payment_status": "completed",
//           "payment_amount": widget.price,
//         });
//       } else {
//         Logger().e("❌ 결제 실패: ${paymentResult.fail}");
//         _showErrorDialog("결제가 실패했습니다. 다시 시도해주세요.");
//       }
//     } catch (e) {
//       Logger().e("⛔ 결제 중 오류 발생: $e");
//       _showErrorDialog("결제 중 오류가 발생했습니다.");
//     }
//     // ✅ 디버그: 결제 성공 여부와 상관없이 다음 스텝으로 이동
//     widget.onPaymentSuccess();
//   }

//   /// **🚨 오류 다이얼로그**
//   void _showErrorDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("결제 오류"),
//           content: Text(message),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("확인"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   /// **📌 약관 전체 동의 토글**
//   void _toggleAll(bool? value) {
//     setState(() {
//       isAllChecked = value!;
//       for (int i = 0; i < agreements.length; i++) {
//         agreements[i] = value;
//       }
//     });
//   }

//   /// **📌 개별 약관 동의 토글**
//   void _toggleSingle(int index, bool? value) {
//     setState(() {
//       agreements[index] = value!;
//       isAllChecked = agreements.every((element) => element);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: buildBody(),
//     );
//   }

//   /// **📌 `buildBody()` 분리 (코드 가독성 개선)**
//   Widget buildBody() {
//     Logger().i(
//         "✅ PaymentScreen: ${widget.dateTimes}, ${widget.duration}, ${widget.price}");
//     final themeRef = ref.watch(themeProvider);
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),

//             /// **📌 결제 요약 섹션**
//             /// **📌 결제 요약 섹션 (선택한 날짜-시간 반영)**
//             PaymentSummarySection(
//               mentor: widget.mentor,
//               dateTimes: widget.dateTimes, // ✅ 선택한 (날짜, 시간) 조합 전달
//               duration: widget.duration, // ✅ 선택한 상담 시간 전달
//               price: widget.price, // ✅ 선택한 가격 전달
//             ),
//             // PaymentSummarySection(
//             //     mentor: widget.mentor,
//             //     date: widget.date,
//             //     time: widget.time,
//             //     price: widget.price),

//             SizedBox(height: 32.h
//                 //  20,
//                 ),

//             /// **📌 주의사항**
//             const NoticeSection(),

//             SizedBox(
//               height: 48.h,
//               //  20,
//             ),

//             /// **📌 쿠폰 할인**
//             const CouponSection(),

//             SizedBox(
//               height: 28.h,
//               // 20,
//             ),

//             /// **📌 최종 결제 금액**
//             FinalAmountBox(
//                 amount:
//                     int.parse(widget.price == "가격 없음" ? "0" : widget.price)),

//             SizedBox(height: 16.h),
//             Divider(
//               color: themeRef.gray100,
//               thickness: 4,
//             ),
//             SizedBox(
//               height: 40.h,
//             ),

//             /// **📌 약관 동의**
//             AgreementSection(
//               isAllChecked: isAllChecked,
//               agreements: agreements,
//               toggleAll: _toggleAll,
//               toggleSingle: _toggleSingle,
//             ),

//             /// **📌 결제 버튼**
//             PaymentButton(
//               isAllChecked: isAllChecked,
//               price: widget.price,
//               onProcessPayment: _processPayment,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // class PaymentScreen extends StatefulWidget {
// //   final void Function(Map<String, String>) onNext;
// //   final String time;
// //   final String price;
// //   final AsyncValue<MentorModel?> mentor;
// //   final String date;

// //   const PaymentScreen({
// //     super.key,
// //     required this.onNext,
// //     required this.time,
// //     required this.price,
// //     required this.mentor,
// //     required this.date,
// //   });

// //   @override
// //   _PaymentScreenState createState() => _PaymentScreenState();
// // }

// // class _PaymentScreenState extends State<PaymentScreen> {
// //   bool isAllChecked = false;
// //   final List<bool> agreements = [false, false, false];

// //   late PaymentWidget _paymentWidget;
// //   PaymentMethodWidgetControl? _paymentMethodWidgetControl;
// //   AgreementWidgetControl? _agreementWidgetControl;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializePayment();
// //   }

// //   /// **✅ Toss Payments 위젯 초기화**
// //   void _initializePayment() {
// //     _paymentWidget = PaymentWidget(
// //       clientKey: "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm",
// //       customerKey: "a1b2c3d4e5f67890",
// //     );

// //     _paymentWidget
// //         .renderPaymentMethods(
// //       selector: 'methods',
// //       amount: Amount(
// //           value: int.parse(widget.price == "가격 없음" ? "0" : widget.price),
// //           currency: Currency.KRW,
// //           country: "KR"),
// //     )
// //         .then((control) {
// //       _paymentMethodWidgetControl = control;
// //     });

// //     _paymentWidget.renderAgreement(selector: 'agreement').then((control) {
// //       _agreementWidgetControl = control;
// //     });

// //     Logger().i("✅ Toss Payments Initialized with amount: ${widget.price}");
// //   }

// //   /// **✅ 결제 요청**
// //   Future<void> _processPayment() async {
// //     try {
// //       final paymentResult = await _paymentWidget.requestPayment(
// //         paymentInfo: PaymentInfo(
// //           orderId: "order_${DateTime.now().millisecondsSinceEpoch}",
// //           orderName: "${widget.time} 커피챗 결제",
// //         ),
// //       );

// //       if (paymentResult.success != null) {
// //         Logger().i("✅ 결제 성공: ${paymentResult.success}");
// //         widget.onNext({
// //           "payment_status": "completed",
// //           "payment_amount": widget.price,
// //         });
// //       } else if (paymentResult.fail != null) {
// //         Logger().e("❌ 결제 실패: ${paymentResult.fail}");
// //         _showErrorDialog("결제가 실패했습니다. 다시 시도해주세요.");
// //       }
// //     } catch (e) {
// //       Logger().e("⛔ 결제 중 오류 발생: $e");
// //       _showErrorDialog("결제 중 오류가 발생했습니다.");
// //     }
// //   }

// //   /// **🚨 오류 다이얼로그**
// //   void _showErrorDialog(String message) {
// //     showDialog(
// //       context: context,
// //       builder: (BuildContext context) {
// //         return AlertDialog(
// //           title: const Text("결제 오류"),
// //           content: Text(message),
// //           actions: [
// //             TextButton(
// //               onPressed: () {
// //                 widget.onNext({
// //                   "payment_status": "completed",
// //                   "payment_amount": widget.price,
// //                 });
// //                 Navigator.pop(context);
// //               },
// //               // => Navigator.pop(context),
// //               child: const Text("확인"),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }

// //   void _toggleAll(bool? value) {
// //     setState(() {
// //       isAllChecked = value!;
// //       for (int i = 0; i < agreements.length; i++) {
// //         agreements[i] = value;
// //       }
// //     });
// //   }

// //   void _toggleSingle(int index, bool? value) {
// //     setState(() {
// //       agreements[index] = value!;
// //       isAllChecked = agreements.every((element) => element);
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),

// //               /// **📌 결제 요약**
// //               widget.mentor.when(
// //                 data: (mentor) {
// //                   if (mentor == null) {
// //                     return const PaymentSummaryTile(
// //                       title: "멘토 정보 없음",
// //                       date: "날짜 선택 안됨",
// //                       duration: "시간 선택 안됨",
// //                       price: 0,
// //                     );
// //                   }
// //                   return PaymentSummaryTile(
// //                     title: "${mentor.name} 멘토 커피챗",
// //                     date: widget.date,
// //                     duration: widget.time,
// //                     price:
// //                         int.parse(widget.price == "가격 없음" ? "0" : widget.price),
// //                   );
// //                 },
// //                 loading: () => const Center(child: CircularProgressIndicator()),
// //                 error: (e, _) => const Text("멘토 정보를 불러올 수 없습니다."),
// //               ),

// //               const SizedBox(height: 20),

// //               /// **📌 주의사항**
// //               const Text(
// //                 "주의사항",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 "- 실제 상담 시작은 상호 협의하에 진행됩니다.\n"
// //                 "- 커피챗 내용을 요약한 AI 스크립트를 멘토/멘티에게 제공합니다.\n"
// //                 "- 음성통화는 첵척 앱에서만 사용 가능합니다.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 20),

// //               /// **📌 쿠폰 할인**
// //               const CouponSection(),

// //               const SizedBox(height: 20),

// //               /// **📌 최종 결제 금액**
// //               FinalAmountBox(
// //                   amount:
// //                       int.parse(widget.price == "가격 없음" ? "0" : widget.price)),

// //               const SizedBox(height: 20),

// //               /// **📌 약관 동의**
// //               const Text(
// //                 "약관 동의",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               Row(
// //                 children: [
// //                   Checkbox(
// //                     value: isAllChecked,
// //                     onChanged: _toggleAll,
// //                   ),
// //                   const Text("아래 내용에 전체 동의합니다."),
// //                 ],
// //               ),
// //               Column(
// //                 children: List.generate(agreements.length, (index) {
// //                   return AgreementCheckboxTile(
// //                     title: "약관 ${index + 1}",
// //                     isMandatory: index == 0,
// //                     isChecked: agreements[index],
// //                     onChanged: (value) => _toggleSingle(index, value),
// //                     onViewDetails: () {},
// //                   );
// //                 }),
// //               ),

// //               /// **📌 결제 수단 위젯**
// //               PaymentMethodWidget(
// //                   paymentWidget: _paymentWidget, selector: 'methods'),

// //               /// **📌 약관 동의 위젯**
// //               AgreementWidget(
// //                   paymentWidget: _paymentWidget, selector: 'agreement'),

// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: isAllChecked ? _processPayment : null,
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor:
// //                           isAllChecked ? Colors.black : Colors.grey[400],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     child: Text(
// //                       "${widget.price}원 결제",
// //                       style: const TextStyle(fontSize: 18, color: Colors.white),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
