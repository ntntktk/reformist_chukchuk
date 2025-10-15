import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorRegistrationCompleteBody extends ConsumerWidget {
  const MentorRegistrationCompleteBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text('멘토 등록이 완료되었어요',
            style: pretendardTextTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              // fontSize: 24,
            )
            // TextStyle(
            //   fontSize: 20,
            //   fontWeight: FontWeight.w600,
            // ),
            ),
        SizedBox(height: 8.h),
        Text('멘토 등록 여부는 영업일 기준 5일내로 알려드려요',
            style: pretendardTextTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: theme.gray500,
              // fontSize: 14,
            )
            //  TextStyle(
            //   fontSize: 14,
            //   color: Colors.grey,
            // ),
            ),
      ],
    );
  }
}
