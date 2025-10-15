// import 'package:flutter/material.dart';

// /// **📌 검색 필터 바 (레딧 스타일)**
// class SearchFilterBar extends StatefulWidget {
//   final Function(Map<String, String>) onFilterApplied;
//   final VoidCallback onResetFilters;

//   const SearchFilterBar({
//     super.key,
//     required this.onFilterApplied,
//     required this.onResetFilters,
//   });

//   @override
//   _SearchFilterBarState createState() => _SearchFilterBarState();
// }

// class _SearchFilterBarState extends State<SearchFilterBar> {
//   String selectedJob = "";
//   String selectedCareer = "";
//   String selectedCompany = "";
//   String searchQuery = ""; // ✅ 검색어 상태 추가
//   final TextEditingController _searchController = TextEditingController();

//   void applyFilters() {
//     widget.onFilterApplied({
//       "query": searchQuery, // ✅ 검색어 추가
//       "직무": selectedJob,
//       "커리어": selectedCareer,
//       "회사": selectedCompany,
//     });
//   }

//   void resetFilters() {
//     setState(() {
//       searchQuery = "";
//       selectedJob = "";
//       selectedCareer = "";
//       selectedCompany = "";
//       _searchController.clear(); // ✅ 검색어 초기화
//     });
//     widget.onResetFilters();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔍 **검색 입력 필드**
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12.0),
//             decoration: BoxDecoration(
//               color: Colors.grey[100],
//               borderRadius: BorderRadius.circular(6),
//               border: Border.all(color: Colors.grey[300]!),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _searchController,
//                     decoration: const InputDecoration(
//                       hintText: "🔍 검색어를 입력하세요",
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
//                     ),
//                     onChanged: (value) {
//                       setState(() => searchQuery = value);
//                     },
//                     onSubmitted: (_) => applyFilters(), // ✅ Enter 키 입력 시 검색 적용
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.search, color: Colors.blueAccent),
//                   onPressed: applyFilters, // ✅ 검색 버튼 클릭 시 필터 적용
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 12),

//           /// 🔹 **필터 선택 영역**
//           Wrap(
//             spacing: 8,
//             children: [
//               _buildDropdown(
//                 label: "직무",
//                 value: selectedJob,
//                 options: ["", "디자이너", "엔지니어", "기획"],
//                 //  ["", "디자인", "개발", "기획"],
//                 onChanged: (value) {
//                   setState(() => selectedJob = value);
//                   applyFilters();
//                 },
//               ),
//               _buildDropdown(
//                 label: "커리어",
//                 value: selectedCareer,
//                 options: ["", "신입", "경력 3년차", "경력 5년차 이상"],
//                 onChanged: (value) {
//                   setState(() => selectedCareer = value);
//                   applyFilters();
//                 },
//               ),
//               _buildDropdown(
//                 label: "회사",
//                 value: selectedCompany,
//                 options: ["", "네이버", "카카오", "삼성전자"],
//                 onChanged: (value) {
//                   setState(() => selectedCompany = value);
//                   applyFilters();
//                 },
//               ),
//             ],
//           ),

//           /// 🔄 **필터 초기화 버튼**
//           if (searchQuery.isNotEmpty ||
//               selectedJob.isNotEmpty ||
//               selectedCareer.isNotEmpty ||
//               selectedCompany.isNotEmpty)
//             Align(
//               alignment: Alignment.centerRight,
//               child: TextButton.icon(
//                 onPressed: resetFilters,
//                 icon: const Icon(Icons.refresh, color: Colors.blueAccent),
//                 label: const Text("필터 초기화",
//                     style: TextStyle(color: Colors.blueAccent)),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   /// **📌 드롭다운 필터 위젯**
//   Widget _buildDropdown({
//     required String label,
//     required String value,
//     required List<String> options,
//     required Function(String) onChanged,
//   }) {
//     return DropdownButton<String>(
//       value: value,
//       hint: Text(label),
//       items: options
//           .map((option) => DropdownMenuItem(
//                 value: option,
//                 child: Text(option.isEmpty ? "선택 안함" : option),
//               ))
//           .toList(),
//       onChanged: (newValue) {
//         if (newValue != null) {
//           onChanged(newValue);
//         }
//       },
//     );
//   }
// }

