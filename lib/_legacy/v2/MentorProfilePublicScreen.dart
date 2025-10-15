// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CareerPath.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CoffeeChatButton.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/CustomAppBar.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/IntroductionSection.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/LatestReviews.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorProfileHeader.dart';
// import 'package:lms_app/_chukchuk/widget/match/profile/MentorStats.dart';

// class MentorProfilePublicScreen extends ConsumerWidget {
//   final String mentorId;

//   MentorProfilePublicScreen({super.key, required this.mentorId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);
//     final mentorAsyncValue = ref.watch(mentorProfileProvider(mentorId));

//     return mentorAsyncValue.when(
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, _) => Center(child: Text('❌ 오류 발생: $error')),
//       data: (mentor) {
//         if (mentor == null) {
//           return const Center(child: Text('멘토 정보를 찾을 수 없습니다.'));
//         }

//         return Scaffold(
//           appBar: CustomAppBar(),
//           body: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CCMentorProfileEditHeader(user: user, mentor: mentor),
//                 MentorStats(),
//                 CCCareerPath(),
//                 IntroductionSection(),
//                 LatestReviews(),
//               ],
//             ),
//           ),
//           bottomNavigationBar: CCCoffeeChatButton(
//             mentorId: mentor.userId,
//             //  mentorId,
//             userId: user?.id ?? '',
//           ),
//         );
//       },
//     );
//   }
// }
