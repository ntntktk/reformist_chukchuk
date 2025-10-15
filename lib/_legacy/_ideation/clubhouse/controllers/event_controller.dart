import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/events_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:intl/intl.dart';

import '../models/models.dart';
import '../services/api_calls/notification_api.dart';
import '../widgets/widgets.dart';

class EventController extends GetxController {
  RxList<UserModel> hosts = RxList([]);
  RxList<UserModel> selectedusers = RxList([]);
  RxList<UserModel> eventMembers = RxList([]);

  Rxn<Club> club = Rxn(null);
  RxString clubName = RxString("");
  RxString clubId = RxString("");

  Rxn<TextEditingController> eventtitlecontroller =
      Rxn(TextEditingController());
  Rxn<TextEditingController> descriptioncontroller =
      Rxn(TextEditingController());
  RxInt timeseconds = RxInt(0);

  RxInt timeInMillis = RxInt(0);
  RxBool openToMembersOnly = RxBool(false);
  RxBool paidRoom = RxBool(false);
  RxBool privateRoom = RxBool(false);
  RxBool savingevent = RxBool(false);
  RxBool showdatecalendarpicker = RxBool(false);
  RxBool publish = RxBool(false);
  RxBool loading = RxBool(false);
  RxBool showtimecalendarpicker = RxBool(false);

  RxBool refreshing = RxBool(false);
  RxList<Event> upcomingrooms = RxList([]);
  RxString eventstype = RxString("all");
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  getEvents() async {
    refreshing.value = true;
    upcomingrooms.clear();
    QuerySnapshot? upcomingroos =
        await UpcomingRoomApi().getUpcomingEvents(eventstype.value);
    upcomingroos!.docs.forEach((e) async {
      QuerySnapshot userrs = await UpcomingRoomApi().getEventUsers(e.id);
      Event u = Event.fromJson(e);
      u.users!.addAll(userrs.docs
          .map((e) => UserModel.fromJson(e.data() as Map<String, dynamic>))
          .toList());
      upcomingrooms.add(u);
    });
    print(upcomingrooms.length);
    refreshing.value = false;
  }

  addUser(List<Map<String, dynamic>> body, String clubid) {
    body.forEach((element) {
      UpcomingRoomApi().addEventUser(element, clubid);
    });
  }

  updateEvent(Map<String, dynamic> data, Event roomm) {
    loading.value = true;
    UpcomingRoomApi().updateUpcoming(data, roomm.roomid!);
    loading.value = false;
  }

  void saveEvent({Event? roomm}) {
    if (eventtitlecontroller.value!.text.isEmpty) {
      topTrayPopup("enter event title");
      return;
    }
    savingevent.value = true;

    if (timeInMillis.value == 0) {
      DateTime now = DateTime.now();
      timeInMillis.value = now.millisecondsSinceEpoch;
    }
    if (timeseconds.value == 0) {
      timeseconds.value =
          DateTime.now().add(Duration(hours: 2)).millisecondsSinceEpoch;
    }

    var date = DateFormat("yyyy-MM-dd")
        .format(DateTime.fromMillisecondsSinceEpoch(timeInMillis.value));

    var time = DateFormat("HH:mm")
        .format(DateTime.fromMillisecondsSinceEpoch(timeseconds.value));
    DateTime combinedDate =
        DateTime.parse(date.toString() + " " + time.toString());

    hosts.forEach((element) {
      eventMembers.add(element);
    });

    NotificationApi.sendNotification(
        eventMembers.map((element) => element.notificationtoken!).toList(),
        "Event calendar for $date - $time ${eventtitlecontroller.value!.text}",
        descriptioncontroller.value!.text,
        "UpcomingRoomScreen",
        "");

    var data = {
      "title": eventtitlecontroller.value!.text,
      "start_date": combinedDate.millisecondsSinceEpoch,
      "eventdatetimestamp": combinedDate.millisecondsSinceEpoch,
      "eventtimetimestamp": combinedDate.millisecondsSinceEpoch,
      "openToMembersOnly": openToMembersOnly.value,
      "clubId": club.value != null ? club.value!.id! : "",
      "clubName": club.value != null ? club.value!.title : "",
      "users": eventMembers.map((i) => i.toMap(newitem: false)).toList(),
      "description": descriptioncontroller.value!.text,
      "userid": Get.find<UserController>().usermodel.value!.uid,
      "status": "pending",
      "published_date": DateTime.now().millisecondsSinceEpoch,
      "private": openToMembersOnly.value,
    };

    if (roomm != null) {
      updateEvent(data, roomm);
      //update club with the room attached to it
      if (club.value != null) {
        ClubApi().addRoomForClub(club.value!.id!, roomm.roomid!);
      }
      getEvents();
    } else {
      add(data);
    }
    Get.back();

    // save activity to hosts
    var activity = {
      "imageurl": Get.find<UserController>().usermodel.value!.profileImage,
      "name": Get.find<UserController>().usermodel.value!.getName(),
      "message":
          "Scheduled '${eventtitlecontroller.value!.text}' for $date - $time",
      "time": DateTime.now().microsecondsSinceEpoch,
      "type": "upcomingroom",
      "actionkey": roomm!.roomid!,
    };

    Get.find<UserController>().myfollowing.forEach((element) {
      activity["to"] = element;
      Get.find<ActivityController>().addActivity(data);
    });

    timeInMillis.value = 0;
    timeseconds.value = 0;
    descriptioncontroller.value!.text = "";
    eventtitlecontroller.value!.text = "";
    hosts.clear();
    club.value = null;
    publish.value = false;

    savingevent.value = false;
    // get new events
    getEvents();
  }

