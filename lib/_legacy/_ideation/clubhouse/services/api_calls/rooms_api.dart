import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/client.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/firebase_refs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';

import '../../controllers/controllers.dart';
import '../../models/models.dart';
import '../endpoints.dart';

class RoomsApi {
  Future<DocumentSnapshot> getRoomById(String id) async {
    DocumentSnapshot rooms = await roomsRef.doc(id).get();
    return rooms;
  }

  getRaisedHands(String id) async {
    QuerySnapshot users =
        await roomsRef.doc(id).collection("raisedhands").get();
    return users;
  }

  getRoomAllUsers(String roomId) async {
    QuerySnapshot rooms = await roomsRef.doc(roomId).collection("users").get();
    return rooms;
  }

  saveRoom(Map<String, dynamic> roomData, String roomId) async {
    await roomsRef.doc(roomId).set(roomData);
  }

//get room details
  Future<Room?> getRoomDetails(String roomid) async {
    DocumentSnapshot room = await getRoomById(roomid);
    if (room.data() == null) {
      return null;
    }
    return Room.fromJson(room.data());
  }

  updateRoom(Map<String, dynamic> body, String id) async {
    try {
      await roomsRef.doc(id).update(body);
    } catch (e) {}
  }

  addRaisedHands(String userId, String roomId) async {
    try {
      await roomsRef.doc(roomId).collection("raisedhands").doc(userId).set({
        "uid": userId,
      });
    } catch (e) {}
  }

  removeRaisedHands(UserModel userModel, String roomId) async {
    try {
      await roomsRef
          .doc(roomId)
          .collection("raisedhands")
          .doc(userModel.uid)
          .delete();
    } catch (e) {}
  }

  addUserToRoom(Map<String, dynamic> user, String roomId) async {
    try {
      await roomsRef.doc(roomId).collection("users").doc(user["uid"]).set(user);
      UserApi().updateUser({"activeroom": roomId}, user["uid"]);
      Get.find<UserController>().usermodel.value!.activeroom = roomId;
    } catch (e) {}
  }

  removeUserFromRoom(String userId, String roomId) async {
    try {
      await roomsRef.doc(roomId).collection("users").doc(userId).delete();
    } catch (e) {}
  }

  updateUserInRoom(
      Map<String, dynamic> body, String roomId, String userId) async {
    try {
      await roomsRef.doc(roomId).collection("users").doc(userId).update(body);
    } catch (e) {}
  }

  removeAllUsersInRoom(List<String> users, String roomid) async {
    try {
      users
          .map((e) async =>
              await roomsRef.doc(roomid).collection("users").doc(e).delete())
          .toList();
    } catch (e) {}
  }

  addToActiveModeratorsRoom(String roomId, UserModel roomUser) async {
    try {
      await roomsRef.doc(roomId).collection("activemods").add({
        "uid": roomUser.uid,
        "username": roomUser.username,
        "profileImage": roomUser.profileImage,
        "firstname": roomUser.firstname,
        "lastname": roomUser.lastname
      });
    } catch (e) {}
  }

  removeFromActiveModeratorsRoom(String roomId, String userId) async {
    try {
      await roomsRef.doc(roomId).collection("activemods").doc(userId).delete();
    } catch (e) {}
  }

  addToAllModeratorsRoom(String roomId, RoomUser roomUser) async {
    try {
      await roomsRef.doc(roomId).collection("allmods").add({
        "uid": roomUser.uid,
        "username": roomUser.username,
        "profileImage": roomUser.profileImage,
        "firstname": roomUser.firstname,
        "lastname": roomUser.lastname
      });
    } catch (e) {}
  }

  removeFromAllModeratorsRoom(String roomId, String userId) async {
    try {
      await roomsRef.doc(roomId).collection("allmods").doc(userId).delete();
    } catch (e) {}
  }

  addToInvitedModeratorsRoom(String roomId, UserModel roomUser) async {
    try {
      await roomsRef.doc(roomId).collection("invitedmods").add({
        "uid": roomUser.uid,
        "username": roomUser.username,
        "profileImage": roomUser.profileImage,
        "firstname": roomUser.firstname,
        "lastname": roomUser.lastname
      });
    } catch (e) {}
  }

  removeFromInvitedModeratorsRoom(String roomId, String userId) async {
    try {
      await roomsRef.doc(roomId).collection("invitedmods").doc(userId).delete();
    } catch (e) {}
  }

  addToInvitedUsersRoom(String roomId, RoomUser roomUser) async {
    try {
      await roomsRef.doc(roomId).collection("invitedusers").add({
        "uid": roomUser.uid,
        "username": roomUser.username,
        "profileImage": roomUser.profileImage,
        "firstname": roomUser.firstname,
        "lastname": roomUser.lastname
      });

      await removeRaisedHands(UserModel(uid: roomUser.uid!), roomId);
    } catch (e) {}
  }

  removeFromInvitedUsersRoom(String roomId, String userId) async {
    try {
      await roomsRef
          .doc(roomId)
          .collection("invitedusers")
          .doc(userId)
          .delete();
    } catch (e) {}
  }

  addToSpeakersRoom(String roomId, UserModel roomUser) async {
    try {
      await roomsRef.doc(roomId).collection("speakers").add({
        "uid": roomUser.uid,
        "username": roomUser.username,
        "profileImage": roomUser.profileImage,
        "firstname": roomUser.firstname,
        "lastname": roomUser.lastname
      });
    } catch (e) {}
  }

  removeFromSpeakersRoom(String roomId, String userId) async {
    try {
      await roomsRef.doc(roomId).collection("speakers").doc(userId).delete();
    } catch (e) {}
  }

  deleteRoom(String roomid) async {
    try {
      roomsRef.doc(roomid).collection('raisedhands').get().then((snapshot) {
        for (DocumentSnapshot ds in snapshot.docs) {
          ds.reference.delete();
        }
      });
      roomsRef.doc(roomid).collection('users').get().then((snapshot) {
        for (DocumentSnapshot ds in snapshot.docs) {
          ds.reference.delete();
        }
      });

      await roomsRef.doc(roomid).delete();
    } catch (e) {}
  }

  deleteRoomChat(String roomid) async {
    try {
      chatsRef.doc(roomid).collection('messages').get().then((snapshot) {
        for (DocumentSnapshot ds in snapshot.docs) {
          ds.reference.delete();
        }
      });

      await chatsRef.doc(roomid).delete();
    } catch (e) {}
  }

  Future<QuerySnapshot> getAllRooms() async {
    return await roomsRef.orderBy("created_time", descending: true).get();
  }

  static generateAgoraToken(String channel, String uid) async {
    try {
      var data = {"channel": channel, "uid": uid};

      var token = await DbBase()
          .databaseRequest(rtctokenpath, DbBase().postRequestType, body: data);

      if (token != null) {
        print("token $token");
        return jsonDecode(token)["token"];
      } else {
        printOut('Failed to load token $token');
        throw Exception('Failed to load token');
      }
    } catch (e, s) {
      printOut("Error generating agora token room $e $s");
    }
  }

  static generateRtmToken(String uid) async {
    try {
      var token = await DbBase()
          .databaseRequest("$rtmtokenpath/$uid", DbBase().getRequestType);

      if (token != null) {
        return jsonDecode(token)["token"];
      } else {
        printOut('Failed to load token $token');
        throw Exception('Failed to load token');
      }
    } catch (e, s) {
      printOut("Error generating agora token room $e $s");
    }
  }
}
