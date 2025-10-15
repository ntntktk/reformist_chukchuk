import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/InputField.dart';

import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorCareerForm.dart';

import 'package:lms_app/_chukchuk/widget/mentor/registration/ResumeUploadSection.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/RecruitmentSiteSelector.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:lms_app/_chukchuk/supabase/api/storage_service.dart';
import 'package:logger/logger.dart';

/// **🔹 멘토 기본 정보 입력 + 경력 추가 폼**
class MentorBasicInfoForm extends ConsumerStatefulWidget {
  final Function(Map<String, dynamic>) onChanged;

  const MentorBasicInfoForm({super.key, required this.onChanged});

  @override
  _MentorBasicInfoFormState createState() => _MentorBasicInfoFormState();
}

class _MentorBasicInfoFormState extends ConsumerState<MentorBasicInfoForm> {
  Map<String, dynamic> mentorData = {
    'name': '',
    'job': '',
    'experience': '',
    'careers': [],
  };

  final StorageService _storageService = StorageService();

  void _updateField(String key, String value) {
    setState(() {
      mentorData[key] = value;
      widget.onChanged(mentorData);
    });
  }

  void _updateCareers(List<Map<String, dynamic>> careers) {
    // void _updateCareers(List<Map<String, String>> careers) {
    setState(() {
      mentorData['careers'] = careers;
      widget.onChanged(mentorData);
    });
  }

  /// **📂 PDF 업로드 함수**
  Future<void> _uploadPDF() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        File file = File(result.files.single.path!);
        String fileName =
            "resumes/${DateTime.now().millisecondsSinceEpoch}.pdf";

        Logger().i("📂 PDF 업로드 시작: $fileName");

        String? uploadedUrl = await _storageService.uploadFile(file, fileName);

        if (uploadedUrl != null) {
          setState(() {
            mentorData['resumeUrl'] = uploadedUrl;
            widget.onChanged(mentorData);
          });

          Logger().i("✅ PDF 업로드 성공: $uploadedUrl");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("이력서 업로드 성공!")),
          );
        } else {
          throw Exception("업로드 URL을 가져오지 못했습니다.");
        }
      }
    } catch (e) {
      Logger().e("❌ PDF 업로드 실패: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("PDF 업로드에 실패했습니다.")),
      );
    }
  }
  // void _uploadPDF() {
  //   // PDF 업로드 기능 추가 가능

  // }

  void _fetchResumeFromSite(String siteName) {
    showDialog(
      context: context,
      builder: (context) => RecruitmentSiteSelector(
        siteName: siteName,
        onResumeFetched: (careers) {
          setState(() {
            mentorData['careers'].addAll(careers);
            widget.onChanged(mentorData);
          });
        },
      ),
    );
  }

  /// ✅ 선택된 경력 MentorController로 전송
  void _submitSelectedCareers(
      List<Map<String, dynamic>> selectedCareers, int userIdx) {
    if (selectedCareers.isNotEmpty) {
      final mentorController = ref.read(mentorControllerProvider.notifier);

      // 📌 현재 로그인한 멘토의 ID 가져오기 (TODO: 실제 로그인 유저 정보 적용)
      int mentorIdx = userIdx;
      //  "5bfd2996-b3ac-4c2d-9c47-e0f95f786f8d";

      mentorController.submitMentorCareers(
        mentorIdx: mentorIdx,
        selectedCareers: selectedCareers,
      );

      print("🚀 최종 Mentor API 전송: $selectedCareers");
    } else {
      print("⚠️ 선택된 경력이 없습니다.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "멘토 기본 정보",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          InputField(
              label: "이름", onChanged: (value) => _updateField('name', value)),
          InputField(
              label: "직업", onChanged: (value) => _updateField('job', value)),
          InputField(
              label: "경력 (예: 5년 이상)",
              onChanged: (value) => _updateField('experience', value)),
          const SizedBox(height: 20),

          /// 📂 이력서 업로드
          ResumeUploadSection(
            onUploadPDF: _uploadPDF,
            onSelectRecruitmentSite: _fetchResumeFromSite,
          ),

          MentorCareerForm(
            onChanged: _updateCareers,
            onSubmit: (mentorData) {
              if (user!.idx != null) {
                _submitSelectedCareers(mentorData, user.idx!);
              }
            }, // ✅ MentorCareerForm에서 콜백 처리
          ),
        ],
      ),
    );
  }
}
