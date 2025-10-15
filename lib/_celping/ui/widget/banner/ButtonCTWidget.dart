import 'package:flutter/material.dart';

class ButtonCTWidget extends StatelessWidget {
  final Map<String, dynamic> bannerComponent;
  final VoidCallback onPracticeCountClick;

  const ButtonCTWidget({
    Key? key,
    required this.bannerComponent,
    required this.onPracticeCountClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPracticeCountClick,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 94),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 19),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Center(
          child: Text(
            bannerComponent['title'] ?? '',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: bannerComponent['color'] == 'black'
                  ? Colors.black
                  : Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}
