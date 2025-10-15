import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/history/PastCoffeeChatTile.dart';
// import 'past_coffee_chat_tile.dart';

class PastCoffeeChatScreen extends StatefulWidget {
  @override
  _PastCoffeeChatScreenState createState() => _PastCoffeeChatScreenState();
}

class _PastCoffeeChatScreenState extends State<PastCoffeeChatScreen> {
  bool isCurrentTab = false; // 현재 커피챗 / 지난 커피챗 탭 관리

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("나의 커피챗"),
      //   backgroundColor: Colors.grey[200],
      //   elevation: 0,
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.notifications),
      //       onPressed: () {},
      //     ),
      //   ],
      // ),
      body: Column(
        children: [
          // // 탭 UI
          // Row(
          //   children: [
          //     Expanded(
          //       child: TextButton(
          //         onPressed: () => setState(() => isCurrentTab = true),
          //         style: TextButton.styleFrom(
          //           backgroundColor:
          //               isCurrentTab ? Colors.black : Colors.transparent,
          //         ),
          //         child: Text(
          //           "현재 커피챗",
          //           style: TextStyle(
          //               color: isCurrentTab ? Colors.white : Colors.black),
          //         ),
          //       ),
          //     ),
          //     Expanded(
          //       child: TextButton(
          //         onPressed: () => setState(() => isCurrentTab = false),
          //         style: TextButton.styleFrom(
          //           backgroundColor:
          //               !isCurrentTab ? Colors.black : Colors.transparent,
          //         ),
          //         child: Text(
          //           "지난 커피챗",
          //           style: TextStyle(
          //               color: !isCurrentTab ? Colors.white : Colors.black),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),

          // 검색 및 필터
          if (!isCurrentTab)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: "멘토 이름/내용으로 검색해보세요",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder()),
                          value: "최신순",
                          items: ["최신순", "오래된순"]
                              .map((value) => DropdownMenuItem(
                                  value: value, child: Text(value)))
                              .toList(),
                          onChanged: (value) {},
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder()),
                          value: "최대 3년",
                          items: ["최대 1년", "최대 3년", "최대 5년"]
                              .map((value) => DropdownMenuItem(
                                  value: value, child: Text(value)))
                              .toList(),
                          onChanged: (value) {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 지난 커피챗 내역
                if (!isCurrentTab)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PastCoffeeChatTile(
                        mentorName: "○○○ 멘토",
                        duration: "20분",
                        date: "2025년 2월 5일 18:00",
                        isCompleted: false,
                        onWriteReview: () {},
                        onConfirmPurchase: () {},
                      ),
                      PastCoffeeChatTile(
                        mentorName: "○○○ 멘토",
                        duration: "20분",
                        date: "2025년 2월 5일 18:00",
                        isCompleted: true,
                        onWriteReview: () {},
                        onConfirmPurchase: () {},
                      ),
                      PastCoffeeChatTile(
                        mentorName: "○○○ 멘토",
                        duration: "20분",
                        date: "2025년 2월 5일 18:00",
                        isCompleted: true,
                        onWriteReview: () {},
                        onConfirmPurchase: () {},
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: 2,
      //   selectedItemColor: Colors.black,
      //   unselectedItemColor: Colors.grey,
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home), label: "홈"),
      //     BottomNavigationBarItem(icon: Icon(Icons.search), label: "멘토찾기"),
      //     BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "커피챗"),
      //     BottomNavigationBarItem(icon: Icon(Icons.person), label: "마이페이지"),
      //   ],
      //   onTap: (index) {
      //     // 네비게이션 탭 변경 처리
      //   },
      // ),
    );
  }
}
