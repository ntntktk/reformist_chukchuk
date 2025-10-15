import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
// import 'package:lms_app/_data/auth/auth_service.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:logger/logger.dart';

class InputIDPW extends StatefulWidget {
  final bool? checkAdvertise;

  const InputIDPW({super.key, this.checkAdvertise});

  @override
  _InputIDPWState createState() => _InputIDPWState();
}

class _InputIDPWState extends State<InputIDPW> {
  // Input controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordCheckController = TextEditingController();

  // State variables
  bool processing = false;
  bool codeVerified = false;
  bool passwordValid = false;
  bool passwordsMatch = false;
  bool emailSent = false;
  bool nextButtonEnabled = false;

  // AuthService instance
  final AuthService _authService = AuthService(apiClient: ApiClient());

  // Regex for email validation
  final RegExp emailRegex = RegExp(
      r'^[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$');

  // Validate password
  void validatePassword(String password) {
    setState(() {
      passwordValid = password.length >= 8 && password.length <= 13;
      _validateNextButton();
    });
  }

  // Check password match
  void checkPasswordMatch(String passwordCheck) {
    setState(() {
      passwordsMatch =
          passwordCheck == _passwordController.text && passwordValid;
      _validateNextButton();
    });
  }

  // Enable or disable the next button
  void _validateNextButton() {
    setState(() {
      nextButtonEnabled = _nameController.text.isNotEmpty &&
          _emailController.text.isNotEmpty &&
          passwordsMatch &&
          codeVerified;
    });
  }

  // Send verification email
  Future<void> postTempEmail() async {
    final email = _emailController.text.trim();

    if (!emailRegex.hasMatch(email)) {
      _showAlert("오류", "유효한 이메일 주소를 입력하세요.");
      return;
    }

    try {
      final response = await _authService.postCelperTempEmail({'email': email});
      // join({'email': email});
      if (response?.statusCode == 200) {
        setState(() {
          emailSent = true;
        });
        _showAlert("성공", "인증 번호가 이메일로 전송되었습니다.");
      } else {
        _showAlert("오류", "이메일 전송 실패. 다시 시도하세요.");
      }
    } catch (e) {
      _showAlert("오류", "네트워크 오류가 발생했습니다.");
    }
  }

  // Verify the code
  Future<void> checkAuthCode() async {
    final code = _codeController.text.trim();

    if (code.isEmpty) {
      _showAlert("오류", "인증 코드를 입력하세요.");
      return;
    }
    final codeDto = {
      'email': _emailController.text.trim(),
      'emailCode': code,
      // int.parse(code),
    };
    // Logger().i(codeDto);
    try {
      final response = await _authService.checkEmailAuthCode(codeDto);
      Logger().i(response);
      if (response?.statusCode == 200) {
        setState(() {
          codeVerified = true;
        });
        _showAlert("성공", "인증이 완료되었습니다.");
      } else {
        _showAlert("오류", "인증 코드가 올바르지 않습니다.");
      }
    } catch (e) {
      _showAlert("오류", "네트워크 오류가 발생했습니다.");
    }
  }

  // Navigate to the next page
  void saveAndNextPage() {
    if (processing) return;

    setState(() => processing = true);

    context.go(
      '/input-profile?name=${_nameController.text}&email=${_emailController.text}&password=${_passwordController.text}&checkAdvertise=${widget.checkAdvertise}',
    );

    // Navigator.of(context).pushNamed('/InputProfile', arguments: {
    //   "name": _nameController.text,
    //   "email": _emailController.text,
    //   "password": _passwordController.text,
    //   "checkAdvertise": widget.checkAdvertise,
    // });

    setState(() => processing = false);
  }

