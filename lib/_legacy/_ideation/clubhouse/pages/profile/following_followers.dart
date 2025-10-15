import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/noitem_widget.dart';

//ignore: must_be_immutable
class FollowingFollowers extends StatelessWidget {
  final String type;
  final String userid;

  FollowingFollowers({Key? key, required this.type, required this.userid});
  UserController userController = Get.find<UserController>();
  QuerySnapshot? querySnapshot;
  @override
  Widget build(BuildContext context) {
    userController.getMyFollowing(userid, type);
    return Scaffold(
      backgroundColor: Style.LightBrown,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
        backgroundColor: Style.LightBrown,
        title: Text(
          type == "z" ? "Followers" : "Following",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
        ),
        child: Obx(
          () {
            if (userController.loadingmyfollowing.isTrue)
              return Center(
                child: CircularProgressIndicator(
                  backgroundColor: Colors.transparent,
                ),
              );
            if (userController.myfollowing.length == 0)
              return noDataWidget("No Followers yet", colors: Colors.black);
            if (userController.myfollowing.length > 0)
              return Container(
                child: ListView.separated(
                    itemCount: userController.myfollowing.length,
                    // controller: _scrollController,
                    shrinkWrap: true,
                    separatorBuilder: (lc, i) {
                      return SizedBox(
                        height: 15,
                      );
                    },
                    physics: ScrollPhysics(),
                    itemBuilder: (lc, index) {
                      return singleItem(userController.myfollowing[index]);
                    }),
              );
            return Container();
          },
        ),
      ),
    );
  }

  Widget singleItem(UserModel user) {
    return InkWell(
      onTap: () async {
        Get.find<UserController>().navigateToProfile(user.uid!);

        Get.to(
          () => ProfilePage(
            fromRoom: false,
          ),
        );
      },
      child: Container(
        child: Row(
          children: [
            UserProfileImage(
              user: user,
              txt: user.firstname,
              width: 45,
              height: 45,
              txtsize: 16,
              borderRadius: 18,
              clickacle: false,
            ),
            SizedBox(
              width: 16,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.firstname!,
                    textScaleFactor: 1,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  Text(
                    user.bio!,
                    textScaleFactor: 1,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 16,
            ),
            // if (FirebaseAuth.instance.currentUser!.uid != user.uid)
            //   FollowButton(
            //     isFollowing: user.following!
            //         .contains(FirebaseAuth.instance.currentUser!.uid),
            //     onTap: () {
            //       if (user.following!
            //           .contains(FirebaseAuth.instance.currentUser!.uid)) {
            //         user.following!
            //             .remove(FirebaseAuth.instance.currentUser!.uid);
            //         Get.find<UserController>()..unFolloUser(user);
            //       } else {
            //         user.following!.add(FirebaseAuth.instance.currentUser!.uid);
            //         Get.find<UserController>().folloUser(user);
            //       }
            //     },
            //   ),
          ],
        ),
      ),
    );
  }
}
