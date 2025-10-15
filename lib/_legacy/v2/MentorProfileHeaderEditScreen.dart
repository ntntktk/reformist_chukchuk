// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/user/user_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';

// class MentorProfileHeaderEditScreen extends ConsumerStatefulWidget {
//   final MentorModel? mentor;
//   final UserModel? user;

//   const MentorProfileHeaderEditScreen({
//     super.key,
//     required this.mentor,
//     required this.user,
//   });

//   @override
//   _MentorProfileHeaderEditScreenState createState() =>
//       _MentorProfileHeaderEditScreenState();
// }

// class _MentorProfileHeaderEditScreenState
//     extends ConsumerState<MentorProfileHeaderEditScreen> {
//   late TextEditingController _nicknameController;
//   int _charCount = 0;
//   File? _profileImage;
//   final ImagePicker _picker = ImagePicker();
//   bool _isSaving = false;

//   @override
//   void initState() {
//     super.initState();
//     _nicknameController = TextEditingController(
//       text: widget.mentor?.name ?? widget.user?.fullName ?? "",
//     );
//     _nicknameController.addListener(() {
//       setState(() {
//         _charCount = _nicknameController.text.length;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _nicknameController.dispose();
//     super.dispose();
//   }

//   /// **📌 프로필 이미지 변경 (갤러리에서 선택)**
//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _profileImage = File(pickedFile.path);
//       });
//     }
//   }

//   /// **📌 프로필 업데이트 (멘토 or 유저)**
//   Future<void> _saveProfile() async {
//     if (_isSaving) return;
//     setState(() {
//       _isSaving = true;
//     });

//     final userId = widget.user?.id ?? "";
//     final mentorController = ref.read(mentorControllerProvider.notifier);
//     final userController = ref.read(authControllerProvider.notifier);

//     try {
//       if (widget.mentor != null) {
//         // ✅ 멘토 닉네임 업데이트
//         if (_nicknameController.text.isNotEmpty &&
//             _nicknameController.text != widget.mentor?.name) {
//           await mentorController.updateNickname(
//               userId, _nicknameController.text);
//         }
//       } else {
//         // ✅ 멘티(fullName) 업데이트
//         if (_nicknameController.text.isNotEmpty &&
//             _nicknameController.text != widget.user?.fullName) {
//           await userController.updateFullName(userId, _nicknameController.text);
//         }
//       }

//       // ✅ 프로필 이미지 업로드
//       if (_profileImage != null) {
//         await _uploadProfileImage(userId, mentorController, userController);
//       }

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("프로필이 업데이트되었습니다!")),
//       );
//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("프로필 업데이트 실패: $e")),
//       );
//     } finally {
//       setState(() {
//         _isSaving = false;
//       });
//     }
//   }

//   /// **📌 프로필 이미지 업로드 (멘토/유저 구분)**
//   Future<void> _uploadProfileImage(String userId,
//       MentorController mentorController, AuthController userController) async {
//     try {
//       final success = widget.mentor != null
//           ? await mentorController.updateMentorProfile(userId, {
//               "profile_image": _profileImage?.path,
//             })
//           : await userController.updateUserProfile(
//               userId: userId, avatarUrl: _profileImage?.path);

