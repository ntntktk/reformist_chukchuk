import 'package:flutter/material.dart';

class IntroSection extends StatelessWidget {
  const IntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: // 위쪽 타이틀 영역
          Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '간편인증 요청을 위해\n개인정보를 입력해주세요.',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RichText(
              text: TextSpan(
                text: '건강보험공단',
                style: TextStyle(
                    color: Color(0xFF447BFE), fontWeight: FontWeight.w600),
                children: const [
                  TextSpan(
                    text: ' 정보를 통해 내 경력을 빠르게 불러옵니다.',
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      // Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: const [
      //     Text(
      //       "간편인증 요청을 위해\n개인정보를 입력해주세요.",
      //       style: TextStyle(
      //         fontSize: 18,
      //         fontWeight: FontWeight.bold,
      //       ),
      //     ),
      //     SizedBox(height: 8),
      //     Text.rich(
      //       TextSpan(
      //         children: [
      //           TextSpan(text: "건강보험공단 ", style: TextStyle(color: Colors.blue)),
      //           TextSpan(text: "정보를 통해 내 경력을 빠르게 불러옵니다."),
      //         ],
      //       ),
      //       style: TextStyle(fontSize: 14),
      //     ),
      //   ],
      // ),
    );
  }
}
