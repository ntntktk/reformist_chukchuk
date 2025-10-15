// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/login/OnboardingExperienceScreen.dart';
// import 'package:lms_app/_chukchuk/page/login/PurposeSelectionScreen.dart';
// import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
// import 'package:lms_app/utils/next_screen.dart';

// class OnboardingPageView extends StatefulWidget {
//   const OnboardingPageView({super.key});

//   @override
//   State<OnboardingPageView> createState() => _OnboardingPageViewState();
// }

// class _OnboardingPageViewState extends State<OnboardingPageView> {
//   final PageController _controller = PageController();
//   int _currentPage = 0;

//   void _nextPage() {
//     if (_currentPage < 2) {
//       // if (_currentPage < 3) {
//       setState(() => _currentPage++);
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     } else {
//       // 마지막 페이지 이후 동작 (예: 홈 이동)
//       NextScreen.iOS(context, CCNavigationScreen());
//     }
//   }

//   void _previousPage() {
//     if (_currentPage > 0) {
//       setState(() => _currentPage--);
//       _controller.previousPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: BackButton(
//           onPressed: _previousPage,
//           style: TextButton.styleFrom(
//             iconSize: 20,
//           ),
//         ),
//         // title: const Text("온보딩"),
//         centerTitle: true,
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(
//             bottom: Radius.circular(16),
//           ),
//           side: BorderSide(
//             color: Color(0xFFD0D3D9),
//             width: 0.5,
//           ),
//         ),
//       ),
//       body: PageView(
//         controller: _controller,
//         physics: const NeverScrollableScrollPhysics(),
//         children: [
//           // NicknameInputScreen(onNext: _nextPage),
//           // ProfileImageScreen(onNext: _nextPage),
//           PurposeSelectionScreen(onNext: _nextPage),
//           OnboardingExperienceScreen(onNext: _nextPage),
//         ],
//       ),
//     );
//   }
// }

// // class OnboardingPageView extends StatefulWidget {
// //   const OnboardingPageView({super.key});

// //   @override
// //   State<OnboardingPageView> createState() => _OnboardingPageViewState();
// // }

// // class _OnboardingPageViewState extends State<OnboardingPageView> {
// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;

// //   // 선택 상태 저장용
// //   int? selectedPurpose;
// //   int? selectedExperience;

// //   final List<String> purposes = [
// //     '취업',
// //     '이직',
// //     '면접',
// //     '회사생활',
// //     '커리어패스 & 진로',
// //   ];

// //   final List<String> experiences = [
// //     '아직 없어요',
// //     '있어요',
// //   ];

// //   void _goToNextPage() {
// //     if (_currentPage < 2) {
// //       setState(() {
// //         _currentPage++;
// //       });
// //       _pageController.animateToPage(
// //         _currentPage,
// //         duration: const Duration(milliseconds: 300),
// //         curve: Curves.easeInOut,
// //       );
// //     }
// //   }

// //   Widget _buildPurposePage() {
// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text.rich(
// //             TextSpan(
// //               text: '반가워요, ',
// //               children: [
// //                 TextSpan(
// //                   text: '닉네임',
// //                   style: TextStyle(color: Color(0xFF1D4EF0)),
// //                 ),
// //                 TextSpan(text: ' 님'),
// //               ],
// //             ),
// //             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //           ),
// //           const SizedBox(height: 16),
// //           const Text(
// //             '어떤 이유로 척척을 이용하시나요?',
// //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
// //           ),
// //           const SizedBox(height: 24),
// //           ...List.generate(purposes.length, (index) {
// //             final isSelected = selectedPurpose == index;
// //             return Padding(
// //               padding: const EdgeInsets.only(bottom: 12),
// //               child: GestureDetector(
// //                 onTap: () => setState(() => selectedPurpose = index),
// //                 child: Container(
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //                   decoration: BoxDecoration(
// //                     color: isSelected
// //                         ? const Color(0xF0F7F9FF)
// //                         : const Color(0xFFF8FAFC),
// //                     borderRadius: BorderRadius.circular(12),
// //                     border: Border.all(
// //                       color: isSelected
// //                           ? const Color(0xFF1D4EF0)
// //                           : Colors.transparent,
// //                       width: 1.5,
// //                     ),
// //                   ),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text(
// //                         purposes[index],
// //                         style: TextStyle(
// //                           color: isSelected
// //                               ? const Color(0xFF1D4EF0)
// //                               : Colors.black87,
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.w500,
// //                         ),
// //                       ),
// //                       Icon(
// //                         Icons.check_circle,
// //                         color: isSelected
// //                             ? const Color(0xFF1D4EF0)
// //                             : Colors.grey[300],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             );
// //           }),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: selectedPurpose != null ? _goToNextPage : null,
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: const Color(0xFF1D4EF0),
// //               foregroundColor: Colors.white,
// //               minimumSize: const Size.fromHeight(56),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //             ),
// //             child: const Text('계속하기'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildExperiencePage() {
// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text(
// //             '관련 경력이 있으신가요?',
// //             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //           ),
// //           const SizedBox(height: 8),
// //           const Text('복수선택 가능', style: TextStyle(color: Colors.grey)),
// //           const SizedBox(height: 24),
// //           ...List.generate(experiences.length, (index) {
// //             final isSelected = selectedExperience == index;
// //             return Padding(
// //               padding: const EdgeInsets.only(bottom: 12),
// //               child: GestureDetector(
// //                 onTap: () => setState(() => selectedExperience = index),
// //                 child: Container(
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //                   decoration: BoxDecoration(
// //                     color: isSelected
// //                         ? const Color(0xF0F7F9FF)
// //                         : const Color(0xFFF8FAFC),
// //                     borderRadius: BorderRadius.circular(12),
// //                     border: Border.all(
// //                       color: isSelected
// //                           ? const Color(0xFF1D4EF0)
// //                           : Colors.transparent,
// //                       width: 1.5,
// //                     ),
// //                   ),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text(
// //                         experiences[index],
// //                         style: TextStyle(
// //                           color: isSelected
// //                               ? const Color(0xFF1D4EF0)
// //                               : Colors.black87,
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.w500,
// //                         ),
// //                       ),
// //                       Icon(
// //                         Icons.check_circle,
// //                         color: isSelected
// //                             ? const Color(0xFF1D4EF0)
// //                             : Colors.grey[300],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             );
// //           }),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: selectedExperience != null ? () {} : null,
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: const Color(0xFF1D4EF0),
// //               foregroundColor: Colors.white,
// //               minimumSize: const Size.fromHeight(56),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //             ),
// //             child: const Text('계속하기'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         leading: BackButton(
// //             style: TextButton.styleFrom(
// //           iconSize: 20,
// //           // 24,
// //           // foregroundColor: const Color(0xFF1D4EF0),
// //         )),
// //         // title: const Text('온보딩'),
// //         centerTitle: true,
// //         // backgroundColor: const Color(0xFF1D4EF0),
// //         shape: const RoundedRectangleBorder(
// //           borderRadius: BorderRadius.vertical(
// //             bottom: Radius.circular(16),
// //           ),
// //           side: BorderSide(
// //             color: Color(0xFFD0D3D9),
// //             width: 0.5,
// //           ),
// //         ),
// //       ),
// //       body: PageView(
// //         controller: _pageController,
// //         physics: const NeverScrollableScrollPhysics(),
// //         children: [
// //           _buildPurposePage(),
// //           _buildExperiencePage(),
// //         ],
// //       ),
// //     );
// //   }
// // }
// // class OnboardingPageView extends StatefulWidget {
// //   const OnboardingPageView({super.key});

// //   @override
// //   State<OnboardingPageView> createState() => _OnboardingPageViewState();
// // }

// // class _OnboardingPageViewState extends State<OnboardingPageView> {
// //   final PageController _controller = PageController();
// //   int _currentPage = 0;

// //   void _nextPage() {
// //     if (_currentPage < 2) {
// //       _controller.nextPage(
// //           duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: PageView(
// //         controller: _controller,
// //         onPageChanged: (index) {
// //           setState(() {
// //             _currentPage = index;
// //           });
// //         },
// //         children: [
// //           _buildPurposeSelectionPage(),
// //           _buildExperiencePage(),
// //           _buildDetailExperiencePage(),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildPurposeSelectionPage() {
// //     final List<String> purposes = ["취업", "이직", "면접", "회사생활", "커리어패스 & 진로"];
// //     int? selectedIndex = 0;

// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const SizedBox(height: 60),
// //           const Text.rich(
// //             TextSpan(
// //               text: "반가워요, ",
// //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //               children: [
// //                 TextSpan(
// //                     text: "닉네임",
// //                     style: TextStyle(
// //                         color: Color(0xFF1D4EF0), fontWeight: FontWeight.bold)),
// //                 TextSpan(text: " 님"),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           const Text("어떤 이유로 척척을 이용하시나요?",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
// //           const SizedBox(height: 24),
// //           ...purposes.asMap().entries.map((entry) {
// //             final index = entry.key;
// //             final title = entry.value;
// //             final selected = selectedIndex == index;
// //             return GestureDetector(
// //               onTap: () {
// //                 setState(() {
// //                   selectedIndex = index;
// //                 });
// //                 _nextPage();
// //               },
// //               child: Container(
// //                 margin: const EdgeInsets.only(bottom: 12),
// //                 padding:
// //                     const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// //                 decoration: BoxDecoration(
// //                   color: selected
// //                       ? const Color(0xF0F5F8FF)
// //                       : const Color(0xF7F9FBFF),
// //                   borderRadius: BorderRadius.circular(12),
// //                   border: selected
// //                       ? Border.all(color: const Color(0xFF1D4EF0))
// //                       : null,
// //                 ),
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     Text(title,
// //                         style: TextStyle(
// //                             fontSize: 16,
// //                             color: selected
// //                                 ? const Color(0xFF1D4EF0)
// //                                 : Colors.black)),
// //                     Icon(
// //                       Icons.check_circle,
// //                       color:
// //                           selected ? const Color(0xFF1D4EF0) : Colors.grey[300],
// //                     )
// //                   ],
// //                 ),
// //               ),
// //             );
// //           }),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildExperiencePage() {
// //     bool isNoneSelected = true;
// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const SizedBox(height: 60),
// //           const Text("관련 경력이 있으신가요?",
// //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
// //           const Text("복수선택 가능",
// //               style: TextStyle(color: Colors.grey, fontSize: 14)),
// //           const SizedBox(height: 24),
// //           GestureDetector(
// //             onTap: () {
// //               setState(() {
// //                 isNoneSelected = true;
// //               });
// //               _nextPage();
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// //               decoration: BoxDecoration(
// //                 color: isNoneSelected
// //                     ? const Color(0xF0F5F8FF)
// //                     : const Color(0xF7F9FBFF),
// //                 borderRadius: BorderRadius.circular(12),
// //                 border: Border.all(
// //                   color: isNoneSelected
// //                       ? const Color(0xFF1D4EF0)
// //                       : Colors.transparent,
// //                 ),
// //               ),
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Text("아직 없어요",
// //                       style: TextStyle(
// //                           fontSize: 16,
// //                           color: isNoneSelected
// //                               ? const Color(0xFF1D4EF0)
// //                               : Colors.black)),
// //                   Icon(
// //                     Icons.check_circle,
// //                     color: isNoneSelected
// //                         ? const Color(0xFF1D4EF0)
// //                         : Colors.grey[300],
// //                   )
// //                 ],
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           GestureDetector(
// //             onTap: () {
// //               setState(() {
// //                 isNoneSelected = false;
// //               });
// //               _nextPage();
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// //               decoration: BoxDecoration(
// //                 color: !isNoneSelected
// //                     ? const Color(0xF0F5F8FF)
// //                     : const Color(0xF7F9FBFF),
// //                 borderRadius: BorderRadius.circular(12),
// //                 border: Border.all(
// //                   color: !isNoneSelected
// //                       ? const Color(0xFF1D4EF0)
// //                       : Colors.transparent,
// //                 ),
// //               ),
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: const [
// //                   Text("있어요",
// //                       style: TextStyle(fontSize: 16, color: Color(0xFF1D4EF0))),
// //                   Icon(Icons.check_circle, color: Color(0xFF1D4EF0))
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildDetailExperiencePage() {
// //     return const Center(
// //       child: Text("경력 입력 화면 (커스텀 입력 박스) 구현 예정"),
// //     );
// //   }
// // }
