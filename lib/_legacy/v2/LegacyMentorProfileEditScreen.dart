// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/mentor/MentorProfileEdit.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/mentor/MenteeDashboard.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/mentor/CoffeeChatList.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/mentor/ScheduleManager.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/widget/mentor/MessageInbox.dart';
// import 'package:lms_app/_chukchuk/widget/profile/edit/CoffeeChatList.dart';
// import 'package:lms_app/_chukchuk/widget/profile/edit/MenteeDashboard.dart';
// import 'package:lms_app/_chukchuk/widget/profile/edit/MentorProfileEdit.dart';
// import 'package:lms_app/_chukchuk/widget/profile/edit/MessageInbox.dart';
// import 'package:lms_app/_chukchuk/widget/profile/edit/ScheduleManager.dart';

// class CCMentorProfileEditScreen extends ConsumerWidget {
//   final UserModel? user;
//   const CCMentorProfileEditScreen({super.key, required this.user});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);
//     return Scaffold(
//       appBar: AppBar(title: const Text("멘토 프로필")),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             MentorProfileEdit(user: user),
//             SizedBox(height: 20),
//             MenteeDashboard(user: user),
//             SizedBox(height: 20),
//             CoffeeChatList(),
//             SizedBox(height: 20),
//             ScheduleManager(),
//             SizedBox(height: 20),
//             MessageInbox(),
//           ],
//         ),
//       ),
//     );
//   }
// }
