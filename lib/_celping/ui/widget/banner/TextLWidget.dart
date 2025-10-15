import 'package:flutter/material.dart';

class TextLWidget extends StatelessWidget {
  final Map<String, dynamic> bannerComponent;

  const TextLWidget({Key? key, required this.bannerComponent})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: 15), // React의 marginLeft와 marginRight
      child: Text(
        bannerComponent['title'] ?? '',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: bannerComponent['color'] == 'white'
              ? Colors.white
              : const Color(0xFF636363),
        ),
      ),
    );
  }
}
