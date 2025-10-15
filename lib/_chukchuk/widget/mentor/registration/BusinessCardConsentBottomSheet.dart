import 'package:flutter/material.dart';

class BusinessCardConsentBottomSheet extends StatelessWidget {
  final bool agreed1;
  final bool agreed2;
  final Function(bool, bool) onChanged;
  final VoidCallback onAgree;

  const BusinessCardConsentBottomSheet({
    super.key,
    required this.agreed1,
    required this.agreed2,
    required this.onChanged,
    required this.onAgree,
  });

  @override
  Widget build(BuildContext context) {
    final allAgreed = agreed1 && agreed2;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ❗ 안내 문구
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.error_outline, color: Color(0xFF696CFF)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  '아래에 해당하는 경우 별도의 안내 없이\n인증이 진행되지 않을 수 있습니다.',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('• 제출하신 서류 간의 정보가 일치하지 않는 경우'),
              Text('• 제출하신 서류가 도용 및 위조한 것으로 의심되는 경우'),
              Text('• 잦은 인증 및 비정상적인 인증이 의심되는 경우'),
            ],
          ),
          const SizedBox(height: 24),
// ✅ 체크박스 스타일 동일하게 구현
          Theme(
            data: Theme.of(context).copyWith(
              unselectedWidgetColor: const Color(0xFFD1D5DB), // 체크 안됐을 때 테두리 회색
              checkboxTheme: CheckboxThemeData(
                fillColor: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.selected)) {
                    return const Color(0xFF1A4BFF); // 선택된 상태
                  }
                  return Colors.transparent;
                }),
                checkColor: MaterialStateProperty.all(Colors.white),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
              ),
            ),
            child: Column(
              children: [
                CheckboxListTile(
                  value: agreed1,
                  onChanged: (val) => onChanged(val!, agreed2),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    '이용약관 동의 (필수)',
                    style: TextStyle(fontSize: 14, color: Color(0xFF757B87)),
                  ),
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  value: agreed2,
                  onChanged: (val) => onChanged(agreed1, val!),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    '이용약관 동의 (필수)',
                    style: TextStyle(fontSize: 14, color: Color(0xFF757B87)),
                  ),
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
              ],
            ),
          ),
          // // ✅ 체크박스
          // CheckboxListTile(
          //   value: agreed1,
          //   onChanged: (val) => onChanged(val!, agreed2),
          //   title: const Text('이용약관 동의 (필수)',
          //       style: TextStyle(fontSize: 14, color: Color(0xFF757B87))),
          //   controlAffinity: ListTileControlAffinity.leading,
          //   contentPadding: EdgeInsets.zero,
          // ),
          // CheckboxListTile(
          //   value: agreed2,
          //   onChanged: (val) => onChanged(agreed1, val!),
          //   title: const Text('이용약관 동의 (필수)',
          //       style: TextStyle(fontSize: 14, color: Color(0xFF757B87))),
          //   controlAffinity: ListTileControlAffinity.leading,
          //   contentPadding: EdgeInsets.zero,
          // ),

          const SizedBox(height: 24),

          // ✅ 동의 버튼
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: allAgreed ? onAgree : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: allAgreed
                    ? const Color(0xFF1A4BFF)
                    : const Color(0xFFF1F4F9),
                foregroundColor:
                    allAgreed ? Colors.white : const Color(0xFFA1A8B0),
                textStyle: const TextStyle(fontSize: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('동의'),
            ),
          ),
        ],
      ),
    );
  }
}

// class BusinessCardConsentBottomSheet extends StatelessWidget {
//   final bool agreed1;
//   final bool agreed2;
//   final Function(bool, bool) onChanged;
//   final VoidCallback onAgree;

//   const BusinessCardConsentBottomSheet({
//     super.key,
//     required this.agreed1,
//     required this.agreed2,
//     required this.onChanged,
//     required this.onAgree,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final allAgreed = agreed1 && agreed2;

//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ❗ 아이콘 & 안내 문구
//           Row(
//             children: const [
//               Icon(Icons.error_outline, color: Color(0xFF696CFF)),
//               SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   '아래에 해당하는 경우 별도의 안내 없이\n인증이 진행되지 않을 수 있습니다.',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           const Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('• 제출하신 서류 간의 정보가 일치하지 않는 경우'),
//               Text('• 제출하신 서류가 도용 및 위조한 것으로 의심되는 경우'),
//               Text('• 잦은 인증 및 비정상적인 인증이 의심되는 경우'),
//             ],
//           ),
//           const SizedBox(height: 24),
//           // ✅ 체크박스 2개
//           CheckboxListTile(
//             value: agreed1,
//             onChanged: (val) => onChanged(val!, agreed2),
//             title: const Text('이용약관 동의 (필수)'),
//             controlAffinity: ListTileControlAffinity.leading,
//           ),
//           CheckboxListTile(
//             value: agreed2,
//             onChanged: (val) => onChanged(agreed1, val!),
//             title: const Text('이용약관 동의 (필수)'),
//             controlAffinity: ListTileControlAffinity.leading,
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: allAgreed ? onAgree : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor:
//                     allAgreed ? const Color(0xFF1A4BFF) : Colors.grey.shade300,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text('동의'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
