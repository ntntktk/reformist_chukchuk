import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';

import '../../controllers/controllers.dart';

//ignore: must_be_immutable
class ErrorPage extends StatelessWidget {
  ErrorPage({Key? key}) : super(key: key);

  UserController authController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.AccentBrown,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Expanded(
              child: Column(
                children: [
                  Text(
                    "Sorry Error happened",
                    style: TextStyle(fontSize: 21, color: Colors.black),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      "For more information contact our support team at support@roomies.com",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () {
                authController.signOut();
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                width: double.infinity,
                decoration: BoxDecoration(color: Style.AccentGrey),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Logout?",
                        style: (TextStyle(fontSize: 16, color: Colors.red)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
