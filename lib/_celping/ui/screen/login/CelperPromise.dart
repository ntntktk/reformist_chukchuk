import 'package:flutter/material.dart';

class CelperPromise extends StatefulWidget {
  @override
  _CelperPromiseState createState() => _CelperPromiseState();
}

class _CelperPromiseState extends State<CelperPromise> {
  bool processing = false;

  // 사용자가 선택한 서약 리스트
  List<Map<String, dynamic>> contentList = [
    {'text': '나는 마음이 따뜻한 셀퍼가 되겠습니다.', 'selected': false},
    {'text': '나는 정직한 셀핑을 하겠습니다.', 'selected': false},
    {'text': '나는 친절한 셀핑을 하겠습니다.', 'selected': false},
    {'text': '나는 셀핑을 받을 때 감사함을 표하겠습니다.', 'selected': false},
    {'text': '나는 다른 셀퍼들을 존중하겠습니다.', 'selected': false},
  ];

  // 취소 버튼 클릭 시
  void cancelClick(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("홈으로 이동"),
        content: Text(
          "추가 정보를 등록하시면 \n CELPY를 받을 수 있습니다. \n 홈으로 이동하시겠습니까?",
        ),
        actions: [
          TextButton(
            child: Text("홈으로 이동"),
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/home'),
          ),
          TextButton(
            child: Text("취소"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  // '다음 단계로 이동' 버튼 클릭 시
  Future<void> onClickNextButton() async {
    if (contentList.any((item) => !item['selected'])) {
      // 모든 항목이 선택되지 않은 경우 경고창 표시
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text("서약을 전부 동의해주세요"),
          actions: [
            TextButton(
              child: Text("확인"),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
      return;
    }

    if (processing) return;

    setState(() {
      processing = true;
    });

    // 포인트 업데이트 로직
    await Future.delayed(Duration(seconds: 1)); // 네트워크 요청 가정
    // 성공 후 다음 단계로 이동
    Navigator.of(context).pushReplacementNamed('/tutorial');

    setState(() {
      processing = false;
    });
  }

  // 체크박스 클릭 시 상태 업데이트
  void checkClick(int index) {
    setState(() {
      contentList[index]['selected'] = !contentList[index]['selected'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF736BAF),
      body: SafeArea(
        child: Stack(
          children: [
            // 취소 버튼
            Positioned(
              top: 11,
              right: 3,
              child: IconButton(
                icon: Icon(Icons.close, color: Colors.white, size: 24),
                onPressed: () => cancelClick(context),
              ),
            ),

            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 40),
                  Text(
                    "셀퍼 서약",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  SizedBox(height: 9),
                  Text(
                    "따뜻한 셀핑 문화를 이루기 위한 서약서입니다.\n동의하시고 감사 포인트를 받아가세요~!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Color(0xFFD0E4F7)),
                  ),
                  SizedBox(height: 36),

                  // 서약 리스트
                  Expanded(
                    child: ListView.builder(
                      itemCount: contentList.length,
                      itemBuilder: (context, index) {
                        final item = contentList[index];
                        return GestureDetector(
                          onTap: () => checkClick(index),
                          child: Row(
                            children: [
                              Icon(
                                item['selected']
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                color: Colors.white,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item['text'],
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // 다음 단계 버튼
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4D4D4D),
                      // primary: Colors.blueAccent,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => onClickNextButton(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "5 CELPY 받고 다음단계로 이동",
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
