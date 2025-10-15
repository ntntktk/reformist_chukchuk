import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/home_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/user_widget.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

//ignore: must_be_immutable
class PeopleToFollow extends StatelessWidget {
  bool onboarding;
  PeopleToFollow({Key? key, required this.onboarding}) : super(key: key) {
    userController.getAllUsers(limit: 15, paginate: true);
  }

  UserController userController = Get.find<UserController>();
  OnboardingController onboardingController = Get.find<OnboardingController>();

  Widget buildGradientContainer() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
          gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Style.LightBrown.withOpacity(0.2),
          Style.LightBrown,
        ],
      )),
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: false,
          title: const Text('Are you sure?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Roomies will be be pretty quiet for you."),
              SizedBox(
                height: 20,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "NEVER MIND",
                        style: TextStyle(color: Style.AccentBlue),
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        Get.offAll(HomePage());
                      },
                      child: Text(
                        "YES",
                        style: TextStyle(color: Style.AccentBlue),
                      ))
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    print(userController.userstofollow.length);
    return Scaffold(
      backgroundColor: Style.LightGrey,
      appBar: !onboarding
          ? AppBar(
              leading: BackButton(color: Colors.black),
              backgroundColor: Colors.transparent,
              title: Text(
                "People to follow".toUpperCase(),
                style: TextStyle(color: Colors.black),
              ),
            )
          : null,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (onboarding)
                  Column(
                    children: [
                      SizedBox(
                        height: 30,
                      ),
                      Center(
                        child: Text(
                          "Follow new friends to have access to their rooms",
                          textScaleFactor: 1.0,
                          style: TextStyle(
                              fontSize: 23,
                              color: Colors.black,
                              fontFamily: "InterSemiBold"),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                Expanded(child: Obx(() {
                  if (userController.allusers.length == 0) {
                    return noDataWidget("No Friends to follow yet");
                  }
                  if (userController.allusers.length > 0) {
                    List<UserModel>? users = userController.allusers;
                    return ListView.separated(
                      separatorBuilder: (c, i) {
                        return Container(
                          height: 15,
                        );
                      },
                      controller: userController.scrollController,
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        return singleItem(users[index],
                            callBack: (UserModel user) {
                          var i = onboardingController.usersToFollowList
                              .indexWhere((element) => element.uid == user.uid);
                          if (i != -1) {
                            onboardingController.usersToFollowList.removeAt(i);
                            onboardingController.usersToFollowList.refresh();
                            userController.unFolloUser(user);
                          } else {
                            onboardingController.usersToFollowList.add(user);
                            onboardingController.usersToFollowList.refresh();
                            userController.folloUser(user);
                          }
                        });
                      },
                    );
                  } else {
                    return noDataWidget(
                        "${userController.allusers.length} friends to follow for now");
                  }
                })),
              ],
            ),
            if (onboarding)
              Obx(
                () => Positioned(
                  left: 0,
                  right: 0,
                  bottom: 20,
                  child: Center(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      width: 200,
                      child: CustomButton(
                          padding: EdgeInsets.symmetric(
                              vertical: 13, horizontal: 25),
                          onPressed: () {
                            if (onboardingController.usersToFollowList.length ==
                                0) {
                              _showMyDialog(context);
                            } else {
                              onboardingController.usersToFollowList
                                  .forEach((element) {
                                userController.folloUser(element);
                              });
                              Get.offAll(HomePage());
                            }
                          },
                          color: Style.Blue,
                          text:
                              onboardingController.usersToFollowList.length == 0
                                  ? "Skip ->"
                                  : 'Follow -> '),
                    ),
                  ),
                ),
              ),
            if (onboarding)
              Obx(
                () => Positioned(
                    left: 0,
                    right: 0,
                    bottom: 10,
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            onboardingController.usersToFollowList.clear();
                          },
                          child: Text(
                            onboardingController.usersToFollowList.length == 0
                                ? "Or use our suggestons"
                                : "Deselect all",
                            style: TextStyle(
                                color: Colors.blue, fontFamily: "InterBold"),
                          ),
                        )
                      ],
                    )),
              )
          ],
        ),
      ),
    );
  }
}
