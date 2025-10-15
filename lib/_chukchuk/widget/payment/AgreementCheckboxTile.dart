import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 약관 동의 체크박스 위젯**
class AgreementCheckboxTile extends ConsumerWidget {
  final String title;
  final bool isChecked;
  final bool isMandatory;
  final ValueChanged<bool?> onChanged;
  final VoidCallback? onViewDetails;

  const AgreementCheckboxTile({
    super.key,
    required this.title,
    required this.isChecked,
    required this.onChanged,
    this.isMandatory = false,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Row(
      children: [
        Checkbox(
          activeColor: themeRef.primaryColor,
          value: isChecked,
          onChanged: onChanged, // ✅ 외부에서 상태 변경 가능하도록 수정
        ),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        if (onViewDetails != null)
          TextButton(
            onPressed: onViewDetails,
            child: const Text("보기 >", style: TextStyle(color: Colors.grey)),
          ),
      ],
    );
  }
}
