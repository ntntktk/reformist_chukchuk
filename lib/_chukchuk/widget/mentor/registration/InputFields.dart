import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InputFields extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController birthController;
  final TextEditingController phoneController;

  const InputFields({
    super.key,
    required this.nameController,
    required this.birthController,
    required this.phoneController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: '이름',
              hintText: '이름을 입력해주세요',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: birthController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: '생년월일',
              hintText: '예) YYYYMMDD',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: '휴대폰 번호',
              hintText: '예) 01012345678',
            ),
          ),
        ],
      ),
    );
  }
}

// class InputFields extends StatelessWidget {
//   final TextEditingController nameController;
//   final TextEditingController birthController;
//   final TextEditingController phoneController;

//   const InputFields({
//     super.key,
//     required this.nameController,
//     required this.birthController,
//     required this.phoneController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         children: [
//           TextField(
//             controller: nameController,
//             decoration: const InputDecoration(
//               labelText: '이름',
//               hintText: '이름을 입력해주세요',
//             ),
//           ),
//           const SizedBox(height: 12),
//           TextField(
//             controller: birthController,
//             keyboardType: TextInputType.number,
//             decoration: const InputDecoration(
//               labelText: '생년월일',
//               hintText: '예) YYYYMMDD',
//             ),
//           ),
//           const SizedBox(height: 12),
//           TextField(
//             controller: phoneController,
//             keyboardType: TextInputType.phone,
//             decoration: const InputDecoration(
//               labelText: '휴대폰 번호',
//               hintText: '예) 01012345678',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
