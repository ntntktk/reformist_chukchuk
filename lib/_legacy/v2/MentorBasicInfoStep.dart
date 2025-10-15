// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/service/search_service.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/CompanySearchField.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/InputField.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/JobSelector.dart';
// import 'dart:async';

// class MentorBasicInfoStep extends StatefulWidget {
//   final Function() onNext;
//   final Function(Map<String, dynamic>) onChanged;

//   const MentorBasicInfoStep({
//     super.key,
//     required this.onNext,
//     required this.onChanged,
//   });

//   @override
//   State<MentorBasicInfoStep> createState() => _MentorBasicInfoStepState();
// }

// class _MentorBasicInfoStepState extends State<MentorBasicInfoStep> {
//   // 필드
//   String selectedCompany = "";
//   List<CompanyInfo> companyList = [];
//   bool isLoading = false;

// // 추가
//   Timer? _debounce;

//   void _searchCompany(String keyword) {
//     // 이전 타이머가 있다면 취소
//     if (_debounce?.isActive ?? false) _debounce!.cancel();

//     // 새 타이머 시작 (예: 500ms 후 실행)
//     _debounce = Timer(const Duration(milliseconds: 500), () async {
//       setState(() {
//         isLoading = true;
//       });

//       widget.onChanged({"company": keyword});

//       if (keyword.isEmpty) {
//         setState(() {
//           companyList = [];
//           isLoading = false;
//         });
//         return;
//       }

//       try {
//         final results = await CompanySearchService.searchCompanyByName(keyword);
//         setState(() {
//           companyList = results;
//         });
//       } catch (e) {
//         setState(() {
//           companyList = [];
//         });
//       } finally {
//         setState(() {
//           isLoading = false;
//         });
//       }
//     });
//   }

// // 검색 함수
//   // void _searchCompany(String keyword) async {
//   //   setState(() {
//   //     isLoading = true;
//   //   });

//   //   widget.onChanged({"company": keyword});

//   //   if (keyword.isEmpty) {
//   //     setState(() {
//   //       companyList = [];
//   //       isLoading = false;
//   //     });
//   //     return;
//   //   }

//   //   try {
//   //     final results = await CompanySearchService.searchCompanyByName(keyword);
//   //     setState(() {
//   //       companyList = results;
//   //     });
//   //   } catch (e) {
//   //     setState(() {
//   //       companyList = [];
//   //     });
//   //   } finally {
//   //     setState(() {
//   //       isLoading = false;
//   //     });
//   //   }
//   // }

//   void _selectCompany(String name) {
//     setState(() {
//       selectedCompany = name;
//       companyList = [];
//     });
//     widget.onChanged({"company": name});
//   }

//   // String selectedCompany = "";
//   // List<String> companyList = [];

//   // void _searchCompany(String query) {
//   //   setState(() {
//   //     companyList =
//   //         query.isNotEmpty ? List.generate(6, (i) => "$query(주)") : [];
//   //   });
//   //   widget.onChanged({"company": query});
//   // }

//   // void _selectCompany(String name) {
//   //   setState(() {
//   //     selectedCompany = name;
//   //     companyList = [];
//   //   });
//   //   widget.onChanged({"company": name});
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           // 🔹 이름/직무 입력
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
//               child: Column(
//                 children: [
//                   InputField(
//                     label: "이름",
//                     hint: "본인 인증을 위해 실명을 입력해주세요",
//                     onChanged: (val) => widget.onChanged({"name": val}),
//                   ),
//                   const SizedBox(height: 16),
//                   JobSelector(
//                     onChanged: (val) => widget.onChanged({"job": val}),
//                   ),
//                   const SizedBox(height: 16),
//                 ],
//               ),
//             ),
//           ),

