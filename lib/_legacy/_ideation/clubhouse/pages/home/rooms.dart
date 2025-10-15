import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chats_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/tabs/home_tab.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/select_interests.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/widgets/create_rooms_bottom_sheet.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/raised_hands.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

//ignore: must_be_immutable
class Rooms extends StatelessWidget {
  UserController myProfile = Get.find<UserController>();
  ChatController chatController = Get.put(ChatController());
  RoomsController roomsController = Get.find<RoomsController>();
  _onRefresh() async {
    roomsController.getAllRooms();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            if (roomsController.loadingallrooms.isTrue)
              Center(
                child: noDataWidget("Please Wait...",
                    fontfamily: "InterSemiBold",
                    fontsize: 20,
                    colors: Colors.black),
              ),
            if (roomsController.rooms.length == 0)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: noDataWidget("No Live rooms yet",
                        fontfamily: "InterSemiBold",
                        fontsize: 20,
                        colors: Colors.black),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  InkWell(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.5,
                      margin: EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search),
                          SizedBox(
                            width: 5,
                          ),
                          Text("Pick More Interests"),
                        ],
                      ),
                      decoration: BoxDecoration(
                          color: Style.AccentBrown,
                          borderRadius: BorderRadius.circular(20)),
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                    onTap: () {
                      Get.to(() => InterestsPick(
                            fromsignup: false,
                          ));
                    },
                  )
                ],
              ),
            RefreshIndicator(
              onRefresh: () {
                return _onRefresh();
              },
              child: ListView.builder(
                padding: const EdgeInsets.only(
                  bottom: 80,
                  left: 20,
                  right: 20,
                ),
                itemCount: roomsController.rooms.length,
                itemBuilder: (context, index) {
                  Room room = roomsController.rooms[index];
                  return Obx(() {
                    if (roomsController.getusersrefreshing.isTrue) {
                      return Container(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (roomsController.loadingroom.isFalse &&
                        roomsController.rooms.length == 0) {
                      return Center(
                        child: noDataWidget("No Rooms yet",
                            fontfamily: "InterSemiBold",
                            fontsize: 23,
                            colors: Colors.black),
                      );
                    }
                    if (roomsController.rooms.length == 0) {
                      return Container();
                    } else {
                      return GestureDetector(
                        onTap: () async {
                          await roomsController.joinRoom(room.roomid!);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          child: RoomCard(
                              room: room, users: room.users, homepage: true),
                        ),
                      );
                    }
                  });
                },
              ),
            ),
            buildGradientContainer(),
            buildStartRoomButton(context),
          ],
        );
      },
    );
  }

  Widget buildGradientContainer() {
    return Container(
      height: 50,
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

  Widget buildStartRoomButton(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Positioned(
              left: 30,
              child: Stack(
                children: [
                  InkWell(
                      onTap: () {
                        pageController.animateToPage(0,
                            duration: Duration(milliseconds: 500),
                            curve: Curves.ease);
                      },
                      child: Icon(
                        CupertinoIcons.circle_grid_3x3,
                        size: 30,
                      )),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      height: 15,
                      width: 15,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Style.AccentGreen),
                    ),
                  )
                ],
              ),
              top: 15,
            ),
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: CustomButton(
                    radius: 40,
                    padding: EdgeInsets.symmetric(vertical: 13, horizontal: 25),
                    onPressed: () {
                      showBottomSheet(context);
                    },
                    txtcolor: Colors.white,
                    color: Style.AccentGreen,
                    text: '+ Start a room'),
              ),
            ),
            Positioned(
              right: 30,
              child: Stack(
                children: [
                  InkWell(
                      onTap: () {
                        Get.to(() => ChatsScreen());
                      },
                      child: Icon(
                        Icons.send_outlined,
                        size: 35,
                      )),
                  if (chatController.notifications.value > 0)
                    Positioned(
                      top: 0,
                      left: 5,
                      child: Container(
                        height: 15,
                        width: 15,
                        child: Center(
                            child: Text(
                          chatController.notifications.value.toString(),
                          style: TextStyle(color: Colors.white, fontSize: 11),
                        )),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.red),
                      ),
                    )
                ],
              ),
              top: 15,
            )
          ],
        ),
        if (roomsController.currentRoom.value != null)
          InkWell(
            onTap: () {
              roomsController
                  .joinRoom(roomsController.currentRoom.value!.roomid!);
            },
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0XFF3F3A6B),
                    offset: Offset(0, 1),
                  )
                ],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    children: [
                      roomsController.allusers.length == 1
                          ? Container(
                              child: InkWell(
                                onTap: () {
                                  Get.to(
                                    () => ProfilePage(
                                      fromRoom: false,
                                    ),
                                  );
                                },
                                child: RoundImage(
                                  url:
                                      roomsController.allusers[0].profileImage!,
                                  txt: roomsController.allusers[0].username!,
                                  width: 45,
                                  height: 45,
                                  borderRadius: 20,
                                ),
                              ),
                            )
                          : Container(),
                      roomsController.allusers.length > 1
                          ? Wrap(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(left: 0),
                                  child: InkWell(
                                    onTap: () {
                                      Get.to(
                                        () => ProfilePage(
                                          fromRoom: false,
                                        ),
                                      );
                                    },
                                    child: RoundImage(
                                      url: roomsController
                                          .allusers[0].profileImage!,
                                      txt:
                                          roomsController.allusers[0].username!,
                                      width: 45,
                                      height: 45,
                                      borderRadius: 20,
                                    ),
                                  ),
                                ),
                                Container(
                                  child: InkWell(
                                    onTap: () {
                                      Get.to(
                                        () => ProfilePage(
                                          fromRoom: false,
                                        ),
                                      );
                                    },
                                    child: RoundImage(
                                      url: roomsController
                                          .allusers[1].profileImage!,
                                      txt:
                                          roomsController.allusers[1].username!,
                                      width: 45,
                                      height: 45,
                                      borderRadius: 20,
                                    ),
                                  ),
                                )
                              ],
                            )
                          : Container(),
                      roomsController.allusers.length > 2
                          ? RoundImage(
                              margin: EdgeInsets.only(left: 84),
                              width: 45,
                              height: 45,
                              borderRadius: 20,
                              url: "",
                              txt: "+" +
                                  (roomsController.allusers.length - 2)
                                      .toString(),
                            )
                          : Container(),
                    ],
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () async {
                      await roomsController.userLeft(
                          roomsController.currentRoom.value!.roomid!,
                          FirebaseAuth.instance.currentUser!.uid);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 10.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '✌🏾',
                              style: TextStyle(fontSize: 15.0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  buildBottomNav(context),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget buildBottomNav(BuildContext context) {
    if (roomsController.allusers.length == 0) {
      return Container();
    }
    int speakerIndex = roomsController.allusers.indexWhere((element) =>
        element.uid == myProfile.usermodel.value!.uid! &&
        element.usertype != "others");
    int allUsersIndex = roomsController.allusers
        .indexWhere((element) => element.uid == myProfile.usermodel.value!.uid);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: () {
            Get.to(() => PingUsers(
                  room: roomsController.currentRoom.value,
                ));
          },
          child: const Icon(CupertinoIcons.add_circled_solid, size: 40.0),
        ),
        SizedBox(
          width: 10,
        ),
        myProfile.usermodel.value!.uid ==
                roomsController.currentRoom.value!.ownerid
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
                        return StatefulBuilder(builder:
                            (BuildContext context, StateSetter mystate) {
                          return raisedHand(
                              context, roomsController.currentRoom.value!);
                        });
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
                      const Icon(CupertinoIcons.news, size: 30.0),
                      roomsController.currentRoom.value!.raisedhands!.length > 0
                          ? Positioned(
                              right: 0.6,
                              top: 0.8,
                              child: Container(
                                height: 18.0,
                                width: 18.0,
                                child: Center(
                                  child: Text(
                                    "${roomsController.currentRoom.value!.raisedhands!.length}",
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
        allUsersIndex != -1 &&
                roomsController.allusers[allUsersIndex].usertype == "others" &&
                (roomsController.currentRoom.value!.handsraisedby == 1 ||
                    roomsController.followedBySpeakersCheck(
                            roomsController.currentRoom.value!) ==
                        true)
            ? GestureDetector(
                onTap: () {
                  raisedHand(context, roomsController.currentRoom.value!);
                },
                child: Container(
                  padding: const EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[300],
                  ),
                  child: const Icon(CupertinoIcons.hand_raised, size: 30.0),
                ),
              )
            : Text(""),
        speakerIndex != -1
            ? GestureDetector(
                onTap: () {
                  //initiate raising a hand
                },
                child: Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[300],
                  ),
                  child: speakerIndex != -1 &&
                          roomsController.allusers[speakerIndex].callmute ==
                              true
                      ? const Icon(CupertinoIcons.mic_off, size: 30.0)
                      : const Icon(CupertinoIcons.mic_fill, size: 30.0),
                ),
              )
            : Text(""),
      ],
    );
  }

  showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )),
      builder: (context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Wrap(
            children: [
              LobbyBottomSheet(
                onChange: (String txt) {},
                onButtonTap: () async {
                  Navigator.pop(context);
                  roomsController.createRoom();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
