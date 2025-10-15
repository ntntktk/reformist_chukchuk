import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/full_name_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';

class NoAccountText extends StatelessWidget {
  const NoAccountText({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Don't have an account? ",
            style: TextStyle(fontSize: 16.0),
          ),
          InkWell(
              onTap: () {
                Get.to(() => FullNamePage());
              },
              child: Text(
                "Sign up",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Style.Blue),
              ))
        ],
      ),
    );
  }
}
