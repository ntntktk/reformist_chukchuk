import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_chukchuk/page/profile/ProfileInfoScreen.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/EducationVerificationRecommendModal.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/EducationVerificationResultModal.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/ProfileVerificationBottomSheet.dart';
import 'package:lms_app/theme/theme_provider.dart';

// enum ProfileFormMode { education, certificate, link }

class ProfileFormScreen extends StatefulWidget {
  final ProfileInfoMode mode;
  // final ProfileFormMode mode;

  const ProfileFormScreen({super.key, required this.mode});

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  // 공통
  XFile? _attachment;
  final picker = ImagePicker();

  // 학력
  final _schoolController = TextEditingController();
  final _majorController = TextEditingController();
  String _degree = "학사";

  // 자격증
  final _certificateController = TextEditingController();
  final _issuerController = TextEditingController();

  // 링크
  final _linkUrlController = TextEditingController();
  final _linkDescController = TextEditingController();

  void _pickAttachment() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _attachment = picked);
    }
  }

  void _removeAttachment() => setState(() => _attachment = null);

  String _getTitle() {
    switch (widget.mode) {
      case ProfileInfoMode.education:
        // ProfileFormMode.education:
        return '학력';
      case ProfileInfoMode.certificate:
        return '자격증';
      case ProfileInfoMode.link:
        return '링크';
    }
  }

  bool _isFormValid() {
    switch (widget.mode) {
      case ProfileInfoMode.education:
        return _schoolController.text.isNotEmpty;
      case ProfileInfoMode.certificate:
        return _certificateController.text.isNotEmpty &&
            _issuerController.text.isNotEmpty;
      case ProfileInfoMode.link:
        return _linkUrlController.text.isNotEmpty &&
            _linkDescController.text.isNotEmpty;
    }
  }

  void _onSubmit() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ProfileVerificationBottomSheet(
        mode:
            widget.mode, // enum: ProfileFormMode.education | certificate | link
        hasAttachment: _attachment != null,
        onContinue: () {
          // 증빙 없이 계속하기 눌렀을 때
          Navigator.pop(context);
          // TODO: 다음 로직 (예: 서버 등록 요청, 다음 페이지 이동 등)
        },
      ),
    );
  }

  // void _onSubmit() {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (_) {
  //       if (widget.mode == ProfileInfoMode.education && _attachment != null) {
  //         return const EducationVerificationResultModal();
  //       } else if (widget.mode == ProfileInfoMode.education) {
  //         return EducationVerificationRecommendModal(onContinue: () {});
  //       } else {
  //         return _buildSimpleSuccessModal();
  //       }
  //     },
  //   );
  // }

  Widget _buildSimpleSuccessModal() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, size: 48, color: Colors.blue),
          const SizedBox(height: 16),
          const Text("등록이 완료되었습니다.",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("확인", style: TextStyle(color: Colors.blue)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          _getTitle(),
          style: pretendardTextTheme.headlineSmall?.copyWith(
              fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: _isFormValid() ? _onSubmit : null,
            child: Text('등록',
                style: TextStyle(
                    color: _isFormValid() ? Colors.blue : Colors.grey)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildFormByMode(),
      ),
    );
  }

  Widget _buildAttachmentSection(String infoText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("증빙 자료 첨부", style: TextStyle(fontWeight: FontWeight.bold)),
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
                      child:
                          const Icon(Icons.add, size: 32, color: Colors.grey),
                    ),
                  )
                : Stack(
                    clipBehavior: Clip.none,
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
                            padding: const EdgeInsets.all(2),
                            child: Image.asset(
                              'assets/images/ic_close.png',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
        const SizedBox(height: 8),
        Text(infoText, style: const TextStyle(color: Colors.grey))
      ],
    );
  }

  Widget _buildFormByMode() {
    switch (widget.mode) {
      case ProfileInfoMode.education:
        return ListView(
          children: [
            const Text("* 필수 입력 항목입니다", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            const Text("학교명*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _schoolController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(hintText: "예: 서울대학교"),
            ),
            const SizedBox(height: 16),
            const Text("전공명", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _majorController,
              decoration: const InputDecoration(hintText: "예: 경영학과"),
            ),
            const SizedBox(height: 16),
            const Text("학위", style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              value: _degree,
              items: ["학사", "석사", "박사"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => _degree = val!),
            ),
            const SizedBox(height: 24),
            _buildAttachmentSection("증빙 자료는 학력을 확인하는 용도로 사용되며 멘티에게 노출되지 않습니다"),
          ],
        );
      case ProfileInfoMode.certificate:
        return ListView(
          children: [
            const Text("* 필수 입력 항목입니다", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            const Text("자격증 명*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _certificateController,
              decoration: const InputDecoration(hintText: "예: 정보처리기사"),
            ),
            const SizedBox(height: 16),
            const Text("발행처*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _issuerController,
              decoration: const InputDecoration(hintText: "예: 한국산업인력공단"),
            ),
            const SizedBox(height: 24),
            _buildAttachmentSection("증빙 자료는 자격증을 확인하는 용도로 사용되며 멘티에게 노출되지 않습니다"),
          ],
        );
      case ProfileInfoMode.link:
        return ListView(
          children: [
            const Text("* 필수 입력 항목입니다", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            const Text("주소*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _linkUrlController,
              decoration: const InputDecoration(
                  hintText: "예: https://github.com/chuckchuck"),
            ),
            const SizedBox(height: 16),
            const Text("설명*", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _linkDescController,
              decoration: const InputDecoration(hintText: "예: 개인 포트폴리오 사이트"),
            ),
          ],
        );
    }
  }
}
