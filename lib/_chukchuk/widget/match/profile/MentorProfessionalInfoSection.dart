import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorProfessionalInfoSection extends ConsumerWidget {
  final VoidCallback? onTapEducation;
  final VoidCallback? onTapCertificate;
  final VoidCallback? onTapLinks;

  const MentorProfessionalInfoSection({
    super.key,
    this.onTapEducation,
    this.onTapCertificate,
    this.onTapLinks,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final divider = Divider(height: 1, thickness: 0.5, color: Colors.grey[200]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ✅ 상단 문구
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: RichText(
            text: TextSpan(
              style: pretendardTextTheme.headlineMedium?.copyWith(
                // fontSize: 14,
                color: Colors.black,
              ),
              //  const TextStyle(fontSize: 14, color: Colors.black),
              children: [
                // const TextSpan(text: '전문적인 정보를 '),
                TextSpan(
                  text: '전문적인 정보를 추가',
                  style: TextStyle(
                    color: theme.blue400,
                    //  Colors.blue[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const TextSpan(text: '하면\n더 많은 멘티를 만날 수 있어요'),
              ],
            ),
          ),
        ),

        divider,

        _buildRowItem("학력", onTapEducation),
        divider,
        _buildRowItem("자격증", onTapCertificate),
        divider,
        _buildRowItem("추가 링크", onTapLinks),
        divider,
      ],
    );
  }

  Widget _buildRowItem(String title, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 62.h,
        // 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 14)),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
