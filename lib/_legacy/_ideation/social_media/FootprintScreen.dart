import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FootprintScreen(),
  ));
}

class FootprintScreen extends StatefulWidget {
  const FootprintScreen({super.key});

  @override
  _FootprintScreenState createState() => _FootprintScreenState();
}

class _FootprintScreenState extends State<FootprintScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<String> achievements = [
    "💪 독서 30분 완료",
    "🎯 프로젝트 마감일 지킴",
    "🏃‍♂️ 운동 3일 연속 성공",
  ];

  List<String> stickers = [
    "👏 Great Job!",
    "⭐ Excellent!",
    "🔥 Keep Going!",
    "💯 Perfect!"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('발자취 및 칭찬 스티커'),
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
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                  color: Colors.deepPurple, shape: BoxShape.circle),
              selectedDecoration:
                  BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text(achievements[index]),
                    trailing: IconButton(
                      icon: Icon(Icons.stars, color: Colors.deepPurple),
                      onPressed: () {
                        showStickerDialog();
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void showStickerDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("칭찬 스티커"),
        content: Wrap(
          spacing: 10,
          children: stickers.map((sticker) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.pop(context);
                print("$sticker 스티커 받음!");
              },
              child: Text(sticker),
            );
          }).toList(),
        ),
      ),
    );
  }
}
