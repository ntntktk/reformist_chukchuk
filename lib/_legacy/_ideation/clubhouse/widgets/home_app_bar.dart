import 'package:lms_app/_legacy/_ideation/clubhouse/models/user_model.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chats_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/activities.dart';

class HomeAppBar extends StatelessWidget {
  final UserModel? profile;
  final Function? onProfileTab;

  const HomeAppBar({Key? key, this.profile, this.onProfileTab})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(left: 20),
            child: Text(
              "Roomies",
              style: TextStyle(fontSize: 23, fontFamily: "InterExtraBold"),
            ),
          ),
          Spacer(),
          Row(
            children: [
              InkWell(
                onTap: () {
                  Get.to(() => ActivitiesPage());
                },
                child: Container(
                  child: Stack(
                    children: [
                      Icon(
                        Icons.notifications_active_outlined,
                        size: 30,
                      ),
                      Positioned(
                        right: 0,
                        child: Container(
                          width: 13,
                          height: 13,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.red[600]),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              InkWell(
                onTap: () {
                  Get.to(() => ChatsScreen());
                },
                child: Container(
                  child: Stack(
                    children: [
                      Icon(
                        Icons.send,
                        size: 30,
                      ),
                      Positioned(
                        right: 0,
                        child: Container(
                          width: 13,
                          height: 13,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.red[600]),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
