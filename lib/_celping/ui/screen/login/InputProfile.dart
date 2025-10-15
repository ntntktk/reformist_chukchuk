import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:lms_app/_data/_review/celping/celping.dart';
// import 'package:your_project_name/services/auth_service.dart'; // Import AuthService

class InputProfile extends StatefulWidget {
  // final AuthService authService;
  final String name;
  final String email;
  final String password;
  final bool checkAdvertise;

  const InputProfile({
    super.key,
    // required this.authService,
    required this.name,
    required this.email,
    required this.password,
    required this.checkAdvertise,
  });

  @override
  _InputProfileState createState() => _InputProfileState();
}

class _InputProfileState extends State<InputProfile> {
  bool processing = false; // 로딩 상태 관리
  int selectedImageIndex = 0; // 선택된 기본 이미지 인덱스
  String nickName = ''; // 닉네임 입력 상태
  bool nickNameErrorLog = false; // 닉네임 오류 상태
  bool activeNextButton = false; // 다음 버튼 활성화 상태
  XFile? customImage; // 사용자 업로드 이미지

  final List<String> defaultImageList = [
    'assets/images/common/character-mymmy.png',
    'assets/images/common/character-cowboy.png',
    'assets/images/common/character-halequin.png',
    'assets/images/common/character-cat.png',
    'assets/images/common/character-wizard.png',
    'assets/images/common/character-redhood.png',
  ];

  late AuthService authService;

  @override
  void initState() {
    super.initState();
    authService = AuthService(apiClient: ApiClient());
  }

  void validateNickName(String value) {
    setState(() {
      nickName = value;
      if (nickName.isEmpty ||
          nickName.length < 4 ||
          nickName.length > 14 ||
          RegExp(r'[^ㄱ-ㅎ|가-힣|a-z|A-Z|0-9|\-|_]').hasMatch(nickName)) {
        nickNameErrorLog = true;
        activeNextButton = false;
      } else {
        nickNameErrorLog = false;
        activeNextButton = true;
      }
    });
  }

