import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';

class FindPassword extends StatefulWidget {
  const FindPassword({super.key});

  @override
  _FindPasswordState createState() => _FindPasswordState();
}

class _FindPasswordState extends State<FindPassword> {
  final _nameController = TextEditingController(); // 이름 입력 필드 컨트롤러
  final _emailController = TextEditingController(); // 이메일 입력 필드 컨트롤러
  final _emailRegex = RegExp(
      r'^[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$');
  final AuthService authService = AuthService(apiClient: ApiClient());

  // 임시 비밀번호 요청 처리
  Future<void> saveAndNextPage() async {
    String name = _nameController.text.trim();
    String email = _emailController.text.trim();

    if (name.isEmpty || email.isEmpty) {
      _showAlert('오류', '이름과 이메일을 모두 입력해주세요.');
      return;
    }

    if (!_emailRegex.hasMatch(email)) {
      _showAlert('오류', '잘못된 이메일 형식입니다.');
      return;
    }

    // API 요청 시뮬레이션
    bool success = await authService.sendTempPassword(name, email: email);
    // _sendTempPassword(name, email);
    if (success) {
      _showAlert('성공', '임시비밀번호가 이메일로 전송되었습니다.');
      context.pop();
      // Navigator.pop(context); // 이전 화면으로 이동
    } else {
      _showAlert('오류', '이름 또는 이메일을 확인해주세요.');
    }
  }

  // 임시 비밀번호 요청 API 호출 (시뮬레이션)
  Future<bool> _sendTempPassword(String name, String email) async {
    await Future.delayed(Duration(seconds: 1)); // 네트워크 요청 대기 시뮬레이션
    return true; // 성공 응답 가정
  }

  // 알림창 표시
  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            child: Text('확인'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 닫기 버튼
            Positioned(
              top: 11,
              right: 3,
              child: IconButton(
                icon: Icon(Icons.close, color: Colors.black),
                onPressed: () => context.pop(),
                // Navigator.pop(context),
              ),
            ),

            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 54),
                    Center(
                      child: Text(
                        '비밀번호찾기',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 8),
                    Center(
                      child: Text(
                        '가입시 입력하신 아래정보를 입력하세요',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 76),

                    // 이름 입력 필드
                    Text(
                      '이름 (필수)',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                    SizedBox(height: 9),
                    TextField(
                      controller: _nameController,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: '본명을 입력해 주세요',
                        border: OutlineInputBorder(),
                      ),
                      onEditingComplete: () => FocusScope.of(context).unfocus(),
                    ),
                    // TextField(
                    //   controller: _nameController,
                    //   decoration: InputDecoration(
                    //     hintText: '본명을 입력해 주세요',
                    //     border: OutlineInputBorder(),
                    //   ),
                    // ),
                    SizedBox(height: 35),

                    // 이메일 입력 필드
                    Text(
                      '이메일 주소 인증 (필수)',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '가입시 등록하신 이메일로 임시비밀번호를 발송합니다.',
                      style: TextStyle(fontSize: 10, color: Colors.blueAccent),
                    ),
                    SizedBox(height: 8),

                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: '예) celping@gmail.com',
                        border: OutlineInputBorder(),
                      ),
                      onEditingComplete: () => FocusScope.of(context).unfocus(),
                    ),

                    // TextField(
                    //   controller: _emailController,
                    //   decoration: InputDecoration(
                    //     hintText: '예) celping@gmail.com',
                    //     border: OutlineInputBorder(),
                    //   ),
                    // ),
                    SizedBox(height: 8),

                    // 임시 비밀번호 받기 버튼
                    ElevatedButton(
                      onPressed: saveAndNextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        // primary: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '임시비밀번호 받기',
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