//           // 🔹 회사 검색 입력 (Sticky Header)
//           SliverPersistentHeader(
//             pinned: true,
//             delegate: _StickyHeaderDelegate(
//               height: 144,
//               child: Container(
//                 color: Colors.white,
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
//                 child: CompanySearchField(
//                   initialValue: selectedCompany,
//                   onChanged: _searchCompany,
//                   isLoading: isLoading,
//                   // onCompanySelected: _selectCompany,
//                 ),
//               ),
//             ),
//           ),

//           // 🔹 프리랜서 버튼
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
//               child: TextButton(
//                 onPressed: () => _selectCompany("프리랜서"),
//                 child: const Text("프리랜서 직장인 등록하기"),
//               ),
//             ),
//           ),
//           if (companyList.isNotEmpty)
//             SliverList(
//               delegate: SliverChildBuilderDelegate(
//                 (context, index) {
//                   final company = companyList[index];
//                   return ListTile(
//                     title: Text(company.name),
//                     subtitle: Text(
//                       company.address,
//                       style: const TextStyle(color: Colors.grey),
//                     ),
//                     onTap: () => _selectCompany(company.name),
//                   );
//                 },
//                 childCount: companyList.length,
//               ),
//             ),
//           // 🔹 검색 결과 리스트
//           // if (companyList.isNotEmpty)
//           //   SliverList(
//           //     delegate: SliverChildBuilderDelegate(
//           //       (context, index) {
//           //         final name = companyList[index];
//           //         return ListTile(
//           //           title: Text(name),
//           //           subtitle: const Text("제약 · 바이오",
//           //               style: TextStyle(color: Colors.grey)),
//           //           onTap: () => _selectCompany(name),
//           //         );
//           //       },
//           //       childCount: companyList.length,
//           //     ),
//           //   ),

//           // 🔹 여백
//           const SliverToBoxAdapter(child: SizedBox(height: 100)),
//         ],
//       ),

//       // 🔹 다음 버튼
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16),
//         child: ElevatedButton(
//           onPressed: widget.onNext,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color(0xFF1A4BFF),
//             foregroundColor: Colors.white,
//             minimumSize: const Size.fromHeight(48),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//           ),
//           child: const Text("다음"),
//         ),
//       ),
//     );
//   }
// }

// // 🔹 Sticky Header Delegate
// class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
//   final Widget child;
//   final double height;

//   _StickyHeaderDelegate({required this.child, required this.height});

//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return SizedBox(height: height, child: child);
//   }

//   @override
//   double get maxExtent => height;
//   @override
//   double get minExtent => height;
//   @override
//   bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
//     return oldDelegate.child != child || oldDelegate.height != height;
//   }
// }

// // class MentorBasicInfoStep extends StatefulWidget {
// //   final Function() onNext;
// //   final Function(Map<String, dynamic>) onChanged;

// //   const MentorBasicInfoStep({
// //     super.key,
// //     required this.onNext,
// //     required this.onChanged,
// //   });

// //   @override
// //   State<MentorBasicInfoStep> createState() => _MentorBasicInfoStepState();
// // }

