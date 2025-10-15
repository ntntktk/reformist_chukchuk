// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/mentor/registration/MentorRegistrationScreen.dart';
// import 'package:lms_app/_chukchuk/page/nav/MainNavigationScreen.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorSelectionScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CustomButton.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorListTile.dart';
// import 'package:lms_app/_chukchuk/widget/profile/CustomLinearProgressIndicator.dart';
// import 'package:lms_app/_chukchuk/widget/profile/register/PrimaryButton.dart';
// import 'package:lms_app/_chukchuk/widget/profile/register/TitleText.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:nb_utils/nb_utils.dart';
// import 'package:url_launcher/url_launcher.dart';

// class CommonProfileRegisterScreen extends ConsumerStatefulWidget {
//   const CommonProfileRegisterScreen({super.key});

//   @override
//   _CommonProfileRegisterScreenState createState() =>
//       _CommonProfileRegisterScreenState();
// }

// class _CommonProfileRegisterScreenState
//     extends ConsumerState<CommonProfileRegisterScreen> {
//   final PageController _pageController = PageController();
//   int _currentStep = 0;

//   List<String> selectedReasons = [];
//   List<String> selectedJobs = [];
//   List<String> selectedCompanies = [];

//   void _nextPage() {
//     if (_currentStep < 3) {
//       // if (_currentStep < 2) {
//       _pageController.nextPage(
//           duration: const Duration(milliseconds: 300), curve: Curves.ease);
//     }
//   }

//   void _previousPage() {
//     if (_currentStep > 0) {
//       _pageController.previousPage(
//           duration: const Duration(milliseconds: 300), curve: Curves.ease);
//     }
//   }

//   void _onPageChanged(int index) {
//     setState(() {
//       _currentStep = index;
//     });
//   }

//   /// **📌 유저 프로필 업데이트**
//   Future<void> _updateUserProfile(UserModel user) async {
//     await ref.read(authControllerProvider.notifier).updateProfileDetails(
//           userId: user.id,
//           interestJobs: selectedJobs,
//           interestCompanies: selectedCompanies,
//           networkingPreferences: selectedReasons,
//         );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final user = ref.watch(currentUserProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("프로필 등록")),
//       body: Column(
//         children: [
//           CCLinearProgressIndicator(progress: _currentStep / 4), // 25% 진행
//           // _buildProgressIndicator(),
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               onPageChanged: _onPageChanged,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 _buildReasonSelectionScreen(),
//                 _buildJobSelectionScreen(),
//                 _buildCompanySelectionScreen(user),
//                 _buildMentorRegistrationScreen(user),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 상단 인디케이터**
//   // Widget _buildProgressIndicator() {
//   //   return Padding(
//   //     padding: const EdgeInsets.symmetric(vertical: 10),
//   //     child: Row(
//   //       mainAxisAlignment: MainAxisAlignment.center,
//   //       children: List.generate(
//   //         4,
//   //         (index) => Container(
//   //           margin: const EdgeInsets.symmetric(horizontal: 4),
//   //           width: 8,
//   //           height: 8,
//   //           decoration: BoxDecoration(
//   //             shape: BoxShape.circle,
//   //             color:
//   //                 _currentStep == index ? Colors.grey[800] : Colors.grey[400],
//   //           ),
//   //         ),
//   //       ),
//   //     ),
//   //   );
//   // }

//   /// **📌 1️⃣ 어떤 이유로 첵척을 이용하시나요?**
//   Widget _buildReasonSelectionScreen() {
//     return _buildSelectionScreen(
//       title: "어떤 이유로 척척을 이용하시나요?",
//       options: ["취업", "이직", "면접", "회사생활", "커리어패스 & 진로"],
//       selectedOptions: selectedReasons,
//       onSelected: (value) {
//         setState(() {
//           selectedReasons.contains(value)
//               ? selectedReasons.remove(value)
//               : selectedReasons.add(value);
//         });
//       },
//       onNext: _nextPage,
//     );
//   }

