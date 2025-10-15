// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/model/mentor_model.dart';
// import 'package:lms_app/_chukchuk/widget/finder/MentorCard.dart';

// /// **5. 멘토 검색 결과 리스트**
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';

// /// **📌 멘토 검색 결과 리스트**
// class MentorSearchResultList extends StatefulWidget {
//   final List<Mentor> filteredMentors;
//   final VoidCallback onResetFilters;

//   const MentorSearchResultList({
//     super.key,
//     required this.filteredMentors,
//     required this.onResetFilters,
//   });

//   @override
//   _MentorSearchResultListState createState() => _MentorSearchResultListState();
// }

// class _MentorSearchResultListState extends State<MentorSearchResultList> {
//   String _selectedSort = "인기순";

//   List<Mentor> getSortedMentors() {
//     List<Mentor> sortedList = List.from(widget.filteredMentors);

//     switch (_selectedSort) {
//       case "평점순":
//         sortedList.sort((a, b) => b.rating?.compareTo(a.rating ?? -1) ?? 0);
//         break;
//       case "리뷰 많은 순":
//         // sortedList.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
//         break;
//       default: // "인기순" (기본 정렬)
//         break;
//     }
//     return sortedList;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final sortedMentors = getSortedMentors();

//     return Column(
//       children: [
//         // ✅ 상단 정렬 드롭다운 버튼
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               DropdownButton<String>(
//                 value: _selectedSort,
//                 icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
//                 style: const TextStyle(color: Colors.black, fontSize: 14),
//                 underline: Container(height: 0), // 밑줄 제거
//                 onChanged: (String? newValue) {
//                   if (newValue != null) {
//                     setState(() {
//                       _selectedSort = newValue;
//                     });
//                   }
//                 },
//                 items: <String>["인기순", "평점순", "리뷰 많은 순"]
//                     .map<DropdownMenuItem<String>>((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//         ),

//         // ✅ 검색 결과 리스트
//         if (sortedMentors.isEmpty)
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.search_off, size: 60, color: Colors.grey),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "검색 결과가 없습니다.",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 5),
//                 const Text(
//                   "다른 검색 조건을 시도하거나 필터를 초기화해주세요.",
//                   style: TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 15),
//                 ElevatedButton.icon(
//                   onPressed: widget.onResetFilters,
//                   icon: const Icon(Icons.refresh),
//                   label: const Text("필터 초기화"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     foregroundColor: Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           )
//         else
//           Column(
//             children: sortedMentors
//                 .map((mentor) => CCSearchedMentorCard(mentor: mentor))
//                 .toList(),
//           ),
//       ],
//     );
//   }
// }