  void selectDefaultImage(int index) {
    setState(() {
      selectedImageIndex = index;
      customImage = null;
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        customImage = pickedFile;
        selectedImageIndex = -1;
      });
    }
  }

  Future<void> completeJoin() async {
    if (processing) return;

    if (nickName.isEmpty) {
      _showAlert("Error", "닉네임을 입력해주세요");
      return;
    }

    setState(() {
      processing = true;
    });

    try {
      if (widget.checkAdvertise) {
        // Update Celper Profile for Social Login
        await updateCelperProfile();
      } else {
        // Regular Join Flow
        await joinCelperProfile();
      }
    } catch (e) {
      _showAlert("Error", "An error occurred: ${e.toString()}");
    } finally {
      setState(() {
        processing = false;
      });
    }
  }

  Future<void> updateCelperProfile() async {
    try {
      final putDto = {
        'email': widget.email,
        'name': widget.name,
        'profileName': nickName,
      };
      Logger().i(putDto);

      final putResponse = await authService.putCelperInfoByIdx(
          1, putDto); // Replace 1 with actual user ID
      if (putResponse != null && putResponse.statusCode == 200) {
        if (customImage != null) {
          final uploadResponse = await authService.postCelperFiles(1, {
            'file': customImage!.path,
          });
          if (uploadResponse == null || uploadResponse.statusCode != 200) {
            throw Exception("Image upload failed");
          }
        }
        context.go('/select-activity');
      } else {
        throw Exception("Failed to update profile");
      }
    } catch (e) {
      throw Exception("Error updating profile: ${e.toString()}");
    }
  }

  Future<void> joinCelperProfile() async {
    setState(() {
      processing = true;
    });

    try {
      final joinDto = {
        'email': widget.email,
        'password': widget.password,
        'name': widget.name,
        'profileName': nickName,
        'advertise': widget.checkAdvertise,
      };

      Logger().i(joinDto);

      // Join API call
      final joinResponse = await authService.join(joinDto);
      Logger().i(joinResponse);
      return;

      if (joinResponse != null && joinResponse.statusCode == 201) {
        // Login API call
        final loginResponse =
            await authService.login(widget.email, widget.password);

        if (loginResponse != null && loginResponse.statusCode == 200) {
          // Extract user ID from login response
          final userId = 1; // Replace this with actual user ID parsing logic

          // Fetch user data
          final userResponse = await authService.getCelperByIdx(userId);

          if (userResponse != null && userResponse.statusCode == 200) {
            // Save user data locally
            final userData = userResponse.data;
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(
                'accessToken', loginResponse.data['accessToken']);
            await prefs.setString(
                'refreshToken', loginResponse.data['refreshToken']);
            await prefs.setString('userInfo', jsonEncode(userData));

            // Upload profile image if custom image is selected
            if (customImage != null) {
              final uploadResponse = await authService.postCelperFiles(
                userId,
                {'file': customImage!.path},
              );

              if (uploadResponse == null || uploadResponse.statusCode != 200) {
                throw Exception("Image upload failed");
              }
            }

            // Navigate to the next screen
            context.go('/select-activity');
          } else {
            throw Exception("Failed to fetch user data");
          }
        } else {
          throw Exception("Login failed");
        }
      } else if (joinResponse?.statusCode == 400 &&
          joinResponse?.data['message'] == 'Duplicated exception') {
        _showAlert('Error', '이미 다른 셀퍼가 해당 닉네임을 사용하고 있습니다.');
      } else {
        throw Exception("Join failed");
      }
    } catch (e) {
      _showAlert('Error', 'An error occurred: ${e.toString()}');
    } finally {
      setState(() {
        processing = false;
      });
    }
  }

  // Future<void> joinCelperProfile() async {
  //   try {
  //     final joinDto = {
  //       'email': widget.email,
  //       'password': widget.password,
  //       'name': widget.name,
  //       'profileName': nickName,
  //       'advertise': widget.checkAdvertise,
  //     };

  //     final joinResponse = await authService.join(joinDto);
  //     if (joinResponse != null && joinResponse.statusCode == 201) {
  //       final loginResponse =
  //           await authService.login(widget.email, widget.password);

  //       if (loginResponse != null && loginResponse.statusCode == 200) {
  //         // Parse user ID from login response
  //         final userId = 1; // Replace with actual user ID from loginResponse
  //         final userResponse = await authService.getCelperByIdx(userId);

  //         if (userResponse != null && userResponse.statusCode == 200) {
  //           if (customImage != null) {
  //             final uploadResponse = await authService.postCelperFiles(userId, {
  //               'file': customImage!.path,
  //             });
  //             if (uploadResponse == null || uploadResponse.statusCode != 200) {
  //               throw Exception("Image upload failed");
  //             }
  //           }
  //           context.go('/select-activity');
  //         } else {
  //           throw Exception("Failed to fetch user data");
  //         }
  //       } else {
  //         throw Exception("Login failed");
  //       }
  //     } else {
  //       throw Exception("Join failed");
  //     }
  //   } catch (e) {
  //     throw Exception("Error during join: ${e.toString()}");
  //   }
  // }

  // Future<void> completeJoin() async {
  //   if (processing || nickName.isEmpty) return;

  //   setState(() {
  //     processing = true;
  //   });

  //   try {
  //     // Join the user
  //     final joinResponse = await authService.join({
  //       'email': widget.email,
  //       'password': widget.password,
  //       'name': widget.name,
  //       'profileName': nickName,
  //       'advertise': widget.checkAdvertise,
  //     });

  //     if (joinResponse != null && joinResponse.statusCode == 201) {
  //       // Login the user
  //       final loginResponse =
  //           await authService.login(widget.email, widget.password);

  //       if (loginResponse != null && loginResponse.statusCode == 200) {
  //         Logger().i("Login successful");
  //         Logger().i(loginResponse.data);
  //         return;
  //         // Get user details
  //         final userId = 1;
  //         // /* Parse user ID from login response */;
  //         final userResponse = await authService.getCelperByIdx(userId);

  //         if (userResponse != null && userResponse.statusCode == 200) {
  //           // Upload profile image if custom image selected
  //           if (customImage != null) {
  //             final uploadResponse = await authService.postCelperFiles(userId, {
  //               'file': customImage!.path,
  //             });
  //             if (uploadResponse == null || uploadResponse.statusCode != 200) {
  //               throw Exception("Image upload failed");
  //             }
  //           }

  //           // Navigate to next page
  //           context.go('/select-activity');
  //         } else {
  //           throw Exception("Failed to fetch user data");
  //         }
  //       } else {
  //         throw Exception("Login failed");
  //       }
  //     } else {
  //       throw Exception("Join failed");
  //     }
  //   } catch (e) {
  //     _showAlert("Error", "An error occurred: ${e.toString()}");
  //   } finally {
  //     setState(() {
  //       processing = false;
  //     });
  //   }
  // }

  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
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
            // 뒤로가기 버튼
            Positioned(
              top: 11,
              left: 8,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => context.pop(),
              ),
            ),
            // 닫기 버튼
            Positioned(
              top: 11,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 54),
                    const Text(
                      "프로필 설정",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "가입 후 마이페이지에서 수정이 가능합니다.",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    GestureDetector(
                      onTap: pickImage,
                      child: CircleAvatar(
                        radius: 47,
                        backgroundImage: customImage != null
                            ? FileImage(File(customImage!.path))
                            : AssetImage(defaultImageList[selectedImageIndex])
                                as ImageProvider,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: pickImage,
                      child: const Text(
                        "프로필 사진 변경",
                        style: TextStyle(fontSize: 12, color: Colors.blue),
                      ),
                    ),
                    const Divider(color: Colors.grey, thickness: 1, height: 36),
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: defaultImageList.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => selectDefaultImage(index),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: CircleAvatar(
                                radius: 34,
                                backgroundImage:
                                    AssetImage(defaultImageList[index]),
                                backgroundColor: selectedImageIndex == index
                                    ? Colors.blueAccent
                                    : Colors.transparent,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 59),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "닉네임 입력 (필수)",
                        style: TextStyle(fontSize: 12, color: Colors.black),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "4~13자 이내의 한글, 영문 대소문자, 숫자, 특수기호(-, _) 가능",
                      style: TextStyle(fontSize: 10, color: Colors.blue),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      onChanged: validateNickName,
                      decoration: InputDecoration(
                        hintText: "예) celping_admin",
                        border: const OutlineInputBorder(),
                        errorText:
                            nickNameErrorLog ? "사용하실 수 없는 닉네임입니다." : null,
                      ),
                    ),
                    const SizedBox(height: 150),
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: 57,
              left: 32,
              right: 32,
              child: ElevatedButton(
                onPressed: activeNextButton ? completeJoin : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: activeNextButton ? Colors.blue : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "회원가입 완료",
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class InputProfile extends StatefulWidget {
//   final String name;
//   final String email;
//   final String password;
//   final bool checkAdvertise;

//   const InputProfile(
//       {super.key,
//       required this.name,
//       required this.email,
//       required this.password,
//       required this.checkAdvertise});

//   @override
//   _InputProfileState createState() => _InputProfileState();
// }

// class _InputProfileState extends State<InputProfile> {
//   bool processing = false; // 로딩 상태 관리
//   int selectedImageIndex = 0; // 선택된 기본 이미지 인덱스
//   String nickName = ''; // 닉네임 입력 상태
//   bool nickNameErrorLog = false; // 닉네임 오류 상태
//   bool activeNextButton = false; // 다음 버튼 활성화 상태
//   XFile? customImage; // 사용자 업로드 이미지

//   final List<String> defaultImageList = [
//     'assets/images/common/character-mymmy.png',
//     'assets/images/common/character-cowboy.png',
//     'assets/images/common/character-halequin.png',
//     'assets/images/common/character-cat.png',
//     'assets/images/common/character-wizard.png',
//     'assets/images/common/character-redhood.png',
//   ];

//   // 닉네임 검증
//   void validateNickName(String value) {
//     setState(() {
//       nickName = value;
//       if (nickName.isEmpty ||
//           nickName.length < 4 ||
//           nickName.length > 14 ||
//           RegExp(r'[^ㄱ-ㅎ|가-힣|a-z|A-Z|0-9|\-|_]').hasMatch(nickName)) {
//         nickNameErrorLog = true;
//         activeNextButton = false;
//       } else {
//         nickNameErrorLog = false;
//         activeNextButton = true;
//       }
//     });
//   }

//   // 기본 이미지 선택
//   void selectDefaultImage(int index) {
//     setState(() {
//       selectedImageIndex = index;
//       customImage = null;
//     });
//   }

//   // 사용자 이미지 업로드
//   Future<void> pickImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);

//     if (pickedFile != null) {
//       setState(() {
//         customImage = pickedFile;
//         selectedImageIndex = -1; // 기본 이미지는 선택 해제
//       });
//     }
//   }

//   // 회원가입 완료
//   void completeJoin() {
//     if (processing || nickName.isEmpty) {
//       return;
//     }

//     setState(() {
//       processing = true;
//     });

//     // 네트워크 요청 시뮬레이션
//     Future.delayed(Duration(seconds: 2), () {
//       setState(() {
//         processing = false;
//       });
//       context.go('/select-activity');
//       // context.go('/SelectActivity');
//       // Navigator.of(context)
//       //     .pushReplacementNamed('/SelectActivity'); // 다음 화면으로 이동
//     });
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
//               left: 8,
//               child: IconButton(
//                 icon: Icon(Icons.arrow_back, color: Colors.black),
//                 onPressed: () => context.pop(),
//                 // Navigator.pop(context),
//               ),
//             ),
//             // 닫기 버튼
//             Positioned(
//               top: 11,
//               right: 8,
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
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SizedBox(height: 54),
//                     Text(
//                       "프로필 설정",
//                       style:
//                           TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       "가입 후 마이페이지에서 수정이 가능합니다.",
//                       style: TextStyle(fontSize: 12, color: Colors.black54),
//                       textAlign: TextAlign.center,
//                     ),
//                     SizedBox(height: 40),

//                     // 프로필 이미지
//                     GestureDetector(
//                       onTap: pickImage,
//                       child: CircleAvatar(
//                         radius: 47,
//                         backgroundImage: customImage != null
//                             ? FileImage(File(customImage!.path))
//                             : AssetImage(defaultImageList[selectedImageIndex])
//                                 as ImageProvider,
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     TextButton(
//                       onPressed: pickImage,
//                       child: Text(
//                         "프로필 사진 변경",
//                         style: TextStyle(fontSize: 12, color: Colors.blue),
//                       ),
//                     ),
//                     Divider(color: Colors.grey, thickness: 1, height: 36),

//                     // 기본 이미지 선택
//                     SizedBox(
//                       height: 80,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: defaultImageList.length,
//                         itemBuilder: (context, index) {
//                           return GestureDetector(
//                             onTap: () => selectDefaultImage(index),
//                             child: Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 8.0),
//                               child: CircleAvatar(
//                                 radius: 34,
//                                 backgroundImage:
//                                     AssetImage(defaultImageList[index]),
//                                 backgroundColor: selectedImageIndex == index
//                                     ? Colors.blueAccent
//                                     : Colors.transparent,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),

//                     // 닉네임 입력
//                     SizedBox(height: 59),
//                     Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         "닉네임 입력 (필수)",
//                         style: TextStyle(fontSize: 12, color: Colors.black),
//                       ),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       "4~13자 이내의 한글, 영문 대소문자, 숫자, 특수기호(-, _) 가능",
//                       style: TextStyle(fontSize: 10, color: Colors.blue),
//                     ),
//                     SizedBox(height: 8),
//                     TextField(
//                       onChanged: validateNickName,
//                       decoration: InputDecoration(
//                         hintText: "예) celping_admin",
//                         border: OutlineInputBorder(),
//                         errorText:
//                             nickNameErrorLog ? "사용하실 수 없는 닉네임입니다." : null,
//                       ),
//                     ),
//                     SizedBox(height: 150),
//                   ],
//                 ),
//               ),
//             ),

//             // 회원가입 완료 버튼
//             Positioned(
//               bottom: 57,
//               left: 32,
//               right: 32,
//               child: ElevatedButton(
//                 onPressed: activeNextButton ? completeJoin : null,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: activeNextButton ? Colors.blue : Colors.grey,
//                   // primary: activeNextButton ? Colors.blue : Colors.grey,
//                   padding: EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   "회원가입 완료",
//                   style: TextStyle(fontSize: 14, color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
