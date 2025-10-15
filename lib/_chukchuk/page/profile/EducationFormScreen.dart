import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/EducationFormBody.dart';
// import 'education_form_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/EducationVerificationResultModal.dart';
import 'package:lms_app/theme/theme_provider.dart';

class EducationFormScreen extends StatefulWidget {
  const EducationFormScreen({super.key});

  @override
  State<EducationFormScreen> createState() => _EducationFormScreenState();
}

class _EducationFormScreenState extends State<EducationFormScreen> {
  final _schoolController = TextEditingController();
  final _majorController = TextEditingController();
  String _degree = "학사";
  XFile? _attachment;

  bool get isValid => _schoolController.text.trim().isNotEmpty;

  void _pickAttachment() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _attachment = picked);
    }
  }

  void _removeAttachment() => setState(() => _attachment = null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text('학력'),
        actions: [
          TextButton(
            onPressed: isValid
                ? () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (_) {
                        if (_attachment != null) {
                          return const EducationVerificationResultModal();
                        } else {
                          return EducationVerificationRecommendModal(
                            onContinue: () {},
                          );
                        }
                      },
                    );
                  }
                : null,
            // onPressed: isValid
            //     ? () {
            //         /* 등록 로직 */
            //         showModalBottomSheet(
            //             context: context,
            //             builder: (_) {
            //               return EducationVerificationResultModal();
            //             });
            //       }
            //     : null,
            child: Text('등록',
                style: TextStyle(color: isValid ? Colors.blue : Colors.grey)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("* 필수 입력 항목입니다", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 16.h),
            const Text("학교명*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _schoolController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "척척대학교",
                counterText: "${_schoolController.text.length}/50자",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              maxLength: 50,
            ),
            const SizedBox(height: 16),
            const Text("전공명", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _majorController,
              decoration: InputDecoration(
                hintText: "척척대학교",
                counterText: "${_majorController.text.length}/50자",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              maxLength: 50,
            ),
            const SizedBox(height: 16),
            const Text("학위", style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              value: _degree,
              items: ["학사", "석사", "박사"].map((degree) {
                return DropdownMenuItem(
                    value: degree,
                    child: Text(
                      degree,
                      style: pretendardTextTheme.bodySmall?.copyWith(),
                    ));
              }).toList(),
              onChanged: (val) => setState(() => _degree = val!),
              decoration: InputDecoration(
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 24),
            const Text("증빙 자료 첨부",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                _attachment == null
                    ? GestureDetector(
                        onTap: _pickAttachment,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.add,
                              size: 32, color: Colors.grey),
                        ),
                      )
                    : Stack(
                        clipBehavior: Clip.none, // ✅ Stack 밖으로 넘치는 것도 보이게 함
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(_attachment!.path),
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: -12,
                            right: -12,
                            child: GestureDetector(
                              onTap: _removeAttachment,
                              child: Container(
                                decoration: BoxDecoration(
                                    // color: Colors.blue,
                                    // borderRadius: BorderRadius.circular(12),
                                    ),
                                padding: const EdgeInsets.all(2),
                                child: Image.asset(
                                  'assets/images/ic_close.png',
                                  width: 24,
                                  // 16,
                                  height: 24,
                                  // 16,
                                  // color: Colors.white,
                                ),
                                // const Icon(Icons.close,
                                //     size: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              "증빙 자료는 학력을 확인하는 용도로 사용되며 멘티에게 노출되지 않습니다",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
// class EducationFormScreen extends StatelessWidget {
//   const EducationFormScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text('학력', style: TextStyle(fontSize: 16)),
//         centerTitle: true,
//         elevation: 0.5,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Center(
//               child: Text(
//                 '등록',
//                 style: TextStyle(
//                   color: Colors.grey[400],
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//       body: const EducationFormBody(), // 👈 분리된 body 위젯
//     );
//   }
// }
