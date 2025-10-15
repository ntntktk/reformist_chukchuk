import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/activity_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';

import '../pages/room/followers_list.dart';
import '../services/api_calls/api_calls.dart';
import '../util/utils.dart';
import '../widgets/widgets.dart';
import 'user_controller.dart';

import 'package:path/path.dart';

class ClubController extends GetxController {
  Rxn<Club> currentClub = Rxn(null);
  RxList<UserModel> clubMembers = RxList([]);
  RxList<Event> events = RxList([]);
  RxList<String> selectedInterestsList = RxList([]);
  RxBool loadingclub = RxBool(false);
  RxBool loadingclubmembers = RxBool(false);
  RxBool uploadingclubimage = RxBool(false);
  RxBool membersprivate = RxBool(false);
  RxBool allowfollowers = RxBool(false);
  RxBool publish = RxBool(false);
  RxBool saveclubloading = RxBool(false);
  RxBool membercanstartrooms = RxBool(false);
  RxInt index = RxInt(0);
  RxInt selectedTab = RxInt(0);
  RxBool loadingclubs = RxBool(false);
  RxList<Club> userClubs = RxList([]);
  Rxn<ImagePicker> picker = Rxn(ImagePicker());
  Rxn<CroppedFile> clubimage = Rxn(null);
  Rxn<TextEditingController> clubtitlecontroller = Rxn(TextEditingController());
  Rxn<TextEditingController> descriptioncontroller =
      Rxn(TextEditingController());
  Rxn<CroppedFile> imageFile = Rxn(null);
  RxList<Club> allClubs = RxList([]);

  RxBool getclubs = RxBool(false);
  Rxn<ScrollController> scrollController = Rxn(null);
  RxBool hasMore = RxBool(true);
  static const int documentLimit = 10;
  Rxn<DocumentSnapshot> lastDocument = Rxn(null);
  ScrollController clubsscrollController = ScrollController();
  RxBool isLoading = RxBool(false);
  @override
  void onInit() {
    super.onInit();
    clubsscrollController.addListener(() {
      double maxScroll = clubsscrollController.position.maxScrollExtent;
      double currentScroll = clubsscrollController.position.pixels;
      double delta = MediaQuery.of(Get.context!).size.height * 0.20;
      if (maxScroll - currentScroll <= delta) {
        getAllClubs(paginate: true);
      }
    });
  }

  getAllClubs({int limit = documentLimit, bool paginate = false}) async {
    QuerySnapshot querySnapshot;
    if (!paginate) {
      querySnapshot = await clubsRef.limit(limit).get();
      allClubs
          .assignAll(querySnapshot.docs.map((e) => Club.fromJson(e)).toList());
      // print("ccc ${allClubs[0].title}");
      return;
    }
    if (isLoading.isTrue) {
      print("stop");
      return;
    }
    if (hasMore.isFalse) {
      print('No More Clubs');
      return;
    }
    isLoading.value = true;
    if (lastDocument.value == null) {
      querySnapshot = await clubsRef.limit(limit).get();
    } else {
      querySnapshot = await clubsRef
          .startAfterDocument(lastDocument.value!)
          .limit(limit)
          .get();
    }
    if (querySnapshot.docs.length < documentLimit) {
      hasMore.value = false;
    }
    print("querySnapshot.docs.length ${querySnapshot.docs.length}");
    lastDocument.value = querySnapshot.docs[querySnapshot.docs.length - 1];

    querySnapshot.docs
        .map((e) => Club.fromJson(e))
        .toList()
        .forEach((element) async {
      QuerySnapshot members = await UserApi().getMyClubs(element.id!);
      element.members!.addAll(members.docs
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList());
    });

    allClubs.addAll(querySnapshot.docs.map((e) => Club.fromJson(e)).toList());
    isLoading.value = false;
    refresh();
  }

  getClubById(String clubid) async {
    loadingclub.value = true;
    Club club = await ClubApi().getClubsById(clubid);

    QuerySnapshot members = await ClubApi().getClubMembers(club.id!);
    club.members!.addAll(members.docs
        .map((e) => UserModel.fromJson(e.data() as Map<String, dynamic>))
        .toList());
    currentClub.value = club;
    loadingclub.value = false;

    getClubUpcomingRooms(currentClub.value!);
    // getClubMembers();
  }

  getClubUpcomingRooms(Club club) async {
    QuerySnapshot rooms = await UpcomingRoomApi().getUpcomingForClub(club.id!);
    events.assignAll(rooms.docs.map((e) => Event.fromJson(e)).toList());
  }

  void getClubMembers() async {
    scrollController.value = ScrollController()
      ..addListener(() async {
        if (scrollController.value!.position.atEdge) {
          if (scrollController.value!.position.pixels == 0) {
          } else {
            getClubAllMembers(true);
          }
        }
      });
    getClubAllMembers(false);
  }

  deleteClub(String clubId) async {
    await ClubApi().deleteClub(clubId);
  }

