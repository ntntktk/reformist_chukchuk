// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/pricing.dart';
// import 'package:lms_app/_chukchuk/widget/select/TimeSelectionTile.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_controller.dart';
// import 'package:lms_app/_chukchuk/widget/select/TimeSelectionTile.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/pricing_model.dart';

// /// **커피챗 예약 화면**
// class TimeSelectionScreen extends ConsumerStatefulWidget {
//   final void Function(Map<String, dynamic>) onNext;
//   const TimeSelectionScreen({super.key, required this.onNext});

//   @override
//   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// }

// class _TimeSelectionScreenState extends ConsumerState<TimeSelectionScreen> {
//   PricingModel? selectedPricing;

//   @override
//   Widget build(BuildContext context) {
//     final pricingState = ref.watch(pricingControllerProvider);

//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//             const Text(
//               "커피챗 시간을 선택해주세요",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             /// **📌 가격 데이터 로딩 처리**
//             pricingState.when(
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (err, stack) =>
//                   Center(child: Text("❌ 가격 정보를 불러올 수 없습니다.")),
//               data: (pricingList) {
//                 return Column(
//                   children: pricingList.map((pricing) {
//                     return TimeSelectionTile(
//                       time: "${pricing.duration}분",
//                       price: "${pricing.price.toString()}원",
//                       isSelected: selectedPricing?.duration == pricing.duration,
//                       onTap: () {
//                         setState(() {
//                           selectedPricing = pricing;
//                         });
//                       },
//                     );
//                   }).toList(),
//                 );
//               },
//             ),

//             const Spacer(),

//             /// **📌 다음 버튼 (선택된 시간 데이터 전달)**
//             Padding(
//               padding: const EdgeInsets.only(bottom: 20),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: selectedPricing != null
//                       ? () {
//                           // ✅ 선택한 시간과 가격 데이터를 함께 전달
//                           widget.onNext({
//                             "time": selectedPricing!.duration.toString(),
//                             "price": selectedPricing!.price.toString(),
//                           });
//                         }
//                       : null,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: selectedPricing != null
//                         ? Colors.blueAccent
//                         : Colors.grey[700],
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text(
//                     "다음",
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **커피챗 예약 화면**
// // class TimeSelectionScreen extends ConsumerStatefulWidget {
// //   final void Function(Map<String, String>) onNext;
// //   const TimeSelectionScreen({super.key, required this.onNext});

// //   @override
// //   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// // }

// // class _TimeSelectionScreenState extends ConsumerState<TimeSelectionScreen> {
// //   String? selectedTime;

// //   @override
// //   Widget build(BuildContext context) {
// //     final pricing = ref.watch(pricingControllerProvider);
// //     return Scaffold(
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const SizedBox(height: 20),
// //             const Text(
// //               "커피챗 시간을 선택해주세요",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 20),
// //             TimeSelectionTile(
// //               time: "20분",
// //               isSelected: selectedTime == "20분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "20분";
// //                 });
// //               },
// //             ),
// //             TimeSelectionTile(
// //               time: "30분",
// //               isSelected: selectedTime == "30분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "30분";
// //                 });
// //               },
// //             ),
// //             TimeSelectionTile(
// //               time: "40분",
// //               isSelected: selectedTime == "40분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "40분";
// //                 });
// //               },
// //             ),
// //             const Spacer(),
// //             Padding(
// //               padding: const EdgeInsets.only(bottom: 20),
// //               child: SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   onPressed: selectedTime != null
// //                       ? () {
// //                           // ✅ 선택한 시간 데이터를 함께 전달
// //                           widget.onNext({"time": selectedTime!});
// //                         }
// //                       : null,
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.grey[700],
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(8),
// //                     ),
// //                   ),
// //                   child: const Text(
// //                     "다음",
// //                     style: TextStyle(fontSize: 18, color: Colors.white),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class TimeSelectionScreen extends StatefulWidget {
// //   final void Function(dynamic) onNext;
// //   const TimeSelectionScreen({super.key, required this.onNext});

// //   @override
// //   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// // }

// // class _TimeSelectionScreenState extends State<TimeSelectionScreen> {
// //   String? selectedTime;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // appBar: AppBar(
// //       //   title: const Text("커피챗 예약"),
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
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const SizedBox(height: 20),
// //             const Text(
// //               "커피챗 시간을 선택해주세요",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 20),
// //             TimeSelectionTile(
// //               time: "20분",
// //               isSelected: selectedTime == "20분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "20분";
// //                 });
// //               },
// //             ),
// //             TimeSelectionTile(
// //               time: "30분",
// //               isSelected: selectedTime == "30분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "30분";
// //                 });
// //               },
// //             ),
// //             TimeSelectionTile(
// //               time: "40분",
// //               isSelected: selectedTime == "40분",
// //               onTap: () {
// //                 setState(() {
// //                   selectedTime = "40분";
// //                 });
// //               },
// //             ),
// //             const Spacer(),
// //             Padding(
// //               padding: const EdgeInsets.only(bottom: 20),
// //               child: SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   onPressed: selectedTime != null
// //                       ? () {
// //                           // ✅ 다음 화면으로 이동
// //                           widget.onNext();
// //                           // NextScreen.iOS(context, DateSelectionScreen());
// //                         }
// //                       : null,
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.grey[700],
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(8),
// //                     ),
// //                   ),
// //                   child: const Text(
// //                     "다음",
// //                     style: TextStyle(fontSize: 18, color: Colors.white),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
