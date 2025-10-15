import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/event_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/widgets/event_bottomsheet.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:intl/intl.dart';

//ignore: must_be_immutable
class EventCard extends StatelessWidget {
  final Event? event;

  EventCard({
    Key? key,
    @required this.event,
  }) : super(key: key);

  bool loading = false;
  allWordsCapitilize(String str) {
    return str = str.splitMapJoin(RegExp(r'\w+'),
        onMatch: (m) =>
            '${m.group(0)}'.substring(0, 1).toUpperCase() +
            '${m.group(0)}'.substring(1).toLowerCase(),
        onNonMatch: (n) => ' ');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        upcomingroomBottomSheet(context, event!, loading, false);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat("h:mm a").format(
                      DateTime.fromMillisecondsSinceEpoch(event!.eventtime!)),
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontFamily: "InterBold"),
                ),
                event!.userid != FirebaseAuth.instance.currentUser!.uid
                    ? InkWell(
                        child: Icon(
                          CupertinoIcons.bell,
                          size: 35,
                          color: event!.tobenotifiedusers!.indexWhere(
                                      (element) =>
                                          element ==
                                          FirebaseAuth
                                              .instance.currentUser!.uid) !=
                                  -1
                              ? Colors.red
                              : Colors.black,
                        ),
                        onTap: () async {
                          if (event!.tobenotifiedusers!.indexWhere((element) =>
                                  element ==
                                  FirebaseAuth.instance.currentUser!.uid) ==
                              -1) {
                            await Get.find<EventController>()
                                .addUsertoEvent(event!);
                            event!.tobenotifiedusers!
                                .add(FirebaseAuth.instance.currentUser!.uid);
                          } else {
                            await Get.find<EventController>()
                                .removeUserFromEvent(event!);
                            event!.tobenotifiedusers!.removeWhere((item) =>
                                item == FirebaseAuth.instance.currentUser!.uid);
                          }
                          print(event!.tobenotifiedusers!.length);
                        },
                      )
                    : Container(),
              ],
            ),
            Text(allWordsCapitilize(event!.title!),
                style: TextStyle(
                    fontSize: 16.0,
                    fontFamily: "InterBold",
                    color: Colors.black)),
            event!.clubName!.isNotEmpty
                ? Container(
                    height: MediaQuery.of(context).size.height * 0.02,
                    child: Row(
                      children: [
                        Text(
                          "From ",
                          style: TextStyle(
                              color: Style.AccentGrey,
                              fontSize: 12,
                              fontFamily: "InterBold"),
                        ),
                        Text(
                          event!.clubName!,
                          style: TextStyle(
                              color: Style.AccentGrey,
                              fontSize: 12,
                              fontFamily: "InterBold"),
                        ),
                        Text(
                          ", ",
                          style: TextStyle(
                              color: Style.AccentGrey,
                              fontSize: 12,
                              fontFamily: "InterBold"),
                        ),
                      ],
                    ),
                  )
                : Container(),
            SizedBox(
              height: 5,
            ),
            event!.users!.length == 0
                ? Container()
                : Container(
                    height: 43,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: event!.users!
                          .map((e) => Container(
                                margin: EdgeInsets.only(right: 5),
                                child: UserProfileImage(
                                  user: e,
                                  height: 40,
                                  borderRadius: 18,
                                  width: 43,
                                ),
                              ))
                          .toList(),
                    ),
                  ),
            SizedBox(
              height: 5,
            ),
            Wrap(
              children: [
                Text(
                  "W/",
                  style: TextStyle(
                      fontStyle: FontStyle.italic, color: Colors.black87),
                ),
                ...event!.users!
                    .map((e) => Text(
                          "${e.firstname} ${e.lastname}, ",
                          style: TextStyle(
                              fontStyle: FontStyle.italic,
                              color: Colors.black87),
                        ))
                    .toList(),
              ],
            ),
            Text(
              event!.description!,
              style: TextStyle(
                  fontSize: 14,
                  fontFamily: "InterLight",
                  color: Colors.black87),
            )
          ],
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
