import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/widgets/text_with_show_more.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

import '../../../services/api_calls/api_calls.dart';

Future<void> addTopicDialog(BuildContext context, Room room) async {
  var _textFieldController = TextEditingController();
  _textFieldController.text = room.title!;

  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Style.AccentBrown,
          content: TextField(
            style: TextStyle(color: Colors.white),
            onChanged: (value) {},
            controller: _textFieldController,
            decoration: InputDecoration(
                hintText: "write topic here",
                hintStyle: TextStyle(color: Style.HintColor, fontSize: 12)),
          ),
          actions: <Widget>[
            TextButton(
              child: Container(
                  color: Style.AccentBlue,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  child: Text(
                    'UPDATE ROOM TITLE',
                    style: TextStyle(color: Colors.black),
                  )),
              onPressed: () async {
                Get.back();
                await RoomsApi().updateRoom(
                    {"title": _textFieldController.text}, room.roomid!);
              },
            ),
          ],
        );
      });
}

class RoomTitle extends StatefulWidget {
  @override
  _RoomTitleState createState() => _RoomTitleState();

  final Room room;
  final bool homepage;

  RoomTitle(this.room, {this.homepage = false});
}

class _RoomTitleState extends State<RoomTitle> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.room.title!.isNotEmpty)
          InkWell(
              onTap: () {
                if (widget.room.ownerid ==
                        Get.find<UserController>().usermodel.value!.uid &&
                    widget.homepage == false)
                  addTopicDialog(context, widget.room);
              },
              child: widget.homepage == true
                  ? Text(
                      widget.room.title!,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black),
                      maxLines: 2,
                    )
                  : TextWithShowMore(widget.room.title, Colors.black)),
        if (widget.room.clubId!.isNotEmpty)
          CategoryRow(
            category: widget.room.clubName,
            clubid: widget.room.clubId,
            color: Style.indigo,
          )
      ],
    );
  }
}
