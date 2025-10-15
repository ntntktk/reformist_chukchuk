import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/intro/InterestItem.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CCInterestSelectionScreen(),
    );
  }
}

/// **📌 관심 분야 선택 화면**
class CCInterestSelectionScreen extends StatefulWidget {
  const CCInterestSelectionScreen({super.key});

  @override
  _InterestSelectionScreenState createState() =>
      _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<CCInterestSelectionScreen> {
  List<String> interests = [
    "디자인",
    "디자인",
    "디자인",
    "디자인",
    "디자인",
    "디자인",
    "디자인",
    "디자인",
    "디자인"
  ];

  Set<int> selectedIndexes = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// **상단 인사말 & 설명**
              Text("반가워요, OOO 님",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text("관심 분야를 선택해주세요.",
                  style: TextStyle(fontSize: 16, color: Colors.black54)),

              SizedBox(height: 30),

              /// **관심 분야 그리드**
              Expanded(
                child: InterestGrid(
                  interests: interests,
                  selectedIndexes: selectedIndexes,
                  onTap: (index) {
                    setState(() {
                      if (selectedIndexes.contains(index)) {
                        selectedIndexes.remove(index);
                      } else {
                        selectedIndexes.add(index);
                      }
                    });
                  },
                ),
              ),

              SizedBox(height: 20),

              /// **하단 버튼 영역**
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// 넘어가기 버튼
                  Text(
                    "넘어가기 >",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500),
                  ),

                  /// 다음 버튼
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[400], // 버튼 색상
                      padding:
                          EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      print(
                          "선택된 관심분야: ${selectedIndexes.map((i) => interests[i])}");
                    },
                    child: Text("다음",
                        style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// **📌 관심 분야 그리드 위젯**
class InterestGrid extends StatelessWidget {
  final List<String> interests;
  final Set<int> selectedIndexes;
  final Function(int) onTap;

  InterestGrid(
      {required this.interests,
      required this.selectedIndexes,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3열 배치
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: interests.length,
      itemBuilder: (context, index) {
        bool isSelected = selectedIndexes.contains(index);
        return InterestItem(
          title: interests[index],
          isSelected: isSelected,
          onTap: () => onTap(index),
        );
      },
    );
  }
}