// // class SearchFilterBar extends StatefulWidget {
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

// // class _SearchFilterBarState extends State<SearchFilterBar> {
// //   String selectedJob = "";
// //   String selectedCareer = "";
// //   String selectedCompany = "";
// //   String searchQuery = ""; // ✅ 검색어 상태 추가
// //   final TextEditingController _searchController = TextEditingController();

// //   void applyFilters() {
// //     widget.onFilterApplied({
// //       "query": searchQuery, // ✅ 검색어 추가
// //       "직무": selectedJob,
// //       "커리어": selectedCareer,
// //       "회사": selectedCompany,
// //     });
// //   }

// //   void resetFilters() {
// //     setState(() {
// //       searchQuery = "";
// //       selectedJob = "";
// //       selectedCareer = "";
// //       selectedCompany = "";
// //       _searchController.clear(); // ✅ 검색어 초기화
// //     });
// //     widget.onResetFilters();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           /// 🔍 **검색 입력 필드**
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12.0),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[100],
// //               borderRadius: BorderRadius.circular(6),
// //               border: Border.all(color: Colors.grey[300]!),
// //             ),
// //             child: Row(
// //               children: [
// //                 Expanded(
// //                   child: TextField(
// //                     controller: _searchController,
// //                     decoration: const InputDecoration(
// //                       hintText: "🔍 검색어를 입력하세요",
// //                       border: InputBorder.none,
// //                       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
// //                     ),
// //                     onChanged: (value) {
// //                       setState(() => searchQuery = value);
// //                     },
// //                     onSubmitted: (_) => applyFilters(), // ✅ Enter 키 입력 시 검색 적용
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.search, color: Colors.blueAccent),
// //                   onPressed: applyFilters, // ✅ 검색 버튼 클릭 시 필터 적용
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 12),

// //           /// 🔹 **필터 선택 영역**
// //           Wrap(
// //             spacing: 8,
// //             children: [
// //               _buildDropdown(
// //                 label: "직무",
// //                 value: selectedJob,
// //                 options: ["", "디자인", "개발", "기획"],
// //                 onChanged: (value) {
// //                   setState(() => selectedJob = value);
// //                   applyFilters();
// //                 },
// //               ),
// //               _buildDropdown(
// //                 label: "커리어",
// //                 value: selectedCareer,
// //                 options: ["", "신입", "경력 3년차", "경력 5년차 이상"],
// //                 onChanged: (value) {
// //                   setState(() => selectedCareer = value);
// //                   applyFilters();
// //                 },
// //               ),
// //               _buildDropdown(
// //                 label: "회사",
// //                 value: selectedCompany,
// //                 options: ["", "네이버", "카카오", "삼성전자"],
// //                 onChanged: (value) {
// //                   setState(() => selectedCompany = value);
// //                   applyFilters();
// //                 },
// //               ),
// //             ],
// //           ),

// //           /// 🔄 **필터 초기화 버튼**
// //           if (searchQuery.isNotEmpty ||
// //               selectedJob.isNotEmpty ||
// //               selectedCareer.isNotEmpty ||
// //               selectedCompany.isNotEmpty)
// //             Align(
// //               alignment: Alignment.centerRight,
// //               child: TextButton.icon(
// //                 onPressed: resetFilters,
// //                 icon: const Icon(Icons.refresh, color: Colors.blueAccent),
// //                 label: const Text("필터 초기화",
// //                     style: TextStyle(color: Colors.blueAccent)),
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 드롭다운 필터 위젯**
// //   Widget _buildDropdown({
// //     required String label,
// //     required String value,
// //     required List<String> options,
// //     required Function(String) onChanged,
// //   }) {
// //     return DropdownButton<String>(
// //       value: value,
// //       hint: Text(label),
// //       items: options
// //           .map((option) => DropdownMenuItem(
// //                 value: option,
// //                 child: Text(option.isEmpty ? "선택 안함" : option),
// //               ))
// //           .toList(),
// //       onChanged: (newValue) {
// //         if (newValue != null) {
// //           onChanged(newValue);
// //         }
// //       },
// //     );
// //   }
// // }

