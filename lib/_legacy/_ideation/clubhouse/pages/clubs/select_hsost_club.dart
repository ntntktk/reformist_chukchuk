import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

import '../../widgets/widgets.dart';

//ignore: must_be_immutable
class SelectHostClub extends StatelessWidget {
  Club? selectedClubs;
  Function? setSelectedClubs;
  SelectHostClub({this.selectedClubs, this.setSelectedClubs});

  UserController userController = Get.find<UserController>();
  ClubController clubController = Get.find<ClubController>();
  EventController eventController = Get.find<EventController>();
  @override
  Widget build(BuildContext context) {
    clubController.getUserClubs(FirebaseAuth.instance.currentUser!.uid);
    return Scaffold(
      backgroundColor: Style.themeColor,
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 30, left: 20, right: 20),
          child: Obx(() {
            if (clubController.loadingclubs.isTrue) {
              return Center(
                child: Container(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            return Column(
              children: [
                Container(
                  height: 80,
                  child: CupertinoNavigationBar(
                    backgroundColor: Style.themeColor,
                    padding: EdgeInsetsDirectional.only(
                        top: 15, end: 10, bottom: 10),
                    leading: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(Icons.arrow_back_ios),
                    ),
                    border:
                        Border(bottom: BorderSide(color: Colors.transparent)),
                    middle: Text(
                      "HOST CLUB",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Card(
                  color: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(
                            "No Host Club",
                            style: TextStyle(color: Colors.black),
                          ),
                          trailing: eventController.club.value == null
                              ? Icon(
                                  Icons.check,
                                  size: 30,
                                  color: Colors.green,
                                )
                              : null,
                          onTap: () {
                            eventController.club.value = null;
                            setSelectedClubs!(eventController.club.value);
                          },
                        ),
                        Divider(color: Colors.grey),
                        if (clubController.userClubs.length > 0)
                          Container(
                            height: MediaQuery.of(context).size.height,
                            child: ListView(
                              children: clubController.userClubs
                                  .map((club) => ListTile(
                                        onTap: () {
                                          setSelectedClubs!(club);
                                        },
                                        title: Text(club.title!,
                                            style: TextStyle(
                                              fontFamily: "InterSemiBold",
                                              fontSize: 16,
                                            )),
                                        trailing: eventController.club.value !=
                                                    null &&
                                                eventController
                                                        .club.value!.id ==
                                                    club.id
                                            ? Icon(
                                                Icons.check,
                                                size: 30,
                                                color: Colors.green,
                                              )
                                            : null,
                                        leading: Container(
                                          width: 50,
                                          height: 50,
                                          margin: EdgeInsets.only(right: 5),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Style.SelectedItemGrey),
                                          child: club.imageurl!.isNotEmpty
                                              ? RoundImage(
                                                  url: club.imageurl!,
                                                  width: 50,
                                                  height: 50,
                                                  borderRadius: 10,
                                                  txt: club.title!,
                                                  txtsize: 13,
                                                )
                                              : Center(
                                                  child: Text(
                                                  club.title!
                                                      .substring(0, 2)
                                                      .toUpperCase(),
                                                  style: TextStyle(
                                                    fontFamily: "InterSemiBold",
                                                  ),
                                                )),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          )
                      ],
                    ),
                  ),
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
