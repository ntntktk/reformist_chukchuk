import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/firebase_refs.dart';

class UpcomingRoomApi {
  Future<QuerySnapshot?> getUpcomingEvents(String type, {int? limit}) async {
    var date =
        DateTime.now().add(Duration(minutes: -15)).millisecondsSinceEpoch;
    try {
      if (type == "mine") {
        if (limit != null) {
          QuerySnapshot upcoming = await eventsRef
              .where("userid",
                  isEqualTo: FirebaseAuth.instance.currentUser!.uid)
              .where('eventdatetimestamp', isGreaterThanOrEqualTo: date)
              .limit(limit)
              .get();
          return upcoming;
        } else {
          QuerySnapshot upcoming = await eventsRef
              .where("userid",
                  isEqualTo: FirebaseAuth.instance.currentUser!.uid)
              .where('eventdatetimestamp', isGreaterThanOrEqualTo: date)
              .get();
          return upcoming;
        }
      } else {
        QuerySnapshot upcoming = await eventsRef
            .where('eventdatetimestamp', isGreaterThanOrEqualTo: date)
            .get();
        return upcoming;
      }
    } catch (e) {
      print("error $e");
    }
    return null;
  }

  getUpcomingById(String id) async {
    var upcoming = await upcomingroomsRef.doc(id).get();
    return upcoming;
  }

  getUpcomingForClub(String id) async {
    QuerySnapshot upcoming =
        await eventsRef.where("clubId", isEqualTo: id).get();
    return upcoming;
  }

  getEventUsers(String eventid) async {
    var users = await eventsRef.doc(eventid).collection("user").get();
    return users;
  }

  saveUpcoming(Map<String, dynamic> body) async {
    var savedRoom = await upcomingroomsRef.add(body);
    return savedRoom;
  }

  updateUpcoming(Map<String, dynamic> body, String id) async {
    try {
      await upcomingroomsRef.doc(id).update(body);
    } catch (e) {}
  }

  addEventUser(Map<String, dynamic> body, String id) async {
    try {
      await upcomingroomsRef.doc(id).collection("user").add(body);
    } catch (e) {}
  }

  addNotifiedUpcoming(String roomId) async {
    try {
      await upcomingroomsRef
          .doc(roomId)
          .collection("tonotify")
          .doc(Get.find<UserController>().usermodel.value!.uid)
          .set({
        "token": Get.find<UserController>().usermodel.value!.notificationtoken
      });
    } catch (e) {}
  }

  removeNotifiedUpcoming(UserModel userModel, String id) async {
    try {
      await upcomingroomsRef
          .doc(id)
          .collection("tonotify")
          .doc(userModel.uid)
          .delete();
    } catch (e) {}
  }

  deleteUpcoming(String id) async {
    try {
      await upcomingroomsRef.doc(id).delete();
    } catch (e) {}
  }
}
