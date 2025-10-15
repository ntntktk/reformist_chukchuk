import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/followers_match_grid_sheet.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

class PingUsers extends StatefulWidget {
  final Room? room;
  final StateSetter? customState;

  PingUsers({this.room, this.customState});

  @override
  _PingUsersState createState() => _PingUsersState();
}

class _PingUsersState extends State<PingUsers> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            "assets/images/bg.png",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Style.LightBrown,
          iconTheme: IconThemeData(color: Colors.black),
          elevation: 5,
        ),
        body: FollowerMatchGridPage(
          title: invitefriendsstr,
          fromroom: true,
          room: widget.room,
          customState: widget.customState,
        ),
      ),
    );
  }
}
