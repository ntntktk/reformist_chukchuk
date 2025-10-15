import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/BusinessCardUploadSection.dart';

class MentorBusinessCardStep extends ConsumerStatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onUploadTap;

  const MentorBusinessCardStep({
    super.key,
    required this.onNext,
    required this.onUploadTap,
  });

  @override
  ConsumerState<MentorBusinessCardStep> createState() =>
      _MentorBusinessCardStepState();
}

class _MentorBusinessCardStepState
    extends ConsumerState<MentorBusinessCardStep> {
  bool isUploaded = false;

  void _handleUpload() {
    widget.onUploadTap(); // 실제 업로드 로직 (예: 파일 피커 호출)
    setState(() {
      isUploaded = true; // 실제 업로드 성공 시점에서만 true로 설정해야 안전
    });
  }

  List<File> uploadedImages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar는 상위에서 통합 관리될 수 있음
      body: BusinessCardUploadSection(
        uploadedImages: uploadedImages,
        onUploadTap: () async {
          // 예: 이미지 선택
          final picked =
              await ImagePicker().pickImage(source: ImageSource.gallery);
          if (picked != null) {
            setState(() {
              uploadedImages = [File(picked.path)];
              isUploaded = true; // 업로드 상태 업데이트
            });
          }
        },
        onClear: () {
          setState(() {
            uploadedImages.clear();
          });
        },
      ),
      // BusinessCardUploadSection(
      //   onUploadTap: _handleUpload,
      // ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: isUploaded ? widget.onNext : null,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isUploaded ? const Color(0xFF1A4BFF) : const Color(0xFFEAEFF4),
            foregroundColor: isUploaded ? Colors.white : Colors.grey,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text("다음"),
        ),
      ),
    );
  }
}
