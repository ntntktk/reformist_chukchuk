import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/_chukchuk/supabase/model/user.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';

class MentorProfileHeaderEditScreen extends ConsumerStatefulWidget {
  final Mentor? mentor;
  final Member? user;

  const MentorProfileHeaderEditScreen({
    super.key,
    required this.mentor,
    required this.user,
  });

  @override
  _MentorProfileHeaderEditScreenState createState() =>
      _MentorProfileHeaderEditScreenState();
}

class _MentorProfileHeaderEditScreenState
    extends ConsumerState<MentorProfileHeaderEditScreen> {
  late TextEditingController _nicknameController;
  int _charCount = 0;
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController(
      text: widget.mentor?.name ?? widget.user?.name ?? "",
    );
    _nicknameController.addListener(() {
      setState(() {
        _charCount = _nicknameController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  /// **📌 프로필 이미지 변경 (갤러리에서 선택)**
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  /// **📌 프로필 업데이트 (멘토 or 유저)**
  Future<void> _saveProfile() async {
    if (_isSaving) return;
    setState(() {
      _isSaving = true;
    });

    final userIdx = widget.user?.idx ?? 0;
    final mentorController = ref.read(mentorControllerProvider.notifier);
    final userController = ref.read(authControllerProvider.notifier);

    try {
      if (widget.mentor != null) {
        // ✅ 멘토 닉네임 업데이트
        if (_nicknameController.text.isNotEmpty &&
            _nicknameController.text != widget.mentor?.name) {
          await mentorController.updateNickname(
              userIdx, _nicknameController.text);
        }
      } else {
        // ✅ 멘티(fullName) 업데이트
        if (_nicknameController.text.isNotEmpty &&
            _nicknameController.text != widget.user?.name) {
          await userController.updateFullName(
              userIdx, _nicknameController.text);
        }
      }

      // ✅ 프로필 이미지 업로드
      if (_profileImage != null) {
        await _uploadProfileImage(userIdx, mentorController, userController);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("프로필이 업데이트되었습니다!")),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("프로필 업데이트 실패: $e")),
      );
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  /// **📌 프로필 이미지 업로드 (멘토/유저 구분)**
  Future<void> _uploadProfileImage(int userIdx,
      MentorController mentorController, AuthController userController) async {
    try {
      final success = widget.mentor != null
          ? await mentorController.updateMentorProfile(userIdx, {
              "profile_image": _profileImage?.path,
            })
          : await userController.updateUserProfile(
              userIdx: userIdx, avatarUrl: _profileImage?.path);

      if (!success) {
        throw Exception("프로필 이미지 업데이트 실패");
      }
    } catch (e) {
      throw Exception("❌ 프로필 이미지 업로드 실패: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: MentorProfileEditBody(
        profileImage: _profileImage,
        onImagePick: _pickImage,
        nicknameController: _nicknameController,
        charCount: _charCount,
      ),
      bottomNavigationBar: _buildSaveButton(),
    );
  }

  /// **📌 저장하기 버튼**
  Widget _buildSaveButton() {
    return Container(
      height: 60,
      color: Colors.grey[600],
      child: Center(
        child: _isSaving
            ? const CircularProgressIndicator(color: Colors.white)
            : TextButton(
                onPressed: _saveProfile,
                child: const Text(
                  "저장하기",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
      ),
    );
  }
}

/// **📌 프로필 편집 본문**
class MentorProfileEditBody extends StatelessWidget {
  final File? profileImage;
  final VoidCallback onImagePick;
  final TextEditingController nicknameController;
  final int charCount;
  final int maxChar = 30;

  const MentorProfileEditBody({
    super.key,
    required this.profileImage,
    required this.onImagePick,
    required this.nicknameController,
    required this.charCount,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MentorProfileHeader(
              profileImage: profileImage, onImagePick: onImagePick),
          const SizedBox(height: 24),
          MentorNicknameSection(
            nicknameController: nicknameController,
            charCount: charCount,
            maxChar: maxChar,
          ),
        ],
      ),
    );
  }
}

/// **📌 프로필 이미지 (변경 가능)**
class MentorProfileHeader extends StatelessWidget {
  final File? profileImage;
  final VoidCallback onImagePick;

  const MentorProfileHeader({
    super.key,
    this.profileImage,
    required this.onImagePick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.grey[400],
              backgroundImage:
                  profileImage != null ? FileImage(profileImage!) : null,
              child: profileImage == null
                  ? const Icon(Icons.person, size: 48, color: Colors.white)
                  : null,
            ),
            GestureDetector(
              onTap: onImagePick,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.camera_alt, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// **📌 닉네임(이름) 수정 UI**
class MentorNicknameSection extends StatelessWidget {
  final TextEditingController nicknameController;
  final int charCount;
  final int maxChar;

  const MentorNicknameSection({
    super.key,
    required this.nicknameController,
    required this.charCount,
    required this.maxChar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "닉네임 / 이름",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextField(
                controller: nicknameController,
                maxLength: maxChar,
                decoration: InputDecoration(
                  hintText: "닉네임 또는 이름 입력",
                  counterText: "",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text("$charCount/$maxChar",
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}
