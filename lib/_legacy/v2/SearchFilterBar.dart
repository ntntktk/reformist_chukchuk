// import 'package:flutter/material.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/supabase/api/search/search_controller.dart';

// /// **📌 검색 필터 바 (BottomSheet 스타일)**
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/search/search_controller.dart';
// import 'package:lms_app/_chukchuk/widget/finder/FilterBottomSheet.dart';
// import 'package:lms_app/_chukchuk/widget/finder/FilterButton.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lms_app/_chukchuk/supabase/api/search/search_controller.dart';
// import 'package:lms_app/_chukchuk/widget/finder/FilterBottomSheet.dart';
// import 'package:lms_app/_chukchuk/widget/finder/FilterButton.dart';

// /// **📌 검색 필터 바 (다중 선택 가능)**
// class SearchFilterBar extends ConsumerStatefulWidget {
//   final Function(Map<String, Set<String>>) onFilterApplied;
//   final VoidCallback onResetFilters;

//   const SearchFilterBar({
//     super.key,
//     required this.onFilterApplied,
//     required this.onResetFilters,
//   });

//   @override
//   _SearchFilterBarState createState() => _SearchFilterBarState();
// }

// class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
//   Set<String> selectedJobs = {};
//   Set<String> selectedCompanies = {};
//   Set<String> selectedCareers = {};

//   /// **📌 필터 BottomSheet 열기**
//   void _showFilterSheet(BuildContext context, String filterType) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return CCMentorFilterBottomSheet(
//           initialFilterType: filterType,
//           selectedJobs: selectedJobs,
//           selectedCompanies: selectedCompanies,
//           selectedCareers: selectedCareers,
//           onFilterApplied: (jobs, companies, careers) {
//             setState(() {
//               selectedJobs = jobs;
//               selectedCompanies = companies;
//               selectedCareers = careers;
//             });

//             // ✅ 필터 변경 적용
//             final appliedFilters = {
//               "직무": selectedJobs,
//               "회사": selectedCompanies,
//               "연차": selectedCareers,
//             };
//             widget.onFilterApplied(appliedFilters);

//             // ✅ 검색 실행
//             ref.read(searchControllerProvider.notifier).searchMentors(
//                   jobs: selectedJobs,
//                   companies: selectedCompanies,
//                   careers: selectedCareers,
//                 );
//           },
//           onResetFilters: resetFilters,
//         );
//       },
//     );
//   }

//   /// **📌 필터 초기화**
//   void resetFilters() {
//     setState(() {
//       selectedJobs.clear();
//       selectedCompanies.clear();
//       selectedCareers.clear();
//     });

//     // ✅ 필터 초기화 후 검색 실행
//     widget.onResetFilters();
//     ref.read(searchControllerProvider.notifier).searchMentors();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
//       child: Wrap(
//         spacing: 8.w, // ✅ 버튼 간격 유지
//         runSpacing: 8.h,
//         children: [
//           CCFilterButton(
//             label: "직무",
//             selectedValue:
//                 selectedJobs.isNotEmpty ? selectedJobs.join(", ") : "직무",
//             onTap: () => _showFilterSheet(context, "직무"),
//           ),
//           CCFilterButton(
//             label: "회사",
//             selectedValue: selectedCompanies.isNotEmpty
//                 ? selectedCompanies.join(", ")
//                 : "회사",
//             onTap: () => _showFilterSheet(context, "회사"),
//           ),
//           CCFilterButton(
//             label: "연차",
//             selectedValue:
//                 selectedCareers.isNotEmpty ? selectedCareers.join(", ") : "연차",
//             onTap: () => _showFilterSheet(context, "연차"),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 검색 필터 바 (이미지와 동일한 스타일)**
// // class SearchFilterBar extends ConsumerStatefulWidget {
// //   final Function(Map<String, String>) onFilterApplied;
// //   final VoidCallback onResetFilters;

// //   const SearchFilterBar({
// //     super.key,
// //     required this.onFilterApplied,
// //     required this.onResetFilters,
// //   });

// //   @override
// //   _SearchFilterBarState createState() => _SearchFilterBarState();
// // }

// // class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
// //   String selectedJob = "";
// //   String selectedCompany = "";
// //   String selectedCareer = "";

// //   /// **📌 필터 BottomSheet 열기**
// //   void _showFilterSheet(BuildContext context, String filterType) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.white,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //       ),
// //       builder: (context) {
// //         return CCMentorFilterBottomSheet(
// //           initialFilterType: filterType,
// //           selectedJob: selectedJob,
// //           selectedCompany: selectedCompany,
// //           selectedCareer: selectedCareer,
// //           onFilterApplied: (job, company, career) {
// //             setState(() {
// //               selectedJob = job;
// //               selectedCompany = company;
// //               selectedCareer = career;
// //             });

// //             // ✅ 필터 변경 적용
// //             final appliedFilters = {
// //               "직무": selectedJob,
// //               "회사": selectedCompany,
// //               "연차": selectedCareer,
// //             };
// //             widget.onFilterApplied(appliedFilters);

