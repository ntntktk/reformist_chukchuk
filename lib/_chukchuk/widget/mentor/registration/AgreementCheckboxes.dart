import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class AgreementCheckboxes extends StatelessWidget {
  final bool agreedHealth;
  final bool agreedAuth;
  final Function(bool, bool) onChanged;

  const AgreementCheckboxes({
    super.key,
    required this.agreedHealth,
    required this.agreedAuth,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = const TextStyle(
      fontSize: 14,
      color: Color(0xFF4B4F58),
    );
    final linkStyle = const TextStyle(
      decoration: TextDecoration.underline,
      color: Color(0xFF4B4F58),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: agreedHealth,
                onChanged: (val) => onChanged(val!, agreedAuth),
              ),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: textStyle,
                    children: [
                      const TextSpan(text: '(필수)개인정보 제3자 제공 동의 '),
                      TextSpan(
                        text: '(건강보험공단)',
                        style: linkStyle,
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // 링크 클릭 시 행동
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: agreedAuth,
                onChanged: (val) => onChanged(agreedHealth, val!),
              ),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: textStyle,
                    children: [
                      const TextSpan(text: '(필수)개인정보 제3자 제공 동의 '),
                      TextSpan(
                        text: '(간편인증사)',
                        style: linkStyle,
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // 링크 클릭 시 행동
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// class AgreementCheckboxes extends StatelessWidget {
//   final bool agreedHealth;
//   final bool agreedAuth;
//   final Function(bool, bool) onChanged;

//   const AgreementCheckboxes({
//     super.key,
//     required this.agreedHealth,
//     required this.agreedAuth,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         children: [
//           CheckboxListTile(
//             value: agreedHealth,
//             onChanged: (val) => onChanged(val!, agreedAuth),
//             title: const Text('(필수)개인정보 제3자 제공 동의 (건강보험공단)'),
//           ),
//           CheckboxListTile(
//             value: agreedAuth,
//             onChanged: (val) => onChanged(agreedHealth, val!),
//             title: const Text('(필수)개인정보 제3자 제공 동의 (간편인증사)'),
//           ),
//         ],
//       ),
//     );
//   }
// }
