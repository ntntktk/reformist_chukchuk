// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorAgreementStep.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorAvailabilityStep.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorBasicInfoStep.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorExpertiseStep.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorMentoringStyleStep.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorProgressBar.dart';
// import 'package:logger/logger.dart';

// class MentorRegistrationScreen extends ConsumerStatefulWidget {
//   const MentorRegistrationScreen({super.key});

//   @override
//   _MentorRegistrationScreenState createState() =>
//       _MentorRegistrationScreenState();
// }

// class _MentorRegistrationScreenState
//     extends ConsumerState<MentorRegistrationScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   bool _isSubmitting = false;

//   Map<String, dynamic> mentorData = {
//     'user_id': '', // 🔹 실제 로그인한 사용자의 ID를 가져와야 함
//     'company': '',
//     'job_title': '',
//     'experience': 0,
//     'education': '',
//     'skills': [],
//     'mentee_feedback': [],
//     'achievements': [],
//     'selectedStyles': [],
//   };

//   // Map<String, dynamic> mentorData = {
//   //   'name': '',
//   //   'job': '',
//   //   'experience': '',
//   //   'expertise': '',
//   //   'introduction': '',
//   //   'selectedStyles': [],
//   // };

//   void _updateMentorData(Map<String, dynamic> updatedData) {
//     setState(() {
//       mentorData.addAll(updatedData);
//     });
//     Logger().i('mentorData: $mentorData');
//   }

//   void _nextPage() {
//     if (_currentPage < 4) {
//       _pageController.nextPage(
//           duration: const Duration(milliseconds: 300), curve: Curves.ease);
//     }
//   }

//   void _previousPage() {
//     if (_currentPage > 0) {
//       _pageController.previousPage(
//           duration: const Duration(milliseconds: 300), curve: Curves.ease);
//     }
//   }

//   void _onPageChanged(int index) {
//     setState(() {
//       _currentPage = index;
//     });
//   }

//   Future<void> _submitMentorRegistration() async {
//     setState(() {
//       _isSubmitting = true;
//     });

//     final mentorController = ref.read(mentorControllerProvider.notifier);
//     await mentorController.registerMentor(
//       userId: mentorData['user_id'],
//       company: mentorData['company'],
//       jobTitle: mentorData['job_title'],
//       experience: mentorData['experience'],
//       education: mentorData['education'],
//       awards: mentorData['awards'],
//       activities: mentorData['activities'],
//       benefits: mentorData['benefits'],
//     );

//     setState(() {
//       _isSubmitting = false;
//     });

//     _showDialog("멘토 등록 성공", "멘토 등록이 완료되었습니다!", true);
//   }

