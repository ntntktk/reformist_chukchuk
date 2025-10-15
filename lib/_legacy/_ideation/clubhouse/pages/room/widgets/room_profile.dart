import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_sheet.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_image.dart';

import '../../../widgets/widgets.dart';

//ignore: must_be_immutable
class RoomProfile extends StatelessWidget {
  final RoomUser? user;
  final AnimationController? animationController;
  final double? size;
  final Color? bordercolor;
  final double? opacity;

  RoomProfile(
      {Key? key,
      this.user,
      this.animationController,
      this.size,
      this.bordercolor = const Color(0xFFFFFFFF),
      this.opacity = 1})
      : super(key: key);

  bool short = true;

  listener(shor) {
    short = !shor;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            InkWell(
              onTap: () => open(
                  context,
                  UserProfileSheet(
                      user: user,
                      openPage: () {
                        Get.find<UserController>()
                            .navigateToProfile(user!.uid!);
                        return open(context, ProfilePage());
                      })),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                      color: bordercolor ?? Color(0xFFFFFFFF),
                      width: user!.usertype == "others" ? 0 : 5),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(size! / 2 - size! / 30),
                      topRight: Radius.circular(size! / 2 - size! / 30),
                      bottomRight: Radius.circular(size! / 2 - size! / 30),
                      bottomLeft: Radius.circular(size! / 2 - size! / 30)),
                ),
                child: RoundImage(
                  url: user!.profileImage!,
                  txt: user!.firstname!,
                  width: size!,
                  height: size!,
                  txtsize: 21,
                  borderRadius: 30,
                  opacity: opacity!,
                ),
              ),
            ),
            // buildNewBadge(true),
            if (user!.usertype != "others") buildMuteBadge(user!.callmute!),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (user!.usertype == "moderator") buildModeratorBadge(true),
              if (user!.usertype == "host") buildModeratorBadge(false),
              Text(
                user!.firstname!,
                style: TextStyle(color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildModeratorBadge(bool isModerator) {
    return Container(
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: isModerator ? Style.AccentRed : Style.AccentGreen,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Icon(
        Icons.star,
        color: Colors.white,
        size: 12,
      ),
    );
  }

  Widget buildMuteBadge(bool isMute) {
    return Positioned(
        right: 0,
        bottom: 0,
        child: Container(
          width: 25,
          height: 25,
          padding: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                offset: Offset(0, 1),
              )
            ],
          ),
          child: isMute
              ? Icon(
                  CupertinoIcons.mic_off,
                  size: 15,
                )
              : Icon(
                  CupertinoIcons.mic,
                  size: 15,
                ),
        ));
  }

  Widget buildNewBadge(bool isNewUser) {
    return Positioned(
      left: 0,
      bottom: 0,
      child: isNewUser
          ? Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    offset: Offset(0, 1),
                  )
                ],
              ),
              child: Text(
                '🎉',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )
          : Container(),
    );
  }

  static open(BuildContext context, Widget sheet) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Style.DarkBlue,
      builder: (context) => sheet,
    );
  }
}
