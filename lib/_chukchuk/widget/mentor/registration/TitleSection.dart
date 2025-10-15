import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/theme/theme_provider.dart';

class TitleSection extends ConsumerWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final user = ref.watch(currentUserProvider);
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 32, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${user?.name} 님,\n멘토 등록을 환영해요',
              // "◯◯◯ 님,\n멘토 등록을 환영해요",
              style: pretendardTextTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              )
              // TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
          const SizedBox(height: 12),
          Text("멘토 등록을 위한 경력 인증 방식을 선택해주세요.",
              style: pretendardTextTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: theme.gray500,
                  fontSize: 14)
              // TextStyle(fontSize: 14, color: Colors.grey),
              ),
        ],
      ),
    );
  }
}