//   void _showDialog(String title, String content, bool success) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(title),
//         content: Text(content),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("확인"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("멘토 등록"),
//         leading: _currentPage > 0
//             ? IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: _previousPage,
//               )
//             : null,
//       ),
//       body: Column(
//         children: [
//           MentorProgressBar(currentStep: _currentPage + 1, totalSteps: 5),
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               onPageChanged: _onPageChanged,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 MentorBasicInfoStep(
//                     onNext: _nextPage, onChanged: _updateMentorData),
//                 MentorExpertiseStep(
//                     onNext: _nextPage, onChanged: _updateMentorData),
//                 MentorMentoringStyleStep(
//                     onNext: _nextPage, onChanged: _updateMentorData),
//                 MentorAvailabilityStep(
//                   onNext: _nextPage,
//                   onAvailabilityChanged: (availability) {
//                     _updateMentorData({'availability': availability});
//                   },
//                 ), // ✅ 멘토링 가능 일정 섹션 추가
//                 MentorAgreementStep(onSubmit: () {
//                   _isSubmitting ? null : _submitMentorRegistration();
//                 }),
//                 // MentorAgreementStep(onSubmit: () {
//                 //   Logger().i("📝 멘토 데이터 제출: $mentorData");
//                 //   // TODO: Supabase 저장 로직 추가
//                 // }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // class MentorRegistrationScreen extends StatefulWidget {
// //   const MentorRegistrationScreen({super.key});

// //   @override
// //   _MentorRegistrationScreenState createState() =>
// //       _MentorRegistrationScreenState();
// // }

// // class _MentorRegistrationScreenState extends State<MentorRegistrationScreen> {
// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;
// //   bool isAllChecked = false;
// //   final List<bool> agreements = [false, false, false];

// //   // 입력 필드 저장
// //   String name = '';
// //   String job = '';
// //   String experience = '';
// //   String expertise = '';
// //   String introduction = '';

// //   List<String> selectedStyles = [];

// //   void _updateMentoringStyles(List<String> styles) {
// //     setState(() {
// //       selectedStyles = styles;
// //     });
// //     // widget.onMentoringStyleChanged(styles);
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

// //   void _nextPage() {
// //     if (_currentPage < 4) {
// //       // if (_currentPage < 2) {
// //       _pageController.nextPage(
// //           duration: const Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _previousPage() {
// //     if (_currentPage > 0) {
// //       _pageController.previousPage(
// //           duration: const Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _onPageChanged(int index) {
// //     setState(() {
// //       _currentPage = index;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("멘토 등록"),
// //         leading: _currentPage > 0
// //             ? IconButton(
// //                 icon: const Icon(Icons.arrow_back),
// //                 onPressed: _previousPage,
// //               )
// //             : null,
// //       ),
// //       body: Column(
// //         children: [
// //           ProgressIndicatorBar(
// //             currentStep: _currentPage + 1,
// //             totalSteps: 5,
// //             // totalSteps: 3,
// //           ),
// //           Expanded(
// //             child: PageView(
// //               controller: _pageController,
// //               onPageChanged: _onPageChanged,
// //               physics:
// //                   const NeverScrollableScrollPhysics(), // 버튼으로만 이동 가능하도록 설정
// //               children: [
// //                 _buildBasicInfoForm(),
// //                 _buildExpertiseForm(),
// //                 _buildMentoringStyleForm(),
// //                 _buildAgreementSection(),
// //                 _buildAgreementScreen(),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Map<String, dynamic> mentorData = {
// //     'name': '',
// //     'job': '',
// //     'experience': '',
// //     'careers': [],
// //   };
// //   void _updateMentorData(Map<String, dynamic> updatedData) {
// //     setState(() {
// //       mentorData = updatedData;
// //     });
// //     Logger().i('mentorData: $mentorData');
// //   }

// //   /// **🔹 Step 1: 기본 정보 입력**
// //   /// **🔹 Step 1: 기본 정보 입력**
// //   Widget _buildBasicInfoForm() {
// //     bool isNextEnabled = mentorData['name'].isNotEmpty &&
// //         mentorData['job'].isNotEmpty &&
// //         mentorData['experience'].isNotEmpty;

// //     Logger().i('isNextEnabled: ${mentorData['name'].isNotEmpty}');

// //     return Scaffold(
// //       /// ✅ 다음 버튼 (기본 정보 입력 완료 시 활성화)
// //       bottomNavigationBar: ElevatedButton(
// //         onPressed: isNextEnabled ? _nextPage : null,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: isNextEnabled ? Colors.black : Colors.grey,
// //           minimumSize: const Size(double.infinity, 48),
// //         ),
// //         child: const Text("다음", style: TextStyle(color: Colors.white)),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // const Text(
// //               //   "기본 정보 입력",
// //               //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               // ),
// //               // const SizedBox(height: 10),

// //               /// 📝 기본 정보 입력 + 경력 관리 포함
// //               MentorBasicInfoForm(
// //                 onChanged: _updateMentorData,
// //               ),

// //               // const Spacer(),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   /// **🔹 Step 2: 전문 분야 및 소개 입력**
// //   Widget _buildExpertiseForm() {
// //     List<String> selectedMentoringStyles = [];

// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("전문 분야 및 소개",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           MentorExpertiseForm(
// //             onChanged: (String field, String value) {
// //               setState(() {
// //                 if (field == 'expertise') expertise = value;
// //                 if (field == 'introduction') introduction = value;
// //                 if (field == 'portfolio') mentorData['portfolio'] = value;
// //                 if (field == 'social') mentorData['social'] = value;
// //               });
// //             },
// //             onMentoringStyleChanged: (styles) {
// //               setState(() {
// //                 selectedMentoringStyles = styles;
// //               });
// //             },
// //           ),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: (expertise.isNotEmpty && introduction.isNotEmpty)
// //                 ? _nextPage
// //                 : null,
// //             style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.black,
// //                 minimumSize: const Size(double.infinity, 48)),
// //             child: const Text("다음", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildAgreementSection() {
// //     bool isAgreementComplete = false;

// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           MentorAgreementSection(
// //             onAgreementChanged: (isComplete) {
// //               setState(() {
// //                 isAgreementComplete = isComplete;
// //               });
// //             },
// //           ),
// //           const Spacer(),
// //           SubmitButton(
// //             isEnabled: isAgreementComplete,
// //             onPressed: isAgreementComplete ? () {} : null,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 Step 3: 약관 동의 & 제출**
// //   Widget _buildAgreementScreen() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("약관 동의",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           AgreementCheckboxList(
// //             isAllChecked: isAllChecked,
// //             agreements: agreements,
// //             onToggleAll: _toggleAll,
// //             onToggleSingle: _toggleSingle,
// //           ),
// //           const Spacer(),
// //           SubmitButton(
// //             isEnabled: isAllChecked,
// //             onPressed: isAllChecked ? () {} : null,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildMentoringStyleForm() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // const SizedBox(height: 16),
// //           // const Divider(),
// //           // const SizedBox(height: 16),

// //           // // 🎯 멘토링 스타일 선택
// //           // const Text(
// //           //   "멘토링 스타일 설정",
// //           //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //           // ),
// //           // const SizedBox(height: 8),
// //           const Text("멘토링 스타일",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           MentoringStyleSelection(
// //             selectedStyles: selectedStyles,
// //             onSelectionChanged: _updateMentoringStyles,
// //           ),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: (expertise.isNotEmpty && introduction.isNotEmpty)
// //                 ? _nextPage
// //                 : null,
// //             style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.black,
// //                 minimumSize: const Size(double.infinity, 48)),
// //             child: const Text("다음", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class MentorRegistrationScreen extends StatefulWidget {
// //   const MentorRegistrationScreen({super.key});

// //   @override
// //   _MentorRegistrationScreenState createState() =>
// //       _MentorRegistrationScreenState();
// // }

// // class _MentorRegistrationScreenState extends State<MentorRegistrationScreen> {
// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;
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

// //   void _nextPage() {
// //     if (_currentPage < 2) {
// //       _pageController.nextPage(
// //           duration: const Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _previousPage() {
// //     if (_currentPage > 0) {
// //       _pageController.previousPage(
// //           duration: const Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _onPageChanged(int index) {
// //     setState(() {
// //       _currentPage = index;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("멘토 등록"),
// //         leading: _currentPage > 0
// //             ? IconButton(
// //                 icon: const Icon(Icons.arrow_back),
// //                 onPressed: _previousPage,
// //               )
// //             : null,
// //       ),
// //       body: Column(
// //         children: [
// //           // 🔹 진행 상태 표시 바
// //           ProgressIndicatorBar(currentStep: _currentPage + 1, totalSteps: 3),

// //           Expanded(
// //             child: PageView(
// //               controller: _pageController,
// //               onPageChanged: _onPageChanged,
// //               physics:
// //                   const NeverScrollableScrollPhysics(), // 버튼으로만 이동 가능하도록 설정
// //               children: [
// //                 _buildMentorInfoForm(),
// //                 _buildAgreementScreen(),
// //                 _buildConfirmationScreen(),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 Step 1: 멘토 프로필 입력**
// //   Widget _buildMentorInfoForm() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("멘토 프로필 작성",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           const MentorRegistrationForm(),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: _nextPage,
// //             style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.black,
// //                 minimumSize: const Size(double.infinity, 48)),
// //             child: const Text("다음", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 Step 2: 약관 동의**
// //   Widget _buildAgreementScreen() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("약관 동의",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           AgreementCheckboxList(
// //             isAllChecked: isAllChecked,
// //             agreements: agreements,
// //             onToggleAll: _toggleAll,
// //             onToggleSingle: _toggleSingle,
// //           ),
// //           const Spacer(),
// //           ElevatedButton(
// //             onPressed: isAllChecked ? _nextPage : null,
// //             style: ElevatedButton.styleFrom(
// //                 backgroundColor: isAllChecked ? Colors.black : Colors.grey,
// //                 minimumSize: const Size(double.infinity, 48)),
// //             child: const Text("다음", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 Step 3: 등록 완료 및 제출**
// //   Widget _buildConfirmationScreen() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("멘토 등록 완료",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           const Text("멘토로서 활동을 시작할 준비가 되셨나요?"),
// //           const Spacer(),
// //           SubmitButton(
// //             isEnabled: true,
// //             onPressed: () {
// //               // 제출 로직
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class MentorRegistrationScreen extends StatefulWidget {
// //   const MentorRegistrationScreen({super.key});

// //   @override
// //   _MentorRegistrationScreenState createState() =>
// //       _MentorRegistrationScreenState();
// // }

// // class _MentorRegistrationScreenState extends State<MentorRegistrationScreen> {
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
// //       appBar: AppBar(title: const Text("멘토 등록")),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text("멘토 프로필 작성",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //             const SizedBox(height: 10),

// //             // 🔹 멘토 프로필 입력 폼
// //             const MentorRegistrationForm(),

// //             const SizedBox(height: 20),

// //             // 🔹 약관 동의
// //             AgreementCheckboxList(
// //               isAllChecked: isAllChecked,
// //               agreements: agreements,
// //               onToggleAll: _toggleAll,
// //               onToggleSingle: _toggleSingle,
// //             ),

// //             const SizedBox(height: 24),

// //             // 🔹 제출 버튼
// //             SubmitButton(
// //               isEnabled: isAllChecked,
// //               onPressed: isAllChecked ? () {} : null,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

//   // Widget _buildBasicInfoForm() {
//   //   return Padding(
//   //     padding: const EdgeInsets.all(16),
//   //     child: Column(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         const Text("기본 정보 입력",
//   //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//   //         const SizedBox(height: 10),
//   //         MentorBasicInfoForm(
//   //           onChanged: (mentorData) {
//   //             print("현재 입력된 멘토 정보: $mentorData");
//   //           },
//   //           // onChanged: (String field, String value) {
//   //           //   setState(() {
//   //           //     if (field == 'name') name = value;
//   //           //     if (field == 'job') job = value;
//   //           //     if (field == 'experience') experience = value;
//   //           //   });
//   //           //   Logger().i('name: $name, job: $job, experience: $experience');
//   //           // },
//   //         ),
//   //         const Spacer(),
//   //         ElevatedButton(
//   //           onPressed:
//   //               (name.isNotEmpty && job.isNotEmpty && experience.isNotEmpty)
//   //                   ? _nextPage
//   //                   : null,
//   //           style: ElevatedButton.styleFrom(
//   //               backgroundColor: Colors.black,
//   //               minimumSize: const Size(double.infinity, 48)),
//   //           child: const Text("다음", style: TextStyle(color: Colors.white)),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }

//   // Widget _buildExpertiseForm() {
//   //   return Padding(
//   //     padding: const EdgeInsets.all(16),
//   //     child: Column(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         const Text("전문 분야 및 소개",
//   //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//   //         const SizedBox(height: 10),
//   //         MentorExpertiseForm(
//   //           onChanged: (String field, String value) {
//   //             setState(() {
//   //               if (field == 'expertise') expertise = value;
//   //               if (field == 'introduction') introduction = value;
//   //             });
//   //           },
//   //         ),
//   //         const Spacer(),
//   //         ElevatedButton(
//   //           onPressed: (expertise.isNotEmpty && introduction.isNotEmpty)
//   //               ? _nextPage
//   //               : null,
//   //           style: ElevatedButton.styleFrom(
//   //               backgroundColor: Colors.black,
//   //               minimumSize: const Size(double.infinity, 48)),
//   //           child: const Text("다음", style: TextStyle(color: Colors.white)),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
