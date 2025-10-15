import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_chukchuk/page/login/OnboardingPageView.dart';
import 'package:lms_app/utils/next_screen.dart';

class ProfileImageUploadScreen extends StatefulWidget {
  final String nickname; // 이전 단계에서 받아온 닉네임

  const ProfileImageUploadScreen({super.key, required this.nickname});

  @override
  State<ProfileImageUploadScreen> createState() =>
      _ProfileImageUploadScreenState();
}

class _ProfileImageUploadScreenState extends State<ProfileImageUploadScreen> {
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);

    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
          side: BorderSide(
            color: Color(0xFFD0D3D9),
            width: 0.5,
          ),
        ),
        // title: const Text("이메일 로그인", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      backgroundColor: Colors.white,
      body: _buildBody(),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "${widget.nickname} 님,\n프로필 사진을 등록해주세요",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 48),
          GestureDetector(
            onTap: _pickImage,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  // 60,
                  backgroundColor: const Color(0xFF8D92A3),
                  backgroundImage: _selectedImage != null
                      ? FileImage(_selectedImage!)
                      : null,
                  child: _selectedImage == null
                      ? Image.asset('assets/images/img_upload_profile.png',
                          width: 96, height: 96)
                      // const Icon(Icons.folder, size: 36, color: Colors.white)
                      : null,
                ),
                const SizedBox(height: 12),
                Text(widget.nickname,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            NextScreen.iOS(context, OnboardingPageView());
            // TODO: 업로드된 이미지 저장 처리
            print("프로필 이미지: ${_selectedImage?.path}");
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1D4EF0),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text("계속하기", style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}
