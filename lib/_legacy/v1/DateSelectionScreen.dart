// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/payment/PaymentScreen.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/select/DateSelectionTile.dart';
// import 'package:lms_app/_chukchuk/widget/select/TimeSlotTile.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:table_calendar/table_calendar.dart';

// class DateSelectionScreen extends StatefulWidget {
//   final void Function(Map<String, String>) onNext;
//   const DateSelectionScreen({super.key, required this.onNext});

//   @override
//   _DateSelectionScreenState createState() => _DateSelectionScreenState();
// }

// class _DateSelectionScreenState extends State<DateSelectionScreen> {
//   String? selectedTime;
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;

//   final List<String> availableTimes = [
//     "12:00-12:20",
//     "12:30-12:50",
//     "18:30-18:50",
//     "18:40-19:00"
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),
//               const Text(
//                 "커피챗 일자 선택",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 5),
//               const Text(
//                 "커피챗 일자는 최대 한 번까지 미룰 수 있으니 신중하게 선택해주세요",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),

//               // **📅 날짜 선택 UI (달력)**
//               TableCalendar(
//                 firstDay: DateTime.utc(2024, 1, 1),
//                 lastDay: DateTime.utc(2025, 12, 31),
//                 focusedDay: _focusedDay,
//                 selectedDayPredicate: (day) {
//                   return isSameDay(_selectedDay, day);
//                 },
//                 onDaySelected: (selectedDay, focusedDay) {
//                   setState(() {
//                     _selectedDay = selectedDay;
//                     _focusedDay = focusedDay;
//                   });
//                 },
//                 calendarFormat: CalendarFormat.month,
//                 headerStyle: const HeaderStyle(
//                   formatButtonVisible: false,
//                   titleCentered: true,
//                 ),
//                 calendarStyle: CalendarStyle(
//                   todayDecoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     shape: BoxShape.circle,
//                   ),
//                   selectedDecoration: BoxDecoration(
//                     color: Colors.black,
//                     shape: BoxShape.circle,
//                   ),
//                   selectedTextStyle: const TextStyle(color: Colors.white),
//                   todayTextStyle: const TextStyle(color: Colors.black),
//                 ),
//               ),

//               const SizedBox(height: 20),
//               const Text(
//                 "시간 선택",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),

//               // **⌚️ 시간 선택 UI**
//               Wrap(
//                 alignment: WrapAlignment.center,
//                 children: availableTimes.map((time) {
//                   return TimeSlotTile(
//                     time: time,
//                     isSelected: selectedTime == time,
//                     onTap: () {
//                       setState(() {
//                         selectedTime = time;
//                       });
//                     },
//                   );
//                 }).toList(),
//               ),

//               const SizedBox(height: 20),

//               Padding(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: (selectedTime != null && _selectedDay != null)
//                         ? () {
//                             // Logger().i(
//                             //     "✅ 선택된 날짜: ${_selectedDay!.toIso8601String()}");
//                             // Logger().i("✅ 선택된 시간: $selectedTime");
//                             // return;
//                             // ✅ 선택된 날짜와 시간을 Map으로 전달
//                             widget.onNext({
//                               "date": _selectedDay!.toIso8601String(),
//                               "time": selectedTime!,
//                             });
//                           }
//                         : null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey[700],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: const Text(
//                       "다음",
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // class DateSelectionScreen extends StatefulWidget {
// //   final void Function(dynamic) onNext;
// //   const DateSelectionScreen({super.key, required this.onNext});

// //   @override
// //   _DateSelectionScreenState createState() => _DateSelectionScreenState();
// // }

// // class _DateSelectionScreenState extends State<DateSelectionScreen> {
// //   // String? selectedDate;
// //   String? selectedTime;

// //   final List<String> availableDates = [
// //     "1",
// //     "2",
// //     "3",
// //     "4",
// //     "5",
// //     "6",
// //     "7",
// //     "8",
// //     "9",
// //     "10",
// //     "11",
// //     "12",
// //     "13",
// //     "14",
// //   ];

// //   final List<String> availableTimes = [
// //     "12:00-12:20",
// //     "12:30-12:50",
// //     "18:30-18:50",
// //     "18:40-19:00"
// //   ];

// //   DateTime _focusedDay = DateTime.now();
// //   DateTime? _selectedDay;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // appBar: AppBar(
// //       //   title: const Text("커피챗 예약"),
// //       //   backgroundColor: Colors.grey[200],
// //       //   elevation: 0,
// //       //   actions: [
// //       //     IconButton(
// //       //       icon: const Icon(Icons.close),
// //       //       onPressed: () => Navigator.pop(context),
// //       //     ),
// //       //   ],
// //       // ),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "커피챗 일자 선택",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 5),
// //               const Text(
// //                 "커피챗 일자는 최대 한 번까지 미룰 수 있으니 신중하게 선택해주세요",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 20),
// //               // 날짜 선택 UI
// //               // **📅 달력 UI**
// //               TableCalendar(
// //                 firstDay: DateTime.utc(2024, 1, 1),
// //                 lastDay: DateTime.utc(2025, 12, 31),
// //                 focusedDay: _focusedDay,
// //                 selectedDayPredicate: (day) {
// //                   return isSameDay(_selectedDay, day);
// //                 },
// //                 onDaySelected: (selectedDay, focusedDay) {
// //                   setState(() {
// //                     _selectedDay = selectedDay;
// //                     _focusedDay = focusedDay;
// //                   });
// //                 },
// //                 calendarFormat: CalendarFormat.month,
// //                 headerStyle: const HeaderStyle(
// //                   formatButtonVisible: false, // "2주 보기" 버튼 숨김
// //                   titleCentered: true, // 월 표시 중앙 정렬
// //                 ),
// //                 calendarStyle: CalendarStyle(
// //                   todayDecoration: BoxDecoration(
// //                     color: Colors.grey[300],
// //                     shape: BoxShape.circle,
// //                   ),
// //                   selectedDecoration: BoxDecoration(
// //                     color: Colors.black,
// //                     shape: BoxShape.circle,
// //                   ),
// //                   selectedTextStyle: const TextStyle(color: Colors.white),
// //                   todayTextStyle: const TextStyle(color: Colors.black),
// //                 ),
// //               ),
// //               // Row(
// //               //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               //   children: availableDates.map((date) {
// //               //     return DateSelectionTile(
// //               //       date: date,
// //               //       isSelected: selectedDate == date,
// //               //       onTap: () {
// //               //         setState(() {
// //               //           selectedDate = date;
// //               //         });
// //               //       },
// //               //     );
// //               //   }).toList(),
// //               // ),
// //               const SizedBox(height: 20),
// //               const Text(
// //                 "시간 선택",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 10),
// //               Wrap(
// //                 alignment: WrapAlignment.center,
// //                 children: availableTimes.map((time) {
// //                   return TimeSlotTile(
// //                     time: time,
// //                     isSelected: selectedTime == time,
// //                     onTap: () {
// //                       setState(() {
// //                         selectedTime = time;
// //                       });
// //                     },
// //                   );
// //                 }).toList(),
// //               ),
// //               // const Spacer(),
// //               Padding(
// //                 padding: const EdgeInsets.only(bottom: 20),
// //                 child: SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     onPressed: (
// //                             // selectedDate != null &&
// //                             selectedTime != null && _selectedDay != null)
// //                         ? () {
// //                             widget.onNext();
// //                             // NextScreen.iOS(context, PaymentScreen());
// //                           }
// //                         : null,
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.grey[700],
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     child: const Text(
// //                       "다음",
// //                       style: TextStyle(fontSize: 18, color: Colors.white),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
