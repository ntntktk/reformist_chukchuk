import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  _TermsScreenState createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool first = true;
  bool total = false;
  bool checkService = false;
  bool checkPrivacy = false;
  bool checkPersonalInfoCollect = false;
  bool checkLocation = false;
  bool checkAdvertise = false;

  String selectedTerm = '';
  String data = '';
  bool sheetState = false;

  final snapPoints = [0.75];

  // 약관 보기 클릭
  void clickTermWebView(String selectedTerm) {
    String? termUrl;

    switch (selectedTerm) {
      case 'service':
        termUrl = 'https://www.celping.com/celping_policy_221120.html';
        break;
      case 'personalInfo':
        termUrl = 'https://www.celping.com/celping_privacy_221120.html';
        break;
      case 'personalInfoCollect':
        termUrl =
            'https://plip.kr/html/72b5911a-588d-4e78-b15e-4947ed58d156.html';
        break;
      case 'location':
        termUrl = 'https://www.celping.com/celping_position_221120.html';
        break;
      case 'marketing':
        termUrl =
            'https://plip.kr/html/9205dfae-5cd0-422c-b476-6dfa9b973781.html';
        break;
    }

    if (termUrl != null) {
      Navigator.of(context)
          .pushNamed('/TermWebView', arguments: {"url": termUrl});
    }
  }

  // 전체 동의 체크
  void clickTotal() {
    setState(() {
      total = !total;
      checkService = total;
      checkPrivacy = total;
      checkPersonalInfoCollect = total;
      checkLocation = total;
      checkAdvertise = total;
    });
  }

  // 개별 항목 체크
  void clickCheck(String type) {
    setState(() {
      switch (type) {
        case 'service':
          checkService = !checkService;
          break;
        case 'privacy':
          checkPrivacy = !checkPrivacy;
          break;
        case 'personalInfoCollect':
          checkPersonalInfoCollect = !checkPersonalInfoCollect;
          break;
        case 'location':
          checkLocation = !checkLocation;
          break;
        case 'advertise':
          checkAdvertise = !checkAdvertise;
          break;
      }
      total = checkService &&
          checkPrivacy &&
          checkPersonalInfoCollect &&
          checkLocation &&
          checkAdvertise;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 94),
                  Center(
                    child: Text(
                      "약관동의",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 8),
                  Center(
                    child: Text(
                      "필수 약관에 모두 동의하셔야 가입버튼이 활성화 됩니다.",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 76),

                  // 전체 동의
                  Row(
                    children: [
                      Checkbox(
                          value: total, onChanged: (value) => clickTotal()),
                      Text("전체 동의", style: TextStyle(fontSize: 16)),
                    ],
                  ),

                  // 각 약관
                  buildCheckRow("서비스 이용 약관 동의 (필수)", checkService,
                      () => clickCheck('service')),
                  buildCheckRow(
                      "개인정보 수집 및 이용 동의 (필수)",
                      checkPersonalInfoCollect,
                      () => clickCheck('personalInfoCollect')),
                  buildCheckRow("위치정보공유 약관 동의 (필수)", checkLocation,
                      () => clickCheck('location')),
                  buildCheckRow("마케팅 및 광고성 정보 수신 동의 (선택)", checkAdvertise,
                      () => clickCheck('advertise')),

                  Spacer(),

                  // 다음 단계 버튼
                  ElevatedButton(
                    onPressed: checkService && checkPrivacy && checkLocation
                        ? () => context
                            .go('/input-id-pw?checkAdvertise=true') // or false

                        // context.go(
                        //       '/InputIDPW',
                        //       extra: checkAdvertise,

                        // {"checkAdvertise": checkAdvertise},
                        // )
                        // Navigator.of(context).pushNamed('/InputIDPW',
                        //     arguments: {"checkAdvertise": checkAdvertise})
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          checkService && checkPrivacy && checkLocation
                              ? Colors.blue
                              : Colors.grey,
                      // primary: checkService && checkPrivacy && checkLocation ? Colors.blue : Colors.grey,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Center(
                      child: Text("다음단계로 이동",
                          style: TextStyle(fontSize: 14, color: Colors.white)),
                    ),
                  ),
                  SizedBox(height: 57),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 약관 동의 항목
  Widget buildCheckRow(String text, bool value, GestureTapCallback? onTap) {
    // Widget buildCheckRow(String text, bool value, Function onTap) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: (value) => onTap!()),
        Expanded(
          child: GestureDetector(
            onTap: onTap,
            child: Text(text, style: TextStyle(fontSize: 14)),
          ),
        ),
        TextButton(
          onPressed: () => clickTermWebView(text),
          child: Text("약관보기",
              style: TextStyle(
                  color: Colors.blue, decoration: TextDecoration.underline)),
        ),
      ],
    );
  }
}
