import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/follower_item.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../widgets/widgets.dart';
import '../profile/user_profile_page.dart';

//ignore: must_be_immutable
class AvailableToChat extends StatelessWidget {
  UserController myProfile = Get.find<UserController>();
  RoomsController roomsController = Get.find<RoomsController>();

  @override
  Widget build(BuildContext context) {
    myProfile.getUserMutualFollowers();
    return Scaffold(
      backgroundColor: Style.themeColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
        ),
        child: Column(
          children: [
            buildAvailableChatTitle(),
            SizedBox(
              height: 15,
            ),
            buildAvailableChatList(context),
          ],
        ),
      ),
    );
  }

  Widget buildAvailableChatTitle() {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'AVAILABLE TO CHAT',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Style.BlackFade),
          ),
          SizedBox(
            width: 15.0,
          ),
          Expanded(
            child: Container(
              height: 1,
              color: Style.BlackFade,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAvailableChatList(BuildContext context) {
    return Obx(() {
      if (myProfile.mutualfollowersloading.isTrue) {
        return Center(
          child: CircularProgressIndicator(),
        );
      }
      if (myProfile.mutualfollowers.length == 0) {
        return noDataWidget(
            "We list users whom you follow each other and are online that you can chat with here",
            fontsize: 16);
      }
      List<UserModel> users = myProfile.mutualfollowers;
      return ListView.separated(
        shrinkWrap: true,
        separatorBuilder: (lc, i) {
          return SizedBox(
            height: 15,
          );
        },
        physics: ScrollPhysics(),
        itemBuilder: (lc, index) {
          return FollowerItem(
            user: users[index],
            onProfileTap: () {
              myProfile.navigateToProfile(users[index].uid!);
              Get.to(() => ProfilePage(
                    fromRoom: false,
                  ));
            },
            onRoomButtonTap: () async {
              roomsController.allusers.clear();
              roomsController.usersToOpenRoomsWith.add(users[index]);
              roomsController.usersToOpenRoomsWith
                  .add(myProfile.usermodel.value!);
              await Get.find<RoomsController>()
                  .createRoom(roomType: "private", openToMembersOnly: false);
              await Permission.microphone.request();
            },
          );
        },
        itemCount: users.length,
      );
    });
  }
}
