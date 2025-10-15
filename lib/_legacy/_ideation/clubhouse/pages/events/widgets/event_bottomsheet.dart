import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/new_event.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:share_plus/share_plus.dart';

upcomingroomBottomSheet(
    BuildContext context, Event room, bool loading, bool keyboardup) async {
  return await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Style.LightBrown,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      ),
    ),
    builder: (context) {
      return Container(
        color: Style.LightBrown,
        margin: EdgeInsets.symmetric(vertical: 10),
        child: loading
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                timeFutureSinceDate(timestamp: room.eventtime),
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black54),
                              ),
                              room.roomid != null &&
                                      room.userid ==
                                          FirebaseAuth.instance.currentUser!.uid
                                  ? GestureDetector(
                                      onTap: () {
                                        Navigator.pop(context);
                                        Get.to(() => NewUpcomingRoom(
                                              roomm: room,
                                            ));
                                      },
                                      child: Text(
                                        "Edit",
                                        style: TextStyle(
                                            color: Colors.blue, fontSize: 18),
                                      ),
                                    )
                                  : GestureDetector(
                                      child: Icon(
                                        CupertinoIcons.bell,
                                        color: room.tobenotifiedusers!
                                                    .indexWhere((element) =>
                                                        element ==
                                                        FirebaseAuth
                                                            .instance
                                                            .currentUser!
                                                            .uid) ==
                                                -1
                                            ? Colors.black
                                            : Colors.red,
                                      ),
                                      onTap: () async {
                                        Get.back();
                                        if (room.tobenotifiedusers!.indexWhere(
                                                (element) =>
                                                    element ==
                                                    FirebaseAuth.instance
                                                        .currentUser!.uid) ==
                                            -1) {
                                          await Get.find<EventController>()
                                              .addUsertoEvent(room,
                                                  fromhome: true);
                                          room.tobenotifiedusers!.add(
                                              Get.find<UserController>()
                                                  .usermodel
                                                  .value!
                                                  .uid!);
                                        } else {
                                          await Get.find<EventController>()
                                              .removeUserFromEvent(room);
                                          room.tobenotifiedusers!.add(
                                              FirebaseAuth
                                                  .instance.currentUser!.uid);
                                        }
                                      },
                                    )
                            ],
                          ),
                          Text(
                            room.title!,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                // .bodyText1!
                                .copyWith(fontSize: 18.0, color: Colors.black),
                          ),
                          if (room.clubName!.isNotEmpty)
                            CategoryRow(
                              category: room.clubName!,
                              color: Style.black,
                              clubid: room.clubId!,
                            ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(right: 20, left: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          room.users!.length == 0
                              ? Container()
                              : Container(
                                  height: 43,
                                  child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.02,
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: room.users!
                                          .map((e) => Container(
                                                margin:
                                                    EdgeInsets.only(right: 5),
                                                child: UserProfileImage(
                                                  user: e,
                                                  height: 40,
                                                  borderRadius: 18,
                                                  width: 43,
                                                ),
                                              ))
                                          .toList(),
                                    ),
                                  ),
                                ),
                          SizedBox(
                            height: 5,
                          ),
                          Wrap(
                            children: [
                              Text(
                                "W/",
                                style: TextStyle(
                                    fontStyle: FontStyle.italic,
                                    color: Colors.black),
                              ),
                              ...room.users!
                                  .map((e) => Text(
                                        "${e.firstname} ${e.lastname}, ",
                                        style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            color: Colors.black),
                                      ))
                                  .toList(),
                              Text(
                                room.description!,
                                style: TextStyle(
                                    fontSize: 16, color: Style.HintColor),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // DynamicLinkService()
                                  //     .createGroupJoinLink(room.roomid!,
                                  //         type: "upcomingroom")
                                  //     .then((value) async {
                                  //   await Share.share(value,
                                  //       subject: "Join " + room.title!);
                                  // });
                                },
                                child: Column(
                                  children: [
                                    Icon(
                                      CupertinoIcons.share,
                                      size: 25,
                                      color: Style.Blue,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "Share",
                                      style: TextStyle(color: Style.Blue),
                                    )
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // DynamicLinkService()
                                  //     .createGroupJoinLink(room.roomid!,
                                  //         type: "upcomingroom")
                                  //     .then((value) async {
                                  //   Clipboard.setData(ClipboardData(
                                  //       text:
                                  //           "${room.title} \n${room.description} $value"));
                                  //   Get.snackbar(
                                  //       "", "Share Link Copied To Clipboard",
                                  //       snackPosition: SnackPosition.BOTTOM,
                                  //       borderRadius: 0,
                                  //       margin: EdgeInsets.all(0),
                                  //       backgroundColor: Style.Blue,
                                  //       colorText: Colors.white,
                                  //       messageText: Text.rich(TextSpan(
                                  //         children: [
                                  //           TextSpan(
                                  //             text:
                                  //                 "Share Link Copied To Clipboard",
                                  //             style: TextStyle(
                                  //               color: Colors.white,
                                  //               fontSize: 16.0,
                                  //               fontWeight: FontWeight.w500,
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       )));
                                  // });
                                },
                                child: Column(
                                  children: [
                                    Icon(
                                      CupertinoIcons.doc_on_clipboard,
                                      size: 25,
                                      color: Style.Blue,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "Copy Link",
                                      style: TextStyle(color: Style.Blue),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                        ],
                      ),
                    ),
                    //
                    if (Get.put(UserController()).usermodel.value!.uid ==
                        room.userid)
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: CustomButton(
                            color: Style.AccentGreen,
                            text: "Start the room",
                            minimumWidth: double.infinity * 0.8,
                            onPressed: () async {
                              if (room.status == "ongoing") {
                                topTrayPopup("Room is already started");
                              } else {
                                await Get.find<RoomsController>()
                                    .createRoom(upcominroom: room);
                              }
                            }),
                      ),
                  ],
                ),
              ),
      );
    },
  );
}
