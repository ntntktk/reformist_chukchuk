import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: GodSaengChallengeScreen(),
  ));
}

class GodSaengChallengeScreen extends StatefulWidget {
  const GodSaengChallengeScreen({super.key});

  @override
  _GodSaengChallengeScreenState createState() =>
      _GodSaengChallengeScreenState();
}

class _GodSaengChallengeScreenState extends State<GodSaengChallengeScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<String> tasks = [
    "아침 조깅 30분",
    "독서 1시간",
    "플러터 공부하기",
    "일기 작성",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("갓생 챌린지"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2025, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            calendarFormat: _calendarFormat,
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.check_circle_outline),
                  title: Text(tasks[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.edit, color: Colors.deepPurple),
                    onPressed: () {
                      print("${tasks[index]} 수정하기");
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton(
              onPressed: () => print("새로운 챌린지 추가"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text("새로운 챌린지 추가"),
            ),
          ),
        ],
      ),
    );
  }
}
