import 'package:flutter/material.dart';

class MentorProfileSettingsActions extends StatelessWidget {
  const MentorProfileSettingsActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // 결제 내역 화면 이동
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                minimumSize: const Size(double.infinity, 40),
              ),
              child: const Text("결제내역", style: TextStyle(color: Colors.black)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                // 쪽지함 화면 이동
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
              ),
              child: const Text("쪽지함"),
            ),
          ),
        ],
      ),
    );
  }
}
