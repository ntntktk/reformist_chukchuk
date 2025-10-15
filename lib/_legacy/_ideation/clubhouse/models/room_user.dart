import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../controllers/controllers.dart';

class RoomUser {
  String? firstname;
  String? lastname;
  bool? callmute;
  String? username;
  String? uid;
  String? profileImage;
  int? callerid;
  String? notificationtoken;
  String? usertype;
  String? bio;
  List<String>? following;
  List<String>? followers;

  RoomUser(
      {this.firstname,
      this.lastname,
      this.followers,
      this.notificationtoken,
      this.following,
      this.bio,
      this.callmute,
      this.username,
      this.uid,
      this.profileImage,
      this.callerid,
      this.usertype});

  Map<String, dynamic> toMap(
      {usertype = "host", callmute = true, callerid = 0}) {
    return {
      "lastname": lastname,
      "callmute": callmute,
      "firstname": firstname,
      "following": following,
      "followers": followers,
      "uid": uid,
      "usertype": usertype,
      "callerid": callerid,
      "notificationtoken": notificationtoken,
      "bio": bio,
      "username": username,
      "profileImage": profileImage,
    };
  }

  getName() {
    return this.firstname! + " " + this.lastname!;
  }

  isHost() {
    return Get.find<RoomsController>()
            .hosts
            .where((element) =>
                element.uid == FirebaseAuth.instance.currentUser!.uid &&
                element.usertype == "host")
            .length >
        0;
  }

  isMe() {
    return Get.find<RoomsController>()
            .allusers
            .where((element) =>
                element.uid == FirebaseAuth.instance.currentUser!.uid)
            .length >
        0;
  }

  factory RoomUser.fromJson(json) {
    return RoomUser(
      lastname: json['lastname'],
      firstname: json['firstname'],
      followers: json["followers"] == null
          ? []
          : List<String>.from(json["followers"].map((item) => item)),
      following: json["following"] == null
          ? []
          : List<String>.from(json["following"].map((item) => item)),
      callerid: json['callerid'] ?? 0,
      callmute: json['callmute'] ?? true,
      username: json['username'],
      usertype: json['usertype'],
      uid: json['uid'],
      notificationtoken: json['notificationtoken'] ?? "",
      profileImage: json['profileImage'] ?? "",
      bio: json['bio'] ?? "",
    );
  }
}