//   /// **📌 2️⃣ 어떤 직무에 관심이 있나요?**
//   Widget _buildJobSelectionScreen() {
//     return _buildSelectionScreen(
//       title: "어떤 직무에 대해 관심이 있나요?",
//       subtitle: "커피챗을 진행하고 싶은 직무를 선택해주세요.",
//       options: ["마케팅", "서비스기획", "디자인", "개발", "데이터", "영업", "전략기획", "인사", "기타"],
//       selectedOptions: selectedJobs,
//       onSelected: (value) {
//         setState(() {
//           selectedJobs.contains(value)
//               ? selectedJobs.remove(value)
//               : selectedJobs.add(value);
//         });
//       },
//       onNext: _nextPage,
//     );
//   }

//   /// **📌 3️⃣ 어떤 회사에 관심이 있나요?**
//   Widget _buildCompanySelectionScreen(UserModel? user) {
//     return _buildSelectionScreen(
//         title: "어떤 회사에 대해 관심이 있나요?",
//         subtitle: "커피챗을 진행하고 싶은 회사를 선택해주세요.",
//         options: ["대기업", "중견기업", "중소기업", "외국계 기업", "다국적 기업", "기타"],
//         selectedOptions: selectedCompanies,
//         onSelected: (value) {
//           setState(() {
//             selectedCompanies.contains(value)
//                 ? selectedCompanies.remove(value)
//                 : selectedCompanies.add(value);
//           });
//         },
//         onNext: _nextPage
//         // () async {
//         //   if (user != null) {
//         //     await _updateUserProfile(user);
//         //   }
//         //   // MentorRegistrationScreen
//         //   NextScreen.iOS(context, const CCNavigationScreen());
//         // },
//         // isLastStep: true,
//         );
//   }

//   /// **📌 선택 화면 공통 위젯**
//   Widget _buildSelectionScreen({
//     required String title,
//     String? subtitle,
//     required List<String> options,
//     required List<String> selectedOptions,
//     required Function(String) onSelected,
//     required VoidCallback onNext,
//     bool isLastStep = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style:
//                   const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           if (subtitle != null) ...[
//             const SizedBox(height: 8),
//             Text(subtitle, style: TextStyle(color: Colors.grey[600])),
//           ],
//           const SizedBox(height: 16),
//           _buildGridSelection(options, selectedOptions, onSelected),
//           const Spacer(),
//           _buildBottomButtons(onNext, isLastStep),
//         ],
//       ),
//     );
//   }

//   /// **📌 선택 옵션을 그리드 형태로 표시**
//   Widget _buildGridSelection(List<String> options, List<String> selectedOptions,
//       Function(String) onSelected) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: options.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 3,
//         childAspectRatio: 1 / 1.1,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemBuilder: (context, index) {
//         final option = options[index];
//         final isSelected = selectedOptions.contains(option);

//         return GestureDetector(
//           onTap: () => onSelected(option),
//           child: Column(
//             children: [
//               Container(
//                 width: 80,
//                 height: 80,
//                 decoration: BoxDecoration(
//                   color: isSelected ? Colors.grey[400] : Colors.grey[300],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               const SizedBox(height: 6),
//               Text(option, style: const TextStyle(fontSize: 14)),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   /// **📌 하단 버튼**
//   Widget _buildBottomButtons(VoidCallback onNext, bool isLastStep) {
//     return Column(
//       children: [
//         TextButton(
//           onPressed: () {},
//           child: const Text("일단 둘러볼게요 >", style: TextStyle(color: Colors.grey)),
//         ),
//         const SizedBox(height: 10),
//         ElevatedButton(
//           onPressed: onNext,
//           child: Text(isLastStep ? "완료" : "다음"),
//         ),
//       ],
//     );
//   }

