import 'package:flutter/material.dart';

/// **커리어패스 위젯**
class CCCareerPath extends StatelessWidget {
  // final List<String> steps;
  // = ["지방대 4년제\n비전공자", "스타트업\n디자이너", "네이버\nUXUI 디자이너"];

  const CCCareerPath({
    super.key,
    // required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    final steps = [
      "지방대 4년제\n비전공자",
      "스타트업\n디자이너",
      "네이버\nUXUI 디자이너",
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "커리어패스",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                _buildCareerTimeline(
                  steps: steps,
                ),
                const SizedBox(height: 12),
                _buildCareerSteps(
                  steps: steps,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// **타임라인 UI**
  Widget _buildCareerTimeline({required List<String> steps}) {
    return Row(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          Expanded(
            child: Container(
              height: 4,
              color:
                  i == steps.length - 1 ? Colors.grey[500] : Colors.grey[400],
            ),
          ),
          _buildTriangle(),
        ],
      ],
    );
  }

  /// **삼각형 아이콘**
  Widget _buildTriangle() {
    return Transform.rotate(
      angle: 3.14 / 2,
      child: Icon(Icons.arrow_drop_down, size: 16, color: Colors.grey[500]),
    );
  }

  /// **커리어 스텝 UI**
  Widget _buildCareerSteps({required List<String> steps}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: steps.map((label) => CareerStep(label: label)).toList(),
    );
  }
}

/// **각 스텝을 나타내는 CareerStep 위젯**
class CareerStep extends StatelessWidget {
  final String label;

  const CareerStep({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }
}
