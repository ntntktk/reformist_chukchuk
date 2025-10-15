import 'package:flutter/material.dart';

class CautionNote extends StatelessWidget {
  const CautionNote({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Text.rich(
        TextSpan(
          text: '※ 요청 전, ',
          children: [
            TextSpan(
              text: '앱 설치',
              style: TextStyle(color: Colors.blue),
            ),
            TextSpan(text: ' 또는 '),
            TextSpan(
              text: '인증서 발급 여부',
              style: TextStyle(color: Colors.blue),
            ),
            TextSpan(text: '를 확인해 주세요.'),
          ],
        ),
        style: TextStyle(fontSize: 12, color: Colors.black87),
      ),
    );
  }
}