//   Widget _buildMentorRegistrationScreen(UserModel? user) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "맞춤 멘토를 선정했어요!",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             "○○○님이 입력한 정보를 바탕으로 맞춤 멘토를 선정했습니다.",
//             style: TextStyle(fontSize: 14, color: Colors.grey),
//           ),
//           const SizedBox(height: 20),

//           // ✅ 멘토 리스트
//           const MentorListTile(name: "김지윤 멘토"),
//           const MentorListTile(name: "홍자영 멘토"),
//           const MentorListTile(name: "이수석 멘토", isDisabled: true),

//           const SizedBox(height: 30),

//           // ✅ 맞춤 멘토 확인 버튼
//           CustomButton(
//               text: "맞춤 멘토 확인하기",
//               onPressed: () {
//                 // updateUserProfile 함수 호출
//                 if (user != null) {
//                   _updateUserProfile(user);
//                 }
//                 // MentorSelectionScreen 이동
//                 NextScreen.iOS(
//                   context,
//                   CCNavigationScreen(),
//                   // const MentorSelectionScreen(),
//                 );
//               }),

//           const SizedBox(height: 40),

//           // ✅ 멘토 등록 안내
//           const Align(
//             alignment: Alignment.center,
//             child: Text(
//               "멘토로 등록하고 싶다면?",
//               style: TextStyle(fontSize: 14, color: Colors.grey),
//             ),
//           ),
//           const SizedBox(height: 10),

//           // ✅ 멘토 등록하기 버튼
//           CustomButton(
//               text: "멘토로 등록하기",
//               onPressed: () {
//                 // MentorRegistrationScreen 이동
//                 NextScreen.iOS(context, const MentorRegistrationScreen());
//               }),
//         ],
//       ),
//     );
//     // MentorSelectionScreen();
//     Container(
//         padding: const EdgeInsets.all(24),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFFDFE6FD), Color(0xFFE8DBFF)], // 📌 배경 그라데이션
//           ),
//         ),
//         child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
//           const SizedBox(height: 20),

//           // **✅ 메인 타이틀**
//           const TitleText(
//             "님도 파트너가 될 수 있어요!",
//             // textAlign: TextAlign.center,
//           ),

//           const SizedBox(height: 10),

//           // **✅ 서브 타이틀**
//           const SubtitleText(
//             "나의 정보와 경험도 누군가에게는 소중하고 가치있습니다. "
//             "수익을 낼 수 있는 커피챗 파트너가 되어보세요!",
//             // textAlign: TextAlign.center,
//           ),

//           const SizedBox(height: 24),

//           // **📌 추가 정보 버튼**
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "파트너가 되면 무엇이 좋은가요?",
//                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                 ),
//                 const Icon(Icons.arrow_forward_ios,
//                         size: 16, color: Colors.grey)
//                     .onTap(() {
//                   launchUrl(Uri.parse(
//                       "https://sore-food-cd4.notion.site/1a0fd8092ddf80c5877ecdfe898f9728"));
//                 }),
//               ],
//             ),
//           ),

//           const Spacer(),

//           // **📌 파트너 등록 버튼**
//           PrimaryButton(
//             text: "파트너 등록하기",
//             onPressed: () {
//               // 👉 파트너 등록
//               NextScreen.iOS(context, MentorRegistrationScreen());
//             },
//           ),
//         ]));
//   }
// }

// // class CommonProfileRegisterScreen extends ConsumerStatefulWidget {
// //   const CommonProfileRegisterScreen({super.key});

// //   @override
// //   _CommonProfileRegisterScreenState createState() =>
// //       _CommonProfileRegisterScreenState();
// // }

// // class _CommonProfileRegisterScreenState
// //     extends ConsumerState<CommonProfileRegisterScreen> {
// //   final PageController _pageController = PageController();
// //   int _currentStep = 0;

// //   List<String> selectedCompanies = [];
// //   List<String> selectedPurposes = [];
// //   List<String> selectedPartnerTypes = [];

