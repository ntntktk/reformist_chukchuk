import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/InputField.dart';

/// **🔹 개별 경력 카드 위젯**
class CareerCard extends StatelessWidget {
  final int index;
  final Map<String, String> career;
  final Function(int, String, String) onUpdate;
  final Function(int) onDelete;

  const CareerCard({
    super.key,
    required this.index,
    required this.career,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            InputField(
              label: "회사명",
              onChanged: (value) => onUpdate(index, 'company', value),
            ),
            InputField(
              label: "직책",
              onChanged: (value) => onUpdate(index, 'position', value),
            ),
            InputField(
              label: "근무 연수 (예: 3년)",
              onChanged: (value) => onUpdate(index, 'years', value),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => onDelete(index),
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text(
                  "삭제",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