// //             // ✅ 검색 실행
// //             ref.read(searchControllerProvider.notifier).searchMentors(
// //                   job: selectedJob,
// //                   company: selectedCompany,
// //                   career: selectedCareer,
// //                 );
// //           },
// //           onResetFilters: resetFilters,
// //         );
// //       },
// //     );
// //   }

// //   /// **📌 필터 초기화**
// //   void resetFilters() {
// //     setState(() {
// //       selectedJob = "";
// //       selectedCompany = "";
// //       selectedCareer = "";
// //     });

// //     // ✅ 필터 초기화 후 검색 실행
// //     widget.onResetFilters();
// //     ref.read(searchControllerProvider.notifier).searchMentors();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
// //       child: Wrap(
// //         spacing: 8.w, // ✅ 버튼 간격 유지
// //         runSpacing: 8.h,
// //         children: [
// //           CCFilterButton(
// //             label: "직무",
// //             selectedValue: selectedJob,
// //             onTap: () => _showFilterSheet(context, "직무"),
// //           ),
// //           CCFilterButton(
// //             label: "회사",
// //             selectedValue: selectedCompany,
// //             onTap: () => _showFilterSheet(context, "회사"),
// //           ),
// //           CCFilterButton(
// //             label: "연차",
// //             selectedValue: selectedCareer,
// //             onTap: () => _showFilterSheet(context, "연차"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 검색 필터 바 (이미지와 동일한 스타일)**
// // class SearchFilterBar extends ConsumerStatefulWidget {
// //   final Function(Map<String, String>) onFilterApplied;
// //   final VoidCallback onResetFilters;

// //   const SearchFilterBar({
// //     super.key,
// //     required this.onFilterApplied,
// //     required this.onResetFilters,
// //   });

// //   @override
// //   _SearchFilterBarState createState() => _SearchFilterBarState();
// // }

// // class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
// //   String selectedJob = "";
// //   String selectedCompany = "";
// //   String selectedCareer = "";

// //   void _showFilterSheet(BuildContext context, String filterType) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.white,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //       ),
// //       builder: (context) {
// //         return _FilterSheet(
// //           filterType: filterType,
// //           selectedValue: filterType == "직무"
// //               ? selectedJob
// //               : filterType == "회사"
// //                   ? selectedCompany
// //                   : selectedCareer,
// //           onSelected: (value) {
// //             setState(() {
// //               if (filterType == "직무") {
// //                 selectedJob = value;
// //               } else if (filterType == "회사") {
// //                 selectedCompany = value;
// //               } else {
// //                 selectedCareer = value;
// //               }
// //             });

// //             // ✅ 필터가 변경될 때 onFilterApplied 호출
// //             final appliedFilters = {
// //               "직무": selectedJob,
// //               "회사": selectedCompany,
// //               "연차": selectedCareer,
// //             };
// //             widget.onFilterApplied(appliedFilters);

// //             // ✅ 필터 적용 시 즉시 검색 실행
// //             ref.read(searchControllerProvider.notifier).searchMentors(
// //                   job: selectedJob,
// //                   company: selectedCompany,
// //                   career: selectedCareer,
// //                 );
// //           },
// //         );
// //       },
// //     );
// //   }

// //   void resetFilters() {
// //     setState(() {
// //       selectedJob = "";
// //       selectedCompany = "";
// //       selectedCareer = "";
// //     });

// //     // ✅ 필터 초기화 시 검색 요청 및 onResetFilters 호출
// //     widget.onResetFilters();
// //     ref.read(searchControllerProvider.notifier).searchMentors();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
// //       child: Wrap(
// //         spacing: 0.0, // ✅ 버튼 간격 줄임
// //         runSpacing: 0.0,
// //         children: [
// //           CCFilterButton(
// //             label: "직무",
// //             selectedValue: selectedJob,
// //             onTap: () => _showFilterSheet(context, "직무"),
// //           ),
// //           SizedBox(
// //             width: 8.w,
// //           ),
// //           CCFilterButton(
// //             label: "회사",
// //             selectedValue: selectedCompany,
// //             onTap: () => _showFilterSheet(context, "회사"),
// //           ),
// //           SizedBox(
// //             width: 8.w,
// //           ),
// //           CCFilterButton(
// //             label: "연차",
// //             selectedValue: selectedCareer,
// //             onTap: () => _showFilterSheet(context, "연차"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // class SearchFilterBar extends ConsumerStatefulWidget {
// // //   final Function(Map<String, String>) onFilterApplied;
// // //   final VoidCallback onResetFilters;

// // //   const SearchFilterBar({
// // //     super.key,
// // //     required this.onFilterApplied,
// // //     required this.onResetFilters,
// // //   });

// // //   @override
// // //   _SearchFilterBarState createState() => _SearchFilterBarState();
// // // }

// // // class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
// // //   String selectedJob = "";
// // //   String selectedCompany = "";
// // //   String selectedCareer = "";

