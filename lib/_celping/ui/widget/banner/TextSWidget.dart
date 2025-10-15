import 'package:flutter/material.dart';

class TextSWidget extends StatelessWidget {
  final Map<String, dynamic> bannerComponent;

  const TextSWidget({Key? key, required this.bannerComponent})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Text(
        bannerComponent['title'] ?? '',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: bannerComponent['color'] == 'white'
              ? Colors.white
              : const Color(0xFF636363),
        ),
      ),
    );
  }
}
