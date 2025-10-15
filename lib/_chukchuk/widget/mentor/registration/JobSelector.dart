import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/util/app_utils.dart';
import 'package:lms_app/theme/theme_provider.dart';

class JobSelector extends StatefulWidget {
  final Function(String) onChanged;

  const JobSelector({super.key, required this.onChanged});

  @override
  State<JobSelector> createState() => _JobSelectorState();
}

class _JobSelectorState extends State<JobSelector> {
  final List<String> jobList = ['디자이너', '개발자', '기획자', '마케터', 'HR'];
  String? selectedJob;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('직무',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          isExpanded: true,
          value: selectedJob,
          hint: Text("현재 하고 있는 직무를 선택해주세요",
              style: pretendardTextTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.normal)),
          decoration: AppUtils.inputDecoration(hintText: ''),
          items: jobList
              .map((job) => DropdownMenuItem(
                    value: job,
                    child: Text(job,
                        style: pretendardTextTheme.bodySmall
                            ?.copyWith(fontWeight: FontWeight.normal)),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() => selectedJob = value);
              widget.onChanged(value);
            }
          },
        ),
      ],
    );
  }
}

// class JobSelector extends StatefulWidget {
//   final Function(String) onChanged;

//   const JobSelector({super.key, required this.onChanged});

//   @override
//   State<JobSelector> createState() => _JobSelectorState();
// }

// class _JobSelectorState extends State<JobSelector> {
//   final List<String> jobList = [
//     '디자이너',
//     '개발자',
//     '기획자',
//     '마케터',
//     'HR',
//   ];

//   String? selectedJob;

//   @override
//   Widget build(BuildContext context) {
//     return InputDecorator(
//       decoration: const InputDecoration(
//         labelText: '직무',
//         border: OutlineInputBorder(),
//         filled: true,
//         fillColor: Color(0xFFF1F3F5), // 연한 회색 배경
//       ),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           hint: const Text("현재 하고 있는 직무를 선택해주세요"),
//           value: selectedJob,
//           isExpanded: true,
//           onChanged: (value) {
//             setState(() {
//               selectedJob = value!;
//             });
//             widget.onChanged(value!);
//           },
//           items: jobList.map((job) {
//             return DropdownMenuItem(
//               value: job,
//               child: Text(job),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