// // class _MentorBasicInfoStepState extends State<MentorBasicInfoStep> {
// //   String selectedCompany = "";

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: CustomScrollView(
// //         slivers: [
// //           // 🔹 이름 / 직무 (일반 영역)
// //           SliverToBoxAdapter(
// //             child: Padding(
// //               padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
// //               child: Column(
// //                 children: [
// //                   InputField(
// //                     label: "이름",
// //                     hint: "본인 인증을 위해 실명을 입력해주세요",
// //                     onChanged: (val) => widget.onChanged({"name": val}),
// //                   ),
// //                   const SizedBox(height: 16),
// //                   JobSelector(
// //                     onChanged: (val) => widget.onChanged({"job": val}),
// //                   ),
// //                   const SizedBox(height: 16),
// //                 ],
// //               ),
// //             ),
// //           ),

// //           // 🔹 회사 검색 입력 필드 (Sticky Header)
// //           SliverPersistentHeader(
// //             pinned: true,
// //             delegate: _StickyHeaderDelegate(
// //               child: Container(
// //                 color: Colors.white,
// //                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
// //                 child: CompanySearchField(
// //                   onChanged: (val) => widget.onChanged({"company": val}),
// //                   onCompanySelected: (val) {
// //                     setState(() {
// //                       selectedCompany = val;
// //                     });
// //                     widget.onChanged({"company": val});
// //                   },
// //                 ),
// //               ),
// //               height: 144,
// //             ),
// //           ),

// //           // 🔹 프리랜서 등록 버튼
// //           SliverToBoxAdapter(
// //             child: Padding(
// //               padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
// //               child: TextButton(
// //                 onPressed: () => widget.onChanged({"company": "프리랜서"}),
// //                 child: const Text("프리랜서 직장인 등록하기"),
// //               ),
// //             ),
// //           ),

// //           // 🔹 빈 공간 확보
// //           const SliverToBoxAdapter(child: SizedBox(height: 100)),
// //         ],
// //       ),

// //       // 🔹 다음 버튼
// //       bottomNavigationBar: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: ElevatedButton(
// //           onPressed: widget.onNext,
// //           style: ElevatedButton.styleFrom(
// //             backgroundColor: const Color(0xFF1A4BFF),
// //             foregroundColor: Colors.white,
// //             minimumSize: const Size.fromHeight(48),
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(12),
// //             ),
// //           ),
// //           child: const Text("다음"),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // 🔹 Sticky 헤더 델리게이트
// // class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
// //   final Widget child;
// //   final double height;

// //   _StickyHeaderDelegate({required this.child, this.height = 100});

// //   @override
// //   Widget build(
// //       BuildContext context, double shrinkOffset, bool overlapsContent) {
// //     return SizedBox(height: height, child: child);
// //   }

// //   @override
// //   double get maxExtent => height;

// //   @override
// //   double get minExtent => height;

// //   @override
// //   bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
// //     return oldDelegate.child != child || oldDelegate.height != height;
// //   }
// // }

// // MentorBasicInfoStep.dart (UI 리뉴얼)
// // class MentorBasicInfoStep extends StatelessWidget {
// //   final Function() onNext;
// //   final Function(Map<String, dynamic>) onChanged;

// //   const MentorBasicInfoStep({
// //     super.key,
// //     required this.onNext,
// //     required this.onChanged,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // appBar: AppBar(title: const Text("멘토 등록하기")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             InputField(
// //               label: "이름",
// //               hint: "본인 인증을 위해 실명을 입력해주세요",
// //               onChanged: (val) => onChanged({"name": val}),
// //             ),
// //             const SizedBox(height: 16),
// //             JobSelector(
// //               onChanged: (val) => onChanged({"job": val}),
// //             ),
// //             const SizedBox(height: 16),
// //             CompanySearchField(
// //               onChanged: (val) => onChanged({"company": val}),
// //               onCompanySelected: (val) => onChanged({"company": val}),
// //             ),
// //             const SizedBox(height: 8),
// //             TextButton(
// //               onPressed: () => onChanged({"company": "프리랜서"}),
// //               child: const Text("프리랜서 직장인 등록하기"),
// //             ),
// //           ],
// //         ),
// //       ),
// //       bottomNavigationBar: ElevatedButton(
// //         onPressed: onNext,
// //         child: const Text("다음"),
// //       ),
// //     );
// //   }
// // }

// // class MentorBasicInfoStep extends StatelessWidget {
// //   final Function() onNext;
// //   final Function(Map<String, dynamic>) onChanged;

// //   const MentorBasicInfoStep(
// //       {super.key, required this.onNext, required this.onChanged});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       bottomNavigationBar: ElevatedButton(
// //         onPressed: onNext,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: Colors.black,
// //           minimumSize: const Size(double.infinity, 48),
// //         ),
// //         child: const Text("다음", style: TextStyle(color: Colors.white)),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: MentorBasicInfoForm(onChanged: onChanged),
// //       ),
// //     );
// //   }
// // }
