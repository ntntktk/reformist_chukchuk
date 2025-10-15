import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class MentorAvailabilityStep extends StatefulWidget {
  final Function(List<Map<String, dynamic>>) onAvailabilityChanged;
  final VoidCallback onNext;

  const MentorAvailabilityStep({
    super.key,
    required this.onAvailabilityChanged,
    required this.onNext,
  });

  @override
  State<MentorAvailabilityStep> createState() => _MentorAvailabilityStepState();
}

class _MentorAvailabilityStepState extends State<MentorAvailabilityStep> {
  final List<Map<String, dynamic>> _schedules = [];

  void _updateSchedule(int index, Map<String, dynamic> newSchedule) {
    setState(() {
      _schedules[index] = newSchedule;
      widget.onAvailabilityChanged(_schedules);
    });
  }

  void _addSchedule() {
    if (_schedules.length >= 2) return;
    setState(() {
      _schedules.add({
        "days": <String>[],
        "start": null,
        "end": null,
      });
    });
  }

  void _removeSchedule(int index) {
    setState(() {
      _schedules.removeAt(index);
      widget.onAvailabilityChanged(_schedules);
    });
  }

  bool get _isNextEnabled {
    return _schedules.isNotEmpty &&
        _schedules.every((s) =>
            s["days"].isNotEmpty && s["start"] != null && s["end"] != null);
  }

  List<String> get _disabledDays =>
      _schedules.expand((s) => s["days"]).cast<String>().toList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '커피챗 일자를 선택해주세요',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            '선택하신 커피챗 일시 이외에는 커피챗 선택이 불가능해요',
            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 24),

          /// 일정 블록들
          for (int i = 0; i < _schedules.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: ScheduleBlock(
                initial: _schedules[i],
                onChanged: (newData) => _updateSchedule(i, newData),
                disabledDays: _disabledDays
                    .where((d) => !_schedules[i]["days"].contains(d))
                    .toList(),
                onRemove:
                    _schedules.length > 1 ? () => _removeSchedule(i) : null,
              ),
            ),

          /// 추가 버튼
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: _schedules.length >= 2 ? null : _addSchedule,
              style: TextButton.styleFrom(
                backgroundColor: _schedules.length >= 2
                    ? Colors.grey.shade200
                    : const Color(0xFFF1F3F5),
                foregroundColor:
                    _schedules.length >= 2 ? Colors.grey : Colors.black87,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('시간 추가'),
            ),
          ),
          const SizedBox(height: 16),

          /// 확인 버튼
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _isNextEnabled ? widget.onNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _isNextEnabled ? const Color(0xFF3E68FF) : Colors.grey[300],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }
}

// class MentorAvailabilityStep extends StatefulWidget {
//   final Function(List<Map<String, dynamic>>) onAvailabilityChanged;
//   final Function() onNext;

//   const MentorAvailabilityStep(
//       {super.key, required this.onAvailabilityChanged, required this.onNext});

//   @override
//   _MentorAvailabilityStepState createState() => _MentorAvailabilityStepState();
// }

// class _MentorAvailabilityStepState extends State<MentorAvailabilityStep> {
//   List<String> _selectedDays = [];
//   String? _startTime;
//   String? _endTime;
//   List<Map<String, dynamic>> _selectedSchedules = [];

//   void _updateDays(List<String> days) {
//     setState(() {
//       _selectedDays = days;
//     });
//   }

//   void _updateTime(bool isStart, String? time) {
//     setState(() {
//       if (isStart) {
//         _startTime = time;
//       } else {
//         _endTime = time;
//       }
//     });
//   }

//   void _addSchedule() {
//     if (_selectedDays.isNotEmpty && _startTime != null && _endTime != null) {
//       setState(() {
//         _selectedSchedules.add({
//           "days": List.from(_selectedDays),
//           "start": _startTime,
//           "end": _endTime
//         });
//         _selectedDays.clear();
//         _startTime = null;
//         _endTime = null;
//       });

//       widget.onAvailabilityChanged(_selectedSchedules);
//     }
//   }

//   void _removeSchedule(int index) {
//     setState(() {
//       _selectedSchedules.removeAt(index);
//     });

//     widget.onAvailabilityChanged(_selectedSchedules);
//   }