//       if (!success) {
//         throw Exception("프로필 이미지 업데이트 실패");
//       }
//     } catch (e) {
//       throw Exception("❌ 프로필 이미지 업로드 실패: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       appBar: AppBar(
//         backgroundColor: Colors.grey[300],
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: MentorProfileEditBody(
//         profileImage: _profileImage,
//         onImagePick: _pickImage,
//         nicknameController: _nicknameController,
//         charCount: _charCount,
//       ),
//       bottomNavigationBar: _buildSaveButton(),
//     );
//   }

//   /// **📌 저장하기 버튼**
//   Widget _buildSaveButton() {
//     return Container(
//       height: 60,
//       color: Colors.grey[600],
//       child: Center(
//         child: _isSaving
//             ? const CircularProgressIndicator(color: Colors.white)
//             : TextButton(
//                 onPressed: _saveProfile,
//                 child: const Text(
//                   "저장하기",
//                   style: TextStyle(color: Colors.white, fontSize: 16),
//                 ),
//               ),
//       ),
//     );
//   }
// }

// /// **📌 프로필 편집 본문**
// class MentorProfileEditBody extends StatelessWidget {
//   final File? profileImage;
//   final VoidCallback onImagePick;
//   final TextEditingController nicknameController;
//   final int charCount;
//   final int maxChar = 30;

//   const MentorProfileEditBody({
//     super.key,
//     required this.profileImage,
//     required this.onImagePick,
//     required this.nicknameController,
//     required this.charCount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           MentorProfileHeader(
//               profileImage: profileImage, onImagePick: onImagePick),
//           const SizedBox(height: 24),
//           MentorNicknameSection(
//             nicknameController: nicknameController,
//             charCount: charCount,
//             maxChar: maxChar,
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// **📌 프로필 이미지 (변경 가능)**
// class MentorProfileHeader extends StatelessWidget {
//   final File? profileImage;
//   final VoidCallback onImagePick;

//   const MentorProfileHeader({
//     super.key,
//     this.profileImage,
//     required this.onImagePick,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Stack(
//           alignment: Alignment.bottomRight,
//           children: [
//             CircleAvatar(
//               radius: 48,
//               backgroundColor: Colors.grey[400],
//               backgroundImage:
//                   profileImage != null ? FileImage(profileImage!) : null,
//               child: profileImage == null
//                   ? const Icon(Icons.person, size: 48, color: Colors.white)
//                   : null,
//             ),
//             GestureDetector(
//               onTap: onImagePick,
//               child: Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[700],
//                   shape: BoxShape.circle,
//                 ),
//                 child:
//                     const Icon(Icons.camera_alt, color: Colors.white, size: 18),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }

// /// **📌 닉네임(이름) 수정 UI**
// class MentorNicknameSection extends StatelessWidget {
//   final TextEditingController nicknameController;
//   final int charCount;
//   final int maxChar;

//   const MentorNicknameSection({
//     super.key,
//     required this.nicknameController,
//     required this.charCount,
//     required this.maxChar,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "닉네임 / 이름",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(
//               child: TextField(
//                 controller: nicknameController,
//                 maxLength: maxChar,
//                 decoration: InputDecoration(
//                   hintText: "닉네임 또는 이름 입력",
//                   counterText: "",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Text("$charCount/$maxChar",
//                 style: const TextStyle(fontSize: 14, color: Colors.grey)),
//           ],
//         ),
//       ],
//     );
//   }
// }

// // class MentorProfileHeaderEditScreen extends ConsumerStatefulWidget {
// //   final MentorModel? mentor;
// //   final UserModel? user;

// //   const MentorProfileHeaderEditScreen({
// //     super.key,
// //     required this.mentor,
// //     required this.user,
// //   });

// //   @override
// //   _MentorProfileHeaderEditScreenState createState() =>
// //       _MentorProfileHeaderEditScreenState();
// // }

// // class _MentorProfileHeaderEditScreenState
// //     extends ConsumerState<MentorProfileHeaderEditScreen> {
// //   late TextEditingController _nicknameController;
// //   int _charCount = 0;
// //   File? _profileImage; // 프로필 이미지 파일
// //   final ImagePicker _picker = ImagePicker();
// //   bool _isSaving = false; // 저장 중 여부

// //   @override
// //   void initState() {
// //     super.initState();
// //     _nicknameController =
// //         TextEditingController(text: widget.mentor?.name ?? "");
// //     _nicknameController.addListener(() {
// //       setState(() {
// //         _charCount = _nicknameController.text.length;
// //       });
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _nicknameController.dispose();
// //     super.dispose();
// //   }

// //   /// **📌 프로필 이미지 변경 (갤러리에서 선택)**
// //   Future<void> _pickImage() async {
// //     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
// //     if (pickedFile != null) {
// //       setState(() {
// //         _profileImage = File(pickedFile.path);
// //       });
// //     }
// //   }

// //   /// **📌 저장하기 (닉네임 & 프로필 이미지 업데이트)**
// //   Future<void> _saveProfile() async {
// //     if (_isSaving) return;
// //     setState(() {
// //       _isSaving = true;
// //     });

// //     final mentorController = ref.read(mentorControllerProvider.notifier);
// //     final userId = widget.user?.id ?? "";

// //     try {
// //       // ✅ 닉네임 변경 API 호출
// //       if (_nicknameController.text.isNotEmpty &&
// //           _nicknameController.text != widget.mentor?.name) {
// //         await mentorController.updateNickname(userId, _nicknameController.text);
// //       }

// //       // ✅ 프로필 이미지 업로드 API 호출
// //       if (_profileImage != null) {
// //         await _uploadProfileImage(mentorController, userId);
// //       }

// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("프로필이 업데이트되었습니다!")),
// //       );
// //       Navigator.pop(context); // 수정 완료 후 화면 닫기
// //     } catch (e) {
// //       print("❌ 프로필 업데이트 실패: $e");
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("프로필 업데이트 실패: $e")),
// //       );
// //     } finally {
// //       setState(() {
// //         _isSaving = false;
// //       });
// //     }
// //   }

