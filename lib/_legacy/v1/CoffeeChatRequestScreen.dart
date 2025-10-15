// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/select/TimeSelectionScreen.dart';
// import 'package:lms_app/_chukchuk/page/select/DateSelectionScreen.dart';
// import 'package:lms_app/_chukchuk/page/payment/PaymentScreen.dart';
// import 'package:lms_app/_chukchuk/page/survey/TopicSelectionScreen.dart';
// import 'package:lms_app/_chukchuk/page/survey/PreQuestionScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/request/request_controller.dart';

// class CoffeeChatRequestScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   final String userId;
//   const CoffeeChatRequestScreen({
//     super.key,
//     required this.mentorId,
//     required this.userId,
//   });

//   @override
//   _CoffeeChatRequestScreenState createState() =>
//       _CoffeeChatRequestScreenState();
// }

// class _CoffeeChatRequestScreenState
//     extends ConsumerState<CoffeeChatRequestScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;
//   Map<String, dynamic> requestData = {}; // ✅ 선택한 데이터 저장

//   /// ✅ 요청서 데이터 업데이트
//   void _updateRequestData(Map<String, dynamic> data) {
//     requestData.addAll(data); // ✅ 기존 데이터에 추가

//     // void _updateRequestData(Map<String, String> data) {
//     ref.read(requestFormProvider.notifier).updateRequestData(
//           userId: widget.userId,
//           mentorId: widget.mentorId,
//           category: data['category'],
//           details: data['details'],
//           date: data['date'],
//           time: data['time'],
//           price: data['price'],
//         );
//   }

//   /// ✅ 다음 페이지로 이동
//   void _nextPage({Map<String, dynamic>? data}) {
//     // void _nextPage({Map<String, String>? data}) {
//     if (data != null) _updateRequestData(data);

//     if (_currentPage < 4) {
//       _pageController.animateToPage(
//         _currentPage + 1,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       setState(() {
//         _currentPage++;
//       });
//     }
//   }

//   /// ✅ 다음 페이지로 이동
//   // void _nextPage() {
//   //   if (_currentPage < 4) {
//   //     _pageController.animateToPage(
//   //       _currentPage + 1,
//   //       duration: const Duration(milliseconds: 300),
//   //       curve: Curves.easeInOut,
//   //     );
//   //     setState(() {
//   //       _currentPage++;
//   //     });
//   //   }
//   // }

//   /// ✅ 이전 페이지로 이동
//   void _prevPage() {
//     if (_currentPage > 0) {
//       _pageController.animateToPage(
//         _currentPage - 1,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       setState(() {
//         _currentPage--;
//       });
//     }
//   }

//   // void _prevPage() {
//   //   if (_currentPage > 0) {
//   //     _pageController.animateToPage(
//   //       _currentPage - 1,
//   //       duration: const Duration(milliseconds: 300),
//   //       curve: Curves.easeInOut,
//   //     );
//   //     setState(() {
//   //       _currentPage--;
//   //     });
//   //   }
//   // }
//   /// ✅ 요청서 전송
//   Future<void> _submitRequest() async {
//     final requestData = ref.read(requestFormProvider);
//     final success = await ref.read(requestsServiceProvider).createRequest(
//           userId: requestData.userId!,
//           mentorId: requestData.mentorId!,
//           category: requestData.category ?? '',
//           details: requestData.details ?? '',
//         );

//     if (success) {
//       Navigator.pop(context);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("요청서 전송에 실패했습니다.")),
//       );
//     }
//   }

//   // /// ✅ 요청서 전송
//   // Future<void> _submitRequest() async {
//   //   final requestData = ref.read(requestFormProvider);
//   //   final success = await ref.read(requestsServiceProvider).createRequest(
//   //         userId: requestData.userId!,
//   //         mentorId: requestData.mentorId!,
//   //         category: requestData.category ?? '',
//   //         details: requestData.details ?? '',
//   //       );

//   //   if (success) {
//   //     Navigator.pop(context);
//   //   } else {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("요청서 전송에 실패했습니다.")),
//   //     );
//   //   }
//   // }

//   /// ✅ 요청서 전송 다이얼로그
//   /// ✅ 요청서 전송 다이얼로그
//   void _showSubmitDialog({Map<String, String>? data}) {
//     if (data != null) _updateRequestData(data); // ✅ 데이터 반영

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("요청서 제출"),
//           content: const Text("멘토에게 요청서를 전송하시겠습니까?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("취소"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 _submitRequest();
//               },
//               child: const Text("전송"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // void _showSubmitDialog({Map<String, String>? data}) {
//   //   showDialog(
//   //     context: context,
//   //     builder: (BuildContext context) {
//   //       return AlertDialog(
//   //         title: const Text("요청서 제출"),
//   //         content: const Text("멘토에게 요청서를 전송하시겠습니까?"),
//   //         actions: [
//   //           TextButton(
//   //             onPressed: () => Navigator.pop(context),
//   //             child: const Text("취소"),
//   //           ),
//   //           ElevatedButton(
//   //             onPressed: () {
//   //               Navigator.pop(context);
//   //               _submitRequest();
//   //             },
//   //             child: const Text("전송"),
//   //           ),
//   //         ],
//   //       );
//   //     },
//   //   );
//   // }

//   @override
//   Widget build(BuildContext context) {
//     final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("커피챗 요청"),
//         backgroundColor: Colors.grey[200],
//         elevation: 0,
//         leading: _currentPage > 0
//             ? IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: _prevPage,
//               )
//             : null,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.close),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//       body: PageView(
//         controller: _pageController,
//         physics: const NeverScrollableScrollPhysics(), // 스와이프 막기 (버튼으로만 이동)
//         children: [
//           TimeSelectionScreen(
//             onNext: (data) => _nextPage(data: data),
//             //  _nextPage,
//           ),
//           DateSelectionScreen(
//             onNext: (data) => _nextPage(data: data),
//             // _nextPage,
//           ),
//           PaymentScreen(
//             mentor: mentor,
//             date: requestData['date'] ?? '날짜 선택 없음', // ✅ 날짜 전달
//             time: requestData['time'] ?? '시간 선택 없음', // ✅ 시간 전달
//             price: requestData['price'] ?? '가격 없음', // ✅ 가격 전달
//             onNext: (data) => _nextPage(data: data),
//             // _nextPage,
//           ),
//           TopicSelectionScreen(
//             onNext: (data) => _nextPage(data: data),
//             // _nextPage,
//           ),
//           PreQuestionScreen(
//             onNext: (data) {
//               _showSubmitDialog(data: data);
//             },
//             // () {
//             //   // ✅ 마지막 단계 -> 완료 후 메인 페이지로 이동
//             //   Navigator.pop(context);
//             // },
//           ),
//         ],
//       ),
//     );
//   }
// }