//   @override
//   Widget build(BuildContext context) {
//     // 📌 이미 추가된 요일 리스트 추출
//     List<String> disabledDays = _selectedSchedules
//         .expand((schedule) => schedule["days"])
//         .cast<String>()
//         .toList();

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             "대화 신청 받을 일정을 선택해주세요.",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             "일정을 추가하고 싶다면 활동 일정을 추가해주세요.",
//             style: TextStyle(fontSize: 12, color: Colors.grey),
//           ),
//           const SizedBox(height: 16),

//           /// 🔹 요일 선택 (이미 추가된 요일은 선택 불가)
//           DaySelector(
//             selectedDays: _selectedDays,
//             disabledDays: disabledDays, // ✅ 추가된 요일 전달
//             onSelectedDaysChanged: _updateDays,
//           ),

//           const SizedBox(height: 12),

//           /// 🔹 시간 선택
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               TimeSelector(
//                   label: "시작 시간", isStart: true, onTimeChanged: _updateTime),
//               const SizedBox(width: 10),
//               TimeSelector(
//                   label: "종료 시간", isStart: false, onTimeChanged: _updateTime),
//             ],
//           ),

//           const SizedBox(height: 12),

//           /// 🔹 추가 버튼
//           ElevatedButton(
//             onPressed: _addSchedule,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.blue,
//               foregroundColor: Colors.white,
//             ),
//             child: const Text("추가"),
//           ),

//           const SizedBox(height: 16),

//           /// 🔹 추가된 일정 목록
//           if (_selectedSchedules.isNotEmpty)
//             SelectedSchedulesList(
//                 schedules: _selectedSchedules,
//                 onRemoveSchedule: _removeSchedule),

//           const SizedBox(height: 16),

//           /// 🔹 선택 완료 버튼 (최소 1개 이상 일정 선택 시 활성화)
//           ElevatedButton(
//             onPressed: _selectedSchedules.isNotEmpty
//                 ? () {
//                     widget.onNext();
//                   }
//                 : null,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: _selectedSchedules.isNotEmpty
//                   ? Colors.blue
//                   : Colors.grey[300],
//               foregroundColor: Colors.white,
//               minimumSize: const Size(double.infinity, 48),
//             ),
//             child: const Text("선택 완료"),
//           ),
//         ],
//       ),
//     );
//   }
// }
class ScheduleBlock extends StatefulWidget {
  final Map<String, dynamic> initial;
  final Function(Map<String, dynamic>) onChanged;
  final VoidCallback? onRemove;
  final List<String> disabledDays;

  const ScheduleBlock({
    super.key,
    required this.initial,
    required this.onChanged,
    this.onRemove,
    required this.disabledDays,
  });

  @override
  State<ScheduleBlock> createState() => _ScheduleBlockState();
}

class _ScheduleBlockState extends State<ScheduleBlock> {
  late List<String> _days;
  String? _start;
  String? _end;

  final List<String> allDays = ['일', '월', '화', '수', '목', '금', '토'];
  final List<String> timeOptions =
      List.generate(24, (i) => '${i.toString().padLeft(2, '0')}:00');

  @override
  void initState() {
    super.initState();
    _days = List<String>.from(widget.initial["days"]);
    _start = widget.initial["start"];
    _end = widget.initial["end"];
  }

  void _toggleDay(String day) {
    if (widget.disabledDays.contains(day)) return;
    setState(() {
      if (_days.contains(day)) {
        _days.remove(day);
      } else {
        _days.add(day);
      }
      _notifyChange();
    });
  }

  void _updateTime(bool isStart, String? value) {
    setState(() {
      if (isStart) {
        _start = value;
      } else {
        _end = value;
      }
      _notifyChange();
    });
  }

  void _notifyChange() {
    widget.onChanged({"days": _days, "start": _start, "end": _end});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 요일 선택
        Row(
          children: [
            for (var day in allDays)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () => _toggleDay(day),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: widget.disabledDays.contains(day)
                          ? Colors.grey[200]
                          : _days.contains(day)
                              ? const Color(0xFFEEF3FF)
                              : Colors.white,
                      border: Border.all(
                        color: _days.contains(day)
                            ? const Color(0xFF3E68FF)
                            : Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      day,
                      style: TextStyle(
                        color: widget.disabledDays.contains(day)
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            if (widget.onRemove != null) ...[
              const Spacer(),
              IconButton(
                onPressed: widget.onRemove,
                icon: const Icon(Icons.close, color: Colors.grey),
              ),
            ],
          ],
        ),

        const SizedBox(height: 12),

        /// 시간 선택
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _start,
                icon: const Icon(Icons.arrow_drop_down), // ▽ 우측 화살표
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.only(bottom: 8),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                hint: const Text("00:00"),
                items: timeOptions
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => _updateTime(true, v),
              ),
            ),

            // Expanded(
            //   child: DropdownButtonFormField<String>(
            //     value: _start,
            //     decoration: const InputDecoration(
            //       isDense: true,
            //       contentPadding:
            //           EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            //       border: UnderlineInputBorder(),
            //     ),
            //     hint: const Text("시작"),
            //     items: timeOptions
            //         .map((t) => DropdownMenuItem(value: t, child: Text(t)))
            //         .toList(),
            //     onChanged: (v) => _updateTime(true, v),
            //   ),
            // ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _end,
                icon: const Icon(Icons.arrow_drop_down), // ▽ 우측 화살표
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.only(bottom: 8),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                hint: const Text("00:00"),
                items: timeOptions
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => _updateTime(true, v),
              ),
            ),

            // Expanded(
            //   child: DropdownButtonFormField<String>(
            //     value: _end,
            //     decoration: const InputDecoration(
            //       isDense: true,
            //       contentPadding:
            //           EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            //       border: UnderlineInputBorder(),
            //     ),
            //     hint: const Text("종료"),
            //     items: timeOptions
            //         .map((t) => DropdownMenuItem(value: t, child: Text(t)))
            //         .toList(),
            //     onChanged: (v) => _updateTime(false, v),
            //   ),
            // ),
          ],
        ),
      ],
    );
  }
}

