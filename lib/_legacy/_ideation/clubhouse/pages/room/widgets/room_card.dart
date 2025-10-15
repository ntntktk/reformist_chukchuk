import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

import '../../../util/utils.dart';

class RoomCard extends StatelessWidget {
  final Room? room;
  final List<RoomUser>? users;
  final bool? homepage;

  const RoomCard({Key? key, this.room, this.users, this.homepage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              offset: Offset(0, 1),
            )
          ]),
      child: Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RoomTitle(room!, homepage: homepage!),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                buildProfileImages(),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildUserList(),
                      if (homepage == true) buildRoomInfo(users)
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProfileImages() {
    print(users!.length);
    return Stack(
      children: [
        users!.length > 1
            ? RoundImage(
                margin: const EdgeInsets.only(top: 15, left: 25),
                txt: users![1].firstname,
                url: users![1].profileImage!,
                txtsize: 14,
              )
            : Container(),
        RoundImage(
          url: users![0].profileImage!,
          txt: users![0].firstname,
          txtsize: 14,
        ),
      ],
    );
  }

  Widget buildRoomInfo(List<RoomUser>? users) {
    return Row(
      children: [
        Text(
          '${users!.where((element) => element.usertype == "others").length}',
          style: TextStyle(color: Colors.black87, fontSize: 12),
        ),
        Icon(
          Icons.supervisor_account,
          color: Colors.black87,
          size: 14,
        ),
        Text(
          '  /  ',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 10,
          ),
        ),
        Text(
          '${users.where((element) => element.usertype == "speaker" || element.usertype == "moderator" || element.usertype == "host").length}',
          style: TextStyle(color: Colors.black87, fontSize: 12),
        ),
        Icon(
          CupertinoIcons.chat_bubble_text,
          color: Colors.black87,
          size: 14,
        ),
      ],
    );
  }

  Widget buildUserList() {
    var len = users!.length > 4 ? 4 : users!.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < len; i++)
          Row(
            children: [
              Text(
                users![i].getName() != null ? users![i].getName() : "",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                width: 5,
              ),
              Icon(
                CupertinoIcons.chat_bubble_text,
                color: Colors.black87,
                size: 14,
              ),
            ],
          )
      ],
    );
  }
}
