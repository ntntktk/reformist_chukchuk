// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'api/auth/auth_repository.dart';
// import 'api/api_client.dart';
// import 'model/user.dart';

// class ProfileScreen extends ConsumerStatefulWidget {
//   // final String userId;
//   const ProfileScreen({
//     super.key,
//     // required this.userId,
//   });

//   @override
//   _ProfileScreenState createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends ConsumerState<ProfileScreen> {
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController avatarUrlController = TextEditingController();
//   final TextEditingController roleController = TextEditingController();

//   Future<void> _updateProfile(String userId) async {
//     final authController = ref.read(authControllerProvider.notifier);
//     await authController.updateUserProfile(
//       userId: userId,
//       fullName: fullNameController.text,
//       avatarUrl: avatarUrlController.text,
//       role: roleController.text,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authState = ref.watch(authControllerProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("프로필 설정")),
//       body: authState.when(
//         loading: () => CircularProgressIndicator(),
//         data: (user) => user != null
//             ? Column(
//                 children: [
//                   TextField(
//                     controller: fullNameController,
//                     decoration: InputDecoration(labelText: '이름'),
//                   ),
//                   TextField(
//                     controller: avatarUrlController,
//                     decoration: InputDecoration(labelText: '프로필 이미지 URL'),
//                   ),
//                   TextField(
//                     controller: roleController,
//                     decoration: InputDecoration(labelText: '역할'),
//                   ),
//                   ElevatedButton(
//                     onPressed: () => _updateProfile(user.id),
//                     child: Text("프로필 저장"),
//                   ),
//                 ],
//               )
//             : Text("로그인이 필요합니다."),
//         error: (e, _) => Text('❌ 오류: ${e.toString()}'),
//       ),
//     );
//   }
// }
