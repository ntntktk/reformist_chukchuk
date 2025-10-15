import 'package:lms_app/_legacy/_ideation/clubhouse/models/user_model.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FollowerItem extends StatelessWidget {
  final UserModel? user;
  final Function? onProfileTap;
  final Function? onRoomButtonTap;

  const FollowerItem(
      {Key? key, this.user, this.onProfileTap, this.onRoomButtonTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            onProfileTap!();
          },
          child: Stack(
            children: [
              RoundImage(
                url: user!.profileImage!,
                txt: user!.firstname,
                txtsize: 12,
                borderRadius: 15,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  height: 13,
                  width: 13,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: user!.online == true
                          ? Style.AccentGreen
                          : Colors.green[100],
                      border: Border.all(width: 1, color: Colors.white)),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          width: 8,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user!.getName(),
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              if (user!.online == false)
                Text(
                  timeAgoSinceDate(DateFormat("dd-MM-yyyy h:mma").format(
                      DateTime.fromMicrosecondsSinceEpoch(
                          user!.lastAccessTime!))),
                  style: TextStyle(
                    color: Style.DarkBrown,
                  ),
                ),
            ],
          ),
        ),
        Container(
          height: 35,
          child: CustomButton(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
            ),
            onPressed: () {
              onRoomButtonTap!();
            },
            color: Style.Blue,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Text(
                    '+ Room',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Icon(
                    Icons.lock,
                    color: Colors.white,
                    size: 15,
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
