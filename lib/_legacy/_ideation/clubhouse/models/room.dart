import 'package:intl/intl.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';

/*
  type : Model
 */
class Room {
  final String? title;
  final List<String>? speakers;
  final List<String>? allmoderators;
  final List<String>? activemoderators;
  final List<String>? raisedhands;
  final List<RoomUser>? users;
  final String? sponsors;
  final List<String>? invitedusers;
  final List<String>? invitedasmoderator;
  final List<String>? removedusers;
  final int? speakerCount;
  int? handsraisedby;
  final int? createdtime;
  final int? activeTime;
  final String? readabledate;
  final String? roomtype;
  String? roomid;
  final String? sponsor;
  final double? amount;
  final String? currency;
  final String? token;
  final String? ownerid;
  final String? eventid;
  final String? clubId;
  final String? clubName;

  Room({
    this.currency,
    this.users,
    this.speakers,
    this.allmoderators,
    this.readabledate,
    this.invitedasmoderator,
    this.invitedusers,
    this.amount,
    this.removedusers,
    this.title,
    this.activemoderators,
    this.roomtype,
    this.token,
    this.handsraisedby,
    this.roomid,
    this.sponsor,
    this.createdtime,
    this.speakerCount,
    this.eventid,
    this.ownerid,
    this.raisedhands,
    this.sponsors,
    this.clubId,
    this.clubName,
    this.activeTime,
  });

  getHandsRaisedByType() {
    if (handsraisedby == 1) return "Open to EveryOne";
    if (handsraisedby == 2) return "Followed by the Speakers";
    if (handsraisedby == 3) return "Off";
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      "ownerid": ownerid,
      "sponsors": '', //sponsors.map((e) => e.toMap()).toList(),
      "activemoderators": activemoderators!.map((e) => e).toList(),
      "allmoderators": allmoderators!.map((e) => e).toList(),
      "speakers": speakers!.map((e) => e).toList(),
      "raisedhands": raisedhands!.map((e) => e).toList(),
      "invitedusers": invitedusers!.map((e) => e).toList(),
      "invitedasmoderator": invitedasmoderator!.map((e) => e).toList(),
      'clubId': clubId,
      'clubName': clubName,
      'readabledate': readabledate,
      'handsraisedby': handsraisedby,
      'amount': amount,
      'currency': currency,
      'roomtype': roomtype,
      'roomid': roomid,
      'eventid': eventid,
      'token': token,
      'speakerCount': speakerCount,
      "created_time": createdtime,
      "activeTime": activeTime,
    };
  }

  factory Room.fromJson(doc) {
    DateFormat format = DateFormat("yyyy-MM-dd");
    var json = doc;
    return Room(
      title: json['title'] ?? "",
      ownerid: json['ownerid'],
      handsraisedby: json['handsraisedby'],
      readabledate: format
          .format(DateTime.fromMicrosecondsSinceEpoch(json['created_time'])),
      eventid: json['eventid'] ?? "",
      roomtype: json['roomtype'],
      clubName: json['clubName'],
      clubId: json['clubId'],
      roomid: json['roomid'],
      createdtime: json['created_time'],
      token: json['token'],
      users: [],
      invitedasmoderator: [],
      allmoderators: json['allmoderators'] == null
          ? []
          : List<String>.from(json["allmoderators"].map((item) => item)),
      raisedhands: json['raisedhands'] == null
          ? []
          : List<String>.from(json["raisedhands"].map((item) => item)),
      speakerCount: json['speakerCount'],
    );
  }
}
