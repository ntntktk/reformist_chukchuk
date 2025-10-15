import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/select_hsost_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/add_co_host.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:intl/intl.dart';

import '../../models/models.dart';

//ignore: must_be_immutable
class NewUpcomingRoom extends StatelessWidget {
  Event? roomm;
  String? from;
  Club? club;

  NewUpcomingRoom({this.roomm, this.from, this.club});

  EventController eventController = Get.find<EventController>();

  userClickCallBack(UserModel user) {
    print(
        eventController.hosts.indexWhere((element) => element.uid == user.uid));
    if (eventController.hosts
            .indexWhere((element) => element.uid == user.uid) ==
        -1) {
      eventController.loading.value = true;
      eventController.hosts.add(user);
      eventController.hosts.refresh();
      eventController.loading.value = false;
    }
  }

  void addCoHost(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )),
      builder: (context) {
        return AddCoHostScreen(clickCallback: userClickCallBack);
      },
    ).whenComplete(() {});
  }

  setselectedclub(Club cluby) {
    eventController.club.value = cluby;
  }

  @override
  Widget build(BuildContext context) {
    if (roomm != null) {
      eventController.eventtitlecontroller.value!.text = roomm!.title!;
      eventController.descriptioncontroller.value!.text = roomm!
          .description!; // DateTime.fromMillisecondsSinceEpoch(roomm.eventtime).hour.toString()+":"+DateTime.fromMillisecondsSinceEpoch(roomm.eventtime).minute.toString();
      eventController.hosts.value = roomm!.users!;
      eventController.timeInMillis.value = roomm!.eventdate!;
      eventController.timeseconds.value = roomm!.eventtime!;
      eventController.openToMembersOnly.value = roomm!.openToMembersOnly!;
      eventController.privateRoom.value =
          roomm!.users!.length > 1 ? true : false;
      eventController.eventMembers.value = roomm!.users!;
      //
      if (roomm!.clubId!.isNotEmpty) {
        Get.find<ClubController>().getClubById(roomm!.clubId!);
        eventController.club.value =
            Get.find<ClubController>().currentClub.value;
      }
    } else {
      eventController.eventtitlecontroller.value!.text = "";
      eventController.descriptioncontroller.value!.text = "";
      eventController.timeInMillis.value = 0;
      eventController.timeseconds.value = 0;
      eventController.openToMembersOnly.value = false;
      eventController.privateRoom.value = false;
      eventController.eventMembers.value = [];
      eventController.club.value = club;
      if (eventController.hosts.indexWhere((element) =>
              element.uid == FirebaseAuth.instance.currentUser!.uid) ==
          -1)
        Get.find<EventController>()
            .hosts
            .add(Get.find<UserController>().usermodel.value!);
    }

    return Scaffold(
      backgroundColor: Style.themeColor,
      body: Obx(
        () => Container(
          padding:
              const EdgeInsets.only(top: 30, right: 20, left: 20, bottom: 20),
          child: eventController.loading.isTrue
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                    fontSize: 20, color: Style.AccentGreen),
                              ),
                            ),
                            Text(
                              "NEW EVENT",
                              style: TextStyle(
                                fontSize: 21,
                                color: Colors.black,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                if (roomm != null) {
                                  eventController.saveEvent(roomm: roomm);
                                } else {
                                  eventController.saveEvent();
                                }
                              },
                              child: Text(
                                roomm != null ? "Update" : "Publish",
                                style: TextStyle(
                                    fontSize: 20, color: Colors.green),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                          decoration: new BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: TextFormField(
                                  controller: eventController
                                      .eventtitlecontroller.value,
                                  maxLength: null,
                                  decoration: InputDecoration(
                                      hintStyle: TextStyle(
                                          fontSize: 16, color: Colors.black54),
                                      hintText: "Event Name",
                                      border: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      disabledBorder: InputBorder.none),
                                  keyboardType: TextInputType.text,
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.black),
                                ),
                              ),
                              Divider(color: Colors.grey),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Center(
                                    child: Text(
                                      "With: ",
                                      style: (TextStyle(
                                          fontSize: 18, color: Colors.black)),
                                    ),
                                  ),
                                  Expanded(
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      physics: ScrollPhysics(),
                                      itemBuilder: (lc, index) {
                                        return Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      RoundImage(
                                                        url: eventController
                                                            .hosts[index]
                                                            .profileImage!,
                                                        txt: eventController
                                                            .hosts[index]
                                                            .firstname!,
                                                        txtsize: 10,
                                                        width: 30,
                                                        height: 30,
                                                        borderRadius: 15,
                                                      ),
                                                      SizedBox(
                                                        width: 10,
                                                      ),
                                                      Text(
                                                        eventController
                                                            .hosts[index]
                                                            .getName(),
                                                        style: (TextStyle(
                                                            fontSize: 16,
                                                            color:
                                                                Colors.black)),
                                                      ),
                                                    ],
                                                  ),
                                                  if (Get.find<UserController>()
                                                          .usermodel
                                                          .value!
                                                          .uid !=
                                                      eventController
                                                          .hosts[index].uid)
                                                    InkWell(
                                                        onTap: () {
                                                          eventController.hosts
                                                              .removeAt(index);
                                                        },
                                                        child: Icon(
                                                            Icons.cancel,
                                                            color:
                                                                Colors.black))
                                                ],
                                              ),
                                            ),
                                            if (eventController.hosts.length -
                                                    1 !=
                                                index)
                                              Divider(color: Colors.grey)
                                          ],
                                        );
                                      },
                                      itemCount: eventController.hosts.length,
                                    ),
                                  ),
                                ],
                              ),
                              Divider(color: Colors.grey),
                              InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(15),
                                      topRight: Radius.circular(15),
                                    )),
                                    builder: (context) {
                                      return AddCoHostScreen(
                                          clickCallback: userClickCallBack);
                                    },
                                  ).whenComplete(() {});
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 15, top: 10),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Add a Co-host or Guest",
                                        style: (TextStyle(
                                            fontSize: 16, color: Colors.black)),
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_right_rounded,
                                        size: 30,
                                        color: Colors.black54,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        decoration: new BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        margin: EdgeInsets.symmetric(horizontal: 1),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                eventController.showtimecalendarpicker.value =
                                    !eventController
                                        .showtimecalendarpicker.value;
                                eventController.showdatecalendarpicker.value =
                                    false;
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Date",
                                      style: TextStyle(
                                          fontSize: 21,
                                          fontFamily: "RobotoLight",
                                          color: Colors.black),
                                    ),
                                    Text(
                                        eventController.timeInMillis.value == 0
                                            ? "Today"
                                            : DateFormat("dd-MM-yyyy")
                                                .format(DateTime
                                                    .fromMillisecondsSinceEpoch(
                                                        eventController
                                                            .timeInMillis
                                                            .value))
                                                .toString(),
                                        style: TextStyle(
                                            fontSize: 21,
                                            fontFamily: "RobotoLight",
                                            color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Divider(),
                            SizedBox(
                              height: 5,
                            ),
                            eventController.showtimecalendarpicker.isTrue
                                ? Container(
                                    height: 300,
                                    child: CupertinoDatePicker(
                                      initialDateTime: roomm != null
                                          ? DateTime.fromMillisecondsSinceEpoch(
                                              roomm!.eventdate!)
                                          : DateTime.now()
                                              .add(Duration(hours: 2)),
                                      use24hFormat: false,
                                      onDateTimeChanged: (val) {
                                        eventController.timeInMillis.value =
                                            val.millisecondsSinceEpoch;
                                      },
                                      mode: CupertinoDatePickerMode.date,
                                    ),
                                  )
                                : Container(),
                            InkWell(
                              onTap: () {
                                eventController.showdatecalendarpicker.value =
                                    !eventController
                                        .showdatecalendarpicker.value;
                                eventController.showtimecalendarpicker.value =
                                    false;
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Time",
                                      style: TextStyle(
                                          fontSize: 21,
                                          fontFamily: "RobotoLight",
                                          color: Colors.black),
                                    ),
                                    Text(
                                        eventController.timeseconds.value == 0
                                            ? DateFormat("hh:mma")
                                                .format(DateTime.now()
                                                    .add(Duration(hours: 2)))
                                                .toString()
                                            : DateFormat("hh:mma")
                                                .format(DateTime
                                                    .fromMillisecondsSinceEpoch(
                                                        eventController
                                                            .timeseconds.value))
                                                .toString(),
                                        style: TextStyle(
                                            fontSize: 21,
                                            fontFamily: "RobotoLight",
                                            color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ),
                            eventController.showdatecalendarpicker.isTrue
                                ? Container(
                                    height: 300,
                                    child: CupertinoDatePicker(
                                      initialDateTime: roomm != null
                                          ? DateTime.fromMillisecondsSinceEpoch(
                                              roomm!.eventtime!)
                                          : DateTime.now()
                                              .add(Duration(hours: 2)),
                                      use24hFormat: false,
                                      onDateTimeChanged: (val) {
                                        eventController.timeseconds.value =
                                            val.millisecondsSinceEpoch;
                                      },
                                      mode: CupertinoDatePickerMode.time,
                                    ),
                                  )
                                : Container(),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        color: Colors.white,
                        elevation: 2,
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                    isScrollControlled: true,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(15.0)),
                                    ),
                                    context: context,
                                    builder: (context) {
                                      return SelectHostClub(
                                          selectedClubs:
                                              eventController.club.value,
                                          setSelectedClubs: setselectedclub);
                                    });
                              },
                              child: Container(
                                padding: EdgeInsets.only(
                                    left: 20, right: 20, top: 15),
                                width: double.infinity,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "Host Club ",
                                        style: (TextStyle(
                                            fontSize: 18, color: Colors.black)),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          eventController.club.value != null
                                              ? eventController
                                                  .club.value!.title!
                                              : "None",
                                          style: (TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey,
                                          )),
                                          softWrap: true,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_right_rounded,
                                          size: 30,
                                          color: Style.HintColor,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Divider(),
                            if (eventController.club.value != null)
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Open to Members Only",
                                      style: (TextStyle(
                                          fontSize: 18, color: Colors.black)),
                                    ),
                                    Switch(
                                      value: eventController
                                          .openToMembersOnly.value,
                                      onChanged: (value) {
                                        eventController
                                            .openToMembersOnly.value = value;
                                      },
                                      activeTrackColor: Colors.lightGreenAccent,
                                      activeColor: Colors.green,
                                    ),
                                  ],
                                ),
                              )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        decoration: new BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        height: 200,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: TextFormField(
                          controller:
                              eventController.descriptioncontroller.value,
                          maxLines: null,
                          decoration: InputDecoration(
                              hintStyle: TextStyle(
                                fontSize: 20,
                              ),
                              hintText: 'Description',
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              fillColor: Colors.white),
                          keyboardType: TextInputType.multiline,
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      roomm == null
                          ? Container()
                          : InkWell(
                              onTap: () {
                                var alert = new CupertinoAlertDialog(
                                  title: new Text('Are you sure?'),
                                  content: new Text(
                                      'deleting this event will remove it from upcoming for all users'),
                                  actions: <Widget>[
                                    new CupertinoDialogAction(
                                        child: const Text('Delete Event'),
                                        isDestructiveAction: true,
                                        onPressed: () async {
                                          Navigator.pop(context);
                                          Navigator.pop(context);
                                          eventController.savingevent.value =
                                              true;
                                          await UpcomingRoomApi()
                                              .deleteUpcoming(roomm!.roomid!);

                                          eventController.savingevent.value =
                                              false;
                                        }),
                                    new CupertinoDialogAction(
                                        child: const Text('Never Mind'),
                                        isDefaultAction: true,
                                        onPressed: () {
                                          Navigator.pop(context);
                                        }),
                                  ],
                                );
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return alert;
                                    });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: Colors.white),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Delete Event",
                                        style: (TextStyle(
                                            fontSize: 16, color: Colors.red)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
