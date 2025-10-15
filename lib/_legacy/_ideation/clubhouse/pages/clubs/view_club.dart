import 'dart:async';
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/select_interests.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/followers_list.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/new_event.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

//ignore: must_be_immutable
class ViewClub extends StatelessWidget {
  String? clubid;

  ViewClub({this.clubid});

  ClubController clubController = Get.find<ClubController>();
  UserController userController = Get.find<UserController>();
  UserController authController = Get.find<UserController>();
  Map<List<UserModel>, dynamic> allData = {};

  final picker = ImagePicker();

  final _pageController = PageController();
  int tabindex = 0;

  handleClick(c) {
    switch (c) {
      case "topics":
        Get.to(() => InterestsPick(
            title: "Choose Topics",
            subtitle:
                "Choose up to 3 topics to help others find and understand your club",
            club: clubController.currentClub.value!));
        break;
      case "allowfolloers":
        clubController.updateClub(clubid, {
          "allowfollowers": clubController.currentClub.value!.allowfollowers!
        });
        clubController.currentClub.value!.id =
            clubController.currentClub.value!.id;
        clubController.getClubAllMembers(false);
        break;
      case "start":
        clubController.updateClub(clubid, {
          "membercanstartrooms":
              clubController.currentClub.value!.membercanstartrooms!
        });
        break;
      case "viewwallet":
        clubController.updateClub(clubid, {
          "allowmembersviewwallet":
              clubController.currentClub.value!.allowmembersviewwallet!
        });
        break;
      case "hide":
        clubController.updateClub(clubid, {
          "membersprivate": clubController.currentClub.value!.membersprivate
        });
        break;
      case "description":
        addBio(c);
        break;
      case "leave":
        ClubApi().leaveClub(clubController.currentClub.value!,
            clubController.currentClub.value!.ownerid!);

        clubController.deleteClub(clubController.currentClub.value!.id!);
        clubController.userClubs.removeWhere(
            (element) => element.id == clubController.currentClub.value!.id);

        Get.back();
        break;
    }
  }

  List<List<String>> options = [
    ["topics", "Edit Club Topics"],
    // ["allowfolloers", "Don't Allow Followers"],
    ["start", "Let Members Start Rooms"],
    ["hide", "Hide Members List"],
    ["host", "Allow Members To Host Rooms"],
    ["viewwallet", "Allow Members To View Wallet"],
    ["description", "Edit Description"],
    ["leave", "Leave Club"],
  ];