// /// **📌 검색 필터 바 (레딧 스타일)**
// // class SearchFilterBar extends StatefulWidget {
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

// // class _SearchFilterBarState extends State<SearchFilterBar> {
// //   String selectedJob = "";
// //   String selectedCareer = "";
// //   String selectedCompany = "";

// //   void applyFilters() {
// //     widget.onFilterApplied({
// //       "직무": selectedJob,
// //       "커리어": selectedCareer,
// //       "회사": selectedCompany,
// //     });
// //   }

// //   void resetFilters() {
// //     setState(() {
// //       selectedJob = "";
// //       selectedCareer = "";
// //       selectedCompany = "";
// //     });
// //     widget.onResetFilters();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           /// 🔍 **검색 입력 필드**
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12.0),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[100],
// //               borderRadius: BorderRadius.circular(6),
// //               border: Border.all(color: Colors.grey[300]!),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Expanded(
// //                   child: TextField(
// //                     decoration: InputDecoration(
// //                       hintText: "🔍 검색어를 입력하세요",
// //                       border: InputBorder.none,
// //                       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
// //                     ),
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.search, color: Colors.blueAccent),
// //                   onPressed: applyFilters, // ✅ 검색 버튼 클릭 시 필터 적용
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 12),

// //           /// 🔹 **필터 선택 영역**
// //           Wrap(
// //             spacing: 8,
// //             children: [
// //               _buildDropdown(
// //                 label: "직무",
// //                 value: selectedJob,
// //                 options: ["", "디자인", "개발", "기획"],
// //                 onChanged: (value) {
// //                   setState(() => selectedJob = value);
// //                   applyFilters();
// //                 },
// //               ),
// //               _buildDropdown(
// //                 label: "커리어",
// //                 value: selectedCareer,
// //                 options: ["", "신입", "경력 3년차", "경력 5년차 이상"],
// //                 onChanged: (value) {
// //                   setState(() => selectedCareer = value);
// //                   applyFilters();
// //                 },
// //               ),
// //               _buildDropdown(
// //                 label: "회사",
// //                 value: selectedCompany,
// //                 options: ["", "네이버", "카카오", "삼성전자"],
// //                 onChanged: (value) {
// //                   setState(() => selectedCompany = value);
// //                   applyFilters();
// //                 },
// //               ),
// //             ],
// //           ),

// //           /// 🔄 **필터 초기화 버튼**
// //           if (selectedJob.isNotEmpty ||
// //               selectedCareer.isNotEmpty ||
// //               selectedCompany.isNotEmpty)
// //             Align(
// //               alignment: Alignment.centerRight,
// //               child: TextButton.icon(
// //                 onPressed: resetFilters,
// //                 icon: const Icon(Icons.refresh, color: Colors.blueAccent),
// //                 label: const Text("필터 초기화",
// //                     style: TextStyle(color: Colors.blueAccent)),
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 드롭다운 필터 위젯**
// //   Widget _buildDropdown({
// //     required String label,
// //     required String value,
// //     required List<String> options,
// //     required Function(String) onChanged,
// //   }) {
// //     return DropdownButton<String>(
// //       value: value,
// //       hint: Text(label),
// //       items: options
// //           .map((option) => DropdownMenuItem(
// //                 value: option,
// //                 child: Text(option.isEmpty ? "선택 안함" : option),
// //               ))
// //           .toList(),
// //       onChanged: (newValue) {
// //         if (newValue != null) {
// //           onChanged(newValue);
// //         }
// //       },
// //     );
// //   }
// // }

// // class SearchFilterBar extends ConsumerWidget {
// //   const SearchFilterBar({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final filters = ref.watch(searchFiltersProvider);

// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12.0),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[100],
// //               borderRadius: BorderRadius.circular(6),
// //               border: Border.all(color: Colors.grey[300]!),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Expanded(
// //                   child: TextField(
// //                     decoration: InputDecoration(
// //                       hintText: "🔍 검색어를 입력하세요",
// //                       border: InputBorder.none,
// //                       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
// //                     ),
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.search, color: Colors.blueAccent),
// //                   onPressed: () {},
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           Wrap(
// //             spacing: 8,
// //             children: [
// //               FilterDropdownButton(
// //                 label: "직무",
// //                 onSelected: (value) {
// //                   ref.read(searchFiltersProvider.notifier).state["직무"] = value;
// //                   ref
// //                       .read(homeControllerProvider.notifier)
// //                       .applyFilters(ref.read(searchFiltersProvider));
// //                 },
// //                 options: ["디자이너", "개발", "기획"],
// //                 //  ["디자인", "개발", "기획"],
// //               ),
// //               FilterDropdownButton(
// //                 label: "커리어",
// //                 onSelected: (value) {
// //                   ref.read(searchFiltersProvider.notifier).state["커리어"] = value;
// //                   ref
// //                       .read(homeControllerProvider.notifier)
// //                       .applyFilters(ref.read(searchFiltersProvider));
// //                 },
// //                 options: ["신입", "경력 3년차", "경력 5년차 이상"],
// //               ),
// //               FilterDropdownButton(
// //                 label: "회사",
// //                 onSelected: (value) {
// //                   ref.read(searchFiltersProvider.notifier).state["회사"] = value;
// //                   ref
// //                       .read(homeControllerProvider.notifier)
// //                       .applyFilters(ref.read(searchFiltersProvider));
// //                 },
// //                 options: ["네이버", "카카오", "삼성전자"],
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class SearchFilterBar extends StatelessWidget {
// //   const SearchFilterBar({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12.0),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[100],
// //               borderRadius: BorderRadius.circular(6),
// //               border: Border.all(color: Colors.grey[300]!),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Expanded(
// //                   child: TextField(
// //                     decoration: InputDecoration(
// //                       hintText: "🔍 검색어를 입력하세요",
// //                       border: InputBorder.none,
// //                       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
// //                     ),
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.search, color: Colors.blueAccent),
// //                   onPressed: () {},
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           Wrap(
// //             spacing: 8,
// //             children: [
// //               FilterDropdownButton(
// //                 label: "직무",
// //                 onSelected: (value) {},
// //                 options: [
// //                   "디자인",
// //                   "개발",
// //                   "기획",
// //                 ],
// //               ),
// //               FilterDropdownButton(
// //                 label: "커리어",
// //                 onSelected: (value) {},
// //                 options: [
// //                   "신입",
// //                   "경력 3년차",
// //                   "경력 5년차 이상",
// //                 ],
// //               ),
// //               FilterDropdownButton(
// //                 label: "회사",
// //                 onSelected: (value) {},
// //                 options: [
// //                   "네이버",
// //                   "카카오",
// //                   "삼성전자",
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class SearchFilterBar extends StatelessWidget {
// //   const SearchFilterBar({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
// //       child: Column(
// //         children: [
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 16.0),
// //             decoration: BoxDecoration(
// //               color: Colors.grey[300],
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Expanded(
// //                   child: TextField(
// //                     decoration: InputDecoration(
// //                       hintText: "검색 플레이스 홀더",
// //                       border: InputBorder.none,
// //                     ),
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.search, color: Colors.grey),
// //                   onPressed: () {},
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               FilterDropdownButton(
// //                 label: "직무",
// //                 onSelected: (value) {},
// //                 options: [
// //                   "옵션1",
// //                   "옵션2",
// //                   "옵션3",
// //                 ],
// //               ),
// //               FilterDropdownButton(
// //                   label: "커리어",
// //                   onSelected: (value) {},
// //                   options: [
// //                     "옵션1",
// //                     "옵션2",
// //                     "옵션3",
// //                   ]),
// //               FilterDropdownButton(
// //                   label: "회사",
// //                   onSelected: (value) {},
// //                   options: [
// //                     "옵션1",
// //                     "옵션2",
// //                     "옵션3",
// //                   ]),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
