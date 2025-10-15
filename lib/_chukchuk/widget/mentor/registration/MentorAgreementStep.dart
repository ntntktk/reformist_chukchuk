import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/AgreementCheckboxList.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/SubmitButton.dart';

import 'package:flutter/material.dart';

class MentorAgreementStep extends StatefulWidget {
  final Function() onSubmit;
  final VoidCallback onNext;

  const MentorAgreementStep(
      {super.key, required this.onNext, required this.onSubmit});

  @override
  State<MentorAgreementStep> createState() => _MentorAgreementStepState();
}

class _MentorAgreementStepState extends State<MentorAgreementStep> {
  final List<Map<String, dynamic>> _agreements = [
    {'text': '이용약관 동의', 'required': true, 'checked': false},
    {'text': '이용약관 동의', 'required': true, 'checked': false},
    {'text': '이용약관 동의', 'required': true, 'checked': false},
    {'text': '이용약관 동의', 'required': true, 'checked': false},
    {'text': '이용약관 동의', 'required': false, 'checked': false},
    {'text': '이용약관 동의', 'required': false, 'checked': false},
  ];

  bool get _allChecked => _agreements.every((e) => e['checked']);
  bool get _canProceed =>
      _agreements.where((e) => e['required']).every((e) => e['checked']);

  void _toggleAll(bool? value) {
    setState(() {
      for (var e in _agreements) {
        e['checked'] = value ?? false;
      }
    });
  }

  void _toggleItem(int index, bool? value) {
    setState(() {
      _agreements[index]['checked'] = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Text(
            '약관 전체 동의',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          CheckboxListTile(
            value: _allChecked,
            onChanged: _toggleAll,
            controlAffinity: ListTileControlAffinity.trailing,
            contentPadding: EdgeInsets.zero,
            title: const Text(''),
          ),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: _agreements.length,
              separatorBuilder: (_, __) => const SizedBox(height: 6),
              itemBuilder: (context, index) {
                final item = _agreements[index];
                final label =
                    '${item['text']} (${item['required'] ? '필수' : '선택'})';

                return CheckboxListTile(
                  value: item['checked'],
                  onChanged: (value) => _toggleItem(index, value),
                  controlAffinity: ListTileControlAffinity.trailing,
                  contentPadding: EdgeInsets.zero,
                  title: Text(label, style: TextStyle(color: Colors.grey[700])),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child:
                // SubmitButton(
                //     isEnabled: _canProceed, onPressed: widget.onSubmit),
                ElevatedButton(
              onPressed: _canProceed ? widget.onNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _canProceed
                    ? const Color(0xFF2454F2)
                    : const Color(0xFFE5E7EB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }
}

// class MentorAgreementStep extends StatelessWidget {
//   final Function() onSubmit;

//   const MentorAgreementStep({super.key, required this.onSubmit});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       bottomNavigationBar: SubmitButton(isEnabled: true, onPressed: onSubmit),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: AgreementCheckboxList(
//           isAllChecked: false,
//           agreements: [false, false, false],
//           onToggleAll: (value) {},
//           onToggleSingle: (index, value) {},
//         ),
//       ),
//     );
//   }
// }
