// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/widget/payment/AgreementCheckboxTile.dart';
// import 'package:lms_app/_chukchuk/widget/payment/CouponSection.dart';
// import 'package:lms_app/_chukchuk/widget/payment/FinalAmountBox.dart';
// import 'package:lms_app/_chukchuk/widget/payment/PaymentSummaryTile.dart';
// import 'package:riverpod/src/common.dart';

// import 'package:riverpod/riverpod.dart';
// import 'package:tosspayments_widget_sdk_flutter/model/payment_info.dart';
// import 'package:tosspayments_widget_sdk_flutter/model/payment_widget_options.dart';
// import 'package:tosspayments_widget_sdk_flutter/payment_widget.dart';
// import 'package:tosspayments_widget_sdk_flutter/widgets/agreement.dart';
// import 'package:tosspayments_widget_sdk_flutter/widgets/payment_method.dart';
// import 'package:logger/logger.dart';

// class PaymentScreen extends StatefulWidget {
//   final void Function(Map<String, String>) onNext;
//   final String time;
//   final String price;
//   final AsyncValue<MentorModel?> mentor;
//   final String date;

//   const PaymentScreen({
//     super.key,
//     required this.onNext,
//     required this.time,
//     required this.price,
//     required this.mentor,
//     required this.date,
//   });

//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   bool isAllChecked = false;
//   final List<bool> agreements = [false, false, false];

//   late PaymentWidget _paymentWidget;
//   PaymentMethodWidgetControl? _paymentMethodWidgetControl;
//   AgreementWidgetControl? _agreementWidgetControl;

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

//     _paymentWidget
//         .renderPaymentMethods(
//       selector: 'methods',
//       amount: Amount(
//           value: int.parse(widget.price == "가격 없음" ? "0" : widget.price),
//           currency: Currency.KRW,
//           country: "KR"),
//     )
//         .then((control) {
//       _paymentMethodWidgetControl = control;
//     });

//     _paymentWidget.renderAgreement(selector: 'agreement').then((control) {
//       _agreementWidgetControl = control;
//     });

//     Logger().i("✅ Toss Payments Initialized with amount: ${widget.price}");
//   }

//   /// **✅ 결제 요청**
//   Future<void> _processPayment() async {
//     try {
//       final paymentResult = await _paymentWidget.requestPayment(
//         paymentInfo: PaymentInfo(
//           orderId: "order_${DateTime.now().millisecondsSinceEpoch}",
//           orderName: "${widget.time} 커피챗 결제",
//         ),
//       );

//       if (paymentResult.success != null) {
//         Logger().i("✅ 결제 성공: ${paymentResult.success}");
//         widget.onNext({
//           "payment_status": "completed",
//           "payment_amount": widget.price,
//         });
//       } else if (paymentResult.fail != null) {
//         Logger().e("❌ 결제 실패: ${paymentResult.fail}");
//         _showErrorDialog("결제가 실패했습니다. 다시 시도해주세요.");
//       }
//     } catch (e) {
//       Logger().e("⛔ 결제 중 오류 발생: $e");
//       _showErrorDialog("결제 중 오류가 발생했습니다.");
//     }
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
//                 widget.onNext({
//                   "payment_status": "completed",
//                   "payment_amount": widget.price,
//                 });
//                 Navigator.pop(context);
//               },
//               // => Navigator.pop(context),
//               child: const Text("확인"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _toggleAll(bool? value) {
//     setState(() {
//       isAllChecked = value!;
//       for (int i = 0; i < agreements.length; i++) {
//         agreements[i] = value;
//       }
//     });
//   }

//   void _toggleSingle(int index, bool? value) {
//     setState(() {
//       agreements[index] = value!;
//       isAllChecked = agreements.every((element) => element);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),

//               /// **📌 결제 요약**
//               widget.mentor.when(
//                 data: (mentor) {
//                   if (mentor == null) {
//                     return const PaymentSummaryTile(
//                       title: "멘토 정보 없음",
//                       date: "날짜 선택 안됨",
//                       duration: "시간 선택 안됨",
//                       price: 0,
//                     );
//                   }
//                   return PaymentSummaryTile(
//                     title: "${mentor.name} 멘토 커피챗",
//                     date: widget.date,
//                     duration: widget.time,
//                     price:
//                         int.parse(widget.price == "가격 없음" ? "0" : widget.price),
//                   );
//                 },
//                 loading: () => const Center(child: CircularProgressIndicator()),
//                 error: (e, _) => const Text("멘토 정보를 불러올 수 없습니다."),
//               ),

//               const SizedBox(height: 20),

