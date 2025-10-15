import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/match/MentorMatchingScreen.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:nb_utils/nb_utils.dart';

/// **8. 멘토 요청 CTA**
class CCHomeMentorRequestCTA extends StatelessWidget {
  const CCHomeMentorRequestCTA({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Center(
        child: Text("찾으시는 멘토가 없으신가요?\n요청해보세요!", textAlign: TextAlign.center),
      ),
    ).onTap(
      () {
        NextScreen.iOS(context, CCMentorMatchingScreen());
      },
    );
  }
}
