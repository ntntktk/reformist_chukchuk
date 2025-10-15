import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';

/*
  type : Model
 */
class Event {
  final String? title;
  final String? clubId;
  final String? clubName;
  final String? roomid;
  final String? description;
  final int? eventdate;
  final String? timedisplay;
  final int? publisheddate;
  final List<UserModel>? users;
  final List<String>? tobenotifiedusers;
  final String? sponsors;
  final bool? openToMembersOnly;
  final int? eventtime;
  final String? status;
  final String? userid;
  final double? amount;
  final bool? private;

  Event(
      {this.title,
      this.clubId,
      this.clubName,
      this.openToMembersOnly,
      this.tobenotifiedusers,
      this.description,
      this.publisheddate,
      this.users,
      this.roomid,
      this.eventdate,
      this.eventtime,
      this.timedisplay,
      this.status,
      this.userid,
      this.sponsors,
      this.amount,
      this.private});

  factory Event.fromJson(json) {
    print(json);
    return Event(
      eventdate: json['eventdatetimestamp'] ?? 0,
      title: json['title'] ?? "",
      clubId: json['clubId'] ?? "",
      clubName: json['clubName'] ?? "",
      tobenotifiedusers: [],
      roomid: json.id,
      users: json['users'] != null
          ? json['users'].map<UserModel>((user) {
              return UserModel.fromJson(user);
            }).toList()
          : [],
      description: json['description'] ?? "",
      publisheddate: json['published_date'] ?? "",
      openToMembersOnly: json['openToMembersOnly'] ?? false,
      eventtime: json['eventtimetimestamp'] ?? 0,
      status: json['status'] ?? "pending",
      userid: json['userid'] ?? "",
      private: json['private'] ?? false,
    );
  }
}
