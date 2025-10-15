import 'package:flutter/material.dart';

class EmptySpaceWidget extends StatelessWidget {
  final Map<String, dynamic> bannerComponent;
  const EmptySpaceWidget({Key? key, required this.bannerComponent})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 터치 이벤트를 추가하고 싶다면 여기에 작성
      },
      child: Container(
        height: 24, // EmptySpace의 높이를 설정
      ),
    );
  }
}
