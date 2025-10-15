import 'package:flutter/material.dart';

class InputProfileMoreInfo extends StatefulWidget {
  @override
  _InputProfileMoreInfoState createState() => _InputProfileMoreInfoState();
}

class _InputProfileMoreInfoState extends State<InputProfileMoreInfo> {
  bool processing = false;

  String startHour = ''; // 활동 시작 시간
  String endHour = ''; // 활동 종료 시간
  String celperContent = ''; // 셀퍼 소개
  List<int> selectedActivityList = []; // 선택된 활동 분야
  String? address; // 주소 정보

  // 취소 버튼 클릭 시 동작
  void cancelClick() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("홈으로 이동"),
        content: Text("추가 정보를 등록하시면 \nCELPY를 받을 수 있습니다.\n홈으로 이동하시겠습니까?"),
        actions: [
          TextButton(
            child: Text("홈으로 이동"),
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/Home'),
          ),
          TextButton(
            child: Text("취소"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  // 완료 버튼 클릭 시 동작
  Future<void> onClickNextButton() async {
    if (selectedActivityList.isEmpty) {
      _showAlert("프로필 정보", "활동분야를 선택해주세요.");
      return;
    }

    if (processing) return;

    setState(() {
      processing = true;
    });

    try {
      // 활동 분야 업데이트
      if (selectedActivityList.isNotEmpty) {
        // 서버에 활동 분야 전달
        // API 요청 예시
        // await putSubActivityField(celper.idx, {"idx": selectedActivityList});
      }

      // 프로필 세부 내용 업데이트
      if (celperContent.isNotEmpty) {
        // 서버에 프로필 내용 전달
        // await putCelperInfoByIdx(celper.idx, {"profileDetail": celperContent});
      }

      // 주소 업데이트
      if (address != null) {
        // 서버에 주소 전달
        // await putAddressByCelperIdx(celper.idx, {"address": address});
      }

      // 활동 시간 업데이트
      if (startHour.isNotEmpty && endHour.isNotEmpty) {
        // 서버에 활동 시간 전달
        // await putCelperActivityTimeByIdx(celper.idx, {"startHour": "$startHour:00", "endHour": "$endHour:00"});
      }

      // 포인트 지급 요청
      // await putPoint(celper.idx, {"type": "BONUS", "content": "프로필 정보 등록", "balance": 5});

      // 다음 화면으로 이동
      Navigator.of(context).pushReplacementNamed('/Tutorial');
    } catch (e) {
      _showAlert("오류", "잠시 후 다시 시도해주세요.");
    } finally {
      setState(() {
        processing = false;
      });
    }
  }

  // 알림창 표시
  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            child: Text("확인"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 뒤로가기 버튼
            Positioned(
              top: 11,
              left: 8,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),

            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 38),
                    Text(
                      "프로필 정보 입력",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    // 활동 분야 선택
                    Text("활동 분야 선택", style: TextStyle(fontSize: 16)),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      children: List.generate(
                        5,
                        (index) => ChoiceChip(
                          label: Text("활동 $index"),
                          selected: selectedActivityList.contains(index),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedActivityList.add(index);
                              } else {
                                selectedActivityList.remove(index);
                              }
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 주소 입력
                    Text("주소 입력", style: TextStyle(fontSize: 16)),
                    SizedBox(height: 10),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "주소를 입력하세요",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        setState(() {
                          address = value;
                        });
                      },
                    ),
                    SizedBox(height: 20),

                    // 셀퍼 소개 입력
                    Text("셀퍼 소개", style: TextStyle(fontSize: 16)),
                    SizedBox(height: 10),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "셀퍼 소개를 입력하세요",
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                      onChanged: (value) {
                        setState(() {
                          celperContent = value;
                        });
                      },
                    ),
                    SizedBox(height: 20),

                    // 활동 시간 입력
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "시작 시간 (HH:mm)",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              setState(() {
                                startHour = value;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "종료 시간 (HH:mm)",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              setState(() {
                                endHour = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 200),
                  ],
                ),
              ),
            ),

            // 완료 버튼
            Positioned(
              bottom: 57,
              left: 32,
              right: 32,
              child: ElevatedButton(
                onPressed: onClickNextButton,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text("5 CELPY 받고 완료", style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