  add(upcomingData) async {
    DocumentReference ref = await UpcomingRoomApi().saveUpcoming(upcomingData);

    String datedisplayy = DateFormat("dd, MM yyyy")
        .format(DateTime.fromMillisecondsSinceEpoch(
            upcomingData["eventdatetimestamp"]))
        .toString();
    String timedisplayy = DateFormat("h:mma")
        .format(DateTime.fromMillisecondsSinceEpoch(
            upcomingData["eventtimetimestamp"]))
        .toString();

    var data = {
      "imageurl": Get.find<UserController>().usermodel.value!.profileImage,
      "name": Get.find<UserController>().usermodel.value!.getName(),
      "message":
          "Scheduled '${eventtitlecontroller.value!.text}' for $datedisplayy - $timedisplayy",
      "time": DateTime.now().microsecondsSinceEpoch,
      "type": "upcomingroom",
      "actionkey": ref.id,
    };

    Get.find<EventController>().addUser(
        hosts
            .map((i) => i.toMap(
                usertype:
                    i.uid != Get.find<UserController>().usermodel.value!.uid
                        ? "speaker"
                        : "host",
                newitem: false))
            .toList(),
        ref.id);
    //update club with the room attached to it
    //Only send notifications to members if openToMembersOnly is not empty
    if (club.value != null) {
      await ClubApi().addRoomForClub(club.value!.id!, ref.id);

      var clubdata = await ClubApi().getClubsById(club.value!.id!);

      clubdata.members.remove(Get.find<UserController>().usermodel.value!.uid);
      clubdata.members.forEach((element) async {
        var user = await UserApi.getUserById(element);
        var profile = UserModel.fromJson(user);

        NotificationApi.sendNotification(
            [profile.notificationtoken!],
            clubdata.title,
            "Event calendar for $datedisplayy - $timedisplayy ${eventtitlecontroller.value!.text}",
            "ViewClub",
            ref.id);
      });
    }

    Get.find<ActivityController>().addActivity(data);
  }

  addUsertoEvent(Event room, {fromhome = false}) async {
    UpcomingRoomApi().addNotifiedUpcoming(room.roomid!);

    Get.snackbar("", "Share Link Copied To Clipboard",
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 0,
        margin: EdgeInsets.all(0),
        backgroundColor: Colors.green,
        colorText: Colors.white,
        messageText: Text.rich(TextSpan(
          children: [
            TextSpan(
              text: "You will be notified when this room starts",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        )));
    if (fromhome == false) {
      Get.to(() => EventScreen());
    }
  }

  removeUserFromEvent(Event room) async {
    UserModel? myProfile = Get.put(UserController()).usermodel.value;
    if (myProfile!.uid != room.userid) {
      room.tobenotifiedusers!.removeAt(room.tobenotifiedusers!
          .indexWhere((element) => element == myProfile.uid));
      UpcomingRoomApi().removeNotifiedUpcoming(myProfile, room.roomid!);
    }
  }
}
