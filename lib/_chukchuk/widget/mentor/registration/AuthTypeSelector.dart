import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class AuthTypeSelector extends StatelessWidget {
  final int? selectedType;
  final void Function(int) onChanged;

  const AuthTypeSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final options = [
      {
        'label': '카카오톡',
        'value': 0,
        'icon': Icons.chat_bubble,
        'bgColor': const Color(0xFFFFEB3B), // Yellow
      },
      {
        'label': '네이버',
        'value': 6,
        'icon': Icons.language,
        'bgColor': const Color(0xFF00C73C), // Naver Green
      },
      {
        'label': '통신사패스',
        'value': 4,
        'icon': Icons.security,
        'bgColor': const Color(0xFFFF1744), // PASS Red
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: options.map((opt) {
          final bool isSelected = selectedType == opt['value'];

          return GestureDetector(
            onTap: () => onChanged(opt['value'] as int),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: opt['bgColor'] as Color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    opt['icon'] as IconData,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Radio<int>(
                      value: opt['value'] as int,
                      groupValue: selectedType,
                      onChanged: (val) => onChanged(val!),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    Text(
                      opt['label'] as String,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// class AuthTypeSelector extends StatelessWidget {
//   final int? selectedType;
//   final void Function(int) onChanged;

//   const AuthTypeSelector({
//     required this.selectedType,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> options = [
//       {'label': '카카오톡', 'value': 0, 'icon': Icons.chat_bubble},
//       {'label': '네이버', 'value': 6, 'icon': Icons.language},
//       {'label': '통신사패스', 'value': 4, 'icon': Icons.security},
//     ];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Row(
//         children: options.map((opt) {
//           return Expanded(
//             child: RadioListTile<int>(
//               value: opt['value'],
//               groupValue: selectedType,
//               onChanged: (val) => onChanged(val!),
//               title: Column(
//                 children: [
//                   Icon(opt['icon'], size: 32),
//                   const SizedBox(height: 4),
//                   Text(opt['label'], style: const TextStyle(fontSize: 13)),
//                 ],
//               ),
//               contentPadding: EdgeInsets.zero,
//               dense: true,
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }
