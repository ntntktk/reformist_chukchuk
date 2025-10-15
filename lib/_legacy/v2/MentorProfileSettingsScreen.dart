// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_chukchuk/widget/profile/settings/MentorProfileSettingsActions.dart';
// import 'package:lms_app/_chukchuk/widget/profile/settings/MentorProfileSettingsHeader.dart';
// import 'package:lms_app/_chukchuk/widget/profile/settings/MentorProfileSettingsSections.dart';
// import 'package:lms_app/theme/theme_provider.dart';

// class MentorProfileSettingsScreen extends ConsumerWidget {
//   final UserModel? user;
//   const MentorProfileSettingsScreen({super.key, required this.user});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeRef = ref.watch(themeProvider);
//     ;
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("멘토 프로필 설정"),
//         actions: [
//           Row(
//             children: [
//               const Text("라이트"),
//               CupertinoSwitch(
//                 value: themeRef.isDarkMode,
//                 onChanged: (value) {
//                   ref.read(themeProvider).changeTheme(value);
//                 },
//               ),
//               const Text("다크"),
//             ],
//           ),
//         ],
//       ),
//       body: FutureBuilder(
//           future: ref
//               .watch(mentorControllerProvider.notifier)
//               .fetchMentorsByUserId(user!.id),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             if (snapshot.hasError) {
//               return const Center(child: Text("오류가 발생했습니다"));
//             }
//             final mentors = snapshot.data ?? [];
//             return Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade300),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 children: [
//                   if (mentors.isNotEmpty)
//                     MentorProfileSettingsHeader(
//                       user: user,
//                       mentorId: mentors.first.id,
//                     ),
//                   MentorProfileSettingsActions(),
//                   Expanded(child: MentorProfileSettingsSections()),
//                 ],
//               ),
//             );
//           }),
//       // bottomNavigationBar: const MentorBottomNavigation(),
//     );
//   }
// }