// //   void _nextPage() {
// //     if (_currentStep < 3) {
// //       _pageController.nextPage(
// //           duration: Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _previousPage() {
// //     if (_currentStep > 0) {
// //       _pageController.previousPage(
// //           duration: Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _onPageChanged(int index) {
// //     setState(() {
// //       _currentStep = index;
// //     });
// //   }

// //   /// **📌 일반 유저 프로필 등록 (Service)**
// //   /// **✅ 유저 프로필 추가 정보 업데이트**
// //   Future<void> _updateUserProfile({
// //     required String userId,
// //     String? currentJob,
// //     String? company,
// //     int? experienceYears,
// //     List<String>? pastCompanies,
// //     List<String>? interestJobs,
// //     List<String>? interestCompanies,
// //     List<String>? networkingPreferences,
// //   }) async {
// //     // state = const AsyncValue.loading();
// //     try {
// //       final updatedUser =
// //           await ref.read(authControllerProvider.notifier).updateProfileDetails(
// //                 userId: userId,
// //                 currentJob: currentJob,
// //                 company: company,
// //                 experienceYears: experienceYears,
// //                 pastCompanies: pastCompanies,
// //                 interestJobs: interestJobs,
// //                 interestCompanies: interestCompanies,
// //                 networkingPreferences: networkingPreferences,
// //               );
// //       if (updatedUser != null) {
// //         // Logger().i("✅ 프로필 업데이트 성공: ${updatedUser.toJson()}");
// //         // state = AsyncValue.data(updatedUser);
// //       } else {
// //         throw Exception("프로필 업데이트 실패");
// //       }
// //     } catch (e) {
// //       // state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   // Future<UserModel?> updateProfileDetails({
// //   //   required String userId,
// //   //   String? company,
// //   //   List<String>? interests,
// //   //   List<String>? partnerTypes,
// //   // }) async {
// //   //   return await ref.read(authControllerProvider.notifier).updateProfileDetails(
// //   //         userId: userId,
// //   //         company: company,
// //   //         interests: interests,
// //   //         partnerTypes: partnerTypes,
// //   //       );
// //   // }