//               /// **📌 주의사항**
//               const Text(
//                 "주의사항",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 "- 실제 상담 시작은 상호 협의하에 진행됩니다.\n"
//                 "- 커피챗 내용을 요약한 AI 스크립트를 멘토/멘티에게 제공합니다.\n"
//                 "- 음성통화는 첵척 앱에서만 사용 가능합니다.",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),

//               /// **📌 쿠폰 할인**
//               const CouponSection(),

//               const SizedBox(height: 20),

//               /// **📌 최종 결제 금액**
//               FinalAmountBox(
//                   amount:
//                       int.parse(widget.price == "가격 없음" ? "0" : widget.price)),

//               const SizedBox(height: 20),

//               /// **📌 약관 동의**
//               const Text(
//                 "약관 동의",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Row(
//                 children: [
//                   Checkbox(
//                     value: isAllChecked,
//                     onChanged: _toggleAll,
//                   ),
//                   const Text("아래 내용에 전체 동의합니다."),
//                 ],
//               ),
//               Column(
//                 children: List.generate(agreements.length, (index) {
//                   return AgreementCheckboxTile(
//                     title: "약관 ${index + 1}",
//                     isMandatory: index == 0,
//                     isChecked: agreements[index],
//                     onChanged: (value) => _toggleSingle(index, value),
//                     onViewDetails: () {},
//                   );
//                 }),
//               ),

//               /// **📌 결제 수단 위젯**
//               PaymentMethodWidget(
//                   paymentWidget: _paymentWidget, selector: 'methods'),

//               /// **📌 약관 동의 위젯**
//               AgreementWidget(
//                   paymentWidget: _paymentWidget, selector: 'agreement'),

//               Padding(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: isAllChecked ? _processPayment : null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor:
//                           isAllChecked ? Colors.black : Colors.grey[400],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       "${widget.price}원 결제",
//                       style: const TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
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
// //                     price: int.parse(widget.price),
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
// //               FinalAmountBox(amount: int.parse(widget.price)),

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

// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: isAllChecked
// //                         ? () {
// //                             widget.onNext({
// //                               "payment_status": "completed",
// //                               "payment_amount": widget.price,
// //                             });
// //                           }
// //                         : null,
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

// // class PaymentScreen extends StatefulWidget {
// //   final void Function(dynamic) onNext;
// //   final String time;
// //   final String price;
// //   final AsyncValue<MentorModel?> mentor;
// //   final String date;
// //   const PaymentScreen(
// //       {super.key,
// //       required this.onNext,
// //       required this.time,
// //       required this.price,
// //       required this.mentor,
// //       required this.date});

// //   @override
// //   _PaymentScreenState createState() => _PaymentScreenState();
// // }

// // class _PaymentScreenState extends State<PaymentScreen> {
// //   bool isAllChecked = false;
// //   final List<bool> agreements = [false, false, false];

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
// //       // appBar: AppBar(
// //       //   title: const Text("결제"),
// //       //   backgroundColor: Colors.grey[200],
// //       //   elevation: 0,
// //       //   actions: [
// //       //     IconButton(
// //       //       icon: const Icon(Icons.close),
// //       //       onPressed: () => Navigator.pop(context),
// //       //     ),
// //       //   ],
// //       // ),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),
// //               // 결제 요약
// //               const PaymentSummaryTile(
// //                 title: "○○○ 멘토 커피챗",
// //                 date: "2월 18일 2025년",
// //                 duration: "20분 커피챗",
// //                 price: 19900,
// //               ),
// //               const SizedBox(height: 20),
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
// //               // 🔹 **쿠폰 할인**
// //               const CouponSection(),

// //               const SizedBox(height: 20),

// //               // 🔹 **최종 결제 금액**
// //               const FinalAmountBox(),

// //               const SizedBox(height: 20),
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
// //                     onViewDetails: () {},
// //                   );
// //                 }),
// //               ),
// //               // const Spacer(),
// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: isAllChecked
// //                         ? () {
// //                             widget.onNext({
// //                               "payment_status": "completed",
// //                               "payment_amount": "19900",
// //                             });
// //                           }
// //                         : null,
// //                     // onPressed: isAllChecked
// //                     //     ? () {
// //                     //         widget.onNext();
// //                     //         // NextScreen.iOS(context, TopicSelectionScreen());
// //                     //       }
// //                     //     : null,
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor:
// //                           isAllChecked ? Colors.black : Colors.grey[400],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     child: const Text(
// //                       "19,900원 결제",
// //                       style: TextStyle(fontSize: 18, color: Colors.white),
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
