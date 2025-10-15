import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorRecommendationSection extends StatelessWidget {
  final List<String> recommendations;

  const MentorRecommendationSection({super.key, required this.recommendations});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **🔹 섹션 타이틀**
          Text("이런 멘티들이 들으면 좋아요", style: pretendardTextTheme.bodyLarge
              // TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
          SizedBox(
            height: 16.h,
            //  8,
          ),

          /// **🔹 추천 멘티 유형 리스트**
          Column(
            children: recommendations.map((recommendation) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100], // 💡 배경색
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(recommendation,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pretendardTextTheme.labelLarge
                        ?.copyWith(fontWeight: FontWeight.w500)
                    // const TextStyle(fontSize: 14, color: Colors.black),
                    ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
