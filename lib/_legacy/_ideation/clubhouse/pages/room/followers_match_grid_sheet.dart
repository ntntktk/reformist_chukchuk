import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/widgets.dart';

//ignore: must_be_immutable
class FollowerMatchGridPage extends StatelessWidget {
  final String? title;
  final bool? fromroom;
  final StateSetter? state;
  final StateSetter? customState;
  final room;

  FollowerMatchGridPage(
      {this.customState, this.state, this.title, this.fromroom, this.room});

  UserController userController = Get.find<UserController>();
  RoomsController roomsController = Get.find<RoomsController>();

  userclickCallBack(UserModel user) {
    var i = roomsController.usersToOpenRoomsWith
        .indexWhere((element) => element.uid == user.uid);
    if (i == -1) {
      roomsController.usersToOpenRoomsWith.add(user);
    } else {
      roomsController.usersToOpenRoomsWith.removeAt(i);
    }
    userController.filteredfollowers.refresh();
    userController.mutualfollowersloading.refresh();
    roomsController.usersToOpenRoomsWith.refresh();
  }

  @override
  Widget build(BuildContext context) {
    userController.getUserMutualFollowers();
    return Container(
      color: Style.themeColor,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title!,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                TextButton(
                    onPressed: () {
                      if (fromroom == true) {
                        String title =
                            userController.usermodel.value!.getName() +
                                " pinged you to join their Room" +
                                room.title!;
                        NotificationApi.sendNotification(
                            roomsController.usersToOpenRoomsWith
                                .map((element) => element.notificationtoken)
                                .toList(),
                            "Roomies Room Invite",
                            title,
                            "RoomScreen",
                            room.roomid!);
                      }
                      roomsController.usersToOpenRoomsWith.clear();
                      roomsController.usersToOpenRoomsWith.refresh();
                      Navigator.pop(context);
                    },
                    child: Text(
                      "DONE",
                      style: TextStyle(color: Colors.blueAccent, fontSize: 16),
                    ))
              ],
            ),
          ),
          Container(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8)),
              child: TextFormField(
                  style: TextStyle(color: Colors.black),
                  controller: roomsController.textControllerpingusers,
                  decoration: InputDecoration(
                      hintText: "Search",
                      labelStyle: TextStyle(color: Style.HintColor),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Style.HintColor,
                      ),
                      focusedBorder: InputBorder.none,
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Style.HintColor)),
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      userController.filteredfollowers.value = userController
                          .mutualfollowers
                          .where((p0) => p0.getName().contains(value))
                          .toList();
                    } else {
                      userController.filteredfollowers.value =
                          userController.mutualfollowers;
                    }
                    userController.filteredfollowers.refresh();
                  })),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Obx(() {
                if (userController.mutualfollowersloading.isTrue) {
                  return Center(child: CircularProgressIndicator());
                }
                if (userController.filteredfollowers.length == 0) {
                  return Center(
                      child: Text(
                    "No users who you follow each others",
                    style: TextStyle(color: Colors.black),
                  ));
                }
                return GridView.builder(
                  itemCount: userController.filteredfollowers.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3),
                  itemBuilder: (BuildContext context, int index) {
                    return userWidgetWithInfo(
                        user: userController.filteredfollowers[index],
                        selected: roomsController.usersToOpenRoomsWith
                                    .indexWhere((element) =>
                                        element.uid ==
                                        userController
                                            .filteredfollowers[index].uid) !=
                                -1
                            ? true
                            : false,
                        clickCallBack: userclickCallBack);
                    // }
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // List<UserModel>? _buildSearchList(String userSearchTerm) {
  //   List<UserModel> _searchList = [];
  //
  //   if (userSearchTerm.isEmpty) {
  //     return userController.mutualfollowers;
  //   }
  //   for (int i = 0; i < userController.mutualfollowers.length; i++) {
  //     String name = userController.mutualfollowers[i].getName();
  //     if (name.toLowerCase().contains(userSearchTerm.toLowerCase())) {
  //       _searchList.add(userController.mutualfollowers[i]);
  //     }
  //   }
  //   print("_searchList ${_searchList.length}");
  //   userController.mutualfollowers.refresh();
  //   return _searchList;
  // }
}
