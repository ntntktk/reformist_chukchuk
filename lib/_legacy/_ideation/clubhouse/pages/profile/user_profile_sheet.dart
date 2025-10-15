import 'package:blur/blur.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/following_followers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_actions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

import '../../services/api_calls/api_calls.dart';

//ignore: must_be_immutable
class UserProfileSheet extends StatelessWidget {
  RoomUser? user;
  final Function()? openPage;

  UserProfileSheet({this.user, this.openPage});
  RoomsController roomsController = Get.find<RoomsController>();
  ChatController _chatController = Get.find<ChatController>();
  UserController userController = Get.find<UserController>();
  bool loading = true;
  int? currentuserindex;
  addBio(BuildContext context) {
    var biocontroller = TextEditingController();

    biocontroller.text = user!.bio!;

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
              builder:
                  (BuildContext context, ScrollController scrollController) {
                return Container(
                  padding: EdgeInsets.only(right: 20, left: 20, top: 30),
                  child: Column(
                    children: [
                      Text(
                        "Update your bio",
                        style: TextStyle(
                            fontSize: 21,
                            color: Colors.black,
                            letterSpacing: 0.6),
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
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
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
                        color: Style.Blue,
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                          UserApi().updateUser(
                              {"bio": biocontroller.text}, user!.uid!);
                          user!.bio = biocontroller.text;
                          Get.find<UserController>().usermodel.refresh();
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

  @override
  Widget build(BuildContext context) {
    bool isMe = user!.uid == FirebaseAuth.instance.currentUser!.uid;
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Container(
        decoration: BoxDecoration(
            color: Style.LightBrown,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            )),
        child: Stack(
          children: [
            Container(
              color: Theme.of(context).cardColor.withOpacity(0.2),
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                        onTap: () {
                          userActionSheet(context,
                              user: UserModel.fromJson(user!.toMap()),
                              room: roomsController.currentRoom.value,
                              fromRoom: true);
                        },
                        child: Icon(Icons.more_horiz)),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Stack(
                        children: [
                          InkWell(
                            onTap: () {
                              viewUserBigPhoto(context, user!.profileImage!);
                            },
                            child: RoundImage(
                              url: user!.profileImage!,
                              txtsize: 35,
                              txt: user!.firstname!,
                              width: 90,
                              height: 90,
                              borderRadius: 70,
                            ),
                          ),
                          if ((roomsController.userCanControl()) &&
                              roomsController.getStageUserIndex(
                                      uid: user!.uid!) !=
                                  -1)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: () {
                                  Get.find<RoomsController>()
                                      .muteUnmute(user!.uid!);
                                  Get.back();
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0XFF00FFB0),
                                  ),
                                  child: user!.callmute == true
                                      ? const Icon(
                                          CupertinoIcons.mic_off,
                                          size: 20.0,
                                          color: Colors.black,
                                        )
                                      : const Icon(
                                          CupertinoIcons.mic_fill,
                                          size: 20.0,
                                          color: Colors.black,
                                        ),
                                ),
                              ),
                            )
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                          Get.to(() => FollowingFollowers(
                              type: "followers", userid: user!.uid!));
                        },
                        child: Column(
                          children: [
                            Text(
                              user!.following!.length.toString(),
                              style: TextStyle(
                                  fontFamily: "LucidaGrande", fontSize: 23),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Following",
                              style: TextStyle(
                                  fontFamily: "LucidaGrande", fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                          Get.to(() => FollowingFollowers(
                              type: "following", userid: user!.uid!));
                        },
                        child: Column(
                          children: [
                            Text(
                              user!.followers!.length.toString(),
                              style: TextStyle(
                                  fontFamily: "LucidaGrande", fontSize: 23),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Followers",
                              style: TextStyle(
                                  fontFamily: "LucidaGrande", fontSize: 12),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    user!.getName(),
                    style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        fontFamily: "LucidaGrande",
                        color: Colors.black),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (isMe && user!.bio!.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: InkWell(
                            onTap: () {
                              addBio(context);
                            },
                            child: Text(
                              user!.bio!.isEmpty ? "Add a bio" : user!.bio!,
                              style: TextStyle(
                                  fontSize: 15,
                                  color: user!.bio!.isEmpty
                                      ? Colors.blue
                                      : Colors.white),
                            ),
                          ),
                        ),
                      if (user!.bio!.isNotEmpty)
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: InkWell(
                              onTap: () {
                                if (isMe) addBio(context);
                              },
                              child: Text(
                                user!.bio!,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontFamily: "LucidaGrande",
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (isMe == false)
                        Obx(
                          () => InkWell(
                            onTap: () {
                              if (userController.usermodel.value!.following!
                                      .indexWhere(
                                          (element) => element == user!.uid!) !=
                                  -1) {
                                userController.unFolloUser(
                                    UserModel.fromJson(user!.toMap()));
                              } else {
                                print(user!.toMap());
                                userController.folloUser(
                                    UserModel.fromJson(user!.toMap()));
                              }
                              userController.usermodel.refresh();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 17, vertical: 5),
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Style.Blue, width: 2),
                                  borderRadius: BorderRadius.circular(20),
                                  color: userController
                                          .usermodel.value!.blocked!
                                          .contains(user!.uid)
                                      ? Colors.yellow
                                      : Colors.transparent),
                              child: Text(
                                userController.usermodel.value!.following!
                                            .indexWhere((element) =>
                                                element == user!.uid!) !=
                                        -1
                                    ? "Following"
                                    : "Follow",
                                style: TextStyle(color: Style.Blue),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 24),
                  if (!isMe)
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          if (roomsController.userCanControl())
                            Column(
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                if (user!.usertype == "others")
                                  Container(
                                    margin: EdgeInsets.only(bottom: 20),
                                    child: CustomButton(
                                      minimumWidth:
                                          MediaQuery.of(context).size.width,
                                      color: Colors.grey[300]!,
                                      text: "Invite to speak",
                                      txtcolor: Colors.black87,
                                      fontSize: 13,
                                      onPressed: () async {
                                        Navigator.pop(context);

                                        roomsController.changeUserType(
                                            user!, "invite_speaker");
                                      },
                                    ),
                                  ),
                                if (user!.usertype == "moderator" ||
                                    user!.usertype == "speaker")
                                  Container(
                                    margin: EdgeInsets.only(bottom: 20),
                                    child: CustomButton(
                                      minimumWidth:
                                          MediaQuery.of(context).size.width,
                                      color: Colors.grey[200]!,
                                      text: "Move to Audience",
                                      txtcolor: Colors.black,
                                      fontSize: 13,
                                      onPressed: () async {
                                        Navigator.pop(context);

                                        roomsController.changeUserType(
                                            user!, "remove_speaker");
                                      },
                                    ),
                                  ),
                                // if (fromRoom == true)
                                if (user!.usertype == "speaker" &&
                                    roomsController.getRoomUserType(FirebaseAuth
                                            .instance.currentUser!.uid) ==
                                        "host")
                                  Container(
                                    margin: EdgeInsets.only(bottom: 20),
                                    child: CustomButton(
                                      minimumWidth:
                                          MediaQuery.of(context).size.width,
                                      color: Colors.grey[200]!,
                                      text: "Make Moderator",
                                      txtcolor: Colors.black,
                                      fontSize: 13,
                                      onPressed: () async {
                                        Navigator.pop(context);
                                        roomsController.changeUserType(
                                            user!, "make_moderator");
                                      },
                                    ),
                                  ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  if (!isMe)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (!isMe)
                          MaterialButton(
                            onPressed: () {
                              if (_chatController.chatUsers.indexWhere(
                                      (element) =>
                                          FirebaseAuth
                                              .instance.currentUser!.uid ==
                                          element.uid) ==
                                  -1)
                                _chatController.chatUsers
                                    .add(userController.usermodel.value!);

                              if (_chatController.chatUsers.indexWhere(
                                      (element) => element.uid == user!.uid) ==
                                  -1)
                                _chatController.chatUsers
                                    .add(UserModel.fromJson(user!.toMap()));

                              Get.to(() => ChatPage());
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            color: Colors.grey[300],
                            child: Row(
                              children: [
                                Icon(
                                  Icons.message_rounded,
                                  color: Colors.black87,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text("Message")
                              ],
                            ),
                            textColor: Colors.black,
                            padding: EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                          ),
                        SizedBox(width: 15),
                        Expanded(
                          child: MaterialButton(
                            elevation: 0,
                            onPressed: () => openPage!(),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            color: Colors.grey[300],
                            child: Text("View full profile"),
                            textColor: Colors.black,
                            padding: EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                          ),
                        ),
                      ],
                    )
                ],
              ),
            ).frosted(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              frostColor: Theme.of(context).cardColor,
              blur: 20,
            ),
          ],
        ),
      ),
    );
  }

  viewUserBigPhoto(BuildContext context, String imageurl) {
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
              builder:
                  (BuildContext context, ScrollController scrollController) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                            onTap: () => Get.back(),
                            child: Icon(
                              Icons.close,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Container(
                            height: 250,
                            width: 250,
                            decoration: BoxDecoration(
                              color: Colors.grey[350],
                              borderRadius: BorderRadius.circular(100),
                              image: imageurl.isNotEmpty
                                  ? DecorationImage(
                                      image: NetworkImage(imageurl),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                );
              });
        });
      },
    );
  }
}
