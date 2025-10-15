// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/SlotModel.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:intl/intl.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';

// /// **전문가 예약 가능한 시간대 표시하는 위젯**
// class ExpertScheduleCalendar extends ConsumerStatefulWidget {
//   final ExpertModel expert;

//   const ExpertScheduleCalendar({super.key, required this.expert});

//   @override
//   _ExpertScheduleCalendarState createState() => _ExpertScheduleCalendarState();
// }

// class _ExpertScheduleCalendarState
//     extends ConsumerState<ExpertScheduleCalendar> {
//   late DateTime _focusedDay;
//   DateTime? _selectedDay;
//   Map<DateTime, List<SlotModel>> _availableSlots = {};

//   @override
//   void initState() {
//     super.initState();
//     _focusedDay = DateTime.now();
//     _loadAvailableSlots();
//   }

//   /// ✅ **API에서 전문가의 예약 가능한 시간 슬롯 가져오기**
//   Future<void> _loadAvailableSlots() async {
//     final apiUrl = "https://your-api-url.com/slots/${widget.expert.id}";
//     try {
//       final response = await Dio().get(apiUrl);

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         Map<DateTime, List<SlotModel>> slotsByDate = {};

//         for (var item in data) {
//           SlotModel slot = SlotModel.fromJson(item);
//           DateTime date =
//               DateTime.utc(slot.date.year, slot.date.month, slot.date.day);

//           if (!slotsByDate.containsKey(date)) {
//             slotsByDate[date] = [];
//           }
//           slotsByDate[date]!.add(slot);
//         }

//         setState(() {
//           _availableSlots = slotsByDate;
//         });
//       }
//     } catch (e) {
//       print("❌ 예약 가능한 슬롯 불러오기 실패: $e");
//     }
//   }

//   /// **특정 날짜에 예약 가능한 시간대 표시**
//   List<SlotModel> _getSlotsForDay(DateTime day) {
//     return _availableSlots[DateTime.utc(day.year, day.month, day.day)] ?? [];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// 📌 **달력 위젯**
//         TableCalendar(
//           firstDay: DateTime.utc(2024, 1, 1),
//           lastDay: DateTime.utc(2025, 12, 31),
//           focusedDay: _focusedDay,
//           calendarFormat: CalendarFormat.month,
//           selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//           eventLoader: _getSlotsForDay,
//           onDaySelected: (selectedDay, focusedDay) {
//             setState(() {
//               _selectedDay = selectedDay;
//               _focusedDay = focusedDay;
//             });
//           },
//           onPageChanged: (focusedDay) => _focusedDay = focusedDay,
//           calendarStyle: CalendarStyle(
//             todayDecoration:
//                 BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
//             selectedDecoration:
//                 BoxDecoration(color: Colors.red, shape: BoxShape.circle),
//             markerDecoration:
//                 BoxDecoration(color: Colors.green, shape: BoxShape.circle),
//           ),
//         ),
//         SizedBox(height: 16),

//         /// 📌 **선택된 날짜의 예약 가능한 시간대 목록**
//         _selectedDay != null
//             ? _buildAvailableSlots()
//             : Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Text("날짜를 선택하면 예약 가능한 시간이 표시됩니다.",
//                     style:
//                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               ),
//       ],
//     );
//   }

//   /// **선택된 날짜의 예약 가능한 시간대 리스트**
//   Widget _buildAvailableSlots() {
//     List<SlotModel> slots = _getSlotsForDay(_selectedDay!);

//     return slots.isNotEmpty
//         ? Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                 child: Text(
//                   "예약 가능 시간: ${DateFormat('yyyy년 MM월 dd일').format(_selectedDay!)}",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: slots.length,
//                 itemBuilder: (context, index) {
//                   SlotModel slot = slots[index];
//                   return ListTile(
//                     leading: Icon(Icons.access_time, color: Colors.blue),
//                     title: Text("${slot.startTime} - ${slot.endTime}",
//                         style: TextStyle(fontSize: 16)),
//                     trailing: ElevatedButton(
//                       onPressed: () {
//                         _bookSlot(slot);
//                       },
//                       child: Text("예약하기"),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           )
//         : Padding(
//             padding: EdgeInsets.all(16),
//             child: Text("이 날짜에는 예약 가능한 시간이 없습니다.",
//                 style: TextStyle(fontSize: 16, color: Colors.red)),
//           );
//   }

//   /// **예약 버튼 클릭 시 API 호출**
//   Future<void> _bookSlot(SlotModel slot) async {
//     final apiUrl = "https://your-api-url.com/slots/${slot.id}/book";
//     try {
//       final response = await Dio().patch(apiUrl);

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("${slot.startTime} 예약이 완료되었습니다!"),
//             duration: Duration(seconds: 2),
//           ),
//         );
//         _loadAvailableSlots(); // 예약 완료 후 목록 갱신
//       }
//     } catch (e) {
//       print("❌ 슬롯 예약 실패: $e");
//     }
//   }
// }

// // class ExpertScheduleCalendar extends ConsumerStatefulWidget {
// //   final ExpertModel expert;

