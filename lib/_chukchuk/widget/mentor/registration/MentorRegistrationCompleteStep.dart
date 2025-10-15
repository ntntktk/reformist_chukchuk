import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/MentorRegistrationCompleteBody.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorRegistrationCompleteStep extends StatelessWidget {
  const MentorRegistrationCompleteStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title:  Text('멘토 등록하기',style: pretendardTextTheme.headlineMedium,),
      //   centerTitle: false,
      //   automaticallyImplyLeading: true,
      //   actions: const [
      //     Padding(
      //       padding: EdgeInsets.only(right: 16),
      //       child: Icon(Icons.close),
      //     )
      //   ],
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   foregroundColor: Colors.black,
      // ),
      backgroundColor: Colors.white,
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: MentorRegistrationCompleteBody(),
      ),
    );
  }
}
