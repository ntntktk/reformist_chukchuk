// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/page/request/CoffeeChatRequestScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/pricing.dart';
// import 'package:lms_app/_chukchuk/widget/select/TimeSelectionTile.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:lms_app/utils/next_screen.dart';

// /// **커피챗 시간 선택 화면**
// class TimeSelectionScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   final String userId;
//   // final void Function(Map<String, dynamic>) onNext;
//   const TimeSelectionScreen({
//     super.key,
//     // required this.onNext,
//     required this.mentorId,
//     required this.userId,
//   });

//   @override
//   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// }

// class _TimeSelectionScreenState extends ConsumerState<TimeSelectionScreen> {
//   PricingModel? selectedPricing;

//   @override
//   Widget build(BuildContext context) {
//     final pricingState = ref.watch(pricingControllerProvider);
//     final themeRef = ref.watch(themeProvider);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// **🔹 제목 및 설명**
//             Text("커피챗 시간을 선택해주세요", style: pretendardTextTheme.headlineMedium
//                 // TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//             SizedBox(height: 4.h),
//             Text(
//               "상품마다 가능한 사전 질문 개수가 제한됩니다.",
//               style: pretendardTextTheme.labelMedium
//                   ?.copyWith(color: themeRef.gray500),
//               // TextStyle(fontSize: 14, color: Colors.grey),
//             ),
//             const SizedBox(height: 20),

//             /// **📌 가격 데이터 로딩 처리**
//             pricingState.when(
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (err, stack) =>
//                   const Center(child: Text("❌ 가격 정보를 불러올 수 없습니다.")),
//               data: (pricingList) {
//                 return Column(
//                   children: pricingList.map((pricing) {
//                     bool isSelected =
//                         selectedPricing?.duration == pricing.duration;
//                     return GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           selectedPricing = pricing;
//                         });
//                       },
//                       child: Container(
//                         width: double.infinity,
//                         margin: EdgeInsets.only(
//                           bottom: 16.h,
//                         ),
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 16, horizontal: 20),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[200],
//                           borderRadius: BorderRadius.circular(8),
//                           border: isSelected
//                               ? Border.all(
//                                   color: themeRef.primaryColor,
//                                   //  Colors.blue,
//                                   width: 2,
//                                 )
//                               : Border.all(color: Colors.transparent),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Text(
//                               "${pricing.duration}분",
//                               style: pretendardTextTheme.headlineMedium,
//                               // TextStyle(
//                               //   fontSize: 16,
//                               //   fontWeight: isSelected
//                               //       ? FontWeight.bold
//                               //       : FontWeight.normal,
//                               //   color: Colors.black,
//                               // ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               "사전질문 ${pricing.allowedQuestions}개 가능",
//                               style: const TextStyle(
//                                   fontSize: 14, color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 );
//               },
//             ),

//             const Spacer(),

//             /// **📌 "다음" 버튼 (선택된 시간 데이터 전달)**
//             Padding(
//               padding: const EdgeInsets.only(bottom: 20),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: selectedPricing != null
//                       ? () {
//                           NextScreen.iOS(
//                               context,
//                               CoffeeChatRequestScreen(
//                                 mentorId: widget.mentorId,
//                                 userId: widget.userId,
//                                 selectedPricing: selectedPricing,
//                               ));
//                           // widget.onNext({
//                           //   "time": selectedPricing!.duration.toString(),
//                           //   "price": selectedPricing!.price.toString(),
//                           // });
//                         }
//                       : null,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: selectedPricing != null
//                         ? themeRef.primaryColor
//                         //  Colors.blueAccent
//                         : Colors.grey[400],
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

// // class TimeSelectionScreen extends ConsumerStatefulWidget {
// //   final void Function(Map<String, dynamic>) onNext;
// //   const TimeSelectionScreen({super.key, required this.onNext});

// //   @override
// //   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// // }

// // class _TimeSelectionScreenState extends ConsumerState<TimeSelectionScreen> {
// //   PricingModel? selectedPricing;

// //   @override
// //   Widget build(BuildContext context) {
// //     final pricingState = ref.watch(pricingControllerProvider);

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

// //             /// **📌 가격 데이터 로딩 처리**
// //             pricingState.when(
// //               loading: () => const Center(child: CircularProgressIndicator()),
// //               error: (err, stack) =>
// //                   Center(child: Text("❌ 가격 정보를 불러올 수 없습니다.")),
// //               data: (pricingList) {
// //                 return Column(
// //                   children: pricingList.map((pricing) {
// //                     return TimeSelectionTile(
// //                       time: "${pricing.duration}분",
// //                       price: "${pricing.price.toString()}원",
// //                       isSelected: selectedPricing?.duration == pricing.duration,
// //                       onTap: () {
// //                         setState(() {
// //                           selectedPricing = pricing;
// //                         });
// //                       },
// //                     );
// //                   }).toList(),
// //                 );
// //               },
// //             ),

// //             const Spacer(),

// //             /// **📌 다음 버튼 (선택된 시간 데이터 전달)**
// //             Padding(
// //               padding: const EdgeInsets.only(bottom: 20),
// //               child: SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   onPressed: selectedPricing != null
// //                       ? () {
// //                           // ✅ 선택한 시간과 가격 데이터를 함께 전달
// //                           widget.onNext({
// //                             "time": selectedPricing!.duration.toString(),
// //                             "price": selectedPricing!.price.toString(),
// //                           });
// //                         }
// //                       : null,
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: selectedPricing != null
// //                         ? Colors.blueAccent
// //                         : Colors.grey[700],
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