// //   const ExpertScheduleCalendar({super.key, required this.expert});

// //   @override
// //   _ExpertScheduleCalendarState createState() => _ExpertScheduleCalendarState();
// // }

// // class _ExpertScheduleCalendarState
// //     extends ConsumerState<ExpertScheduleCalendar> {
// //   late DateTime _focusedDay;
// //   DateTime? _selectedDay;
// //   Map<DateTime, List<String>> _availableSlots = {};

// //   @override
// //   void initState() {
// //     super.initState();
// //     _focusedDay = DateTime.now();
// //     _loadAvailableSlots();
// //   }

// //   /// ✅ API에서 전문가의 예약 가능한 시간 슬롯 가져오기
// //   Future<void> _loadAvailableSlots() async {
// //     final apiUrl = "https://your-api-url.com/experts/${widget.expert.id}/slots";
// //     try {
// //       final response = await Dio().get(apiUrl);

// //       if (response.statusCode == 200) {
// //         setState(() {
// //           _availableSlots = List<Map<String, dynamic>>.from(response.data);
// //         });
// //       }
// //     } catch (e) {
// //       print("❌ 예약 가능한 슬롯 불러오기 실패: $e");
// //     }
// //   }

// //   /// **예약 가능한 시간대 불러오기 (임시 데이터)**
// //   // void _loadAvailableSlots() {
// //   //   setState(() {
// //   //     _availableSlots = {
// //   //       DateTime.utc(2024, 2, 18): ["10:00 AM", "2:00 PM", "6:00 PM"],
// //   //       DateTime.utc(2024, 2, 19): ["11:00 AM", "3:00 PM"],
// //   //       DateTime.utc(2024, 2, 20): ["9:00 AM", "1:00 PM", "5:00 PM"],
// //   //     };
// //   //   });
// //   // }

// //   /// **특정 날짜에 예약 가능한 시간대 표시**
// //   List<String> _getSlotsForDay(DateTime day) {
// //     return _availableSlots[DateTime.utc(day.year, day.month, day.day)] ?? [];
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         /// 📌 **달력 위젯**
// //         TableCalendar(
// //           firstDay: DateTime.utc(2024, 1, 1),
// //           lastDay: DateTime.utc(2025, 12, 31),
// //           focusedDay: _focusedDay,
// //           calendarFormat: CalendarFormat.month,
// //           selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
// //           eventLoader: _getSlotsForDay,
// //           onDaySelected: (selectedDay, focusedDay) {
// //             setState(() {
// //               _selectedDay = selectedDay;
// //               _focusedDay = focusedDay;
// //             });
// //           },
// //           onPageChanged: (focusedDay) => _focusedDay = focusedDay,
// //           calendarStyle: CalendarStyle(
// //             todayDecoration:
// //                 BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
// //             selectedDecoration:
// //                 BoxDecoration(color: Colors.red, shape: BoxShape.circle),
// //             markerDecoration:
// //                 BoxDecoration(color: Colors.green, shape: BoxShape.circle),
// //           ),
// //         ),
// //         SizedBox(height: 16),

// //         /// 📌 **선택된 날짜의 예약 가능한 시간대 목록**
// //         _selectedDay != null
// //             ? _buildAvailableSlots()
// //             : Padding(
// //                 padding: EdgeInsets.all(16),
// //                 child: Text("날짜를 선택하면 예약 가능한 시간이 표시됩니다.",
// //                     style:
// //                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //               ),
// //       ],
// //     );
// //   }

// //   /// **선택된 날짜의 예약 가능한 시간대 리스트**
// //   Widget _buildAvailableSlots() {
// //     List<String> slots = _getSlotsForDay(_selectedDay!);

// //     return slots.isNotEmpty
// //         ? Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Padding(
// //                 padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
// //                 child: Text(
// //                   "예약 가능 시간: ${DateFormat('yyyy년 MM월 dd일').format(_selectedDay!)}",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //               ListView.builder(
// //                 shrinkWrap: true,
// //                 physics: NeverScrollableScrollPhysics(),
// //                 itemCount: slots.length,
// //                 itemBuilder: (context, index) {
// //                   return ListTile(
// //                     leading: Icon(Icons.access_time, color: Colors.blue),
// //                     title: Text(slots[index], style: TextStyle(fontSize: 16)),
// //                     trailing: ElevatedButton(
// //                       onPressed: () {
// //                         _bookSlot(slots[index]);
// //                       },
// //                       child: Text("예약하기"),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ],
// //           )
// //         : Padding(
// //             padding: EdgeInsets.all(16),
// //             child: Text("이 날짜에는 예약 가능한 시간이 없습니다.",
// //                 style: TextStyle(fontSize: 16, color: Colors.red)),
// //           );
// //   }

// //   /// **예약 버튼 클릭 시 동작**
// //   void _bookSlot(String time) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text("$time 예약이 완료되었습니다!"),
// //         duration: Duration(seconds: 2),
// //       ),
// //     );
// //   }
// // }
