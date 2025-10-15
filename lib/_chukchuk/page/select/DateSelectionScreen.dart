import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/widget/select/TimeSlotTile.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:logger/logger.dart';
import 'package:table_calendar/table_calendar.dart';

class DateSelectionScreen extends ConsumerStatefulWidget {
  final void Function(Map<String, dynamic>) onNext;
  const DateSelectionScreen({super.key, required this.onNext});

  @override
  _DateSelectionScreenState createState() => _DateSelectionScreenState();
}

class _DateSelectionScreenState extends ConsumerState<DateSelectionScreen> {
  DateTime _focusedDay = DateTime.now();
  final Set<DateTime> _selectedDays = {}; // ✅ 사용자가 선택한 날짜
  final Map<DateTime, Set<String>> _selectedDateTimes = {}; // ✅ 날짜별 선택된 시간

  /// **✅ 선택 가능한 시간 목록 (예제)**
  final Map<DateTime, List<String>> availableTimesByDate = {
    DateTime(2025, 3, 10): ["09:00 - 09:20", "10:00 - 10:20"],
    DateTime(2025, 3, 12): ["11:30 - 11:50", "12:30 - 12:50"],
    DateTime(2025, 3, 14): ["14:00 - 14:20", "15:30 - 15:50"],
    DateTime(2025, 3, 19): ["17:00 - 17:20", "18:30 - 18:50"],
  };

  /// ✅ 날짜 선택/해제
  void _toggleDateSelection(DateTime date) {
    setState(() {
      if (_selectedDays.contains(date)) {
        _selectedDays.remove(date);
        _selectedDateTimes.remove(date); // 해당 날짜의 시간도 초기화
      } else {
        if (_selectedDays.length < 3) {
          _selectedDays.add(date);
        }
      }
    });
  }