// //   @override
// //   Widget build(BuildContext context) {
// //     // currentUserProvider를 통해 로그인한 유저 정보를 가져옴
// //     final user = ref.watch(currentUserProvider);
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("커피챗 프로필 등록"),
// //         leading: _currentStep > 0
// //             ? IconButton(
// //                 icon: Icon(Icons.arrow_back),
// //                 onPressed: _previousPage,
// //               )
// //             : null,
// //         // actions: [
// //         //   // 로그인한 유저 정보가 있을 경우 AppBar 오른쪽에 표시
// //         //   if (user != null)
// //         //     Padding(
// //         //       padding: const EdgeInsets.only(right: 16),
// //         //       child: Center(
// //         //         child: Text(
// //         //           "Welcome, ${user.email}",
// //         //           style: TextStyle(fontSize: 16),
// //         //         ),
// //         //       ),
// //         //     ),
// //         // ],
// //       ),
// //       body: Column(
// //         children: [
// //           ProgressStepper(currentStep: _currentStep + 1, totalSteps: 4),
// //           Expanded(
// //             child: PageView(
// //               controller: _pageController,
// //               onPageChanged: _onPageChanged,
// //               physics: NeverScrollableScrollPhysics(), // 버튼으로만 이동 가능하도록 설정
// //               children: [
// //                 _buildSelectCompanyScreen(user: user),
// //                 _buildSelectPurposeScreen(),
// //                 _buildSelectPartnerTypeScreen(),
// //                 _buildPartnerRegistrationScreen(user: user),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 1️⃣ 관심 있는 기업 선택 화면
// //   Widget _buildSelectCompanyScreen({required UserModel? user}) {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText(
// //             "안녕하세요, ${user?.email}님!\n현재 관심 있는 곳은 어디인가요?",
// //           ),
// //           Text("최대 3개까지 선택 가능합니다.", style: TextStyle(color: Colors.grey)),
// //           SizedBox(height: 16),
// //           CompanySelectionGrid(
// //             selectedCompanies: selectedCompanies,
// //             onSelectionChanged: (selected) {
// //               setState(() {
// //                 selectedCompanies = selected;
// //               });
// //             },
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "다음",
// //             onPressed: selectedCompanies.isNotEmpty ? _nextPage : null,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 2️⃣ 커피챗 목적 선택 화면
// //   Widget _buildSelectPurposeScreen() {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText("커피챗을 어떤 목적으로 시작하시나요?"),
// //           Text("2개까지 선택 가능합니다.", style: TextStyle(color: Colors.grey)),
// //           SizedBox(height: 16),
// //           PurposeSelectionGrid(
// //             selectedPurposes: selectedPurposes,
// //             onSelectionChanged: (selected) {
// //               setState(() {
// //                 selectedPurposes = selected;
// //               });
// //             },
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "다음",
// //             onPressed: selectedPurposes.isNotEmpty ? _nextPage : null,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 3️⃣ 기대하는 파트너 유형 선택 화면
// //   Widget _buildSelectPartnerTypeScreen() {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText("어떤 성향의 파트너와 커피챗을 기대하시나요?"),
// //           Text("최대 3개까지 선택 가능합니다.", style: TextStyle(color: Colors.grey)),
// //           SizedBox(height: 16),
// //           PartnerTypeSelectionList(
// //             selectedTypes: selectedPartnerTypes,
// //             onSelectionChanged: (selected) {
// //               setState(() {
// //                 selectedPartnerTypes = selected;
// //               });
// //             },
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "완료",
// //             onPressed: selectedPartnerTypes.isNotEmpty ? _nextPage : null,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🛠️ 파트너 등록 유도 화면**
// //   Widget _buildPartnerRegistrationScreen({required UserModel? user}) {
// //     return Container(
// //       padding: const EdgeInsets.all(24),
// //       decoration: const BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topCenter,
// //           end: Alignment.bottomCenter,
// //           colors: [Color(0xFFDFE6FD), Color(0xFFE8DBFF)], // 📌 배경 그라데이션
// //         ),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         children: [
// //           const SizedBox(height: 20),

// //           // **✅ 메인 타이틀**
// //           const TitleText(
// //             "님도 파트너가 될 수 있어요!",
// //             // textAlign: TextAlign.center,
// //           ),

// //           const SizedBox(height: 10),

// //           // **✅ 서브 타이틀**
// //           const SubtitleText(
// //             "나의 정보와 경험도 누군가에게는 소중하고 가치있습니다. "
// //             "수익을 낼 수 있는 커피챗 파트너가 되어보세요!",
// //             // textAlign: TextAlign.center,
// //           ),

// //           const SizedBox(height: 24),

// //           // **📌 추가 정보 버튼**
// //           Container(
// //             width: double.infinity,
// //             padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.circular(12),
// //               border: Border.all(color: Colors.grey.shade300),
// //             ),
// //             child: Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 const Text(
// //                   "파트너가 되면 무엇이 좋은가요?",
// //                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
// //                 ),
// //                 const Icon(Icons.arrow_forward_ios,
// //                         size: 16, color: Colors.grey)
// //                     .onTap(() {
// //                   launchUrl(Uri.parse(
// //                       "https://sore-food-cd4.notion.site/1a0fd8092ddf80c5877ecdfe898f9728"));
// //                 }),
// //               ],
// //             ),
// //           ),

// //           const Spacer(),

// //           // **📌 파트너 등록 버튼**
// //           PrimaryButton(
// //             text: "파트너 등록하기",
// //             onPressed: () {
// //               // 👉 파트너 등록 화면 이동
// //               NextScreen.iOS(context, MentorRegistrationScreen());
// //             },
// //           ),

// //           const SizedBox(height: 12),

