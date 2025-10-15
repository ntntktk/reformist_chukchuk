// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/page/profile/MentorProfileEditScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/utils/next_screen.dart';

// class ProfileEditWidget extends ConsumerWidget {
//   final UserModel? user;
//   const ProfileEditWidget({super.key, required this.user});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return FutureBuilder(
//         future: ref
//             .watch(mentorControllerProvider.notifier)
//             .fetchMentorsByUserId(user!.id),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (snapshot.hasError) {
//             return const Center(child: Text("오류가 발생했습니다"));
//           }
//           final mentors = snapshot.data ?? [];
//           return Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: user != null
//                 ? _buildUserProfile(context, user!, mentors: mentors)
//                 : _buildPlaceholder(),
//           );
//         });
//     // Container(
//     //   padding: const EdgeInsets.all(12),
//     //   decoration: BoxDecoration(
//     //     border: Border.all(color: Colors.grey.shade300),
//     //     borderRadius: BorderRadius.circular(8),
//     //   ),
//     //   child: user != null
//     //       ? _buildUserProfile(context, user!)
//     //       : _buildPlaceholder(),
//     // );
//   }

//   /// ✅ **유저 정보가 있을 때 프로필 표시**
//   Widget _buildUserProfile(BuildContext context, UserModel user,
//       {required List<MentorModel> mentors}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("프로필 수정",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 10),
//         Row(
//           children: [
//             CircleAvatar(
//               radius: 40,
//               backgroundImage: user.avatarUrl != null
//                   ? NetworkImage(user.avatarUrl!)
//                   : const AssetImage("assets/images/profile_placeholder.png")
//                       as ImageProvider,
//               backgroundColor: Colors.grey[300],
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(user.fullName ?? "사용자 이름 없음",
//                       style: const TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.bold)),
//                   Text(user.role ?? "직업 정보 없음",
//                       style: const TextStyle(fontSize: 14, color: Colors.grey)),
//                   TextButton(
//                     onPressed: () {
//                       NextScreen.iOS(
//                           context,
//                           CCMentorProfileEditScreen(
//                             user: user,
//                             mentorId:
//                                 mentors.isNotEmpty ? mentors.first.id : null,
//                           ));
//                     },
//                     child: const Text("프로필 수정"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   /// ✅ **유저 정보가 없을 때 플레이스홀더 표시**
//   Widget _buildPlaceholder() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("로그인이 필요합니다",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 10),
//         Row(
//           children: [
//             const CircleAvatar(radius: 40, backgroundColor: Colors.grey),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text("사용자 정보 없음",
//                       style:
//                           TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                   const Text("로그인 후 프로필을 설정하세요",
//                       style: TextStyle(fontSize: 14, color: Colors.grey)),
//                   ElevatedButton(
//                     onPressed: () {
//                       // TODO: 로그인 화면으로 이동
//                     },
//                     child: const Text("로그인"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
