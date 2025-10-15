import 'package:flutter/material.dart';

class MentorAvailableSchedule extends StatefulWidget {
  final List<Map<String, String>> schedules;
  final ValueChanged<List<Map<String, String>>> onSchedulesUpdated;

  const MentorAvailableSchedule({
    super.key,
    required this.schedules,
    required this.onSchedulesUpdated,
  });

  @override
  _MentorAvailableScheduleState createState() =>
      _MentorAvailableScheduleState();
}

class _MentorAvailableScheduleState extends State<MentorAvailableSchedule> {
  bool isEditing = false; // 🔹 편집 모드 여부
  late List<TextEditingController> _timeControllers;
  late List<TextEditingController> _dayControllers;

  @override
  void initState() {
    super.initState();
    _timeControllers = widget.schedules
        .map((schedule) => TextEditingController(text: schedule["time"]))
        .toList();
    _dayControllers = widget.schedules
        .map((schedule) => TextEditingController(text: schedule["day"]))
        .toList();
  }

  @override
  void dispose() {
    for (var controller in _timeControllers) {
      controller.dispose();
    }
    for (var controller in _dayControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// ✅ **일정 업데이트 및 콜백 실행**
  void _updateSchedules() {
    final updatedSchedules = List.generate(
      _timeControllers.length,
      (index) => {
        "time": _timeControllers[index].text.trim(),
        "day": _dayControllers[index].text.trim(),
      },
    );

    widget.onSchedulesUpdated(updatedSchedules);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 "대화 가능 일정" 타이틀 & 편집 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "대화 가능 일정",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  if (isEditing) {
                    _updateSchedules(); // ✅ 일정 업데이트 후 콜백 실행
                  }
                  setState(() {
                    isEditing = !isEditing; // 편집 모드 토글
                  });
                },
                child: Text(
                  isEditing ? "저장" : "편집",
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ],
          ),
          const Divider(height: 1, thickness: 1, color: Colors.grey),
          const SizedBox(height: 8),

          /// 🔹 일정 리스트 (편집 모드에 따라 UI 변경)
          Column(
            children: List.generate(
              _timeControllers.length,
              (index) => isEditing
                  ? _buildEditableSchedule(index) // 🔹 편집 모드 (TextField)
                  : _buildStaticSchedule(
                      _timeControllers[index].text,
                      _dayControllers[index].text,
                    ), // 🔹 일반 모드 (텍스트)
            ),
          ),
        ],
      ),
    );
  }

  /// **📌 일반 모드: 요일 & 시간 표시 (이미지 스타일 적용)**
  Widget _buildStaticSchedule(String time, String day) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA), // 💡 연한 배경색 (이미지와 동일)
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 14, color: Colors.black),
          ),
        ],
      ),
    );
  }

  /// **📌 편집 모드: TextField로 수정 가능**
  Widget _buildEditableSchedule(int index) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA), // 💡 연한 배경색 유지
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _dayControllers[index],
              style: const TextStyle(fontSize: 14),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _timeControllers[index],
              style: const TextStyle(fontSize: 14),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class MentorAvailableSchedule extends StatefulWidget {
//   final List<Map<String, String>> schedules; // 🔹 일정 데이터
//   final ValueChanged<List<Map<String, String>>>
//       onSchedulesUpdated; // ✅ 콜백 함수 추가

//   const MentorAvailableSchedule({
//     super.key,
//     required this.schedules,
//     required this.onSchedulesUpdated, // ✅ 필수 매개변수로 추가
//   });

//   @override
//   _MentorAvailableScheduleState createState() =>
//       _MentorAvailableScheduleState();
// }

// class _MentorAvailableScheduleState extends State<MentorAvailableSchedule> {
//   bool isEditing = false; // 🔹 편집 모드 여부
//   late List<TextEditingController> _timeControllers;
//   late List<TextEditingController> _dayControllers;

//   @override
//   void initState() {
//     super.initState();
//     _timeControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["time"]))
//         .toList();
//     _dayControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["day"]))
//         .toList();
//   }

//   @override
//   void dispose() {
//     for (var controller in _timeControllers) {
//       controller.dispose();
//     }
//     for (var controller in _dayControllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   /// ✅ **일정 업데이트 및 콜백 실행**
//   void _updateSchedules() {
//     final updatedSchedules = List.generate(
//       _timeControllers.length,
//       (index) => {
//         "time": _timeControllers[index].text.trim(),
//         "day": _dayControllers[index].text.trim(),
//       },
//     );

//     widget.onSchedulesUpdated(updatedSchedules);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "대화 가능 일정" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "대화 가능 일정",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   if (isEditing) {
//                     _updateSchedules(); // ✅ 일정 업데이트 후 콜백 실행
//                   }
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 일정 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _timeControllers.length,
//               (index) => isEditing
//                   ? _buildEditableSchedule(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticSchedule(
//                       _timeControllers[index].text,
//                       _dayControllers[index].text,
//                     ), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 시간 & 요일 표시 (스타일 적용)**
//   Widget _buildStaticSchedule(String time, String day) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(time, style: const TextStyle(fontSize: 14)),
//           Text(day, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 수정 가능**
//   Widget _buildEditableSchedule(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _timeControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: TextField(
//               controller: _dayControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class MentorAvailableSchedule extends StatefulWidget {
//   final List<Map<String, String>> schedules; // 🔹 일정 데이터

//   const MentorAvailableSchedule({super.key, required this.schedules});

//   @override
//   _MentorAvailableScheduleState createState() =>
//       _MentorAvailableScheduleState();
// }

// class _MentorAvailableScheduleState extends State<MentorAvailableSchedule> {
//   bool isEditing = false; // 🔹 편집 모드 여부
//   late List<TextEditingController> _timeControllers;
//   late List<TextEditingController> _dayControllers;

//   @override
//   void initState() {
//     super.initState();
//     _timeControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["time"]))
//         .toList();
//     _dayControllers = widget.schedules
//         .map((schedule) => TextEditingController(text: schedule["day"]))
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "대화 가능 일정" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "대화 가능 일정",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 전환
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 일정 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _timeControllers.length,
//               (index) => isEditing
//                   ? _buildEditableSchedule(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticSchedule(_timeControllers[index].text,
//                       _dayControllers[index].text), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 시간 & 요일 표시 (이미지 스타일 적용)**
//   Widget _buildStaticSchedule(String time, String day) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(time, style: const TextStyle(fontSize: 14)),
//           Text(day, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableSchedule(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _timeControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: TextField(
//               controller: _dayControllers[index],
//               style: const TextStyle(fontSize: 14),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 isDense: true,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
