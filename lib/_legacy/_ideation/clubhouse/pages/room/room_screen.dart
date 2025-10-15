import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_room_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/room_chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/search_room_users.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/raised_hands.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:share_plus/share_plus.dart';

/*
    class to manage rooms
    all room functionality is held here
 */
//ignore: must_be_immutable
class RoomScreen extends StatefulWidget {
  final String? roomid;
  final bool? exists;
  final Function? endroomcallback;

  RoomScreen({Key? key, this.roomid, this.exists, this.endroomcallback})
      : super(key: key);

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  UserController userController = Get.find<UserController>();

  RoomsController roomsController = Get.find<RoomsController>();

  _initAgora() async {
    roomsController.engine = createAgoraRtcEngine();
    await roomsController.engine?.initialize(RtcEngineContext(
      appId: agoraAppID,
    ));
    await roomsController.engine
        ?.setChannelProfile(ChannelProfileType.channelProfileLiveBroadcasting);
    await roomsController.engine?.muteLocalAudioStream(true);
    await roomsController.engine?.setDefaultAudioRouteToSpeakerphone(true);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initializeRoom();
  }

  void initializeRoom() async {
    try {
      await roomsController
          .getRoomDetails(widget.roomid!)
          .then((value) => null);
      if (roomsController.currentRoom.value != null) {
        await _initAgora();
        // TODO: CC
        // await roomsController.createClient();
        await roomsController.addUser(userController.usermodel.value!,
            room: widget.roomid!);
        await roomsController.engine?.joinChannel(
            token: roomsController.currentRoom.value!.token!,
            channelId: widget.roomid!,
            uid: userController.usermodel.value!.agorauid!,
            options: ChannelMediaOptions(
              channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
              clientRoleType: ClientRoleType.clientRoleBroadcaster,
            ));
        roomsController.agoraListeners();
        // await roomsController.joinChannel(widget.roomid!);
      }
      roomsController.loadingroom.value = false;
    } catch (e, s) {
      print('error joining room $e $s');
      Get.back();
      roomsController.loadingroom.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Style.LightBrown,
        child: Scaffold(
          body: Container(
            child: Obx(() {
              if (roomsController.loadingroom.isTrue) {
                return Center(child: CircularProgressIndicator());
              }
              if (roomsController.currentRoom.value != null) {
                return Container(
                  margin: EdgeInsets.only(top: 60),
                  padding: EdgeInsets.only(top: 20, left: 10, right: 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20))),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Row(
                          children: [
                            Icon(
                              Icons.keyboard_arrow_down,
                              size: 30,
                              color: Colors.black,
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () async {
                                Get.back();
                                Get.back();
                                await Get.find<RoomsController>().leaveQuietly(
                                    roomsController.currentRoom.value!.roomid!);
                              },
                              child: Container(
                                child: const Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Leave quietly",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Flexible(
                        child: ListView(
                          children: [
                            RefreshIndicator(
                              onRefresh: () async {
                                return roomsController.activeRoomUsers(
                                    roomsController.currentRoom.value!.roomid!);
                              },
                              child: roomsController.loadingroom.isTrue
                                  ? Center(child: CircularProgressIndicator())
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        buildTitle(
                                          roomsController.currentRoom.value!,
                                          context,
                                        ),
                                        buildSpeakers(),
                                        buildOthers(),
                                      ],
                                    ),
                            ),
                          ],
                        ),
                      ),
                      buildBottom(context)
                    ],
                  ),
                );
              }
              return Container();
            }),
          ),
        ));
  }

  Widget buildBottom(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10, right: 10, bottom: 15),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (roomsController.currentRoom.value!.roomtype == "private" &&
              roomsController.currentRoom.value!.ownerid ==
                  userController.usermodel.value!.uid)
            Column(
              children: [
                Divider(),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "This is a closed room",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          showCupertinoModalPopup(
                              context: context,
                              builder: (BuildContext context) =>
                                  CupertinoActionSheet(
                                      title: Text("Who else can join?"),
                                      actions: [
                                        CupertinoActionSheetAction(
                                          child: const Text('Everyone',
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 16)),
                                          onPressed: () async {
                                            await RoomsApi().updateRoom(
                                                {"roomtype": "public"},
                                                roomsController.currentRoom
                                                    .value!.roomid!);
                                            Navigator.pop(context);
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
                                      )));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.grey[200]),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 10),
                            child: Text("Open it Up"),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      _gotochat();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.message,
                            size: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Obx(
                            () => Text(Get.find<RoomChatController>()
                                .groupmessages
                                .length
                                .toString()),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () async {
                      print("Vvvv");
                      // DynamicLinkService()
                      //     .createGroupJoinLink(
                      //         roomsController.currentRoom.value!.roomid!,
                      //         type: "invitetoroom")
                      //     .then((value) async {
                      //   await Share.share(value,
                      //       subject: "Join " +
                      //           roomsController.currentRoom.value!.title!);
                      // });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.share,
                            size: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              buildBottomNav(context),
            ],
          )
        ],
      ),
    );
  }

  Widget buildBottomNav(BuildContext context) {
    Room room = roomsController.currentRoom.value!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: () {
            Get.to(() => PingUsers(
                  room: room,
                ));
          },
          child: Container(
            padding: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
                // shape: BoxShape.circle,
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8)),
            child: Icon(CupertinoIcons.add, size: 15),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        FirebaseAuth.instance.currentUser!.uid == room.ownerid ||
                roomsController.allusers.indexWhere((element) =>
                        element.uid == FirebaseAuth.instance.currentUser!.uid &&
                        element.usertype == "moderator") !=
                    -1
            ? GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                      builder: (context) {
                        return Container(
                          margin: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          CupertinoIcons.hand_raised_fill,
                                          size: 15.0,
                                          color: Colors.grey,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Text(
                                                "Raised hands",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    fontFamily:
                                                        "InterSemiBold"),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8),
                                              child: Text(
                                                room.getHandsRaisedByType(),
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "InterRegular"),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    InkWell(
                                        onTap: () {
                                          showCupertinoModalPopup(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return CupertinoActionSheet(
                                                    title: Text(
                                                        "Raised hands available to.."),
                                                    actions: [
                                                      CupertinoActionSheetAction(
                                                        child: const Text(
                                                            'Everyone'),
                                                        onPressed: () async {
                                                          await roomsController
                                                              .updateRoomType(
                                                                  {
                                                                "handsraisedby":
                                                                    1
                                                              },
                                                                  roomsController
                                                                      .currentRoom
                                                                      .value!
                                                                      .roomid!);

                                                          Navigator.pop(
                                                              context);
                                                        },
                                                      ),
                                                      CupertinoActionSheetAction(
                                                        child: const Text(
                                                            'Followed by the Speakers'),
                                                        onPressed: () async {
                                                          await roomsController
                                                              .updateRoomType(
                                                                  {
                                                                "handsraisedby":
                                                                    2
                                                              },
                                                                  roomsController
                                                                      .currentRoom
                                                                      .value!
                                                                      .roomid!);
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                      ),
                                                      CupertinoActionSheetAction(
                                                        child: const Text(
                                                            'Nobody'),
                                                        onPressed: () async {
                                                          await roomsController
                                                              .updateRoomType(
                                                                  {
                                                                "handsraisedby":
                                                                    3
                                                              },
                                                                  roomsController
                                                                      .currentRoom
                                                                      .value!
                                                                      .roomid!);
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                      ),
                                                    ],
                                                    cancelButton:
                                                        CupertinoActionSheetAction(
                                                      child: Text(
                                                        'Cancel',
                                                      ),
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                    ));
                                              });
                                        },
                                        child: Text(
                                          "Edit",
                                          style: TextStyle(
                                              color: Colors.blueAccent),
                                        )),
                                  ],
                                ),
                              ),
                              roomsController.raisedhandsusers.length == 0
                                  ? Container(
                                      margin:
                                          EdgeInsets.symmetric(vertical: 30),
                                      child: Center(
                                          child: Text(
                                        "No raised hands yet",
                                        style: TextStyle(fontSize: 21),
                                      )))
                                  : Text(""),
                              ListView(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: roomsController.raisedhandsusers
                                    .map((user) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(vertical: 20),
                                    child: ListTile(
                                      // leading: UserProfileImage(imageUrl: user.imageurl, size: 60, type:"header"),
                                      title: Text(user.username!),
                                      trailing: GestureDetector(
                                        onTap: () async {
                                          await roomsController
                                              .activateDeactivateUser(user);
                                          roomsController.raisedhandsusers
                                              .removeWhere((element) =>
                                                  user.uid == element.uid);
                                          roomsController
                                              .sendNotificationToSpeakerFollowers(
                                                  user, room.roomid!);
                                          roomsController.raisedhandsusers
                                              .refresh();
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 6, horizontal: 10),
                                          decoration: BoxDecoration(
                                            color: user.callmute == true
                                                ? Colors.grey
                                                : Colors.red,
                                            borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(25),
                                                topRight: Radius.circular(25),
                                                bottomRight:
                                                    Radius.circular(25),
                                                bottomLeft:
                                                    Radius.circular(25)),
                                          ),
                                          width: 80,
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              const Icon(
                                                CupertinoIcons.check_mark,
                                                size: 23.0,
                                                color: Colors.white,
                                              ),
                                              const Icon(
                                                CupertinoIcons.mic_solid,
                                                size: 23.0,
                                                color: Colors.white,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        );
                      });
                },
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[300],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        CupertinoIcons.news,
                        size: 23.0,
                        color: Colors.black,
                      ),
                      roomsController.raisedhandsusers.length > 0
                          ? Positioned(
                              right: 0.6,
                              top: 0.8,
                              child: Container(
                                height: 18.0,
                                width: 18.0,
                                child: Center(
                                  child: Text(
                                    "${roomsController.raisedhandsusers.length}",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.red,
                                ),
                              ),
                            )
                          : Text(""),
                    ],
                  ),
                ),
              )
            : Text(""),
        SizedBox(
          width: 10,
        ),
        if (roomsController.otherusers.indexWhere((element) =>
                    element.uid == FirebaseAuth.instance.currentUser!.uid) !=
                -1 &&
            room.handsraisedby == 1)
          GestureDetector(
            onTap: () {
              raisedHand(context, room);
            },
            child: Container(
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  // shape: BoxShape.circle,
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(
                CupertinoIcons.hand_raised,
                size: 28,
              ),
            ),
          ),
        roomsController.otherusers.indexWhere((element) =>
                        element.uid ==
                        FirebaseAuth.instance.currentUser!.uid) !=
                    -1 &&
                room.handsraisedby == 2 &&
                roomsController.followedBySpeakersCheck(
                        roomsController.currentRoom.value!) ==
                    true
            ? GestureDetector(
                onTap: () {
                  raisedHand(context, room);
                },
                child: Container(
                  padding: const EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                      // shape: BoxShape.circle,
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(
                    CupertinoIcons.hand_raised,
                    size: 28,
                  ),
                ),
              )
            : Text(""),
        roomsController.getStageUserIndex() != -1
            ? GestureDetector(
                onTap: () {
                  roomsController
                      .muteUnmute(FirebaseAuth.instance.currentUser!.uid);

                  roomsController
                          .stageusers[roomsController.getStageUserIndex()]
                          .callmute =
                      !roomsController
                          .stageusers[roomsController.getStageUserIndex()]
                          .callmute!;
                },
                child: Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[300],
                  ),
                  child: roomsController
                              .stageusers[roomsController.getStageUserIndex()]
                              .callmute ==
                          true
                      ? const Icon(CupertinoIcons.mic_off, size: 25.0)
                      : const Icon(
                          CupertinoIcons.mic_fill,
                          size: 25.0,
                          color: Colors.black,
                        ),
                ),
              )
            : Text(""),
      ],
    );
  }

  //room time widget
  Widget buildTitle(Room room, BuildContext buildContext) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: RoomTitle(room),
        ),
        Row(
          children: [
            Container(
              child: IconButton(
                onPressed: () {
                  showCupertinoModalPopup(
                      context: buildContext,
                      builder: (BuildContext context) => CupertinoActionSheet(
                            actions: [
                              CupertinoActionSheetAction(
                                child: const Text('Share Room'),
                                onPressed: () {
                                  print("Vvvv ");
                                  // DynamicLinkService()
                                  //     .createGroupJoinLink(room.roomid!,
                                  //         type: "invite")
                                  //     .then((value) async {
                                  //   Navigator.pop(context);
                                  //   await Share.share(value,
                                  //       subject: "Join " + room.title!);
                                  // });
                                },
                              ),
                              CupertinoActionSheetAction(
                                child: const Text('Search Room'),
                                onPressed: () {
                                  Navigator.pop(context);
                                  Get.to(() => SearchRoomUsers(
                                        users: roomsController.allusers,
                                      ));
                                },
                              ),
                            ],
                          ));
                },
                iconSize: 30,
                icon: Icon(
                  Icons.more_vert,
                  color: Colors.black,
                ),
              ),
            ),
            if (room.roomtype == "private")
              IconButton(
                  onPressed: () {}, iconSize: 25, icon: Icon(Icons.lock)),
          ],
        )
      ],
    );
  }

  Widget buildSpeakers() {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
      ),
      itemCount: roomsController.stageusers.length,
      itemBuilder: (gc, index) {
        return RoomProfile(
          user: roomsController.stageusers[index],
          bordercolor: roomsController.stageusers[index].callmute == false
              ? Colors.grey
              : Colors.transparent,
          size: 70,
          opacity:
              roomsController.stageusers[index].callmute == false ? 0.8 : 1,
        );
      },
    );
  }

  //other uses widget
  Widget buildOthers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            othersstring,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          // physics: ScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 4,
            mainAxisSpacing: 16,
            childAspectRatio: 0.63,
          ),
          itemCount: roomsController.otherusers.length,
          itemBuilder: (gc, index) {
            return RoomProfile(
              user: roomsController.otherusers[index],
              // bordercolor:
              //     users[index].valume! > 0 && users[index].callmute == false
              //         ? _colorTween.value
              //         : Colors.white,
              size: 70,
            );
          },
        ),
      ],
    );
  }

  _gotochat() {
    Get.to(() => RoomChat());
  }
}
