import 'package:flutter/material.dart';

class CoffeeChatProductInfo extends StatelessWidget {
  const CoffeeChatProductInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text("커피챗 상품", style: TextStyle(fontSize: 14)),
          Text("30분   |   10,000 리워드",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