  _cropImage(filePath) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
        sourcePath: filePath,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        // aspectRatioPresets: [CropAspectRatioPreset.square],
        compressQuality: 70,
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
            // aspectRatioPresets: [
            //   CropAspectRatioPreset.square,
            // ],
            toolbarTitle: 'Crop Image',
            toolbarColor: Style.themeColor,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            // aspectRatioPresets: [
            //   CropAspectRatioPreset.square,
            // ],
            minimumAspectRatio: 1.0,
          )
        ]);
    if (croppedImage != null) {
      clubController.imageFile.value = croppedImage;
      clubController.uploadingclubimage.value = true;
      await clubController.uploadClubImage(
          clubController.currentClub.value!.id!,
          file: File(clubController.imageFile.value!.path),
          update: true,
          previousurl: clubController.currentClub.value!.imageurl!);
      clubController.uploadingclubimage.value = false;
      clubController.imageFile.value = null;
    }
  }

  _getFromGallery(ImageSource imageSource) async {
    XFile? pickedFile = await picker.pickImage(
      source: imageSource,
    );
    _cropImage(pickedFile!.path);
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: false,
          title: const Text('Add a profile photo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.gallery);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Choose from galley"),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.camera);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Take photo"),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    clubController.getClubById(clubid!);
    return Obx(
      () {
        if (clubController.loadingclub.isTrue ||
            userController.acceptingrequest.isTrue)
          return Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: Style.themeColor,
            body: Center(
              child: Container(
                child: CircularProgressIndicator(),
              ),
            ),
          );

        return SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Scaffold(
              extendBodyBehindAppBar: true,
              backgroundColor: Style.themeColor,
              appBar: AppBar(
                iconTheme: IconThemeData(color: Colors.black),
                backgroundColor: Style.LightBrown,
                elevation: 2,
                leading: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 25,
                  ),
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                        icon: Icon(
                          Icons.share,
                          size: 30,
                        ),
                        onPressed: () {
                          // DynamicLinkService()
                          //     .createGroupJoinLink(
                          //         clubController.currentClub.value!.id!,
                          //         type: "club")
                          //     .then((value) async {
                          //   await Share.share(value,
                          //       subject: "Share " +
                          //           clubController.currentClub.value!.title! +
                          //           " Club");
                          // });
                        }),
                  ],
                ),
                actions: clubController.currentClub.value!.ownerid !=
                        authController.usermodel.value!.uid!
                    ? null
                    : <Widget>[
                        PopupMenuButton<String>(
                          color: Colors.white,
                          onSelected: (String c) {
                            handleClick(c);
                          },
                          itemBuilder: (BuildContext context) {
                            return options.map((List choice) {
                              String text = choice[1];
                              String action = choice[0];
                              if (action == "start" &&
                                  clubController.currentClub.value!
                                          .membercanstartrooms ==
                                      true) {
                                text = "Stop Members to start Rooms";
                              }

                              if (action == "allowfolloers" &&
                                  clubController
                                          .currentClub.value!.allowfollowers ==
                                      false) {
                                text = "Allow Followers";
                              }

                              if (action == "hide" &&
                                  clubController
                                          .currentClub.value!.membersprivate ==
                                      true) {
                                text = "Show Members List";
                              }

                              if (action == "host" &&
                                  clubController.currentClub.value!
                                          .membercanstartrooms ==
                                      true) {
                                text = "Limit Members to Host Rooms";
                              }

                              return PopupMenuItem<String>(
                                value: choice[0],
                                child: Text(
                                  text,
                                  style: TextStyle(color: Style.black),
                                ),
                              );
                            }).toList();
                          },
                        ),
                      ],
              ),
              body: Padding(
                padding: const EdgeInsets.only(
                    right: 10, left: 10, top: 20, bottom: 40),
                child: ListView(
                  controller: clubController.scrollController.value,
                  shrinkWrap: true,
                  children: [
                    Obx(
                      () => clubController.uploadingclubimage.isTrue
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : InkWell(
                              onTap: () {
                                if (clubController.currentClub.value!.ownerid ==
                                    authController.usermodel.value!.uid!) {
                                  _showMyDialog(context);
                                }
                              },
                              child: Center(
                                child: RoundImage(
                                  url: clubController
                                      .currentClub.value!.imageurl!,
                                  path: clubController.imageFile.value == null
                                      ? ""
                                      : clubController.imageFile.value!.path,
                                  width: 100,
                                  height: 100,
                                  txt: clubController.currentClub.value!.title!,
                                ),
                              ),
                            ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            clubController.currentClub.value!.title!
                                .toUpperCase(),
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                      ],
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      child: Text(
                        "${clubController.currentClub.value!.members!.length} member${clubController.currentClub.value!.members!.length > 1 ? "s" : ""}",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if ((clubController
                                    .currentClub.value!.membercanstartrooms! ==
                                true &&
                            clubController.currentClub.value!.members!
                                    .indexWhere((element) =>
                                        element.uid ==
                                        authController.usermodel.value!.uid) !=
                                -1) ||
                        clubController.currentClub.value!.ownerid ==
                            authController.usermodel.value!.uid!)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              // Get.find<EventController>().club.value =
                              //     clubController.currentClub.value;
                              // print(Get.find<EventController>().club.value);
                              Get.to(() => NewUpcomingRoom(
                                  club: clubController.currentClub.value));
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 30),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Style.Blue),
                              child: Text(
                                "Schedule a Room",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontFamily: "InterSemiBold"),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Get.to(() => FollowersList());
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 30),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.white),
                              child: Text(
                                "Add Members",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Style.black,
                                    fontFamily: "InterSemiBold"),
                              ),
                            ),
                          )
                        ],
                      ),
                    if (clubController.currentClub.value!.ownerid !=
                        authController.usermodel.value!.uid!)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          clubController.currentClub.value!.members!.indexWhere(
                                      (element) =>
                                          element.uid ==
                                          FirebaseAuth
                                              .instance.currentUser!.uid) !=
                                  -1
                              ? Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        showModalBottomSheet(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                      top: Radius.circular(
                                                          15.0)),
                                            ),
                                            context: context,
                                            builder: (context) {
                                              return InkWell(
                                                onTap: () async {
                                                  Navigator.pop(context);
                                                  if (userController.usermodel
                                                          .value!.clubs!
                                                          .indexWhere(
                                                              (element) =>
                                                                  element ==
                                                                  clubid!) !=
                                                      -1) {
                                                    await userController
                                                        .leaveClubInvite(
                                                            clubController
                                                                .currentClub
                                                                .value!);
                                                    clubController.currentClub
                                                        .value!.members!
                                                        .removeWhere((element) =>
                                                            element.uid ==
                                                            FirebaseAuth
                                                                .instance
                                                                .currentUser!
                                                                .uid);
                                                    clubController.currentClub
                                                        .refresh();
                                                  } else {
                                                    await userController
                                                        .acceptClubInvite(
                                                            clubController
                                                                .currentClub
                                                                .value!
                                                                .id!);
                                                    userController
                                                        .usermodel.value!.clubs!
                                                        .add(clubid!);
                                                  }
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 30,
                                                      vertical: 20),
                                                  child: Text(
                                                    "Leave Club",
                                                    style:
                                                        TextStyle(fontSize: 21),
                                                  ),
                                                ),
                                              );
                                            });
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(top: 30),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 10),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            color: Style.indigo),
                                        child: Text(
                                          "Member",
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.black,
                                              fontFamily: "InterSemiBold"),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : InkWell(
                                  onTap: () {
                                    userController.acceptClubInvite(
                                        clubController.currentClub.value!.id!);
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(top: 30),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 30, vertical: 5),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Style.Blue),
                                    child: Text(
                                      "Join",
                                      style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.white,
                                          fontFamily: "InterSemiBold"),
                                    ),
                                  ),
                                ),
                          // if (clubController.currentClub.value.allowfollowers == true &&
                          //     clubController.currentClub.value.members.contains(
                          //             authController.usermodel.value!.uid!) ==
                          //         false &&
                          //     clubController.currentClub.value.members.contains(
                          //             authController.usermodel.value!.uid!) ==
                          //         false)
                          //   InkWell(
                          //     onTap: () {
                          //       setState(() {
                          //         loading = true;
                          //       });
                          //       if (clubController.currentClub.value.followers.contains(
                          //           authController.usermodel.value!.uid!)) {
                          //         Database.unFolloClub(clubController.currentClub.value);
                          //       } else {
                          //         Database.followClub(clubController.currentClub.value);
                          //       }
                          //
                          //       setState(() {
                          //         loading = false;
                          //       });
                          //     },
                          //     child: Container(
                          //       margin: EdgeInsets.only(top: 30),
                          //       padding: EdgeInsets.symmetric(
                          //           horizontal: 20, vertical: 5),
                          //       decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(30),
                          //           border: Border.all(
                          //             color: Style.indigo,
                          //             width: 2.0,
                          //           ),
                          //           color: Colors.white),
                          //       child: Text(
                          //         clubController.currentClub.value.followers.contains(
                          //                 authController.usermodel.value!.uid!)
                          //             ? "Unfollow"
                          //             : "Follow",
                          //         style: TextStyle(
                          //             fontSize: 18,
                          //             color: Style.indigo,
                          //             fontFamily: "InterSemiBold"),
                          //       ),
                          //     ),
                          //   ),
                        ],
                      ),
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Up next",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Divider(
                      thickness: 1,
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child: Obx(() {
                        print(
                            "clubController.events.length ${clubController.events.length}");
                        if (clubController.events.length > 0) {
                          List<Event>? rooms = clubController.events;
                          return Column(
                            children: [
                              Expanded(
                                child: PageView.builder(
                                    itemCount: rooms.length,
                                    controller: _pageController,
                                    onPageChanged: (int index) =>
                                        clubController.index.value = index,
                                    itemBuilder: (_, i) {
                                      Event room =
                                          rooms[clubController.index.value];

                                      return Transform.scale(
                                        scale: i == clubController.index.value
                                            ? 1
                                            : 0.9,
                                        child: InkWell(
                                            onTap: () {
                                              upcomingroomBottomSheet(
                                                  context, room, false, false);
                                            },
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  child: Text(
                                                    (room.publisheddate != null
                                                        ? timeFutureSinceDate(
                                                            timestamp:
                                                                room.eventdate)
                                                        : ""),
                                                    style: TextStyle(
                                                      color: Style.DarkBrown,
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  room.title!,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      fontSize: 20,
                                                      fontFamily:
                                                          "InterSemiBold"),
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    room.users!.length == 0
                                                        ? Container()
                                                        : Container(
                                                            child: Wrap(
                                                              children: room
                                                                  .users!
                                                                  .map((e) =>
                                                                      Column(
                                                                        children: [
                                                                          RoundImage(
                                                                            url:
                                                                                e.profileImage!,
                                                                            txt:
                                                                                e.username!,
                                                                            txtsize:
                                                                                12,
                                                                            width:
                                                                                45,
                                                                            height:
                                                                                45,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                5,
                                                                          ),
                                                                          Text(
                                                                            e.getName(),
                                                                            style:
                                                                                TextStyle(fontStyle: FontStyle.italic),
                                                                          ),
                                                                        ],
                                                                      ))
                                                                  .toList(),
                                                            ),
                                                          ),
                                                  ],
                                                ),
                                              ],
                                            )),
                                      );
                                    }),
                              ),
                              Center(
                                child: SmoothPageIndicator(
                                  controller: _pageController,
                                  count: rooms.length,
                                  effect: SwapEffect(
                                      activeDotColor: Style.Blue,
                                      dotColor: Colors.white,
                                      dotHeight: 10,
                                      dotWidth: 10),
                                ),
                              )
                            ],
                          );
                        } else {
                          return DottedBorder(
                              color: Colors.grey,
                              strokeWidth: 1,
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
//calendar icon
                                    Icon(
                                      CupertinoIcons.calendar_badge_minus,
                                      size: 28,
                                      color: Colors.black54,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "This club has no scheduled rooms",
                                      style: TextStyle(
                                          fontSize: 17, color: Colors.black54),
                                    )
                                  ],
                                ),
                              ),
                              borderType: BorderType.RRect,
                              radius: Radius.circular(20),
                              dashPattern: [6, 3, 2, 3]);
                        }
                      }),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      height:
                          clubController.currentClub.value!.topics!.length > 0
                              ? 20
                              : 0,
                      margin: EdgeInsets.symmetric(horizontal: 30),
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: clubController.currentClub.value!.topics!
                            .map((e) => Center(
                                  child: Container(
                                    padding: EdgeInsets.only(right: 5),
                                    child: Text(
                                      e + ",",
                                      style: TextStyle(
                                          fontFamily: "InterSemiBold",
                                          color: Colors.black),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                    if (clubController
                        .currentClub.value!.description!.isNotEmpty)
                      Column(
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            "About",
                            style: TextStyle(color: Colors.black),
                          ),
                          Divider(
                            thickness: 1,
                          ),
                          descriptionHere(),
                          SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    SizedBox(
                      height: 5,
                    ),
                    if (clubController.currentClub.value!.membersprivate ==
                        false)
                      clubMembersSection(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

// members names
  Widget singleItem(UserModel user) {
    return Container(
      child: Row(
        children: [
          UserProfileImage(
            user: user,
            txtsize: 12,
            txt: user.username!,
            width: 45,
            height: 45,
            borderRadius: 20,
          ),
          SizedBox(
            width: 16,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(bottom: 3),
                  child: Text(
                    user.getName(),
                    textScaleFactor: 1,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
                Text(user.bio!,
                    textScaleFactor: 1,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black)),
              ],
            ),
          ),
          SizedBox(
            width: 16,
          ),
          if (authController.usermodel.value!.uid! != user.uid)
            TextButton(
              style: ButtonStyle(
                overlayColor: MaterialStateProperty.all(Colors.transparent),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Style.Blue,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(
                  authController.usermodel.value!.following!.contains(user.uid)
                      ? "Following"
                      : "Follow",
                  textScaleFactor: 1,
                  style: TextStyle(
                    color: Style.Blue,
                  ),
                ),
              ),
              onPressed: () {
                if (authController.usermodel.value!.following!
                    .contains(user.uid)) {
                  authController.unFolloUser(user);
                } else {
                  authController.folloUser(user);
                }
              },
            ),
        ],
      ),
    );
  }

  addBio(BuildContext context) {
    var biocontroller = TextEditingController();

    biocontroller.text = clubController.currentClub.value!.description!;

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Style.AccentBrown,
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
              builder:
                  (BuildContext context, ScrollController scrollController) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Update description for ${clubController.currentClub.value!.title}",
                        style: TextStyle(fontSize: 21),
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
                          controller: biocontroller,
                          maxLength: null,
                          maxLines: 20,
                          decoration: InputDecoration(
                              hintStyle: TextStyle(
                                fontSize: 20,
                              ),
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              fillColor: Colors.white),
                          keyboardType: TextInputType.text,
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      CustomButton(
                        text: "Done",
                        color: Style.AccentBlue,
                        onPressed: () {
                          Navigator.pop(context);
                          clubController.updateClub(
                              clubid, {"description": biocontroller.text});
                        },
                      )
                    ],
                  ),
                );
              });
        });
      },
    );
  }

  Widget descriptionHere() {
    return Text(clubController.currentClub.value!.description!,
        style: TextStyle(color: Colors.black));
  }

  clubMembersSection() {
    return Column(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${clubController.currentClub.value!.members!.length} Members",
              style: TextStyle(color: Style.AccentGrey),
            ),
            SizedBox(
              height: 5,
            ),
            Divider(
              thickness: 1,
              color: Style.AccentBlue,
            ),
            SizedBox(
              height: 10,
            ),
            // if (clubController.currentClub.value.members.length < 20)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (c, i) {
                return Container(
                  height: 15,
                );
              },
              itemCount: clubController.currentClub.value!.members!.length,
              itemBuilder: (context, index) {
                return singleItem(
                    clubController.currentClub.value!.members![index]);
              },
            ),
          ],
        ),
      ],
    );
  }
}