class DaySelector extends StatelessWidget {
  final List<String> selectedDays;
  final List<String> disabledDays; // ✅ 이미 추가된 요일 목록
  final Function(List<String>) onSelectedDaysChanged;
  final List<String> days = ["월", "화", "수", "목", "금", "토", "일"];

  DaySelector({
    super.key,
    required this.selectedDays,
    required this.disabledDays,
    required this.onSelectedDaysChanged,
  });

  void _toggleDay(String day) {
    if (disabledDays.contains(day)) return; // ✅ 이미 추가된 요일은 선택 불가

    List<String> updatedDays = List.from(selectedDays);
    if (updatedDays.contains(day)) {
      updatedDays.remove(day);
    } else {
      updatedDays.add(day);
    }
    onSelectedDaysChanged(updatedDays);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      children: days.map((day) {
        bool isSelected = selectedDays.contains(day);
        bool isDisabled = disabledDays.contains(day); // ✅ 비활성화된 요일 여부

        return GestureDetector(
          onTap: () => _toggleDay(day),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isDisabled
                  ? Colors.grey[300] // ✅ 비활성화된 요일은 회색
                  : (isSelected ? Colors.blue : Colors.grey[200]),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              day,
              style: TextStyle(
                color: isDisabled
                    ? Colors.grey[600]
                    : (isSelected ? Colors.white : Colors.black),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class TimeSelector extends StatelessWidget {
  final String label;
  final bool isStart;
  final Function(bool, String?) onTimeChanged;
  final List<String> times =
      List.generate(24, (index) => "${index.toString().padLeft(2, '0')}:00");

  TimeSelector(
      {super.key,
      required this.label,
      required this.isStart,
      required this.onTimeChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      hint: Text(label),
      items: times.map((time) {
        return DropdownMenuItem(value: time, child: Text(time));
      }).toList(),
      onChanged: (value) => onTimeChanged(isStart, value),
    );
  }
}

class SelectedSchedulesList extends StatelessWidget {
  final List<Map<String, dynamic>> schedules;
  final Function(int) onRemoveSchedule;

  const SelectedSchedulesList(
      {super.key, required this.schedules, required this.onRemoveSchedule});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: schedules.map((schedule) {
        int index = schedules.indexOf(schedule);
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${schedule["days"].join(", ")} - ${schedule["start"]} ~ ${schedule["end"]}",
                style: const TextStyle(fontSize: 14),
              ),
              GestureDetector(
                onTap: () => onRemoveSchedule(index),
                child: const Icon(Icons.close, color: Colors.red, size: 20),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
