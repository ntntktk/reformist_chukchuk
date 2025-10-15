import 'package:flutter/material.dart';

class CelpingIntro extends StatefulWidget {
  @override
  _CelpingIntroState createState() => _CelpingIntroState();
}

class _CelpingIntroState extends State<CelpingIntro> {
  bool processing = false;

  // 취소 버튼 클릭 시 동작
  void cancelClick(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("홈으로 이동"),
        content: Text(
          "추가 정보를 등록하시면 \nCELPY를 받을 수 있습니다. \n홈으로 이동하시겠습니까?",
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

  // '다음 단계로 이동' 버튼 클릭 시 동작
  Future<void> onClickNextButton() async {
    if (processing) return;

    setState(() {
      processing = true;
    });

    await Future.delayed(Duration(seconds: 1)); // 네트워크 요청 시뮬레이션

    // 다음 화면으로 이동
    Navigator.of(context).pushReplacementNamed('/celperPromise');

    setState(() {
      processing = false;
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
                icon: Icon(Icons.close, color: Colors.white),
                onPressed: () => cancelClick(context),
              ),
            ),

            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40),
                    Text(
                      "WHAT IS CELPER ?",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 9),
                    Text(
                      "셀퍼님 가입을 축하합니다!\n회원님은 지금부터 셀퍼로 수익을 창출하실 수 있습니다.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Color(0xFFD0E4F7)),
                    ),
                    SizedBox(height: 36),

                    // 배너 이미지
                    Container(
                      width: double.infinity,
                      height: 167,
                      decoration: BoxDecoration(
                        color: Colors.grey[600],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/join/join_celper_banner_fixed_2.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 셀퍼 소개
                    Text(
                      "셀퍼 소개",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "셀핑에 회원가입하시는 즉시 셀퍼로 활동이 가능합니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "셀퍼정보를 정확히 입력하시면 검색노출이 더 많아집니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "내 프로필페이지에서 나를 홍보 하실 수 있습니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(height: 16),

                    // 셀퍼 혜택
                    Text(
                      "셀퍼 혜택",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "채팅, 음성, 비디오를 이용하여 누군가에게 도움을 주신다면 \n시간별로 책정된 금액을 포인트로 받으 실 수 있습니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "차곡차곡 모으신 포인트는 현금으로 정산받으 실 수 있습니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "내가 할 수 있는 것으로 적은 시간을 투자하여 수익을 창출 하실 \n수 있습니다.",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            // 다음 단계로 이동 버튼
            Positioned(
              bottom: 57,
              left: 32,
              right: 32,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF736BAF),
                  // primary: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onClickNextButton,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "다음단계로 이동",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
