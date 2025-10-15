import 'dart:io';
import 'dart:math';
/*
  type : Model
 */

class UserModel {
  String? firstname;
  bool? enabled;
  bool? sendfewernotifications;
  String? email;
  String? lastname;
  bool? online;
  bool? accountstatus;
  String? bio;
  String? username;
  String? profileImage;
  String? uid;
  String? referrerid;
  int? agorauid;
  int? lastAccessTime;
  List<String>? interests;
  List<String>? followers;
  int? followerscount;
  int? followingcount;
  List<String>? clubs;
  List<String>? following;
  List<String>? blocked;
  bool? isNewUser = true;
  bool? callmute = false;
  bool? pausenotifications = false;
  File? imagefile;
  String? usertype;
  int? membersince;
  String? activeroom = "";
  String? notificationtoken = "";
  int? pausedtime;
  String? twitter;
  String? instagram;
  String? countrycode;
  String? countryname;
  String? facebook;
  String? linkedIn;

  UserModel(
      {this.sendfewernotifications,
      this.enabled,
      this.accountstatus,
      this.followerscount,
      this.followingcount,
      this.membersince,
      this.pausenotifications,
      this.email,
      this.agorauid,
      this.interests,
      this.notificationtoken,
      this.usertype,
      this.clubs,
      this.activeroom,
      this.bio,
      this.blocked,
      this.firstname,
      this.online,
      this.lastname,
      this.uid,
      this.referrerid,
      this.username,
      this.imagefile,
      this.profileImage,
      this.followers,
      this.following,
      this.lastAccessTime,
      this.isNewUser,
      this.pausedtime,
      this.callmute = true,
      this.twitter,
      this.facebook,
      this.instagram,
      this.linkedIn});

  String getName() {
    return this.firstname! + " " + this.lastname!;
  }

  isFollowing(String id) {
    return this.following!.contains(id);
  }

  Map<String, dynamic> toMap(
      {usertype = "host", callmute = true, callerid = 0, newitem = true}) {
    return {
      "followers": followers,
      "following": following,
      "callmute": callmute,
      "sendfewernotifications": sendfewernotifications,
      "pausenotifications": pausenotifications,
      "membersince": membersince,
      "pausedtime": pausedtime,
      "email": email,
      "addedtime": newitem ? DateTime.now().microsecondsSinceEpoch : "",
      "membership": 0,
      "enabled": true,
      "blocked": blocked,
      "notificationtoken": notificationtoken,
      "lastname": lastname,
      "bio": bio,
      "firstname": firstname,
      "agorauid": agorauid,
      "uid": uid,
      "username": this.username,
      "profileImage": profileImage,
      "isNewUser": isNewUser,
      "twitter": twitter,
      "facebook": facebook,
      "instagram": instagram,
      "linkedin": linkedIn,
      "usertype": usertype,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    List<String> interests = json["interests"] == null
        ? []
        : List<String>.from(json["interests"].map((item) => item));
    var rng = new Random();
    var agorauid = rng.nextInt(900000) + 100000;
    return UserModel(
      activeroom: json['activeroom'] ?? "",
      lastname: json['lastname'],
      clubs: [],
      blocked: [],
      pausenotifications: json['pausenotifications'] ?? false,
      enabled: json['enabled'] == null ? true : json['enabled'],
      accountstatus: json['accountstatus'] ?? true,
      interests: interests,
      membersince: json['membersince'],
      firstname: json['firstname'],
      email: json['email'] == null ? "" : json['email'],
      callmute: json['callmute'] ?? false,
      online: false,
      username: json['username'],
      notificationtoken: json['notificationtoken'],
      uid: json['uid'],
      referrerid: null,
      agorauid: json['agorauid'] ?? agorauid,
      bio: json['bio'] ?? "",
      profileImage: json['profileImage'] ?? "",
      lastAccessTime: 0,
      followers: [],
      following: [],
      followerscount:
          json["followerscount"] == null ? 0 : json["followerscount"],
      followingcount:
          json["followingcount"] == null ? 0 : json["followingcount"],
      isNewUser: json['isNewUser'] ?? true,
      twitter: json["twitter"] ?? '',
      facebook: json["facebook"] ?? "",
      instagram: json["instagram"] ?? "",
      linkedIn: json["linkedin"] ?? "",
    );
  }
}
