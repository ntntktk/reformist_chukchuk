import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';

import '../../util/firebase_refs.dart';

class ClubApi {
  getClubsById(String id) async {
    var clubs = await clubsRef.doc(id).get();
    return Club.fromJson(clubs);
  }

  getClubsByTitle(String title) async {
    QuerySnapshot clubs = await clubsRef.where("title", isEqualTo: title).get();
    return clubs.docs;
  }

  Future<QuerySnapshot> searchClubsByTitle(String title) async {
    QuerySnapshot clubs = await clubsRef
        .where('title', isGreaterThanOrEqualTo: title)
        .where('title', isLessThan: title + 'z')
        .get();
    return clubs;
  }

  Future<QuerySnapshot> userClubs(String uid) async {
    QuerySnapshot clubs = await usersRef.doc(uid).collection("clubs").get();
    return clubs;
  }

  Future<QuerySnapshot> userOwnClubs(String uid) async {
    QuerySnapshot clubs = await usersRef.doc(uid).collection("clubs").get();
    return clubs;
  }

  Future<QuerySnapshot> getClubMembers(String id) async {
    QuerySnapshot members = await clubsRef.doc(id).collection("members").get();
    return members;
  }

  getClubFollowers(String id) async {
    try {
      QuerySnapshot clubs =
          await clubsRef.where("followers", arrayContains: id).get();
      return clubs;
    } catch (e) {}
  }

  saveClub(Map<String, dynamic> body) async {
    var savedClubId = clubsRef.add(body);

    return savedClubId;
  }

  updateClub(Map<String, dynamic> body, String id) async {
    try {
      await clubsRef.doc(id).update(body);
    } catch (e) {}
  }

  inviteToClub(Club club, UserModel invitedUser) async {
    try {
      return await clubsRef
          .doc(club.id)
          .collection("invited")
          .doc(invitedUser.uid)
          .set({"uid": invitedUser.uid});
    } catch (e) {}
  }

  unInviteUserToClub(Club club, UserModel invitedUser) async {
    try {
      await clubsRef
          .doc(club.id)
          .collection("invited")
          .doc(invitedUser.uid)
          .delete();
    } catch (e) {}
  }

  acceptInviteClub(String clubId, String userId) async {
    try {
      await clubsRef.doc(clubId).collection("members").add({
        "uid": userId,
      });
      await clubsRef.doc(clubId).collection("invited").doc(userId).delete();
    } catch (e) {}
  }

  joinClub(String club, String userId, bool owner) async {
    try {
      if (!owner) {
        await clubsRef.doc(club).collection("invited").doc(userId).delete();
      }
      await clubsRef
          .doc(club)
          .collection("members")
          .doc(userId)
          .set(Get.find<UserController>().usermodel.value!.toMap());

      await clubsRef
          .doc(club)
          .update({"memberscount": FieldValue.increment(1)});

      await usersRef
          .doc(userId)
          .collection("clubs")
          .doc(club)
          .set({"clubid": club, "owner": owner});
      Get.find<UserController>().usermodel.value!.clubs!.add(club);
    } catch (e) {}
  }

  followClub(String clubId, String userId) async {
    try {
      await clubsRef.doc(clubId).collection("followers").add({
        "uid": userId,
        "username": Get.find<UserController>().usermodel.value!.username,
        "profileImage":
            Get.find<UserController>().usermodel.value!.profileImage,
        "firstname": Get.find<UserController>().usermodel.value!.firstname,
        "lastname": Get.find<UserController>().usermodel.value!.lastname
      });
    } catch (e) {}
  }

  leaveClub(Club club, String userId) async {
    try {
      await clubsRef.doc(club.id!).collection("members").doc(userId).delete();

      await clubsRef
          .doc(club.id!)
          .update({"memberscount": FieldValue.increment(-1)});

      await usersRef.doc(userId).collection("clubs").doc(club.id!).delete();
      Get.find<UserController>()
          .usermodel
          .value!
          .clubs!
          .removeWhere((element) => element == club.id);
      print(Get.find<UserController>().usermodel.value!.clubs!);
      print(Get.find<UserController>()
          .usermodel
          .value!
          .clubs!
          .indexWhere((element) => element == club.id!));
      Get.find<UserController>()..usermodel.refresh();
    } catch (e) {}
  }

  unFollowClub(String clubId, String userId) async {
    try {
      await clubsRef.doc(clubId).collection("members").doc(userId).delete();
    } catch (e) {}
  }

  addTopicClub(String clubId, Map<String, dynamic> body) async {
    try {
      clubsRef.doc(clubId).update(body);
    } catch (e) {}
  }

  removeTopicClub(String clubId, Map<String, dynamic> body) async {
    try {
      await clubsRef.doc(clubId).update(body);
    } catch (e) {}
  }

  addRoomForClub(String clubId, String roomId) async {
    try {
      var body = {"roomid": roomId};

      await clubsRef.doc(clubId).update(body);
    } catch (e) {}
  }

  deleteClub(String clubId) async {
    try {
      await clubsRef.doc(clubId).delete();
    } catch (e) {}
  }
}
