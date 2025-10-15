import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/new_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/settings_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_content.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_actions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

//ignore: must_be_immutable
class ProfilePage extends StatelessWidget {
  final bool? fromRoom;
  ProfilePage({this.fromRoom});
  UserController userController = Get.find<UserController>();
  ClubController clubController = Get.find<ClubController>();
  ChatController _chatController = Get.put(ChatController());
  bool? isMe;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Style.LightBrown,
          automaticallyImplyLeading: false,
          elevation: FirebaseAuth.instance.currentUser!.uid !=
                  userController.currentProfile.value!.uid
              ? 2
              : 0,
          toolbarHeight: 70,
          title: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (FirebaseAuth.instance.currentUser!.uid !=
                    userController.currentProfile.value!.uid)
                  InkWell(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        size: 40,
                        color: Colors.black,
                      )),
                if (FirebaseAuth.instance.currentUser!.uid ==
                    userController.currentProfile.value!.uid)
                  Spacer(),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        // DynamicLinkService()
                        //     .createGroupJoinLink(
                        //         userController.currentProfile.value!.username!,
                        //         type: "profile")
                        //     .then((value) async {
                        //   await Share.share(value,
                        //       subject: "Check " +
                        //           userController.currentProfile.value!
                        //               .getName() +
                        //           " Profile");
                        // });
                      },
                      child: Icon(
                        Icons.share,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    InkWell(
                      onTap: () {
                        if (userController.currentProfile.value!.uid !=
                            FirebaseAuth.instance.currentUser!.uid) {
                          userActionSheet(context,
                              user: userController.currentProfile.value!,
                              fromRoom: false);
                        } else {
                          Get.to(() => SettingsPage());
                        }
                      },
                      child: Icon(
                        Icons.more_vert,
                        color: Colors.black,
                        size: 35,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: Obx(
          () => Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: userController.userLoading.isTrue
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView(
                    shrinkWrap: true,
                    physics: BouncingScrollPhysics(),
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: UserContent(
                                userController.currentProfile.value!.uid!,
                                isTwoLineDescription: false,
                                isMe:
                                    userController.currentProfile.value!.uid! ==
                                        FirebaseAuth.instance.currentUser!.uid),
                          ),
                          if (userController.currentProfile.value!.referrerid ==
                                  null ||
                              userController
                                  .usermodel.value!.referrerid!.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                "Joined " +
                                    DateFormat("MMM d, yyyy ").format(
                                        DateTime.fromMicrosecondsSinceEpoch(
                                            userController.currentProfile.value!
                                                .membersince!)),
                                style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "LucidaGrande"),
                              ),
                            ),
                          Container(
                            child: myClubs(),
                          ),
                          SizedBox(
                            height: 25,
                          ),
                        ],
                      )
                    ],
                  ),
          ),
        ),
        bottomNavigationBar: userController.currentProfile.value!.uid !=
                FirebaseAuth.instance.currentUser!.uid
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  margin: EdgeInsets.only(bottom: 30),
                  child: CustomButton(
                    padding: EdgeInsets.symmetric(vertical: 13, horizontal: 60),
                    color: Colors.grey[300]!,
                    txtcolor: Colors.black,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.send,
                          color: Colors.black,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        const Text('Message',
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: "LucidaGrande")),
                      ],
                    ),
                    onPressed: () {
                      _chatController.chatUsers.value = [
                        userController.currentProfile.value!
                      ];
                      Get.to(() => ChatPage());
                    },
                  ),
                ),
              )
            : Text(""),
      ),
    );
  }

  Widget myClubs() {
    return Obx(
      () => Container(
        alignment: Alignment.topLeft,
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 15,
            ),
            Text(
              "Member of",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontFamily: "LucidaGrande"),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 100,
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      children: [
                        if (userController.currentProfile.value!.uid ==
                            FirebaseAuth.instance.currentUser!.uid)
                          InkWell(
                            onTap: () {
                              if (userController
                                      .currentProfile.value!.clubs!.length >=
                                  30) {
                                topTrayPopup("You can only add 3 clubs");
                              } else {
                                clubController.clubtitlecontroller.value!.text =
                                    "";
                                clubController
                                    .descriptioncontroller.value!.text = "";
                                clubController.selectedInterestsList.clear();
                                clubController.allowfollowers.value = true;
                                clubController.membercanstartrooms.value = true;
                                clubController.membersprivate.value = false;
                                Get.to(() => NewClub());
                              }
                            },
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Colors.grey[300]),
                              child: Center(
                                  child: Text(
                                "+",
                                style: TextStyle(fontSize: 20),
                              )),
                            ),
                          ),
                        SizedBox(
                          width: 10,
                        ),
                        ListView(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          children: clubController.userClubs
                              .map((e) => InkWell(
                                    onTap: () {
                                      Get.to(() => ViewClub(
                                            clubid: e.id,
                                          ));
                                    },
                                    child: Container(
                                      width: 100,
                                      height: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.5),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      margin: EdgeInsets.only(right: 6),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8.0),
                                            child: RoundImage(
                                              url: e.imageurl!,
                                              width: 40,
                                              height: 40,
                                              borderRadius: 10,
                                              txt: e.title!,
                                              txtsize: 13,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 18.0),
                                            child: Text(
                                              e.title!,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