// // //   void _showFilterSheet(BuildContext context, String filterType) {
// // //     showModalBottomSheet(
// // //       context: context,
// // //       isScrollControlled: true,
// // //       backgroundColor: Colors.white,
// // //       shape: const RoundedRectangleBorder(
// // //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// // //       ),
// // //       builder: (context) {
// // //         return _FilterSheet(
// // //           filterType: filterType,
// // //           selectedValue: filterType == "직무"
// // //               ? selectedJob
// // //               : filterType == "회사"
// // //                   ? selectedCompany
// // //                   : selectedCareer,
// // //           onSelected: (value) {
// // //             setState(() {
// // //               if (filterType == "직무") {
// // //                 selectedJob = value;
// // //               } else if (filterType == "회사") {
// // //                 selectedCompany = value;
// // //               } else {
// // //                 selectedCareer = value;
// // //               }
// // //             });

// // //             // ✅ 필터가 변경될 때 onFilterApplied 호출
// // //             final appliedFilters = {
// // //               "직무": selectedJob,
// // //               "회사": selectedCompany,
// // //               "연차": selectedCareer,
// // //             };
// // //             widget.onFilterApplied(appliedFilters);

// // //             // ✅ 필터 적용 시 즉시 검색 실행
// // //             ref.read(searchControllerProvider.notifier).searchMentors(
// // //                   job: selectedJob,
// // //                   company: selectedCompany,
// // //                   career: selectedCareer,
// // //                 );
// // //           },
// // //         );
// // //       },
// // //     );
// // //   }

// // //   void resetFilters() {
// // //     setState(() {
// // //       selectedJob = "";
// // //       selectedCompany = "";
// // //       selectedCareer = "";
// // //     });

// // //     // ✅ 필터 초기화 시 검색 요청 및 onResetFilters 호출
// // //     widget.onResetFilters();
// // //     ref.read(searchControllerProvider.notifier).searchMentors();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Padding(
// // //       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
// // //       child: Wrap(
// // //         spacing: 8,
// // //         runSpacing: 8,
// // //         children: [
// // //           _buildFilterButton("직무", selectedJob),
// // //           _buildFilterButton("회사", selectedCompany),
// // //           _buildFilterButton("연차", selectedCareer),
// // //           // TextButton(
// // //           //   onPressed: resetFilters,
// // //           //   child: const Text("필터 초기화", style: TextStyle(color: Colors.blue)),
// // //           // ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildFilterButton(String label, String selectedValue) {
// // //     return GestureDetector(
// // //       onTap: () => _showFilterSheet(context, label),
// // //       child: Container(
// // //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
// // //         decoration: BoxDecoration(
// // //           border: Border.all(color: Colors.grey[400]!),
// // //           borderRadius: BorderRadius.circular(8),
// // //           color: selectedValue.isEmpty ? Colors.white : Colors.blue[50],
// // //         ),
// // //         child: Row(
// // //           mainAxisSize: MainAxisSize.min,
// // //           children: [
// // //             Text(
// // //               selectedValue.isEmpty ? label : "$label: $selectedValue",
// // //               style: TextStyle(
// // //                 color: selectedValue.isEmpty ? Colors.black : Colors.blue,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //             const SizedBox(width: 6),
// // //             Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // /// **📌 필터 BottomSheet (직무, 회사, 연차 선택)**
// // class _FilterSheet extends StatelessWidget {
// //   final String filterType;
// //   final String selectedValue;
// //   final Function(String) onSelected;

// //   const _FilterSheet({
// //     required this.filterType,
// //     required this.selectedValue,
// //     required this.onSelected,
// //   });

// //   List<String> _getOptions() {
// //     if (filterType == "직무") {
// //       return ["마케팅", "서비스기획", "디자인", "개발", "데이터", "영업", "전략기획", "인사", "기타"];
// //     } else if (filterType == "회사") {
// //       return ["대기업", "중소기업", "스타트업", "외국계기업", "다국적기업", "기타"];
// //     } else {
// //       return ["주니어(1-3년차)", "시니어(4-10년차)"];
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final options = _getOptions();
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Text(
// //             filterType,
// //             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //           ),
// //           const SizedBox(height: 12),
// //           Wrap(
// //             spacing: 10,
// //             runSpacing: 10,
// //             children: options.map((option) {
// //               final isSelected = option == selectedValue;
// //               return GestureDetector(
// //                 onTap: () {
// //                   if (isSelected) {
// //                     onSelected("");
// //                   } else {
// //                     onSelected(option);
// //                   }
// //                   Navigator.pop(context);
// //                 },
// //                 child: Container(
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //                   decoration: BoxDecoration(
// //                     color: isSelected ? Colors.blue[50] : Colors.white,
// //                     border: Border.all(
// //                         color: isSelected ? Colors.blue : Colors.grey[400]!),
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: Text(
// //                     option,
// //                     style: TextStyle(
// //                       color: isSelected ? Colors.blue : Colors.black,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 ),
// //               );
// //             }).toList(),
// //           ),
// //           const SizedBox(height: 20),
// //           ElevatedButton(
// //             onPressed: () => Navigator.pop(context),
// //             style: ElevatedButton.styleFrom(
// //               minimumSize: const Size(double.infinity, 50),
// //               backgroundColor: Colors.blueAccent,
// //             ),
// //             child: const Text("선택완료", style: TextStyle(color: Colors.white)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