  getClubAllMembers(bool more) async {
    loadingclubmembers.value = true;
    QuerySnapshot usersFromApi =
        await ClubApi().getClubMembers(currentClub.value!.id!);

    if (usersFromApi.docs.length > 0) {
      clubMembers.clear();
      usersFromApi.docs.forEach((element) {
        clubMembers
            .add(UserModel.fromJson(element.data() as Map<String, dynamic>));
      });
      loadingclubmembers.value = false;
    }
  }

  getUserClubs(String userId) async {
    loadingclubs.value = true;
    QuerySnapshot clubs = await ClubApi().userClubs(userId);
    userClubs.clear();
    clubs.docs.forEach((element) async {
      Club club = await ClubApi().getClubsById(element.id);
      userClubs.add(club);
    });
    loadingclubs.value = false;
  }

  addClub(
      {String? title,
      String? description,
      bool? allowfollowers,
      bool? membercanstartrooms,
      bool? membersprivate,
      List<String>? selectedTopicsList,
      File? image}) async {
    var a = await ClubApi().getClubsByTitle(title!);
    print(a);

    var value = a;
    if (value.length > 2) {
      topTrayPopup("a club with that name already exists");
    } else {
      var clubData = {
        "title": title,
        "members": [Get.find<UserController>().usermodel.value!.uid],
        "invited": [],
        "topics": selectedTopicsList!.map((i) => i).toList(),
        "iconurl": "",
        "description": description,
        "ownerid": Get.find<UserController>().usermodel.value!.uid,
        "published_date": DateTime.now().toString(),
        "allowfollowers": allowfollowers,
        "membercanstartrooms": membercanstartrooms,
        "membersprivate": membersprivate
      };

      DocumentReference ref = await ClubApi().saveClub(clubData);
      await ClubApi()
          .joinClub(ref.id, FirebaseAuth.instance.currentUser!.uid, true);
      if (image != null) {
        await uploadClubImage(ref.id, file: image);
      }
      getUserClubs(Get.find<UserController>().usermodel.value!.uid!);
      return ref;
    }
  }

  updateClub(clubid, data) {
    ClubApi().updateClub(data, clubid);
  }

  uploadClubImage(String clubid,
      {bool update = false, File? file, String previousurl = ""}) async {
    if (file != null) {
      String fileName = basename(file.path);
      Reference firebaseSt =
          FirebaseStorage.instance.ref().child('clubicons/$fileName');
      UploadTask uploadTask = firebaseSt.putFile(file);

      await uploadTask.whenComplete(() async {
        String storagePath = await firebaseSt.getDownloadURL();
        updateClub(clubid, {
          "iconurl": storagePath,
        });
        Get.find<ClubController>().currentClub.value!.imageurl = storagePath;
      });

      //delete previous icon url
      if (previousurl.isNotEmpty) {
        String link = previousurl;
        link = link.split("/")[7];
        link = link.replaceAll("%20", " ");
        link = link.replaceAll("%2C", ",");
        link = link.substring(0, link.indexOf('.jpg'));
        link = link.replaceAll("%2F", "/");
        if (update == true) {
          Reference storageReferance = FirebaseStorage.instance.ref();
          storageReferance.child("/" + link + ".jpg").delete();
        }
      }
    }
  }

  inviteUserToClub(Club club, UserModel userModel) async {
    await ClubApi().inviteToClub(club, userModel);
    currentClub.value!.invited!.add(userModel.uid!);
    var data1 = {
      "imageurl": Get.find<UserController>().usermodel.value!.profileImage,
      "name": "${Get.find<UserController>().usermodel.value!.getName()}",
      "type": "clubinvite",
      "actionkey": club.id,
      "actioned": false,
      'to': userModel.uid,
      "message": " invited you to join ${club.title} club",
      "time": FieldValue.serverTimestamp(),
    };
    Get.find<ActivityController>().addActivity(data1);

    String title = "🙂 👋 New Club Invite";
    String msg =
        "${Get.find<UserController>().usermodel.value!.getName()} invited you to ${club.title} club";
    NotificationApi.sendNotification(
        [userModel.notificationtoken!], title, msg, "", "");

    Get.find<UserController>().myfollowing.refresh();
  }

  Future<void> unInviteUserToClub(Club club, UserModel user) async {
    await ClubApi().unInviteUserToClub(club, user);
    currentClub.value!.invited!.remove(user.uid!);
    Get.find<UserController>().myfollowing.refresh();
  }

  void saveClub() async {
    saveclubloading.value = true;
    DocumentReference ref = await addClub(
      title: clubtitlecontroller.value!.text,
      image: clubimage.value != null ? File(clubimage.value!.path) : null,
      description: descriptioncontroller.value!.text,
      allowfollowers: allowfollowers.value,
      membersprivate: membersprivate.value,
      membercanstartrooms: membercanstartrooms.value,
      selectedTopicsList: selectedInterestsList,
    );
    Club club = await ClubApi().getClubsById(ref.id);
    Get.back();
    Get.to(() => ViewClub(clubid: ref.id));
    Get.to(() => FollowersList());
    currentClub.value = club;
    saveclubloading.value = false;
  }
}
