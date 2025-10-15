import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/firebase_refs.dart';
import 'package:logger/logger.dart';

class UserApi {
  getAllUsers() async {
    var users = await usersRef.get();
    return users;
  }

  static getUserById(String id) async {
    Logger().i("UserApi.getUserById  id: $id");

    var user = await usersRef.doc(id).get();
    if (user.data() == null) {
      return null;
    }
    return UserModel.fromJson(user.data()!);
  }

  getUserByUsername(String username) async {
    QuerySnapshot user =
        await usersRef.where("username", isEqualTo: username).get();
    return user.docs.length;
  }

  searchUserByFirstname(String firstname) async {
    var user = await usersRef
        .where('firstname', isGreaterThanOrEqualTo: firstname)
        .where('firstname', isLessThan: firstname + 'z')
        .get();
    print(user.docs.length);
    return user.docs;
  }

  Future<QuerySnapshot> getUserFollowers(String id) async {
    QuerySnapshot followers =
        await usersRef.doc(id).collection("followers").get();
    return followers;
  }

  Future<QuerySnapshot> getUserFollowing(String id) async {
    QuerySnapshot following =
        await usersRef.doc(id).collection("following").get();
    return following;
  }

  Future<QuerySnapshot> getBlockedUsers(String id) async {
    QuerySnapshot blockusers =
        await usersRef.doc(id).collection("blockedusers").get();
    return blockusers;
  }

  Future<QuerySnapshot> getMyClubs(String id) async {
    QuerySnapshot following = await usersRef.doc(id).collection("clubs").get();
    return following;
  }

  Future<QuerySnapshot> getUserMutualFollowers(String id) async {
    QuerySnapshot mutualFollowers =
        await usersRef.doc(id).collection("mutualfollowers").get();
    return mutualFollowers;
  }

  getOnlineFriends(String id) async {
    var onlineFriends = await usersRef.where("online", isEqualTo: true).get();
    return onlineFriends;
  }

  saveUser(String id, Map<String, dynamic> body) async {
    try {
      await usersRef.doc(id).set(body);
    } catch (e) {}
  }

  updateUser(Map<String, dynamic> body, String id) async {
    try {
      print(id);
      await usersRef.doc(id).update(body);
    } catch (e) {}
  }

  followUser(UserModel userModel) async {
    QuerySnapshot querySnapshot = await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .collection("followers")
        .where("uid", isEqualTo: userModel.uid)
        .get();
    if (querySnapshot.docs.length == 0) {
      await usersRef
          .doc(Get.find<UserController>().usermodel.value!.uid)
          .collection("mutualfollowers")
          .doc(userModel.uid)
          .set({"uid": userModel.uid});
    }

    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .collection("following")
        .doc(userModel.uid)
        .set({"uid": userModel.uid});
    await usersRef
        .doc(userModel.uid)
        .collection("followers")
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .set({"uid": Get.find<UserController>().usermodel.value!.uid});

    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .update({"followingcount": FieldValue.increment(1)});

    await usersRef
        .doc(userModel.uid)
        .update({"followerscount": FieldValue.increment(1)});
  }

  unFollowUser(UserModel userModel) async {
    QuerySnapshot querySnapshot = await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .collection("mutualfollowers")
        .where("uid", isEqualTo: userModel.uid)
        .get();
    if (querySnapshot.docs.length > 0) {
      await usersRef
          .doc(Get.find<UserController>().usermodel.value!.uid)
          .collection("mutualfollowers")
          .doc(userModel.uid)
          .delete();
    }

    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .collection("following")
        .doc(userModel.uid)
        .delete();

    await usersRef
        .doc(userModel.uid)
        .collection("followers")
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .delete();

    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid)
        .update({"followingcount": FieldValue.increment(-1)});

    await usersRef
        .doc(userModel.uid)
        .update({"followerscount": FieldValue.increment(-1)});
  }

  addInterestForUser(String interest) async {
    var body = {
      "interests": FieldValue.arrayUnion([interest])
    };

    await usersRef.doc(FirebaseAuth.instance.currentUser!.uid).update(body);
  }

  removeInterestForUser(String interest) async {
    var body = {
      "interests": FieldValue.arrayRemove([interest])
    };
    await usersRef.doc(FirebaseAuth.instance.currentUser!.uid).update(body);
  }

  blockUser(String id) async {
    var body = {"uid": id};

    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid!)
        .collection("blockedusers")
        .doc(id)
        .set(body);
    Get.find<UserController>().usermodel.value!.blocked!.add(id);
  }

  unBlockUser(String id) async {
    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid!)
        .collection("blockedusers")
        .doc(id)
        .delete();
    Get.find<UserController>().usermodel.value!.blocked!.remove(id);
  }

  Future<DocumentSnapshot> checkIfBlocked(String userId, String id) async {
    return await usersRef.doc(userId).collection("blockedusers").doc(id).get();
  }

  deleteUser() async {
    await usersRef
        .doc(Get.find<UserController>().usermodel.value!.uid!)
        .delete();
  }
}
