import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:mailto/mailto.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../services/api_calls/api_calls.dart';

userActionSheet(BuildContext context,
    {required UserModel user,
    required bool fromRoom,
    Room? room,
    String? userType}) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) => CupertinoActionSheet(
        title: Text(user.getName()),
        actions: [
          CupertinoActionSheetAction(
            child:
                const Text('Share Profile..', style: TextStyle(fontSize: 16)),
            onPressed: () {
              // DynamicLinkService()
              //     .createGroupJoinLink(user.username!, type: "profile")
              //     .then((value) async {
              //   await Share.share(value,
              //       subject: "Share " + user.getName() + " Profile");
              // });
            },
          ),
          if (user.uid != FirebaseAuth.instance.currentUser!.uid)
            CupertinoActionSheetAction(
              child: Text(
                  Get.find<UserController>()
                              .usermodel
                              .value!
                              .blocked!
                              .indexWhere((element) => element == user.uid) !=
                          -1
                      ? 'Unblock'
                      : "Block",
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              onPressed: () {
                Navigator.pop(context);
                if (Get.find<UserController>()
                    .usermodel
                    .value!
                    .blocked!
                    .contains(user.uid)) {
                  unBlockProfile(context, reportuser: user);
                } else {
                  Get.back();
                  UserApi().blockUser(user.uid!);
                  _removeUser(room!.roomid!, user);
                  topTrayPopup("${user.getName()} has been blocked",
                      bgcolor: Colors.red);
                }
              },
            ),
          if (user.uid != FirebaseAuth.instance.currentUser!.uid)
            CupertinoActionSheetAction(
              child: Text("Report ${user.username}",
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              onPressed: () {
                Navigator.pop(context);
                reportProfile(context, user);
              },
            ),
          if (fromRoom == true &&
              room!.ownerid == FirebaseAuth.instance.currentUser!.uid)
            CupertinoActionSheetAction(
              child: const Text('Remove from room',
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              onPressed: () {
                Get.back();
                Get.back();
                _removeUser(room.roomid!, user);
              },
            ),
          if (fromRoom == true &&
              room!.ownerid == FirebaseAuth.instance.currentUser!.uid)
            CupertinoActionSheetAction(
              child: const Text('End Room',
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              onPressed: () async {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                await Get.find<RoomsController>().leaveQuietly(room.roomid!);
              },
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: Text(
            'Cancel',
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        )),
  );
}

void _removeUser(String room, UserModel user) {
  Get.find<RoomsController>().removeUserFromRoom(room, user.uid!);
  Get.find<RoomsController>()
      .emitRoom(currentUser: {"uid": user.uid}, action: "remove-user");
}

/*
      report profile
   */
reportProfile(BuildContext context, UserModel profile) {
  var reportcontroller = TextEditingController();

  showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    backgroundColor: Style.LightBrown,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
      topLeft: Radius.circular(15),
      topRight: Radius.circular(15),
    )),
    builder: (context) {
      return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
        return DraggableScrollableSheet(
            initialChildSize: 0.9,
            expand: false,
            builder: (BuildContext context, ScrollController scrollController) {
              return SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 30),
                        child: Text(
                          "Why do you want to report ${profile.username}?",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        decoration: new BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        height: 200,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: TextFormField(
                          controller: reportcontroller,
                          maxLength: null,
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                              hintText:
                                  "Describe why you want to report ${profile.username}",
                              hintStyle: TextStyle(
                                fontSize: 14,
                              ),
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              fillColor: Colors.white),
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      CustomButton(
                        text: "Report Now",
                        color: Style.Blue,
                        onPressed: () async {
                          if (reportcontroller.text.isNotEmpty) {
                            Navigator.pop(context);
                            final mailtoLink = Mailto(
                              to: ["roomies254@gmail.com"],
                              subject: '${profile.username} profile reported',
                              body: reportcontroller.text,
                            );
                            await launchUrl(Uri.parse('$mailtoLink'));
                          }
                        },
                      )
                    ],
                  ),
                ),
              );
            });
      });
    },
  );
}