// //           // **📌 커피챗 둘러보기 버튼**
// //           TextButton(
// //             onPressed: () {
// //               // updateProfileDetails 함수 호출
// //               _updateUserProfile(
// //                 userId: user!.id,
// //                 company: selectedCompanies.first,
// //                 interestJobs: selectedPurposes,
// //                 networkingPreferences: selectedPartnerTypes,
// //               );
// //               // 👉 홈 화면 이동
// //               NextScreen.iOS(
// //                 context,
// //                 CCNavigationScreen(),
// //                 // CCMentorHomeScreen(),
// //               );
// //             },
// //             child: const Text(
// //               "커피챗 둘러보기",
// //               style: TextStyle(
// //                 fontSize: 14,
// //                 color: Colors.grey,
// //                 decoration: TextDecoration.underline,
// //               ),
// //             ),
// //           ),

// //           const SizedBox(height: 20),
// //         ],
// //       ),
// //     );
// //   }
// // }

// /// 4️⃣ 파트너 등록 유도 화면
//   // Widget _buildPartnerRegistrationScreen() {
//   //   return Padding(
//   //     padding: EdgeInsets.all(16),
//   //     child: Column(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         TitleText("님도 파트너가 될 수 있어요!"),
//   //         SubtitleText(
//   //             "나의 정보와 경험도 누군가에게는 소중하고 가치있습니다. 수익을 낼 수 있는 커피챗 파트너가 되어보세요!"),
//   //         SizedBox(height: 16),
//   //         InfoButton(
//   //           text: "파트너가 되면 무엇이 좋은가요?",
//   //           onPressed: () {
//   //             // 상세 페이지 이동
//   //           },
//   //         ),
//   //         Spacer(),
//   //         PrimaryButton(
//   //           text: "파트너 등록하기",
//   //           onPressed: () {
//   //             // 파트너 등록 화면 이동
//   //           },
//   //         ),
//   //         SecondaryButton(
//   //           text: "커피챗 둘러보기",
//   //           onPressed: () {
//   //             // 홈 화면 이동
//   //           },
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
// // }

// // class _CommonProfileRegisterScreenState
// //     extends ConsumerState<CommonProfileRegisterScreen> {
// //   final PageController _pageController = PageController();
// //   int _currentStep = 0;

// //   String? selectedCurrentJob;
// //   String? selectedCompany;
// //   int selectedExperienceYears = 0;
// //   List<String> selectedPastCompanies = [];
// //   List<String> selectedInterestJobs = [];
// //   List<String> selectedInterestCompanies = [];
// //   List<String> selectedNetworkingPreferences = [];

// //   void _nextPage() {
// //     if (_currentStep < 3) {
// //       _pageController.nextPage(
// //           duration: Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _previousPage() {
// //     if (_currentStep > 0) {
// //       _pageController.previousPage(
// //           duration: Duration(milliseconds: 300), curve: Curves.ease);
// //     }
// //   }

// //   void _onPageChanged(int index) {
// //     setState(() {
// //       _currentStep = index;
// //     });
// //   }

// //   /// **✅ 유저 프로필 업데이트 API 호출**
// //   Future<void> _updateUserProfile(BuildContext context, String userId) async {
// //     try {
// //       await ref.read(authControllerProvider.notifier).updateProfileDetails(
// //             userId: userId,
// //             currentJob: selectedCurrentJob,
// //             company: selectedCompany,
// //             experienceYears: selectedExperienceYears,
// //             pastCompanies: selectedPastCompanies,
// //             interestJobs: selectedInterestJobs,
// //             interestCompanies: selectedInterestCompanies,
// //             networkingPreferences: selectedNetworkingPreferences,
// //           );