// //   /// **📌 프로필 이미지 업로드 API**
// //   Future<void> _uploadProfileImage(
// //       MentorController mentorController, String userId) async {
// //     try {
// //       final success = await mentorController.updateMentorProfile(userId, {
// //         "profile_image": _profileImage?.path, // 실제 업로드 API 구현 필요
// //       });

// //       if (!success) {
// //         throw Exception("프로필 이미지 업데이트 실패");
// //       }
// //     } catch (e) {
// //       print("❌ 프로필 이미지 업로드 실패: $e");
// //       throw e;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[200], // 전체 배경색
// //       appBar: AppBar(
// //         backgroundColor: Colors.grey[300],
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //       body: MentorProfileEditBody(
// //         profileImage: _profileImage,
// //         onImagePick: _pickImage,
// //         nicknameController: _nicknameController,
// //         charCount: _charCount,
// //         userId: widget.user?.id ?? "",
// //       ),
// //       bottomNavigationBar: _buildSaveButton(),
// //     );
// //   }

// //   /// **📌 저장하기 버튼 (하단)**
// //   Widget _buildSaveButton() {
// //     return Container(
// //       height: 60,
// //       color: Colors.grey[600],
// //       child: Center(
// //         child: _isSaving
// //             ? const CircularProgressIndicator(color: Colors.white)
// //             : TextButton(
// //                 onPressed: _saveProfile,
// //                 child: const Text(
// //                   "저장하기",
// //                   style: TextStyle(color: Colors.white, fontSize: 16),
// //                 ),
// //               ),
// //       ),
// //     );
// //   }
// // }

// // /// **📌 멘토 프로필 수정 화면 본문**
// // class MentorProfileEditBody extends StatelessWidget {
// //   final File? profileImage;
// //   final VoidCallback onImagePick;
// //   final TextEditingController nicknameController;
// //   final int charCount;
// //   final int maxChar = 30; // 닉네임 최대 글자 수
// //   final String userId;

// //   const MentorProfileEditBody({
// //     super.key,
// //     required this.profileImage,
// //     required this.onImagePick,
// //     required this.nicknameController,
// //     required this.charCount,
// //     required this.userId,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           MentorProfileHeader(
// //               profileImage: profileImage, onImagePick: onImagePick),
// //           const SizedBox(height: 24),
// //           MentorNicknameSection(
// //             nicknameController: nicknameController,
// //             charCount: charCount,
// //             maxChar: maxChar,
// //             userId: userId,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 프로필 이미지 (변경 가능)**
// // class MentorProfileHeader extends StatelessWidget {
// //   final File? profileImage;
// //   final VoidCallback onImagePick;

// //   const MentorProfileHeader({
// //     super.key,
// //     this.profileImage,
// //     required this.onImagePick,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Stack(
// //           alignment: Alignment.bottomRight,
// //           children: [
// //             CircleAvatar(
// //               radius: 48,
// //               backgroundColor: Colors.grey[400],
// //               backgroundImage:
// //                   profileImage != null ? FileImage(profileImage!) : null,
// //               child: profileImage == null
// //                   ? const Icon(Icons.person, size: 48, color: Colors.white)
// //                   : null,
// //             ),
// //             GestureDetector(
// //               onTap: onImagePick,
// //               child: Container(
// //                 padding: const EdgeInsets.all(4),
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[700],
// //                   shape: BoxShape.circle,
// //                 ),
// //                 child:
// //                     const Icon(Icons.camera_alt, color: Colors.white, size: 18),
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 16),
// //       ],
// //     );
// //   }
// // }

