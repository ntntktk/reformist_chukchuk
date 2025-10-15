import 'package:flutter/material.dart';

class SelectFavorite extends StatefulWidget {
  final List<Map<String, dynamic>> selectedFavorites;
  final Function(List<Map<String, dynamic>>) onSelectedFavoriteChange;
  final Function(List<Map<String, dynamic>>) checkClickList;

  const SelectFavorite({
    Key? key,
    required this.selectedFavorites,
    required this.onSelectedFavoriteChange,
    required this.checkClickList,
  }) : super(key: key);

  @override
  _SelectFavoriteState createState() => _SelectFavoriteState();
}

class _SelectFavoriteState extends State<SelectFavorite> {
  List<Map<String, dynamic>> activityList = [
    {"name": "봉사지원", "selected": false},
    {"name": "길안내", "selected": false},
    {"name": "여행", "selected": false},
    {"name": "생활정보", "selected": false},
    {"name": "외국어", "selected": false},
    {"name": "교육", "selected": false},
    {"name": "운동", "selected": false},
    {"name": "취미", "selected": false},
    {"name": "기술지원", "selected": false},
    {"name": "직업", "selected": false},
    {"name": "쇼핑", "selected": false},
    {"name": "자유주제", "selected": false},
  ];

  @override
  void initState() {
    super.initState();
    _initializeActivityList();
  }

  void _initializeActivityList() {
    for (var favorite in widget.selectedFavorites) {
      for (var activity in activityList) {
        if (favorite["name"] == activity["name"]) {
          activity["selected"] = true;
        }
      }
    }
  }

  void onSelectActivity(int index) {
    if (activityList.where((item) => item["selected"]).length == 5 &&
        !activityList[index]["selected"]) return;

    setState(() {
      activityList[index]["selected"] = !activityList[index]["selected"];
    });

    widget.checkClickList(activityList);
    widget.onSelectedFavoriteChange(activityList);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(activityList.length, (index) {
        final item = activityList[index];
        return GestureDetector(
          onTap: () => onSelectActivity(index),
          child: Container(
            decoration: BoxDecoration(
              color: item["selected"] ? Colors.blueAccent : Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            child: Text(
              item["name"],
              style: TextStyle(
                color: item["selected"] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }),
    );
  }
}

// class SelectFavorite extends StatefulWidget {
//   final Function(List<Map<String, dynamic>>) onSelectedFavoriteChange;
//   final Function(List<Map<String, dynamic>>) checkClickList;

//   const SelectFavorite({
//     super.key,
//     required this.onSelectedFavoriteChange,
//     required this.checkClickList,
//   });

//   @override
//   _SelectFavoriteState createState() => _SelectFavoriteState();
// }

// class _SelectFavoriteState extends State<SelectFavorite> {
//   List<Map<String, dynamic>> activityList = [
//     {"name": "봉사지원", "selected": false},
//     {"name": "길안내", "selected": false},
//     {"name": "여행", "selected": false},
//     {"name": "생활정보", "selected": false},
//     {"name": "외국어", "selected": false},
//     {"name": "교육", "selected": false},
//     {"name": "운동", "selected": false},
//     {"name": "취미", "selected": false},
//     {"name": "기술지원", "selected": false},
//     {"name": "직업", "selected": false},
//     {"name": "쇼핑", "selected": false},
//     {"name": "자유주제", "selected": false},
//   ];

//   int selectedCount = 0;

//   // Handle activity selection
//   void onSelectActivity(int index) {
//     if (selectedCount == 5 && !activityList[index]["selected"]) return;

//     setState(() {
//       activityList[index]["selected"] = !activityList[index]["selected"];
//       selectedCount += activityList[index]["selected"] ? 1 : -1;
//     });

//     widget.checkClickList(activityList);
//     widget.onSelectedFavoriteChange(activityList);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         const Text(
//           "WHAT IS\nYOUR FAVORITE?",
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 16),
//         const Text(
//           "총 5개를 선택해주세요.\n선택된 관심사를 기반으로 더 나은 추천을 제공합니다.",
//           textAlign: TextAlign.center,
//           style: TextStyle(fontSize: 14, color: Color(0xFFD0E4F7)),
//         ),
//         const SizedBox(height: 32),
//         Wrap(
//           spacing: 10,
//           runSpacing: 10,
//           children: List.generate(activityList.length, (index) {
//             final item = activityList[index];
//             return GestureDetector(
//               onTap: () => onSelectActivity(index),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color:
//                       item["selected"] ? Colors.blueAccent : Colors.grey[200],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 child: Text(
//                   item["name"],
//                   style: TextStyle(
//                     color: item["selected"] ? Colors.white : Colors.black,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
