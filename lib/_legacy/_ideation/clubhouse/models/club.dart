import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

class Club {
  String? title;
  String? id;
  String? description;
  String? ownerid;
  String? imageurl;
  double? gcbalance;
  bool? allowfollowers;
  bool? membercanstartrooms;
  bool? allowmembersviewwallet;
  bool? membersprivate;
  String? publisheddate;
  List<UserModel>? members;
  List<String>? followers;
  List<String>? invited;
  List<String>? topics;

  Club(
      {this.title,
      this.id,
      this.imageurl,
      this.description,
      this.invited,
      this.gcbalance,
      this.ownerid,
      this.allowfollowers,
      this.allowmembersviewwallet,
      this.membercanstartrooms,
      this.membersprivate,
      this.publisheddate,
      this.followers,
      this.members,
      this.topics});

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "description": description,
      "ownerid": ownerid,
      "iconurl": imageurl,
      "invited": invited,
      "allowfollowers": allowfollowers,
      "membercanstartrooms": membercanstartrooms,
      "allowmembersviewwallet": allowmembersviewwallet,
      "membersprivate": membersprivate,
      "publisheddate": publisheddate,
      "topics": topics,
      "members": members,
      "followers": followers,
    };
  }

  factory Club.fromJson(DocumentSnapshot dd) {
    Map<String, dynamic> json = dd.data() as Map<String, dynamic>;
    List<String> topics = json["topics"] == null
        ? []
        : List<String>.from(json["topics"].map((item) {
            return item;
          }));
    List<String> followers = [];

    List<String> invited = json["invited"] != null
        ? List<String>.from(json["invited"].map((item) => item))
        : [];
    return Club(
      id: dd.id,
      title: json['title'],
      description: json['description'],
      imageurl: json['iconurl'] ?? "",
      invited: invited,
      ownerid: json['ownerid'],
      allowfollowers: json['allowfollowers'] ?? false,
      membercanstartrooms: json['membercanstartrooms'] ?? false,
      membersprivate: json['membersprivate'] ?? false,
      publisheddate: json['published_date'],
      topics: topics,
      members: [],
      followers: followers,
    );
  }
}