// // class MentorNicknameSection extends ConsumerWidget {
// //   final TextEditingController nicknameController;
// //   final int charCount;
// //   final int maxChar;
// //   final String userId;

// //   const MentorNicknameSection({
// //     super.key,
// //     required this.nicknameController,
// //     required this.charCount,
// //     required this.maxChar,
// //     required this.userId,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final mentorController = ref.read(mentorControllerProvider.notifier);

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Text(
// //           "활동 닉네임",
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),

// //         /// 🔹 닉네임 입력 필드 + 글자 수 표시
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Expanded(
// //               child: TextField(
// //                 controller: nicknameController,
// //                 maxLength: maxChar,
// //                 decoration: InputDecoration(
// //                   hintText: "활동 닉네임",
// //                   counterText: "", // 글자 수 숨김
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             Text("$charCount/$maxChar",
// //                 style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //           ],
// //         ),

// //         const SizedBox(height: 8),

// //         /// ✅ **닉네임 저장 버튼 (MentorController 연동)**
// //         ElevatedButton(
// //           onPressed: () async {
// //             bool success = await mentorController.updateNickname(
// //               userId,
// //               nicknameController.text.trim(),
// //             );

// //             if (success) {
// //               ScaffoldMessenger.of(context).showSnackBar(
// //                 const SnackBar(content: Text("닉네임이 성공적으로 변경되었습니다!")),
// //               );
// //             } else {
// //               ScaffoldMessenger.of(context).showSnackBar(
// //                 const SnackBar(content: Text("닉네임 변경에 실패했습니다.")),
// //               );
// //             }
// //           },
// //           style: ElevatedButton.styleFrom(
// //             foregroundColor: Colors.white,
// //             backgroundColor: Colors.blue,
// //           ),
// //           child: const Text("닉네임 저장"),
// //         ),

// //         const SizedBox(height: 8),
// //         const Text(
// //           "활동 닉네임은 변경 이후 30일 동안 변경이 제한됩니다.",
// //           style: TextStyle(fontSize: 12, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }

// /// **📌 활동 닉네임 입력 섹션**
// // class MentorNicknameSection extends StatelessWidget {
// //   final TextEditingController nicknameController;
// //   final int charCount;
// //   final int maxChar;

// //   const MentorNicknameSection({
// //     super.key,
// //     required this.nicknameController,
// //     required this.charCount,
// //     required this.maxChar,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Text(
// //           "활동 닉네임",
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),

// //         /// 🔹 닉네임 입력 필드 + 글자 수 표시
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Expanded(
// //               child: TextField(
// //                 controller: nicknameController,
// //                 maxLength: maxChar,
// //                 decoration: InputDecoration(
// //                   hintText: "활동 닉네임",
// //                   counterText: "", // 글자 수 숨김
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             Text("$charCount/$maxChar",
// //                 style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //           ],
// //         ),

// //         const SizedBox(height: 8),
// //         const Text(
// //           "활동 닉네임은 변경 이후 30일 동안 변경이 제한됩니다.",
// //           style: TextStyle(fontSize: 12, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class MentorProfileHeaderEditScreen extends StatefulWidget {
// //   final MentorModel? mentor;
// //   final UserModel? user;

// //   const MentorProfileHeaderEditScreen({
// //     super.key,
// //     this.mentor,
// //     this.user,
// //   });

// //   @override
// //   _MentorProfileHeaderEditScreenState createState() =>
// //       _MentorProfileHeaderEditScreenState();
// // }

// // class _MentorProfileHeaderEditScreenState
// //     extends State<MentorProfileHeaderEditScreen> {
// //   late TextEditingController _nicknameController;
// //   int _charCount = 0;
// //   File? _profileImage; // 프로필 이미지 파일
// //   final ImagePicker _picker = ImagePicker();

// //   @override
// //   void initState() {
// //     super.initState();
// //     _nicknameController =
// //         TextEditingController(text: widget.mentor?.name ?? "");
// //     _nicknameController.addListener(() {
// //       setState(() {
// //         _charCount = _nicknameController.text.length;
// //       });
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _nicknameController.dispose();
// //     super.dispose();
// //   }

// //   /// **📌 프로필 이미지 변경 (갤러리에서 선택)**
// //   Future<void> _pickImage() async {
// //     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
// //     if (pickedFile != null) {
// //       setState(() {
// //         _profileImage = File(pickedFile.path);
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[200], // 전체 배경색
// //       appBar: AppBar(
// //         backgroundColor: Colors.grey[300],
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //       body: MentorProfileEditBody(
// //         profileImage: _profileImage,
// //         onImagePick: _pickImage,
// //         nicknameController: _nicknameController,
// //         charCount: _charCount,
// //       ),
// //       bottomNavigationBar: _buildSaveButton(),
// //     );
// //   }

// //   /// **📌 저장하기 버튼 (하단)**
// //   Widget _buildSaveButton() {
// //     return Container(
// //       height: 60,
// //       color: Colors.grey[600],
// //       child: Center(
// //         child: TextButton(
// //           onPressed: () {
// //             // ✅ 닉네임 저장 로직 (API 호출 가능)
// //             print("저장된 닉네임: ${_nicknameController.text}");
// //             print("프로필 이미지 변경됨: ${_profileImage?.path}");
// //           },
// //           child: const Text(
// //             "저장하기",
// //             style: TextStyle(color: Colors.white, fontSize: 16),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // /// **📌 멘토 프로필 수정 화면 본문**
// // class MentorProfileEditBody extends StatelessWidget {
// //   final File? profileImage;
// //   final VoidCallback onImagePick;
// //   final TextEditingController nicknameController;
// //   final int charCount;
// //   final int maxChar = 30; // 닉네임 최대 글자 수

// //   const MentorProfileEditBody({
// //     super.key,
// //     required this.profileImage,
// //     required this.onImagePick,
// //     required this.nicknameController,
// //     required this.charCount,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           MentorProfileHeader(
// //               profileImage: profileImage, onImagePick: onImagePick),
// //           const SizedBox(height: 24),
// //           MentorNicknameSection(
// //             nicknameController: nicknameController,
// //             charCount: charCount,
// //             maxChar: maxChar,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 프로필 이미지 (변경 가능)**
// // class MentorProfileHeader extends StatelessWidget {
// //   final File? profileImage;
// //   final VoidCallback onImagePick;

// //   const MentorProfileHeader({
// //     super.key,
// //     this.profileImage,
// //     required this.onImagePick,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Stack(
// //           alignment: Alignment.bottomRight,
// //           children: [
// //             CircleAvatar(
// //               radius: 48,
// //               backgroundColor: Colors.grey[400],
// //               backgroundImage:
// //                   profileImage != null ? FileImage(profileImage!) : null,
// //               child: profileImage == null
// //                   ? const Icon(Icons.person, size: 48, color: Colors.white)
// //                   : null,
// //             ),
// //             GestureDetector(
// //               onTap: onImagePick,
// //               child: Container(
// //                 padding: const EdgeInsets.all(4),
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[700],
// //                   shape: BoxShape.circle,
// //                 ),
// //                 child:
// //                     const Icon(Icons.camera_alt, color: Colors.white, size: 18),
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 16),
// //       ],
// //     );
// //   }
// // }

// // /// **📌 활동 닉네임 입력 섹션**
// // class MentorNicknameSection extends StatelessWidget {
// //   final TextEditingController nicknameController;
// //   final int charCount;
// //   final int maxChar;

// //   const MentorNicknameSection({
// //     super.key,
// //     required this.nicknameController,
// //     required this.charCount,
// //     required this.maxChar,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Text(
// //           "활동 닉네임",
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),

// //         /// 🔹 닉네임 입력 필드 + 글자 수 표시
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Expanded(
// //               child: TextField(
// //                 controller: nicknameController,
// //                 maxLength: maxChar,
// //                 decoration: InputDecoration(
// //                   hintText: "활동 닉네임",
// //                   counterText: "", // 글자 수 숨김
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             Text("$charCount/$maxChar",
// //                 style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //           ],
// //         ),

// //         const SizedBox(height: 8),
// //         const Text(
// //           "활동 닉네임은 변경 이후 30일 동안 변경이 제한됩니다.",
// //           style: TextStyle(fontSize: 12, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class MentorProfileHeaderEditScreen extends StatefulWidget {
// //   // final String? mentorId;
// //   final MentorModel? mentor;
// //   final UserModel? user;

// //   const MentorProfileHeaderEditScreen({
// //     super.key,
// //     // required this.mentorId,
// //     this.mentor,
// //     this.user,
// //   });

// //   @override
// //   _MentorProfileEditScreenState createState() =>
// //       _MentorProfileEditScreenState();
// // }

// // class _MentorProfileEditScreenState
// //     extends State<MentorProfileHeaderEditScreen> {
// //   final TextEditingController _nicknameController = TextEditingController();
// //   int _charCount = 0;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _nicknameController.addListener(() {
// //       setState(() {
// //         _charCount = _nicknameController.text.length;
// //       });
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _nicknameController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[200], // 전체 배경색
// //       appBar: AppBar(
// //         backgroundColor: Colors.grey[300],
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //       body: const MentorProfileEditBody(), // 📌 본문 UI 분리
// //       bottomNavigationBar: _buildSaveButton(),
// //     );
// //   }

// //   /// **📌 저장하기 버튼 (하단)**
// //   Widget _buildSaveButton() {
// //     return Container(
// //       height: 60,
// //       color: Colors.grey[600],
// //       child: Center(
// //         child: TextButton(
// //           onPressed: () {
// //             // ✅ 닉네임 저장 로직 (API 호출 가능)
// //             print("저장된 닉네임: ${_nicknameController.text}");
// //           },
// //           child: const Text(
// //             "저장하기",
// //             style: TextStyle(color: Colors.white, fontSize: 16),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // /// **📌 멘토 프로필 수정 화면 본문**
// // class MentorProfileEditBody extends StatelessWidget {
// //   const MentorProfileEditBody({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: const [
// //           MentorProfileHeader(), // 프로필 이미지 섹션
// //           SizedBox(height: 24),
// //           MentorNicknameSection(), // 닉네임 입력 섹션
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 프로필 이미지 (회색 원)**
// // class MentorProfileHeader extends StatelessWidget {
// //   const MentorProfileHeader({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         CircleAvatar(
// //           radius: 48,
// //           backgroundColor: Colors.grey[400],
// //           child: const Icon(Icons.person, size: 48, color: Colors.white),
// //         ),
// //         const SizedBox(height: 16),
// //       ],
// //     );
// //   }
// // }

// // /// **📌 활동 닉네임 입력 섹션**
// // class MentorNicknameSection extends StatefulWidget {
// //   const MentorNicknameSection({super.key});

// //   @override
// //   _MentorNicknameSectionState createState() => _MentorNicknameSectionState();
// // }

// // class _MentorNicknameSectionState extends State<MentorNicknameSection> {
// //   final TextEditingController _controller = TextEditingController();
// //   int _charCount = 0;
// //   final int _maxChar = 30; // 🔹 최대 30자 제한

// //   @override
// //   void initState() {
// //     super.initState();
// //     _controller.addListener(() {
// //       setState(() {
// //         _charCount = _controller.text.length;
// //       });
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Text(
// //           "활동 닉네임",
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),

// //         /// 🔹 닉네임 입력 필드 + 글자 수 표시
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Expanded(
// //               child: TextField(
// //                 controller: _controller,
// //                 maxLength: _maxChar,
// //                 decoration: InputDecoration(
// //                   hintText: "활동 닉네임",
// //                   counterText: "", // 글자 수 숨김
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             Text("$_charCount/$_maxChar",
// //                 style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //           ],
// //         ),

// //         const SizedBox(height: 8),
// //         const Text(
// //           "활동 닉네임은 변경 이후 30일 동안 변경이 제한됩니다.",
// //           style: TextStyle(fontSize: 12, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }
