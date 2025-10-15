import 'package:flutter/material.dart';
import 'package:lms_app/theme/theme_provider.dart';

class AgreementBottomSheet extends StatefulWidget {
  final VoidCallback onAgreed;

  const AgreementBottomSheet({super.key, required this.onAgreed});

  @override
  State<AgreementBottomSheet> createState() => _AgreementBottomSheetState();
}

class _AgreementBottomSheetState extends State<AgreementBottomSheet> {
  bool isAllChecked = false;
  List<bool> checks = [false, false, false, false];

  void _toggleAll(bool? value) {
    setState(() {
      isAllChecked = value ?? false;
      for (int i = 0; i < checks.length; i++) {
        checks[i] = isAllChecked;
      }
    });
  }

  void _toggleSingle(int index, bool? value) {
    setState(() {
      checks[index] = value ?? false;
      isAllChecked = checks.every((c) => c);
    });
  }

  bool get isRequiredChecked => checks[0] && checks[1] && checks[2];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 32, left: 24, right: 24, bottom: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "척척 이용을 위해\n동의가 필요해요",
            style: pretendardTextTheme.headlineSmall?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            //  TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          _buildAllAgreeTile(),
          const SizedBox(height: 24),
          _buildCheckTile(0, "(필수) 만 14세 이상입니다"),
          _buildCheckTile(1, "(필수) 만 14세 이상입니다"),
          _buildCheckTile(2, "(필수) 만 14세 이상입니다"),
          _buildCheckTile(3, "(선택) 만 14세 이상입니다"),
          const SizedBox(height: 32),
          _buildSubmitButton(),
        ],
      ),
    );
  }

  Widget _buildAllAgreeTile() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: CheckboxListTile(
        value: isAllChecked,
        onChanged: _toggleAll,
        activeColor: const Color(0xFF1D4EF0),
        title:
            const Text("전체 동의", style: TextStyle(fontWeight: FontWeight.bold)),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }

  Widget _buildCheckTile(int index, String label) {
    return CheckboxListTile(
      value: checks[index],
      onChanged: (value) => _toggleSingle(index, value),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      // checkColor: const Color(0xFF1D4EF0),
      activeColor: const Color(0xFF1D4EF0),
      title: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          TextButton(
            onPressed: () {}, // TODO: 약관 보기 링크
            child: const Text("보기", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    final enabled = isRequiredChecked;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: enabled ? widget.onAgreed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              enabled ? const Color(0xFF1D4EF0) : const Color(0xFFEAEDEF),
          foregroundColor: enabled ? Colors.white : const Color(0xFFB0B4BA),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text("가입 완료", style: TextStyle(fontSize: 16)),
      ),
    );
  }
}

// class AgreementBottomSheet extends StatefulWidget {
//   final VoidCallback onAgreed;

//   const AgreementBottomSheet({super.key, required this.onAgreed});

//   @override
//   State<AgreementBottomSheet> createState() => _AgreementBottomSheetState();
// }

// class _AgreementBottomSheetState extends State<AgreementBottomSheet> {
//   bool isAllChecked = false;
//   List<bool> checks = [false, false, false, false];

//   void _toggleAll(bool? value) {
//     setState(() {
//       isAllChecked = value ?? false;
//       for (int i = 0; i < checks.length; i++) {
//         checks[i] = isAllChecked;
//       }
//     });
//   }

//   void _toggleSingle(int index, bool? value) {
//     setState(() {
//       checks[index] = value ?? false;
//       isAllChecked = checks.every((c) => c);
//     });
//   }

//   bool get isRequiredChecked => checks[0] && checks[1] && checks[2];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "척척 이용을 위해\n동의가 필요해요",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 24),
//           Container(
//             decoration: BoxDecoration(
//               color: const Color(0xF7F9FBFF),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: CheckboxListTile(
//               title: const Text("전체 동의",
//                   style: TextStyle(fontWeight: FontWeight.w600)),
//               value: isAllChecked,
//               onChanged: _toggleAll,
//               controlAffinity: ListTileControlAffinity.leading,
//             ),
//           ),
//           const SizedBox(height: 16),
//           _buildCheckTile(0, "(필수) 만 14세 이상입니다"),
//           _buildCheckTile(1, "(필수) 만 14세 이상입니다"),
//           _buildCheckTile(2, "(필수) 만 14세 이상입니다"),
//           _buildCheckTile(3, "(선택) 만 14세 이상입니다"),
//           const SizedBox(height: 24),
//           ElevatedButton(
//             onPressed: isRequiredChecked ? widget.onAgreed : null,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: isRequiredChecked
//                   ? const Color(0xFF1D4EF0)
//                   : const Color(0xFFEAEDEF),
//               foregroundColor:
//                   isRequiredChecked ? Colors.white : const Color(0xFFB0B4BA),
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Center(
//               child: Text("가입 완료", style: TextStyle(fontSize: 16)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCheckTile(int index, String label) {
//     return CheckboxListTile(
//       value: checks[index],
//       onChanged: (value) => _toggleSingle(index, value),
//       title: Row(
//         children: [
//           Expanded(child: Text(label)),
//           const Text("보기", style: TextStyle(color: Colors.grey)),
//         ],
//       ),
//       controlAffinity: ListTileControlAffinity.leading,
//       contentPadding: EdgeInsets.zero,
//     );
//   }
// }
