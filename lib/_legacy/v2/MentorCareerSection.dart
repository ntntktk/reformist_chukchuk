// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class MentorCareerSection extends ConsumerStatefulWidget {
//   final String mentorId;
//   final List<Map<String, String>> careers;
//   final Function(List<Map<String, String>>) onCareersUpdated;

//   const MentorCareerSection({
//     super.key,
//     required this.mentorId,
//     required this.careers,
//     required this.onCareersUpdated,
//   });

//   @override
//   _MentorCareerSectionState createState() => _MentorCareerSectionState();
// }

// class _MentorCareerSectionState extends ConsumerState<MentorCareerSection> {
//   bool isEditing = false;
//   late List<Map<String, String>> careers;

//   @override
//   void initState() {
//     super.initState();
//     careers = List.from(widget.careers);

//     // ✅ 초기 로드 시 근속 연수 업데이트
//     for (int i = 0; i < careers.length; i++) {
//       _calculateYears(i);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeRef = ref.watch(themeProvider);
//     return Column(
//       children: [
//         /// **헤더 (경력 제목 & 편집 버튼)**
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("경력",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               TextButton(
//                 onPressed: () {
//                   if (isEditing) {
//                     widget.onCareersUpdated(careers);
//                   }
//                   careers.forEach((career) {
//                     _calculateYears(careers.indexOf(career));
//                   });
//                   setState(() => isEditing = !isEditing);
//                 },
//                 child: Text(isEditing ? "저장" : "편집",
//                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ),
//             ],
//           ),
//         ),

//         /// **경력 목록 (없을 경우 추가 버튼 표시)**
//         careers.isEmpty
//             ? _buildEmptyState()
//             : Column(
//                 children: List.generate(careers.length,
//                     (index) => _buildCareerItem(index, themeRef)),
//               ),

//         /// **새 경력 추가 버튼 (편집 중일 때만 표시)**
//         if (isEditing)
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: ElevatedButton.icon(
//               onPressed: _addNewCareer,
//               icon: const Icon(Icons.add, size: 18),
//               label: const Text("새 경력 추가"),
//             ),
//           ),
//       ],
//     );
//   }

//   /// **근속 연수 계산 (년 개월)**
//   void _calculateYears(int index) {
//     final startDateStr = careers[index]["start_date"];
//     final endDateStr = careers[index]["end_date"];

//     if (startDateStr == null || startDateStr.isEmpty) return;

//     try {
//       final startDate = DateFormat("yyyy-MM-dd").parse(startDateStr);
//       final endDate = (endDateStr == null || endDateStr.isEmpty)
//           ? DateTime.now()
//           : DateFormat("yyyy-MM-dd").parse(endDateStr);

//       final int totalMonths = (endDate.year - startDate.year) * 12 +
//           (endDate.month - startDate.month);

//       final int years = totalMonths ~/ 12;
//       final int months = totalMonths % 12;

//       String formattedYears = years > 0 ? "$years년 " : "";
//       String formattedMonths = months > 0 ? "$months개월" : "";

//       careers[index]["years"] = (formattedYears + formattedMonths).trim();
//     } catch (e) {
//       careers[index]["years"] = "0년";
//     }
//   }

//   /// **경력이 없을 때 표시**
//   Widget _buildEmptyState() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           const Text("등록된 경력이 없습니다.\n경력을 추가해주세요!",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 10),
//           ElevatedButton.icon(
//             onPressed: _addNewCareer,
//             icon: const Icon(Icons.add, size: 18),
//             label: const Text("새 경력 추가"),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **경력 아이템**
//   Widget _buildCareerItem(int index, ThemeProviderState themeRef) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// **회사명 & 근속기간**
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               isEditing
//                   ? _buildTextField(index, "회사명", "company")
//                   : Text(careers[index]["company"] ?? "",
//                       style: pretendardTextTheme.labelLarge),
//               isEditing
//                   ? _buildTextField(index, "근속기간", "years", isNumeric: true)
//                   : Text("${careers[index]["years"] ?? ""}년",
//                       style: pretendardTextTheme.labelMedium
//                           ?.copyWith(color: Color(0xff939699))
//                       //  const TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//             ],
//           ),
//           SizedBox(
//             height: 6.h,
//             // 4,
//           ),

//           /// **직무 & 재직 여부 배지**
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               isEditing
//                   ? _buildTextField(index, "직무", "position")
//                   : Text(careers[index]["position"] ?? "",
//                       style: pretendardTextTheme.labelLarge),

//               /// **현직 여부 배지 or 토글**
//               isEditing
//                   ? Switch(
//                       value: careers[index]["status"] == "현직",
//                       onChanged: (value) {
//                         setState(() {
//                           careers[index]["status"] = value ? "현직" : "퇴사";
//                           if (value) careers[index]["end_date"] = "";
//                         });
//                         _calculateYears(index);
//                       },
//                     )
//                   : (careers[index]["status"] == "현직"
//                       ? Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(
//                             color: themeRef.secondary100,
//                             borderRadius: BorderRadius.circular(2),
//                           ),
//                           child: Text(
//                             "현직",
//                             style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xff008927)),
//                           ),
//                         )
//                       : const SizedBox.shrink()),
//             ],
//           ),
//           const SizedBox(height: 8),
//           if (isEditing)
//             Align(
//               alignment: Alignment.centerRight,
//               child: TextButton(
//                 onPressed: () => _removeCareer(index),
//                 style: TextButton.styleFrom(foregroundColor: Colors.red),
//                 child: const Text("삭제"),
//               ),
//             ),
//           const Divider(height: 1, thickness: 1),
//         ],
//       ),
//     );
//   }

//   /// **텍스트 입력 필드**
//   Widget _buildTextField(int index, String label, String key,
//       {bool isNumeric = false}) {
//     return isNumeric
//         ? SizedBox(
//             width: 70,
//             child: TextFormField(
//               initialValue: careers[index][key],
//               onChanged: (value) {
//                 careers[index][key] = value;
//                 widget.onCareersUpdated(careers);
//               },
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(border: OutlineInputBorder()),
//             ),
//           )
//         : Expanded(
//             child: TextFormField(
//               initialValue: careers[index][key],
//               onChanged: (value) {
//                 careers[index][key] = value;
//                 widget.onCareersUpdated(careers);
//               },
//               decoration: const InputDecoration(border: OutlineInputBorder()),
//             ),
//           );
//   }

//   /// **새 경력 추가**
//   void _addNewCareer() {
//     setState(() {
//       careers.add({
//         "company": "",
//         "position": "",
//         "start_date": "",
//         "end_date": "",
//         "status": "퇴사",
//         "years": "0",
//       });
//     });
//   }

//   _removeCareer(int index) {
//     setState(() {
//       careers.removeAt(index);
//       widget.onCareersUpdated(careers);
//     });
//   }
// }

// // class MentorCareerSection extends ConsumerStatefulWidget {
// //   final String mentorId;
// //   final List<Map<String, String>> careers;
// //   final Function(List<Map<String, String>>) onCareersUpdated;

// //   const MentorCareerSection({
// //     super.key,
// //     required this.mentorId,
// //     required this.careers,
// //     required this.onCareersUpdated,
// //   });

// //   @override
// //   _MentorCareerSectionState createState() => _MentorCareerSectionState();
// // }

// // class _MentorCareerSectionState extends ConsumerState<MentorCareerSection> {
// //   bool isEditing = false;
// //   late List<Map<String, String>> careers;

// //   @override
// //   void initState() {
// //     super.initState();
// //     careers = List.from(widget.careers);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final mentorController = ref.read(mentorControllerProvider.notifier);

// //     return Column(
// //       children: [
// //         /// **헤더 (경력 제목 & 편집 버튼)**
// //         Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text("경력",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               TextButton(
// //                 onPressed: () {
// //                   if (isEditing) _updateCareers(mentorController);
// //                   setState(() => isEditing = !isEditing);
// //                 },
// //                 child: Text(isEditing ? "저장" : "편집",
// //                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //             ],
// //           ),
// //         ),
// //         const Divider(height: 1, thickness: 1),

// //         /// **경력 목록 (없을 경우 추가 버튼 표시)**
// //         careers.isEmpty
// //             ? _buildEmptyState()
// //             : Column(
// //                 children: List.generate(
// //                     careers.length, (index) => _buildCareerItem(index)),
// //               ),

// //         /// **새 경력 추가 버튼 (편집 중일 때만 표시)**
// //         if (isEditing)
// //           Padding(
// //             padding: const EdgeInsets.symmetric(vertical: 8),
// //             child: ElevatedButton.icon(
// //               onPressed: _addNewCareer,
// //               icon: const Icon(Icons.add, size: 18),
// //               label: const Text("새 경력 추가"),
// //             ),
// //           ),
// //       ],
// //     );
// //   }

// //   /// **경력이 없을 때 표시**
// //   Widget _buildEmptyState() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         children: [
// //           const Text("등록된 경력이 없습니다.\n경력을 추가해주세요!",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(fontSize: 14, color: Colors.grey)),
// //           const SizedBox(height: 10),
// //           ElevatedButton.icon(
// //             onPressed: _addNewCareer,
// //             icon: const Icon(Icons.add, size: 18),
// //             label: const Text("새 경력 추가"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **경력 아이템**
// //   Widget _buildCareerItem(int index) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           _buildTextField(index, "회사명", "company"),
// //           const SizedBox(height: 8),
// //           _buildTextField(index, "직무", "position"),
// //           const SizedBox(height: 8),
// //           _buildDateFields(index),
// //           const SizedBox(height: 8),
// //           Text("📅 근무 연수: ${careers[index]["years"] ?? "0"}년",
// //               style:
// //                   const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
// //           _buildEmploymentStatus(index),
// //           if (isEditing)
// //             Align(
// //               alignment: Alignment.centerRight,
// //               child: TextButton(
// //                 onPressed: () => _removeCareer(index),
// //                 style: TextButton.styleFrom(foregroundColor: Colors.red),
// //                 child: const Text("삭제"),
// //               ),
// //             ),
// //           const Divider(height: 1, thickness: 1),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **텍스트 입력 필드 (회사명 & 직무)**
// //   Widget _buildTextField(int index, String label, String key) {
// //     return isEditing
// //         ? TextFormField(
// //             initialValue: careers[index][key],
// //             onChanged: (value) {
// //               careers[index][key] = value;
// //               widget.onCareersUpdated(careers);
// //             },
// //             decoration:
// //                 InputDecoration(labelText: label, border: OutlineInputBorder()),
// //           )
// //         : Text("📌 ${careers[index][key] ?? ""}",
// //             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold));
// //   }

// //   /// **날짜 입력 필드 (시작일 & 종료일)**
// //   Widget _buildDateFields(int index) {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: TextFormField(
// //             initialValue: careers[index]["start_date"],
// //             onChanged: (value) {
// //               careers[index]["start_date"] = value;
// //               _calculateYears(index);
// //               widget.onCareersUpdated(careers);
// //             },
// //             decoration: const InputDecoration(
// //                 labelText: "시작일 (YYYY-MM-DD)", border: OutlineInputBorder()),
// //           ),
// //         ),
// //         const SizedBox(width: 8),
// //         Expanded(
// //           child: TextFormField(
// //             initialValue: careers[index]["end_date"],
// //             enabled: careers[index]["status"] != "현직",
// //             onChanged: (value) {
// //               careers[index]["end_date"] = value;
// //               _calculateYears(index);
// //               widget.onCareersUpdated(careers);
// //             },
// //             decoration: const InputDecoration(
// //                 labelText: "종료일 (YYYY-MM-DD)", border: OutlineInputBorder()),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **재직 여부 토글 스위치**
// //   Widget _buildEmploymentStatus(int index) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         const Text("재직 여부:", style: TextStyle(fontSize: 14)),
// //         Switch(
// //           value: careers[index]["status"] == "현직",
// //           onChanged: (value) {
// //             careers[index]["status"] = value ? "현직" : "퇴사";
// //             if (value) careers[index]["end_date"] = "";
// //             _calculateYears(index);
// //             widget.onCareersUpdated(careers);
// //             setState(() {});
// //           },
// //         ),
// //       ],
// //     );
// //   }

// //   /// **근무 연수 자동 계산**
// //   void _calculateYears(int index) {
// //     final startDateStr = careers[index]["start_date"];
// //     final endDateStr = careers[index]["end_date"];

// //     if (startDateStr == null || startDateStr.isEmpty) return;

// //     try {
// //       final startDate = DateFormat("yyyy-MM-dd").parse(startDateStr);
// //       final endDate = (endDateStr == null || endDateStr.isEmpty)
// //           ? DateTime.now()
// //           : DateFormat("yyyy-MM-dd").parse(endDateStr);

// //       final years = endDate.difference(startDate).inDays / 365.0;
// //       careers[index]["years"] = years.toStringAsFixed(1);
// //     } catch (e) {
// //       careers[index]["years"] = "0";
// //     }
// //   }

// //   /// **새 경력 추가**
// //   void _addNewCareer() {
// //     setState(() {
// //       careers.add({
// //         "company": "",
// //         "position": "",
// //         "start_date": "",
// //         "end_date": "",
// //         "status": "퇴사",
// //         "years": "0",
// //       });
// //       widget.onCareersUpdated(careers);
// //     });
// //   }

// //   /// **경력 삭제**
// //   void _removeCareer(int index) {
// //     setState(() {
// //       careers.removeAt(index);
// //       widget.onCareersUpdated(careers);
// //     });
// //   }

// //   /// **서버에 경력 업데이트**
// //   void _updateCareers(MentorController mentorController) async {
// //     try {
// //       await mentorController.submitMentorCareers(
// //         mentorId: widget.mentorId,
// //         selectedCareers: careers,
// //       );
// //       widget.onCareersUpdated(careers);
// //     } catch (e) {
// //       print("❌ 경력 업데이트 실패: $e");
// //     }
// //   }
// // }

// // class MentorCareerSection extends ConsumerStatefulWidget {
// //   final String mentorId;
// //   final List<Map<String, String>> careers;
// //   final Function(List<Map<String, String>>) onCareersUpdated; // ✅ 콜백 추가

// //   const MentorCareerSection({
// //     super.key,
// //     required this.mentorId,
// //     required this.careers,
// //     required this.onCareersUpdated, // ✅ 콜백 추가
// //   });

// //   @override
// //   _MentorCareerSectionState createState() => _MentorCareerSectionState();
// // }

// // class _MentorCareerSectionState extends ConsumerState<MentorCareerSection> {
// //   bool isEditing = false;
// //   late List<Map<String, String>> careers;

// //   @override
// //   void initState() {
// //     super.initState();
// //     careers = List.from(widget.careers); // 원본 데이터 복사
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final mentorController = ref.read(mentorControllerProvider.notifier);

// //     return Column(
// //       children: [
// //         /// 🔹 "경력" 타이틀 & 편집 버튼
// //         Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text("경력",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               TextButton(
// //                 onPressed: () {
// //                   if (isEditing) {
// //                     _updateCareers(mentorController);
// //                   }
// //                   setState(() {
// //                     isEditing = !isEditing;
// //                   });
// //                 },
// //                 child: Text(isEditing ? "저장" : "편집",
// //                     style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //               ),
// //             ],
// //           ),
// //         ),
// //         const Divider(height: 1, thickness: 1),
// //         Column(
// //           children: List.generate(careers.length, (index) {
// //             return _buildCareerItem(index);
// //           }),
// //         ),
// //       ],
// //     );
// //   }

// //   /// **📌 개별 경력 아이템**
// //   Widget _buildCareerItem(int index) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           /// 🔹 회사명 필드 (편집 모드 적용)
// //           isEditing
// //               ? Expanded(
// //                   child: TextFormField(
// //                     initialValue: careers[index]["company"],
// //                     onChanged: (value) {
// //                       careers[index]["company"] = value;
// //                       widget.onCareersUpdated(careers); // ✅ 콜백 호출
// //                     },
// //                     decoration: const InputDecoration(
// //                       border: OutlineInputBorder(),
// //                       contentPadding:
// //                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //                     ),
// //                   ),
// //                 )
// //               : Text(
// //                   careers[index]["company"] ?? "",
// //                   style: const TextStyle(
// //                       fontSize: 14, fontWeight: FontWeight.bold),
// //                 ),
// //           const SizedBox(width: 12),

// //           /// 🔹 현재 근무 상태 (현직 여부)
// //           if (!isEditing && careers[index]["status"] == "현직")
// //             Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
// //               decoration: BoxDecoration(
// //                 color: Colors.grey[300],
// //                 borderRadius: BorderRadius.circular(6),
// //               ),
// //               child: const Text("현직",
// //                   style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
// //             ),

// //           const SizedBox(width: 8),

// //           /// 🔹 기간 필드 (편집 모드 적용)
// //           isEditing
// //               ? Expanded(
// //                   child: TextFormField(
// //                     initialValue: careers[index]["duration"],
// //                     onChanged: (value) {
// //                       careers[index]["duration"] = value;
// //                       widget.onCareersUpdated(careers); // ✅ 콜백 호출
// //                     },
// //                     decoration: const InputDecoration(
// //                       border: OutlineInputBorder(),
// //                       contentPadding:
// //                           EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //                     ),
// //                   ),
// //                 )
// //               : Text(
// //                   careers[index]["duration"] ?? "",
// //                   style: const TextStyle(fontSize: 14, color: Colors.grey),
// //                 ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **📌 경력 업데이트 (서버와 연동)**
// //   void _updateCareers(MentorController mentorController) async {
// //     try {
// //       await mentorController.submitMentorCareers(
// //         mentorId: widget.mentorId,
// //         selectedCareers: careers.map((career) {
// //           return {
// //             "id": widget.mentorId,
// //             "company": career["company"] ?? "",
// //             "position": career["job_title"] ?? "",
// //             "start_date": career["start_date"] ?? "",
// //             "end_date": career["end_date"] ?? "",
// //             "years": career["duration"] ?? "",
// //           };
// //         }).toList(),
// //       );
// //       widget.onCareersUpdated(careers); // ✅ 콜백 호출
// //     } catch (e) {
// //       print("❌ 경력 업데이트 실패: $e");
// //     }
// //   }
// // }
