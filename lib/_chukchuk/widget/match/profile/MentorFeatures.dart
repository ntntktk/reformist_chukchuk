import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorFeatures extends ConsumerWidget {
  final List<String> features; // 멘토 특징 리스트

  const MentorFeatures({super.key, required this.features});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("멘토 특징", style: pretendardTextTheme.bodyMedium
                  // TextStyle(
                  //   fontSize: 14,
                  //   fontWeight: FontWeight.bold,
                  //   color: Colors.black87,
                  // ),
                  )
            ],
          ),
          const SizedBox(height: 16),

          /// 태그 리스트
          Wrap(
            spacing: 8,
            children:
                features.map((feature) => _buildFeatureTag(feature)).toList(),
          ),
        ],
      ),
    );
  }

  /// **📌 특징 태그 UI**
  Widget _buildFeatureTag(String feature) {
    Color backgroundColor;
    Color textColor = Colors.black87;

    if (feature.contains("응답률")) {
      backgroundColor = const Color(0xFFFFF7DB); // 연한 노란색
    } else if (feature.contains("4.5점")) {
      backgroundColor = const Color(0xFFE3EEF9); // 연한 파란색
    } else {
      backgroundColor = const Color(0xFFF5F5F5); // 연한 회색
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        feature,
        style: TextStyle(
            fontSize: 13, color: textColor, fontWeight: FontWeight.w500),
      ),
    );
  }
}
