import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/login/ProfileImageUploadScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

class NicknameInputScreen extends StatefulWidget {
  const NicknameInputScreen({super.key});

  @override
  State<NicknameInputScreen> createState() => _NicknameInputScreenState();
}

class _NicknameInputScreenState extends State<NicknameInputScreen> {
  final TextEditingController _nicknameController = TextEditingController();
  static const int _maxLength = 10;

  @override
  void initState() {
    super.initState();
    _nicknameController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nickname = _nicknameController.text;
    final isValid = nickname.isNotEmpty && nickname.length <= _maxLength;

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("이메일 로그인", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      //   elevation: 0,
      //   leading: const BackButton(color: Colors.black),
      // ),
      backgroundColor: Colors.white,
      body: _buildBody(nickname),
      bottomNavigationBar: _buildBottomButton(isValid),
    );
  }

  Widget _buildBody(String nickname) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("환영합니다!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text("어떻게 불러드릴까요?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          TextField(
            controller: _nicknameController,
            decoration: InputDecoration(
              hintText: "닉네임을 입력해주세요",
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF1D4EF0)),
              ),
            ),
            maxLength: _maxLength,
            buildCounter: (_,
                {required int currentLength,
                required int? maxLength,
                required bool isFocused}) {
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "$currentLength/$maxLength자",
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xFF5F5F66)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(bool isValid) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: isValid
              ? () {
                  // TODO: 닉네임 제출 처리
                  print("닉네임: ${_nicknameController.text}");
                  NextScreen.iOS(
                      context,
                      ProfileImageUploadScreen(
                          nickname: _nicknameController.text));
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isValid ? const Color(0xFF1D4EF0) : const Color(0xFFD3D6DA),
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
