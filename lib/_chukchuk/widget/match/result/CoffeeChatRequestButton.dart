import 'package:flutter/material.dart';

/// **4. 커피챗 요청 버튼**
class CoffeeChatRequestButton extends StatelessWidget {
  const CoffeeChatRequestButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[700],
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {},
      child: const Text("1:1 커피챗 요청하기", style: TextStyle(color: Colors.white)),
    );
  }
}
