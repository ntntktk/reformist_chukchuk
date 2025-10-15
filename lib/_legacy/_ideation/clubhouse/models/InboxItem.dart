import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';

class InboxItem {
  String? lastmessage;
  String? messagetype;
  UserModel? lastsender;
  String? ownerid;
  String? chatid;
  int? timestamp;
  List<UserModel>? users;
  List<dynamic>? allusers;

  InboxItem(
      {this.ownerid,
      this.allusers,
      this.messagetype,
      this.lastmessage,
      this.lastsender,
      this.timestamp,
      this.users,
      this.chatid});

  factory InboxItem.fromJson(DocumentSnapshot json) {
    return InboxItem(
      chatid: json.id,
      ownerid: json["ownerid"],
      lastmessage: json["lastmessage"],
      messagetype: json["messagetype"],
      allusers: List<String>.from(json["users"].map((item) => item)),
      lastsender: UserModel(
        lastname: json["last_sender"]["lastName"],
        firstname: json["last_sender"]["firstName"],
        uid: json["last_sender"]["id"],
      ),
      timestamp: json["creationTimestamp"],
      users: json['members'].map<UserModel>((user) {
        return UserModel.fromJson(user);
      }).toList(),
    );
  }
}