  /// ✅ `(날짜, 시간)` 선택/해제 처리
  void _toggleTimeSelection(DateTime date, String time) {
    setState(() {
      if (_selectedDateTimes.containsKey(date)) {
        if (_selectedDateTimes[date]!.contains(time)) {
          _selectedDateTimes[date]!.remove(time);
          if (_selectedDateTimes[date]!.isEmpty) {
            _selectedDateTimes.remove(date);
          }
        } else {
          _selectedDateTimes[date]!.add(time);
        }
      } else {
        _selectedDateTimes[date] = {time};
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// **📌 제목 및 설명**
              const Text(
                "커피챗 일자를 선택해주세요",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                "최대 3개의 (일자, 시간) 조합을 선택할 수 있습니다.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 20),

              /// **📅 날짜 선택 (달력)**
              TableCalendar(
                firstDay: DateTime.utc(2024, 1, 1),
                lastDay: DateTime.utc(2025, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => _selectedDays.contains(day),
                onDaySelected: (selectedDay, focusedDay) {
                  _toggleDateSelection(selectedDay);
                  setState(() {
                    _focusedDay = focusedDay;
                  });
                },
                calendarFormat: CalendarFormat.month,
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(fontSize: 18),
                ),
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: themeRef.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: const TextStyle(color: Colors.white),
                  todayTextStyle: const TextStyle(color: Colors.black),
                ),
              ),

              const SizedBox(height: 20),

              /// **✅ 사용자가 선택한 날짜들의 예약 가능 시간 표시**
              ..._selectedDays.map((date) {
                final fixedDate = DateTime(date.year, date.month, date.day);
                final times = availableTimesByDate[fixedDate] ?? [];
                // availableTimesByDate[date] ?? [];
                Logger().i("times: $times");
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${date.year}년 ${date.month}월 ${date.day}일",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      alignment: WrapAlignment.center,
                      children: times
                          .map((time) => TimeSlotTile(
                                time: time,
                                isSelected:
                                    _selectedDateTimes[date]?.contains(time) ??
                                        false,
                                onTap: () => _toggleTimeSelection(date, time),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }).toList(),

              const SizedBox(height: 30),

              /// **📌 일정 선택 제한 안내**
              const Text(
                "일정은 현재 일 기준으로 다음날부터 2주까지 선택 가능합니다.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              /// **📌 다음 버튼**
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _selectedDateTimes.isNotEmpty
                        ? () {
                            Logger().i(
                                "selectedDateTimes: ${_selectedDateTimes.length}");

                            // ✅ (날짜, 시간) 개별 객체로 변환
                            List<Map<String, String>> formattedDateTimes = [];
                            _selectedDateTimes.forEach((date, times) {
                              for (var time in times) {
                                formattedDateTimes.add({
                                  "date": date.toIso8601String(), // 날짜
                                  "time": time, // 시간
                                });
                              }
                            });

                            widget.onNext({
                              "date_times":
                                  formattedDateTimes, // ✅ List<Map<String, String>> 형태로 전달
                            });
                          }
                        : null,

                    // _selectedDateTimes.isNotEmpty
                    //     ? () {
                    //         Logger().i(
                    //             "selectedDateTimes: ${_selectedDateTimes.length}");

                    //         // ✅ 날짜-시간 데이터를 Map 형태로 변환
                    //         List<Map<String, dynamic>> formattedDateTimes =
                    //             _selectedDateTimes.entries.map((entry) {
                    //           return {
                    //             "date": entry.key.toIso8601String(), // 날짜
                    //             "times":
                    //                 entry.value.toList(), // 해당 날짜의 선택된 시간 목록
                    //           };
                    //         }).toList();

                    //         widget.onNext({
                    //           "date_times":
                    //               formattedDateTimes, // ✅ List<Map<String, dynamic>> 형태로 전달
                    //         });
                    //       }
                    //     : null,

                    // _selectedDateTimes.isNotEmpty
                    //     ? () {
                    //         Logger().i(
                    //             "selectedDateTimes: ${_selectedDateTimes.length}");
                    //         widget.onNext({
                    //           "date_times": _selectedDateTimes.entries.map((e) {
                    //             return "${e.key.toIso8601String()} - ${e.value.join(", ")}";
                    //           }).toList(),
                    //         });
                    //       }
                    //     : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _selectedDateTimes.isNotEmpty
                          ? themeRef.primaryColor
                          : Colors.grey[400],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "다음",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class DateSelectionScreen extends ConsumerStatefulWidget {
//   final void Function(Map<String, String>) onNext;
//   const DateSelectionScreen({super.key, required this.onNext});

//   @override
//   _DateSelectionScreenState createState() => _DateSelectionScreenState();
// }

// class _DateSelectionScreenState extends ConsumerState<DateSelectionScreen> {
//   DateTime _focusedDay = DateTime.now();
//   // DateTime? _selectedDay;
//   // String? _selectedTime;
//   List<DateTime> _selectedDays = [];
//   List<String> _selectedTimes = [];

//   /// **✅ 선택 가능한 시간 목록**
//   final List<String> morningTimes = [
//     "09:00 - 09:20",
//     "10:00 - 10:20",
//     "11:30 - 11:50",
//     "12:30 - 12:50"
//   ];

//   final List<String> afternoonTimes = [
//     "14:00 - 14:20",
//     "15:30 - 15:50",
//     "17:00 - 17:20",
//     "18:30 - 18:50"
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final themeRef = ref.watch(themeProvider);
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),

//               /// **📌 제목 및 설명**
//               const Text(
//                 "커피챗 일자를 선택해주세요",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 5),
//               const Text(
//                 "커피챗 일자는 최대 한 번까지 미룰 수 있으니 신중하게 선택해주세요",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),

//               /// **📅 날짜 선택 (달력)**
//               TableCalendar(
//                 firstDay: DateTime.utc(2024, 1, 1),
//                 lastDay: DateTime.utc(2025, 12, 31),
//                 focusedDay: _focusedDay,
//                 selectedDayPredicate: (day) => _selectedDays.contains(day),
//                 // isSameDay(_selectedDay, day),
//                 onDaySelected: (selectedDay, focusedDay) {
//                   setState(() {
//                     if (_selectedDays.contains(selectedDay)) {
//                       _selectedDays.remove(selectedDay);
//                     } else {
//                       _selectedDays.add(selectedDay);
//                     }
//                     // _selectedDay = selectedDay;
//                     _focusedDay = focusedDay;
//                   });
//                 },
//                 calendarFormat: CalendarFormat.month,
//                 headerStyle: const HeaderStyle(
//                   formatButtonVisible: false,
//                   titleCentered: true,
//                   titleTextStyle: TextStyle(fontSize: 18),
//                 ),
//                 calendarStyle: CalendarStyle(
//                   todayDecoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     shape: BoxShape.circle,
//                   ),
//                   selectedDecoration: BoxDecoration(
//                     color: themeRef.primaryColor,
//                     //  Colors.blueAccent,
//                     shape: BoxShape.circle,
//                   ),
//                   selectedTextStyle: const TextStyle(color: Colors.white),
//                   todayTextStyle: const TextStyle(color: Colors.black),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               /// **⌚️ 오전 시간 선택**
//               const Text(
//                 "오전",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               _buildTimeSlots(morningTimes),

//               const SizedBox(height: 20),

//               /// **🌆 오후 시간 선택**
//               const Text(
//                 "오후",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               _buildTimeSlots(afternoonTimes),

//               const SizedBox(height: 30),

//               /// **📌 일정 선택 제한 안내**
//               const Text(
//                 "일정은 현재 일 기준으로 다음날부터 2주까지 선택 가능합니다.",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),

//               const SizedBox(height: 20),

//               /// **📌 다음 버튼**
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: (_selectedDays
//                             .isNotEmpty) // && _selectedTime != null)
//                         ? () {
//                             widget.onNext({
//                               "date": _selectedDays
//                                   .map((e) => e.toIso8601String())
//                                   .join(","),
//                               // "time": _selectedTime!,
//                             });
//                           }
//                         // (_selectedDay != null && _selectedTime != null)
//                         //     ? () {
//                         //         widget.onNext({
//                         //           "date": _selectedDay!.toIso8601String(),
//                         //           "time": _selectedTime!,
//                         //         });
//                         //       }
//                         : null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: (_selectedDays
//                               .isNotEmpty) // && _selectedTime != null) //  (_selectedDay != null && _selectedTime != null)
//                           ? themeRef.primaryColor
//                           // (_selectedDay != null && _selectedTime != null)
//                           //     ? themeRef.primaryColor
//                           //  Colors.blueAccent
//                           : Colors.grey[400],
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

//   /// **📌 시간 선택 버튼 UI**
//   Widget _buildTimeSlots(List<String> times) {
//     return Wrap(
//       spacing: 10,
//       runSpacing: 10,
//       children: times.map((time) {
//         bool isSelected = _selectedTimes.contains(time);
//         //  _selectedTime == time;
//         return GestureDetector(
//           onTap: () {
//             setState(() {
//               if (_selectedTimes.contains(time)) {
//                 _selectedTimes.remove(time);
//               } else {
//                 _selectedTimes.add(time);
//               }
//               // _selectedTime = time;
//             });
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//             decoration: BoxDecoration(
//               color: isSelected
//                   ? ref.read(themeProvider).primaryColor
//                   : Colors.grey[200],
//               //  Colors.blueAccent : Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//               border: isSelected
//                   ? Border.all(
//                       color: ref.read(themeProvider).primaryColor,
//                       //  Colors.blueAccent,
//                       width: 2,
//                     )
//                   : null,
//             ),
//             child: Text(
//               time,
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: isSelected ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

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