// //       // ✅ 프로필 업데이트 후 홈 화면으로 이동
// //       NextScreen.iOS(context, CCNavigationScreen());
// //     } catch (e) {
// //       // showToast("프로필 업데이트 실패: ${e.toString()}");
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final user = ref.watch(currentUserProvider);

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("커피챗 프로필 등록"),
// //         leading: _currentStep > 0
// //             ? IconButton(icon: Icon(Icons.arrow_back), onPressed: _previousPage)
// //             : null,
// //       ),
// //       body: Column(
// //         children: [
// //           ProgressStepper(currentStep: _currentStep + 1, totalSteps: 4),
// //           Expanded(
// //             child: PageView(
// //               controller: _pageController,
// //               onPageChanged: _onPageChanged,
// //               physics: NeverScrollableScrollPhysics(),
// //               children: [
// //                 _buildCurrentJobScreen(),
// //                 _buildExperienceScreen(),
// //                 _buildInterestSelectionScreen(),
// //                 _buildFinalScreen(user),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 1️⃣ 현재 직무 선택**
// //   Widget _buildCurrentJobScreen() {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText("현재 어떤 직무를 수행하고 있나요?"),
// //           TextField(
// //             decoration: InputDecoration(hintText: "예: 소프트웨어 엔지니어"),
// //             onChanged: (value) => selectedCurrentJob = value,
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "다음",
// //             onPressed: () => _nextPage(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 2️⃣ 경력 및 회사 정보**
// //   Widget _buildExperienceScreen() {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText("현재 근무 중인 회사를 입력하세요."),
// //           TextField(
// //             decoration: InputDecoration(hintText: "예: 삼성전자"),
// //             onChanged: (value) => selectedCompany = value,
// //           ),
// //           SizedBox(height: 16),
// //           QuestionText("총 경력 (년)을 입력하세요."),
// //           TextField(
// //             keyboardType: TextInputType.number,
// //             decoration: InputDecoration(hintText: "예: 5"),
// //             onChanged: (value) =>
// //                 selectedExperienceYears = int.tryParse(value) ?? 0,
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "다음",
// //             onPressed: () => _nextPage(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 3️⃣ 관심 직무 및 네트워킹 정보**
// //   Widget _buildInterestSelectionScreen() {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           QuestionText("관심 있는 직무를 선택하세요."),
// //           PurposeSelectionGrid(
// //             selectedPurposes: selectedInterestJobs,
// //             onSelectionChanged: (selected) {
// //               setState(() {
// //                 selectedInterestJobs = selected;
// //               });
// //             },
// //           ),
// //           SizedBox(height: 16),
// //           QuestionText("네트워킹 선호도를 선택하세요."),
// //           PartnerTypeSelectionList(
// //             selectedTypes: selectedNetworkingPreferences,
// //             onSelectionChanged: (selected) {
// //               setState(() {
// //                 selectedNetworkingPreferences = selected;
// //               });
// //             },
// //           ),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "다음",
// //             onPressed: () => _nextPage(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 4️⃣ 최종 확인 및 저장**
// //   Widget _buildFinalScreen(UserModel? user) {
// //     return Padding(
// //       padding: EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           TitleText("마무리하기"),
// //           SizedBox(height: 10),
// //           Text("입력한 정보를 확인하고 저장하세요.", style: TextStyle(color: Colors.grey)),
// //           SizedBox(height: 16),
// //           _summaryTile("현재 직무", selectedCurrentJob),
// //           _summaryTile("현재 회사", selectedCompany),
// //           _summaryTile("총 경력 (년)", selectedExperienceYears.toString()),
// //           _summaryTile("관심 직무", selectedInterestJobs.join(", ")),
// //           _summaryTile("네트워킹 선호", selectedNetworkingPreferences.join(", ")),
// //           Spacer(),
// //           PrimaryButton(
// //             text: "완료",
// //             onPressed: () {
// //               if (user?.id != null) {
// //                 _updateUserProfile(context, user!.id);
// //               } else {
// //                 // showToast("유저 정보가 없습니다. 다시 로그인해주세요.");
// //               }
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 요약 정보 표시 위젯**
// //   Widget _summaryTile(String title, String? value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
// //           SizedBox(width: 16),
// //           Flexible(
// //               child: Text(value ?? "-", style: TextStyle(color: Colors.grey))),
// //         ],
// //       ),
// //     );
// //   }
// // }
