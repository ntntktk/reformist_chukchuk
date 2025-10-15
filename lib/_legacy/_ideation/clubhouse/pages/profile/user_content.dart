import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/following_followers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

//ignore: must_be_immutable
class UserContent extends StatelessWidget {
  String userrId;
  final bool? fromRoom;

  // final Room room;
  final bool? short;
  final bool isTwoLineDescription;
  final bool isMe;

  UserContent(this.userrId,
      {this.isTwoLineDescription = true,
      this.isMe = false,
      this.fromRoom,
      this.short});

  UserController userController = Get.find<UserController>();
  EventController eventController = Get.find<EventController>();
  final picker = ImagePicker();

  String followtxt = "";

  _cropImage(filePath) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
        sourcePath: filePath,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        // aspectRatioPresets: [CropAspectRatioPreset.square],
        compressQuality: 70,
        maxHeight: imageUploadSize,
        maxWidth: imageUploadSize,
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Style.themeColor,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
            // aspectRatioPresets: [CropAspectRatioPreset.square],
          ),
          IOSUiSettings(
            minimumAspectRatio: 1.0,
            // aspectRatioPresets: [CropAspectRatioPreset.square],
          ),
        ]);
    if (croppedImage != null) {
      userController.imageFile.value = croppedImage;
      Get.put(OnboardingController()).imageFile =
          File(userController.imageFile.value!.path);
    }
  }

  _getFromGallery(ImageSource imageSource) async {
    XFile? pickedFile = await picker.pickImage(
      source: imageSource,
    );
    _cropImage(pickedFile!.path);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              if (userController.currentProfile.value!.uid! ==
                  FirebaseAuth.instance.currentUser!.uid) {
                updateUserPhoto("upload", context);
              } else {
                updateUserPhoto("view", context);
              }
            },
            child: RoundImage(
              url: userController.currentProfile.value!.profileImage!,
              txtsize: 35,
              txt: userController.currentProfile.value!.firstname!,
              width: 110,
              height: 110,
              borderRadius: 40,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () {
                  Get.to(() => FollowingFollowers(
                      type: "followers",
                      userid: userController.currentProfile.value!.uid!));
                },
                child: Row(children: [
                  Container(
                    margin: EdgeInsets.only(right: 10),
                    child: Text(
                      userController.currentProfile.value!.followers!.length
                          .toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: "LucidaGrande",
                          color: Style.black),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Text('Followers',
                      style: TextStyle(
                          fontSize: 12,
                          fontFamily: "LucidaGrande",
                          color: Style.black)),
                ]),
              ),
              SizedBox(
                width: 30,
              ),
              InkWell(
                onTap: () {
                  Get.to(() => FollowingFollowers(
                      type: "following",
                      userid: userController.currentProfile.value!.uid!));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 10),
                      child: Text(
                        userController.currentProfile.value!.following!.length
                            .toString(),
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: "LucidaGrande",
                            color: Style.black),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      'Following',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          fontFamily: "LucidaGrande"),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          if (userController.currentProfile.value!.uid !=
              FirebaseAuth.instance.currentUser!.uid)
            Obx(
              () => InkWell(
                onTap: () {
                  if (userController.currentProfile.value!.followers!
                      .contains(FirebaseAuth.instance.currentUser!.uid)) {
                    userController.currentProfile.value!.followers!
                        .remove(FirebaseAuth.instance.currentUser!.uid);
                    userController
                        .unFolloUser(userController.currentProfile.value!);
                  } else {
                    userController.currentProfile.value!.followers!
                        .add(FirebaseAuth.instance.currentUser!.uid);
                    userController
                        .folloUser(userController.currentProfile.value!);
                  }
                  userController.currentProfile.refresh();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: userController.currentProfile.value!.blocked!
                              .contains(FirebaseAuth.instance.currentUser!.uid)
                          ? Colors.red
                          : Colors.blue),
                  child: Text(
                    userController.currentProfile.value!.followers!.indexWhere(
                                (element) =>
                                    element ==
                                    FirebaseAuth.instance.currentUser!.uid) !=
                            -1
                        ? "Following"
                        : "follow",
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ),
              ),
            ),
          SizedBox(
            height: 10,
          ),
          InkWell(
            onTap: userController.currentProfile.value!.uid !=
                    FirebaseAuth.instance.currentUser!.uid
                ? null
                : () {
                    editProfileInfo(
                      context,
                      texttoedit:
                          userController.currentProfile.value!.getName(),
                      action: "name",
                    );
                  },
            child: Text(
              userController.currentProfile.value!.getName(),
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "LucidaGrande",
                  color: Colors.black87),
            ),
          ),
          SizedBox(
            height: 5,
          ),
          InkWell(
            onTap: userController.currentProfile.value!.uid !=
                    FirebaseAuth.instance.currentUser!.uid
                ? null
                : () {
                    editProfileInfo(
                      context,
                      texttoedit: userController.currentProfile.value!.username,
                      action: "username",
                    );
                  },
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                userController.currentProfile.value!.username!,
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    fontFamily: "LucidaGrande",
                    color: Colors.black87),
              ),
            ),
          ),
          SizedBox(
            height: 5,
          ),
          if (userController.currentProfile.value!.linkedIn != null &&
                  userController.currentProfile.value!.linkedIn!.isNotEmpty ||
              userController.currentProfile.value!.instagram != null &&
                  Get.find<UserController>()
                      .currentProfile
                      .value!
                      .instagram!
                      .isNotEmpty ||
              userController.currentProfile.value!.facebook != null &&
                  userController.currentProfile.value!.facebook!.isNotEmpty ||
              userController.currentProfile.value!.twitter != null &&
                  userController.currentProfile.value!.twitter!.isNotEmpty)
            SizedBox(
              height: 50,
              child: GridView.count(
                primary: false,
                padding: EdgeInsets.zero,
                shrinkWrap: false,
                childAspectRatio: 8.5,
                crossAxisCount: 2,
                children: [
                  if (userController.currentProfile.value!.twitter != null)
                    InkWell(
                      onTap: () => launchUrl(Uri.parse(
                          userController.currentProfile.value!.twitter!)),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/twitter.png",
                            color: Style.Blue,
                            height: 15,
                            width: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Twitter",
                            style: TextStyle(color: Style.Blue),
                          )
                        ],
                      ),
                    ),
                  if (userController.currentProfile.value!.instagram != null)
                    InkWell(
                      onTap: () => launchUrl(Uri.parse(
                          userController.currentProfile.value!.instagram!)),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/insta.png",
                            color: Style.Blue,
                            height: 15,
                            width: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Instagram",
                            style: TextStyle(color: Style.Blue),
                          )
                        ],
                      ),
                    ),
                  if (userController.currentProfile.value!.facebook != null)
                    InkWell(
                      onTap: () => launchUrl(Uri.parse(
                          userController.currentProfile.value!.facebook!)),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/facebook.png",
                            color: Style.Blue,
                            height: 15,
                            width: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Facebook",
                            style: TextStyle(color: Style.Blue),
                          )
                        ],
                      ),
                    ),
                  if (userController.currentProfile.value!.linkedIn != null)
                    InkWell(
                      onTap: () => launchUrl(Uri.parse(
                          userController.currentProfile.value!.linkedIn!)),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/linkedin.png",
                            color: Style.Blue,
                            height: 15,
                            width: 15,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text("LinkedIn",
                              style: TextStyle(
                                color: Style.Blue,
                              ))
                        ],
                      ),
                    ),
                ],
              ),
            ),
          if (userController.currentProfile.value!.uid ==
                  FirebaseAuth.instance.currentUser!.uid &&
              userController.currentProfile.value!.bio!.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: InkWell(
                onTap: () {
                  editProfileInfo(texttoedit: "", action: "bio", context);
                },
                child: Text(
                  userController.currentProfile.value!.bio!.isEmpty
                      ? "Add a bio"
                      : userController.currentProfile.value!.bio!,
                  style: TextStyle(
                      fontSize: 15,
                      color: userController.currentProfile.value!.bio!.isEmpty
                          ? Style.Blue
                          : Colors.black),
                ),
              ),
            ),
          if (userController.currentProfile.value!.bio!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: InkWell(
                onTap: userController.currentProfile.value!.uid !=
                        FirebaseAuth.instance.currentUser!.uid
                    ? null
                    : () {
                        editProfileInfo(
                            texttoedit:
                                userController.currentProfile.value!.bio!,
                            action: "bio",
                            context);
                      },
                child: Text(
                  userController.currentProfile.value!.bio!,
                  // overflow: TextOverflow.ellipsis,
                  maxLines: short == true ? 2 : null,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                    fontFamily: "LucidaGrande",
                  ),
                ),
              ),
            ),
          SizedBox(
            height: 5,
          ),
          Divider(
            color: Style.AccentBrown,
          ),
          SizedBox(
            height: 4,
          ),
          Obx(
            () {
              if (userController.loadingupcomingevents.isTrue) {
                return Container(
                  child: CircularProgressIndicator(),
                );
              }
              if (userController.events.length > 0) {
                return ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: userController.events.map<Widget>((event) {
                      return InkWell(
                        onTap: () {
                          upcomingroomBottomSheet(context, event, false, false);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      DateFormat("dd, MM yyyy")
                                          .format(DateTime
                                              .fromMillisecondsSinceEpoch(
                                                  event.eventdate!))
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black),
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      DateFormat("h:mma")
                                          .format(DateTime
                                              .fromMillisecondsSinceEpoch(
                                                  event.eventtime!))
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black),
                                          text: event.title),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (event.clubListNames!.length > 0)
                                      CategoryRow(
                                        category: event.clubListNames!,
                                      ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    RichText(
                                      text: TextSpan(
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black),
                                          text: event.description),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                child: Icon(
                                  CupertinoIcons.bell,
                                  color: event.users!.indexWhere((element) =>
                                              element.uid ==
                                              userController
                                                  .currentProfile.value!.uid) !=
                                          -1
                                      ? Colors.red
                                      : Colors.black,
                                ),
                                onTap: () async {
                                  if (event.users!.indexWhere((element) =>
                                          element.uid ==
                                          userController
                                              .currentProfile.value!.uid) ==
                                      -1) {
                                    await eventController.addUsertoEvent(event,
                                        fromhome: true);
                                  } else {}
                                },
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList());
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: false,
          title: const Text('Add a profile photo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.gallery);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Choose from galley"),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.camera);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Take photo"),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  /*
      user profile photo
   */
  updateUserPhoto(String type, BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Style.LightBrown,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )),
      builder: (context) {
        return DraggableScrollableSheet(
            initialChildSize: 0.9,
            expand: false,
            builder: (BuildContext context, ScrollController scrollController) {
              return Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (type == "view")
                        Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                            onTap: () => Get.back(),
                            child: Icon(
                              Icons.close,
                              size: 30,
                            ),
                          ),
                        ),
                      if (type == "upload")
                        Text(
                          "Change your photo",
                          style: TextStyle(fontSize: 26),
                        ),
                      SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {
                          if (type == "upload") _showMyDialog(context);
                        },
                        child: type == "view"
                            ? Center(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: Container(
                                    height: 250,
                                    width: 250,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[350],
                                      borderRadius: BorderRadius.circular(80),
                                      image: userController.currentProfile
                                              .value!.profileImage!.isNotEmpty
                                          ? DecorationImage(
                                              image: NetworkImage(userController
                                                  .currentProfile
                                                  .value!
                                                  .profileImage!),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                  ),
                                ),
                              )
                            : Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(80),
                                ),
                                child: userController.imageFile.value != null
                                    ? CircleAvatar(
                                        radius: 100,
                                        backgroundColor: Colors.grey,
                                        backgroundImage: MemoryImage(File(
                                                userController
                                                    .imageFile.value!.path)
                                            .readAsBytesSync()),
                                      )
                                    : Icon(
                                        Icons.add_photo_alternate_outlined,
                                        size: 100,
                                        color: Style.AccentBlue,
                                      ),
                              ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Obx(
                        () => userController.uploadingImageLoading.isTrue
                            ? Container(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : type == "view"
                                ? Container()
                                : CustomButton(
                                    text: "Done",
                                    color: Style.Blue,
                                    onPressed: type == "update" &&
                                            File(userController
                                                    .imageFile.value!.path)
                                                .path
                                                .isEmpty
                                        ? null
                                        : () async {
                                            if (userController
                                                    .imageFile.value !=
                                                null) {
                                              await userController.uploadImage(
                                                  FirebaseAuth.instance
                                                      .currentUser!.uid,
                                                  "profile",
                                                  update:
                                                      true); //createUserInfo(FirebaseAuth.instance.currentUser.uid);
                                            } else {
                                              Get.back();
                                              Get.snackbar("", "",
                                                  snackPosition:
                                                      SnackPosition.BOTTOM,
                                                  borderRadius: 0,
                                                  margin: EdgeInsets.all(0),
                                                  backgroundColor: Colors.red,
                                                  colorText: Colors.white,
                                                  messageText:
                                                      Text.rich(TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            "Choose your profile image first",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 16.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  )));
                                            }

                                            Navigator.pop(context);
                                          },
                                  ),
                      )
                    ],
                  ),
                ),
              );
            });
      },
    );
  }

  /*
      user profile bio
   */
  editProfileInfo(BuildContext context, {String? texttoedit, String? action}) {
    var biocontroller = TextEditingController();

    biocontroller.text = texttoedit!;
    _firstNameController.text =
        texttoedit.split(" ").length > 0 ? texttoedit.split(" ")[0] : "";
    _lastNameController.text =
        texttoedit.split(" ").length > 1 ? texttoedit.split(" ")[1] : "";

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Style.LightBrown,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )),
      builder: (context) {
        return DraggableScrollableSheet(
            initialChildSize: 0.9,
            expand: false,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                padding: EdgeInsets.only(right: 30, left: 30, top: 30),
                child: Column(
                  children: [
                    Text(
                      "Update your $action",
                      style: TextStyle(fontSize: 21, color: Colors.black),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    if (action == "name") buildForm(),
                    if (action != "name")
                      Container(
                        decoration: new BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        height: 200,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: TextFormField(
                          controller: biocontroller,
                          maxLength: null,
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                              hintStyle: TextStyle(
                                fontSize: 20,
                              ),
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              fillColor: Colors.white),
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    SizedBox(
                      height: 30,
                    ),
                    CustomButton(
                      text: "Done",
                      color: Style.Blue,
                      onPressed: () {
                        if (action == "name") {
                          if (_firstNameController.text.isNotEmpty &&
                              _lastNameController.text.isNotEmpty) {
                            Navigator.pop(context);
                            UserApi().updateUser(
                              {
                                "firstname": _firstNameController.text,
                                "lastname": _lastNameController.text
                              },
                              userController.currentProfile.value!.uid!,
                            );
                          }
                        } else if (action == "username") {
                          userController
                              .checkUsername(biocontroller.text)
                              .then((value) {
                            if (value == 0) {
                              Navigator.pop(context);
                              UserApi().updateUser(
                                {action!: biocontroller.text},
                                userController.currentProfile.value!.uid!,
                              );
                            } else {
                              topTrayPopup("Username is already taken");
                            }
                          });
                        } else {
                          Navigator.pop(context);
                          UserApi().updateUser(
                            {"bio": biocontroller.text},
                            userController.currentProfile.value!.uid!,
                          );
                        }
                        userController.getUserProfile(userrId);
                      },
                    )
                  ],
                ),
              );
            });
      },
    );
  }

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _firstNameFormKey = GlobalKey<FormState>();
  final _lastNameFormKey = GlobalKey<FormState>();

  Widget buildForm() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Form(
              key: _firstNameFormKey,
              child: TextFormField(
                textAlign: TextAlign.center,
                onChanged: (value) {
                  _firstNameFormKey.currentState!.validate();
                },
                controller: _firstNameController,
                autocorrect: false,
                autofocus: false,
                decoration: InputDecoration(
                  hintText: 'First Name',
                  hintStyle: TextStyle(fontSize: 20, color: Style.AccentBrown),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                ),
                keyboardType: TextInputType.text,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Form(
              key: _lastNameFormKey,
              child: TextFormField(
                textAlign: TextAlign.center,
                onChanged: (value) {
                  _lastNameFormKey.currentState!.validate();
                },
                controller: _lastNameController,
                autocorrect: false,
                autofocus: false,
                decoration: InputDecoration(
                  hintText: 'Last Name',
                  hintStyle: TextStyle(fontSize: 20, color: Style.AccentBrown),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                ),
                keyboardType: TextInputType.text,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
