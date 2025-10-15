import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PurposeSelectionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const PurposeSelectionScreen({super.key, required this.onNext});

  @override
  State<PurposeSelectionScreen> createState() => _PurposeSelectionScreenState();
}

class _PurposeSelectionScreenState extends State<PurposeSelectionScreen> {
  List<String> options = [
    '취업',
    '이직',
    '면접',
    '회사생활',
    '커리어패스 & 진로',
  ];

  Set<String> selectedOptions = {};

  void toggleOption(String option) {
    setState(() {
      if (selectedOptions.contains(option)) {
        selectedOptions.remove(option);
      } else {
        selectedOptions.add(option);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final nickname = "닉네임"; // TODO: 닉네임 데이터 연결 필요

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("반가워요, ",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          RichText(
            text: TextSpan(
              text: nickname,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1D4EF0)),
              children: const [
                TextSpan(
                  text: " 님",
                  style: TextStyle(color: Colors.black),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text("어떤 이유로 척척을 이용하시나요?", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final option = options[index];
                final isSelected = selectedOptions.contains(option);

                return _buildOptionCard(
                  option: option,
                  isSelected: isSelected,
                  onTap: () => toggleOption(option),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: selectedOptions.isNotEmpty ? widget.onNext : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: selectedOptions.isNotEmpty
                  ? const Color(0xFF1D4EF0)
                  : const Color(0xFFEAEDEF),
              foregroundColor: selectedOptions.isNotEmpty
                  ? Colors.white
                  : const Color(0xFFB0B4BA),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Center(
              child: Text("계속하기", style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard(
      {required String option,
      required bool isSelected,
      required void Function() onTap}) {
    return GestureDetector(
      onTap: () => toggleOption(option),
      child: Container(
        // height: 56.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xF0F5F8FF) : const Color(0xFFF8FAFC),
          border: Border.all(
            color: isSelected ? const Color(0xFF1D4EF0) : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                option,
                style: TextStyle(
                  fontSize: 20,
                  // 16,
                  color: isSelected ? const Color(0xFF1D4EF0) : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            Icon(
              Icons.check_circle,
              color: isSelected ? const Color(0xFF1D4EF0) : Colors.grey[300],
            )
          ],
        ),
      ),
    );
  }
}
