import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/user_model.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';

import '../controllers/controllers.dart';
import '../pages/profile/user_profile_page.dart';

Widget singleItem(UserModel user, {Function? callBack}) {
  UserController userController = Get.find<UserController>();
  return InkWell(
    onTap: () async {
      await Get.find<UserController>().navigateToProfile(user.uid!);
      Get.to(
        () => ProfilePage(
          fromRoom: false,
        ),
      );
    },
    child: Padding(
      padding: const EdgeInsets.only(top: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UserProfileImage(
            user: user,
            txt: user.firstname!,
            width: 45,
            height: 45,
            txtsize: 16,
            borderRadius: 18,
            clickacle: false,
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.getName(),
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
              ),
              SizedBox(
                height: 3,
              ),
              Text(
                user.bio!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
              ),
            ],
          ),
          Spacer(),
          Obx(
            () => InkWell(
              onTap: callBack != null
                  ? () => callBack(user)
                  : () {
                      if (userController.usermodel.value!.following!
                              .indexWhere((element) => element == user.uid!) !=
                          -1) {
                        userController.unFolloUser(user);
                      } else {
                        userController.folloUser(user);
                      }
                    },
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.blue),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 13),
                  child: Text(
                    userController.usermodel.value!.following!
                            .contains(user.uid)
                        ? "Following"
                        : "Follow",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    ),
  );
}