  // Show alert dialog
  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            child: const Text("확인"),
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 54),
                const Center(
                  child: Text(
                    "기본정보입력",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    "가입 후 마이페이지에서 수정 가능합니다.",
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 76),

                // Name field
                const Text("이름 (필수)", style: TextStyle(fontSize: 12)),
                const SizedBox(height: 9),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: "본명을 입력해 주세요",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 35),

                // Email field
                const Text("이메일 (필수)", style: TextStyle(fontSize: 12)),
                const SizedBox(height: 8),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    hintText: "예) example@gmail.com",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: emailSent ? null : postTempEmail,
                  child: const Text("인증 이메일 보내기"),
                ),
                const SizedBox(height: 20),

                // Code verification field
                if (emailSent)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("인증 코드", style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _codeController,
                        decoration: const InputDecoration(
                          hintText: "인증 코드를 입력하세요",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: codeVerified ? null : checkAuthCode,
                        child: const Text("인증하기"),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),

                // Password fields
                const Text("비밀번호", style: TextStyle(fontSize: 12)),
                const SizedBox(height: 8),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "비밀번호를 입력하세요",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: validatePassword,
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _passwordCheckController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "비밀번호 확인",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: checkPasswordMatch,
                ),
                if (!passwordsMatch)
                  const Text(
                    "비밀번호가 일치하지 않습니다.",
                    style: TextStyle(fontSize: 12, color: Colors.red),
                  ),
                const SizedBox(height: 100),

                // Next button
                ElevatedButton(
                  onPressed: nextButtonEnabled ? saveAndNextPage : null,
                  child: const Text("다음 단계로 이동"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class InputIDPW extends StatefulWidget {
//   final bool? checkAdvertise;
//   const InputIDPW({super.key, this.checkAdvertise});

//   @override
//   _InputIDPWState createState() => _InputIDPWState();
// }

// class _InputIDPWState extends State<InputIDPW> {
//   // 입력 필드 컨트롤러
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _codeController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _passwordCheckController = TextEditingController();

//   // 상태 변수
//   bool processing = false;
//   bool codeCheck = false;
//   bool passwordErrorLog = false;
//   bool passwordCheckComplete = false;
//   bool sendBoxStyle = true;
//   bool authBoxStyle = false;
//   bool activeNextButton = false;

//   final RegExp emailRegex = RegExp(
//       r'^[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$');

//   // 이메일 인증 요청
//   Future<void> postTempEmail() async {
//     String email = _emailController.text.trim();

//     if (email.isEmpty) {
//       _showAlert("오류", "이메일을 입력해주세요.");
//       return;
//     }

//     if (!emailRegex.hasMatch(email)) {
//       _showAlert("오류", "잘못된 이메일 형식입니다.");
//       return;
//     }

//     setState(() {
//       sendBoxStyle = false;
//       authBoxStyle = true;
//     });

//     await Future.delayed(Duration(seconds: 1)); // 네트워크 요청 대기 시뮬레이션

//     _showAlert("성공", "인증 번호가 메일로 전송되었습니다.");
//   }

//   // 인증 코드 확인
//   Future<void> checkAuthCode() async {
//     String code = _codeController.text.trim();

//     if (code.isEmpty) {
//       _showAlert("오류", "인증 번호를 입력해주세요.");
//       return;
//     }

//     setState(() {
//       codeCheck = true;
//       authBoxStyle = false;
//     });

//     _showAlert("성공", "인증이 완료되었습니다.");
//   }

//   // 비밀번호 유효성 검사
//   void validatePassword(String password) {
//     if (password.length < 8 || password.length > 13) {
//       setState(() {
//         passwordErrorLog = true;
//         activeNextButton = false;
//       });
//     } else {
//       setState(() {
//         passwordErrorLog = false;
//         activeNextButton = true;
//       });
//     }
//   }

//   // 비밀번호 확인
//   void checkPasswordMatch(String passwordCheck) {
//     if (passwordCheck == _passwordController.text) {
//       setState(() {
//         passwordCheckComplete = true;
//         activeNextButton = true;
//       });
//     } else {
//       setState(() {
//         passwordCheckComplete = false;
//         activeNextButton = false;
//       });
//     }
//   }

//   // 다음 단계로 이동
//   void saveAndNextPage() {
//     if (processing) return;

//     setState(() {
//       processing = true;
//     });

//     // 다음 단계로 이동
//     Navigator.of(context).pushNamed('/InputProfile', arguments: {
//       "name": _nameController.text,
//       "email": _emailController.text,
//       "password": _passwordController.text,
//     });

//     setState(() {
//       processing = false;
//     });
//   }

//   // 알림창 표시
//   void _showAlert(String title, String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             child: Text("확인"),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // 뒤로가기 버튼
//             Positioned(
//               top: 11,
//               left: 3,
//               child: IconButton(
//                 icon: Icon(Icons.arrow_back, color: Colors.black),
//                 onPressed: () => Navigator.pop(context),
//               ),
//             ),
//             // 닫기 버튼
//             Positioned(
//               top: 11,
//               right: 3,
//               child: IconButton(
//                 icon: Icon(Icons.close, color: Colors.black),
//                 onPressed: () => Navigator.pop(context),
//               ),
//             ),
//             // 메인 콘텐츠
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 32.0),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 54),
//                     Center(
//                       child: Text(
//                         "기본정보입력",
//                         style: TextStyle(
//                             fontSize: 24, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     SizedBox(height: 8),
//                     Center(
//                       child: Text(
//                         "가입 후 마이페이지에서 수정이 가능합니다.",
//                         style: TextStyle(fontSize: 12, color: Colors.black54),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                     SizedBox(height: 76),

//                     // 이름 입력 필드
//                     Text("이름 (필수)", style: TextStyle(fontSize: 12)),
//                     SizedBox(height: 9),
//                     TextField(
//                       controller: _nameController,
//                       decoration: InputDecoration(
//                         hintText: "본명을 입력해 주세요",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                     SizedBox(height: 35),

//                     // 이메일 입력 필드
//                     Text("이메일/문자 인증 (필수)", style: TextStyle(fontSize: 12)),
//                     SizedBox(height: 8),
//                     TextField(
//                       controller: _emailController,
//                       decoration: InputDecoration(
//                         hintText: "예) celping@gmail.com",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                     SizedBox(height: 8),

//                     // 이메일 인증 버튼
//                     ElevatedButton(
//                       onPressed: postTempEmail,
//                       child: Text("인증 이메일/문자 보내기"),
//                     ),
//                     SizedBox(height: 20),

//                     // 인증 번호 입력 필드
//                     Text("인증번호입력", style: TextStyle(fontSize: 12)),
//                     SizedBox(height: 8),
//                     TextField(
//                       controller: _codeController,
//                       decoration: InputDecoration(
//                         hintText: "인증번호 입력",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                     SizedBox(height: 8),

//                     // 인증하기 버튼
//                     ElevatedButton(
//                       onPressed: checkAuthCode,
//                       child: Text("인증하기"),
//                     ),
//                     SizedBox(height: 42),

//                     // 비밀번호 입력 필드
//                     Text("비밀번호 입력", style: TextStyle(fontSize: 12)),
//                     SizedBox(height: 8),
//                     TextField(
//                       controller: _passwordController,
//                       decoration: InputDecoration(
//                         hintText: "비밀번호를 입력하세요",
//                         border: OutlineInputBorder(),
//                       ),
//                       obscureText: true,
//                       onChanged: validatePassword,
//                     ),
//                     SizedBox(height: 8),

//                     // 비밀번호 확인 필드
//                     TextField(
//                       controller: _passwordCheckController,
//                       decoration: InputDecoration(
//                         hintText: "비밀번호 확인",
//                         border: OutlineInputBorder(),
//                       ),
//                       obscureText: true,
//                       onChanged: checkPasswordMatch,
//                     ),
//                     SizedBox(height: 100),

//                     // 다음 단계 버튼
//                     ElevatedButton(
//                       onPressed: activeNextButton ? saveAndNextPage : null,
//                       child: Text("다음단계로 이동"),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
