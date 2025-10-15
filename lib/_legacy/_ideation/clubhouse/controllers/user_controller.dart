import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:logger/logger.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/home_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/arror_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/full_name_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/welcome_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/select_interests.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/firebase_refs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserController extends FullLifeCycleController with FullLifeCycleMixin {
  Rxn<UserModel> usermodel = Rxn(null);
  Rxn<UserModel> currentProfile = Rxn(UserModel());
  RxBool userLoadingCurrrentProfile = RxBool(false);
  RxBool userLoading = RxBool(false);
  Rxn<CroppedFile> imageFile = Rxn(null);
  RxBool uploadingImageLoading = RxBool(false);
  RxList events = RxList([]);
  RxBool loadingupcomingevents = RxBool(false);
  RxList<UserModel> userstofollow = RxList([]);
  RxList<UserModel> selecteduserstochatwith = RxList([]);
  RxBool loadingmyfollowing = RxBool(false);
  RxBool followloading = RxBool(false);
  RxBool addinginterests = RxBool(false);
  RxBool isLoading = RxBool(false);
  RxBool mutualfollowersloading = RxBool(false);
  RxBool loadingavailabletochat = RxBool(false);
  RxBool loadingintestes = RxBool(false);
  RxList<UserModel> myfollowing = RxList([]);
  RxList<UserModel> mutualfollowers = RxList([]);
  RxList<UserModel> filteredfollowers = RxList([]);
  RxList<String> selectedItemList = RxList([]);
  RxList<String> allinterestitens = RxList([]);
  Rxn<QuerySnapshot> tempList = Rxn();
  Rxn<FocusNode> focus = Rxn(null);

  final TextEditingController emailFieldController = TextEditingController();
  final TextEditingController passwordFieldController = TextEditingController();
  final TextEditingController fnameFieldController = TextEditingController();
  final TextEditingController lnameFieldController = TextEditingController();
  final TextEditingController usernameFieldController = TextEditingController();
  final TextEditingController confirmPasswordFieldController =
      TextEditingController();

  Rxn<TextEditingController> twitterController = Rxn(TextEditingController());
  Rxn<TextEditingController> instagramController = Rxn(TextEditingController());
  Rxn<TextEditingController> facebookController = Rxn(TextEditingController());
  Rxn<TextEditingController> linkedInController = Rxn(TextEditingController());
  RxList<UserModel> users = RxList([]);
  RxList<UserModel> allusers = RxList([]);
  RxList<Club> clubsTojoin = RxList([]);
  ClubController clubController = Get.put(ClubController());
  ActivityController activityController = Get.put(ActivityController());

  RxBool acceptingrequest = RxBool(false);
  Rxn<TextEditingController> searchfollowecontroller =
      Rxn(TextEditingController());
  RxBool hasMore = RxBool(true);
  static const int documentLimit = 10;
  Rxn<DocumentSnapshot> lastDocument = Rxn(null);
  ScrollController scrollController = ScrollController();

  @override
  void onDetached() {
    print('HomeController - onDetached called');
    UserApi()
        .updateUser({"online": false}, FirebaseAuth.instance.currentUser!.uid);
  }

  // Mandatory
  @override
  void onInactive() {
    print('HomeController - onInative called');
  }

  // Mandatory
  @override
  void onPaused() {
    print('HomeController - onPaused called');
  }

  // Mandatory
  @override
  void onResumed() async {
    print('HomeController - onResumed called');
    if (FirebaseAuth.instance.currentUser != null) {
      UserApi()
          .updateUser({"online": true}, FirebaseAuth.instance.currentUser!.uid);
    }
  }

  @override
  void onInit() {
    super.onInit();
    getAllInterests();
    getAllUsers(limit: 13);
    Get.put(ClubController()).getAllClubs(limit: 3);

    scrollController.addListener(() {
      double maxScroll = scrollController.position.maxScrollExtent;
      double currentScroll = scrollController.position.pixels;
      double delta = MediaQuery.of(Get.context!).size.height * 0.20;
      if (maxScroll - currentScroll <= delta) {
        getAllUsers(paginate: true);
      }
    });
  }

  acceptClubInvite(String clubid, {bool owner = false}) async {
    usermodel.value!.clubs!.add(clubid);
    refresh();

    acceptingrequest.value = true;
    if (Get.find<ClubController>().currentClub.value != null) {
      Get.find<ClubController>()
          .currentClub
          .value!
          .members!
          .add(usermodel.value!);
    }
    acceptingrequest.value = false;
    ClubApi().joinClub(clubid, FirebaseAuth.instance.currentUser!.uid, owner);
  }

  leaveClubInvite(Club club) async {
    var i = usermodel.value!.clubs?.indexWhere((element) => element == club.id);
    usermodel.value!.clubs!.removeAt(i!);
    refresh();
    acceptingrequest.value = true;

    if (Get.find<ClubController>().currentClub.value != null) {
      Get.find<ClubController>()
          .currentClub
          .value!
          .members!
          .remove(usermodel.value!);
    }

    acceptingrequest.value = false;
    ClubApi().leaveClub(club, FirebaseAuth.instance.currentUser!.uid);
  }

  getUserMutualFollowers() async {
    filteredfollowers.clear();
    mutualfollowers.clear();
    mutualfollowersloading.value = true;
    QuerySnapshot mutualfollower = await UserApi()
        .getUserMutualFollowers(FirebaseAuth.instance.currentUser!.uid);
    mutualfollower.docs.forEach((e) async {
      UserModel userModel = await UserApi.getUserById(e.id);
      mutualfollowers.add(userModel);
      filteredfollowers.add(userModel);
    });
    mutualfollowersloading.value = false;
  }

  getAllUsers({int limit = documentLimit, paginate = false}) async {
    QuerySnapshot querySnapshot;
    if (!paginate) {
      querySnapshot = await usersRef.limit(limit).get();
      allusers.assignAll(querySnapshot.docs
          .map((e) => UserModel.fromJson(e.data() as Map<String, dynamic>))
          .toList());
      return;
    }
    if (isLoading.isTrue) {
      print("stop");
      return;
    }
    if (hasMore.isFalse) {
      print('No More Users');
      return;
    }
    isLoading.value = true;
    if (lastDocument.value == null) {
      querySnapshot = await usersRef.limit(limit).get();
    } else {
      querySnapshot = await usersRef
          .startAfterDocument(lastDocument.value!)
          .limit(limit)
          .get();
    }
    if (querySnapshot.docs.length < documentLimit) {
      hasMore.value = false;
    }
    print("querySnapshot.docs.length ${querySnapshot.docs.length}");
    lastDocument.value = querySnapshot.docs[querySnapshot.docs.length - 1];
    allusers.addAll(querySnapshot.docs
        .map((e) => UserModel.fromJson(e.data() as Map<String, dynamic>))
        .toList());
    isLoading.value = false;
    refresh();
  }

  getAllInterests() async {
    loadingintestes.value = true;

    tempList.value = await interestsRef.get();
    loadingintestes.value = false;
  }

  uploadImage(String id, String dir, {bool update = false}) async {
    Get.find<UserController>().uploadingImageLoading.value = true;
    UserModel user = Get.find<OnboardingController>().onboardingUser;
    if (user.imagefile != null) {
      Reference firebaseSt = FirebaseStorage.instance
          .ref()
          .child('$dir/${FirebaseAuth.instance.currentUser!.uid}');
      UploadTask uploadTask = firebaseSt.putFile(user.imagefile!);

      await uploadTask.whenComplete(() async {
        String storagePath = await firebaseSt.getDownloadURL();
        user.profileImage = storagePath;
        user.profileImage = storagePath;
        if (update == true) {
          UserApi().updateUser(
            {"profileImage": storagePath},
            FirebaseAuth.instance.currentUser!.uid,
          );
          Get.find<UserController>()
              .getCurrentProfile(FirebaseAuth.instance.currentUser!.uid);
          Get.find<UserController>().uploadingImageLoading.value = false;
        }
      });

      try {
        if (update == true) {
          if (Get.find<UserController>().usermodel.value!.profileImage ==
                  null ||
              Get.find<UserController>().usermodel.value!.profileImage!.isEmpty)
            return;

          String? link =
              Get.find<UserController>().usermodel.value!.profileImage;
          link = link!.split("/")[7];
          link = link.replaceAll("%20", " ");
          link = link.replaceAll("%2C", ",");
          link = link.substring(0, link.indexOf('.jpg'));
          link = link.replaceAll("%2F", "/");
          Reference storageReferance = FirebaseStorage.instance.ref();
          storageReferance.child("/" + link + ".jpg").delete().then((_) {});
        }
      } catch (e) {}
    } else {
      user.profileImage = "";
    }
  }

  Future createUserInfo(String id) async {
    UserModel user = Get.find<OnboardingController>().onboardingUser;
    await uploadImage(id, "profile");
    var userOneSignalId = await OneSignal.shared.getDeviceState();
    var data = {
      "twitter": "",
      "facebook": "",
      "instagram": "",
      "linkedIn": "",
      "username": user.username,
      "firstname": user.firstname,
      "pausenotifications": user.pausenotifications,
      "email": FirebaseAuth.instance.currentUser!.email,
      "uid": id,
      "lastname": user.lastname,
      "bio": "",
      "enabled": true,
      "online": true,
      "activeroom": "",
      "callmute": false,
      "followers": [],
      "referrerid": user.referrerid,
      "following": [],
      "imageurl": user.profileImage,
      "notificationtoken": userOneSignalId!.userId,
      "profileImage": user.profileImage,
      "interests": [],
      "isNewUser": true,
      "lastAccessTime": DateTime.now().microsecondsSinceEpoch,
      "membersince": DateTime.now().microsecondsSinceEpoch,
      "joinedclubs": "",
    };

    await UserApi().saveUser(id, data);

    SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setString("referrerId", "");
    Get.offAll(() => InterestsPick(
          title: "",
          showbackarrow: false,
          fromsignup: true,
        ));
  }

  getMyFollowing(String userid, String type) async {
    loadingmyfollowing.value = true;

    myfollowing.clear();
    if (type == "followers") {
      usermodel.value!.followers!.forEach((e) async {
        UserModel userModel = await UserApi.getUserById(e);
        myfollowing.add(userModel);
      });
    } else {
      usermodel.value!.following!.forEach((e) async {
        UserModel userModel = await UserApi.getUserById(e);
        myfollowing.add(userModel);
      });
    }
    loadingmyfollowing.value = false;
  }

  getProfileEvents(String userid, [int? limit]) async {
    loadingupcomingevents.value = true;
    QuerySnapshot? querySnapshot =
        await UpcomingRoomApi().getUpcomingEvents(userid, limit: limit);
    events
        .assignAll(querySnapshot!.docs.map((e) => Event.fromJson(e)).toList());
    loadingupcomingevents.value = false;
  }

  getMyOnlineFriends({String? excludeid}) async {
    List user = await UserApi()
        .getOnlineFriends(Get.put(UserController()).usermodel.value!.uid!);
    return user.map((e) => UserModel.fromJson(e)).toList();
  }

  void sendNotificationToUsersiFollow(
      String title, String msg, var screen, String id) {
    Get.find<UserController>()
        .usermodel
        .value!
        .followers!
        .forEach((element) async {
      var user = await UserApi.getUserById(element);
      var userModel = UserModel.fromJson(user);
      if (userModel.uid != Get.find<UserController>().usermodel.value!.uid) {
        NotificationApi.sendNotification(
            [userModel.notificationtoken!], title, msg, screen, id);
      }
    });
  }

  deactivateAccount(BuildContext context) {
    UserApi().updateUser(
      {"accountstatus": false},
      Get.find<UserController>().usermodel.value!.uid!,
    );
    Get.find<UserController>().signOut();
    Navigator.pushAndRemoveUntil<dynamic>(
      context,
      MaterialPageRoute<dynamic>(
        builder: (BuildContext context) => WelcomeScreen(),
      ),
      (route) => false, //if you want to disable back feature set to false
    );
  }

  checkUsername(String text) async {
    text = text.trim();
    var user = await UserApi().getUserByUsername(text);
    return user;
  }

  getUserProfile(String uid) async {
    Logger().i('getUserProfile called $uid');
    try {
      userLoading.value = true;
      UserModel user = await UserApi.getUserById(uid);
      Logger().i(user);

      QuerySnapshot followers = await UserApi().getUserFollowers(uid);
      user.followers!.addAll(followers.docs.map((e) => e.id).toList());

      QuerySnapshot following = await UserApi().getUserFollowing(uid);
      user.following!.addAll(following.docs.map((e) => e.id).toList());
      QuerySnapshot blockusers = await UserApi().getBlockedUsers(uid);
      user.blocked!.addAll(blockusers.docs.map((e) => e.id).toList());

      QuerySnapshot clubs = await UserApi().getMyClubs(uid);
      user.clubs!.addAll(clubs.docs.map((e) => e.id).toList());

      currentProfile.value = user;
      userLoading.value = false;
      clubController.getUserClubs(currentProfile.value!.uid!);
    } catch (e) {
      print(e.toString());
      Get.offAll(() => FullNamePage());
    }
  }

  getCurrentProfile(String uid) async {
    try {
      // if (!userLoading.value) {
      userLoading.value = true;
      // }
      UserModel user = await UserApi.getUserById(uid);
      QuerySnapshot followers = await UserApi().getUserFollowers(uid);
      user.followers!.addAll(followers.docs.map((e) => e.id).toList());
      QuerySnapshot following = await UserApi().getUserFollowing(uid);
      user.following!.addAll(following.docs.map((e) => e.id).toList());

      QuerySnapshot blockusers = await UserApi().getBlockedUsers(uid);
      user.blocked!.addAll(blockusers.docs.map((e) => e.id).toList());

      QuerySnapshot clubs = await UserApi().getMyClubs(uid);
      user.clubs!.addAll(clubs.docs.map((e) => e.id).toList());

      usermodel.value = user;
      currentProfile.value = user;
      Get.find<ClubController>().getUserClubs(uid);
      getMyFollowing(FirebaseAuth.instance.currentUser!.uid, "followers");
      refresh();
      userLoading.value = false;
    } catch (e) {
      print(e);
      // Get.offAll(() => FullNamePage());
    }
  }

  getRoomTypes() async {
    Get.find<RoomsController>()
        .lobbyBottomSheets
        .removeWhere((element) => element.club != null);
    if (usermodel.value != null) {
      usermodel.value!.clubs!.forEach((element) async {
        Club club = await ClubApi().getClubsById(element);
        if (club.membercanstartrooms == true ||
            club.ownerid == FirebaseAuth.instance.currentUser!.uid) {
          RoomItem roomItem = RoomItem.fromJson({
            'image': club.imageurl,
            'text': club.title,
            'type': 'club',
            'selectedMessage': 'Start a room for ${club.title}',
            'club': club
          });
          Get.find<RoomsController>().lobbyBottomSheets.add(roomItem);
        }
      });
    }

    Get.find<RoomsController>().lobbyBottomSheets.refresh();
  }

  signOut() async {
    await UserApi()
        .updateUser({"online": false}, FirebaseAuth.instance.currentUser!.uid);
    FirebaseAuth.instance.signOut();
    GoogleSignIn().signOut();
    Get.offAll(WelcomeScreen());
  }

  deleteAccount() async {
    FirebaseAuth.instance.currentUser!.delete();
    Get.offAll(WelcomeScreen());
  }

  loginRedirect(User user, String logintype) {
    UserApi.getUserById(user.uid).then((value) async {
      if (value != null) {
        usermodel.value = value;
        if (value.enabled == false) {
          return Get.offAll(() => ErrorPage());
        } else {
          var userOneSignalId = await OneSignal.shared.getDeviceState();
          await UserApi().updateUser(
            {
              "notificationtoken": userOneSignalId?.userId,
              "accountstatus": true,
              "logintype": logintype,
            },
            user.uid,
          );
          Get.put(EventController());
          getAllInterests();
          getAllUsers(limit: 3);
          Get.put(ClubController()).getAllClubs(limit: 3);

          return Get.offAll(() => HomePage());
        }
      } else {
        return Get.to(() => FullNamePage());
      }
    });
  }

  folloUser(UserModel otherUser) async {
    followloading.value = true;
    usermodel.value!.following!.add(otherUser.uid!);
    usermodel.refresh();
    followloading.value = false;
    await UserApi().followUser(otherUser);
    var data1 = {
      "imageurl": usermodel.value!.profileImage,
      "name": "",
      'to': usermodel.value!.uid,
      "message": "you started following ${otherUser.getName()}",
      "time": FieldValue.serverTimestamp(),
      "type": "user",
      "actionkey": otherUser.uid,
    };
    activityController.addActivity(data1);
    var data2 = {
      "imageurl": usermodel.value!.profileImage,
      "name": usermodel.value!.getName(),
      "message": " started following you",
      'to': otherUser.uid,
      "time": FieldValue.serverTimestamp(),
      "type": "user",
      "actionkey": usermodel.value!.uid,
    };
    activityController.addActivity(data2);

    String title = "🙂 👋 New Follower";
    String msg = "${usermodel.value!.getName()} started following you";
    if (otherUser.notificationtoken != null) {
      NotificationApi.sendNotification([otherUser.notificationtoken!], title,
          msg, "ProfilePage", usermodel.value!.uid!);
    }
  }

  unFolloUser(UserModel otherUser) async {
    followloading.value = true;
    usermodel.value!.following!.remove(otherUser.uid!);
    usermodel.refresh();
    UserApi().unFollowUser(otherUser);
    followloading.value = false;
  }

  navigateToProfile(String userid) async {
    if (FirebaseAuth.instance.currentUser!.uid == userid) {
      await getCurrentProfile(userid);
      currentProfile.value = usermodel.value;
    } else {
      await Get.find<UserController>().getUserProfile(userid);
    }
  }

  /// PRODUCTION SIGNIN IN WITH PHONE NUMBER
  Future signInWithOTP(verId, smsCode, [String? phone]) async {
    PhoneAuthCredential authCreds =
        PhoneAuthProvider.credential(verificationId: verId, smsCode: smsCode);
    try {
      var result = await FirebaseAuth.instance.signInWithCredential(authCreds);
      if (result.user != null) {
        Get.find<UserController>()
            .loginRedirect(FirebaseAuth.instance.currentUser!, "phone");
      } else {
        print("Error");
      }
    } catch (e) {
      return "null";
    }
  }

  register(String password, String emailAddress) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );
      Get.find<UserController>()
          .loginRedirect(FirebaseAuth.instance.currentUser!, "email");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  authenticate(String password, String emailAddress) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: emailAddress, password: password);
      Get.find<UserController>()
          .loginRedirect(FirebaseAuth.instance.currentUser!, "email");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }

  void resetPassword() {}

  @override
  void onHidden() {
    // TODO: implement onHidden
  }
}
