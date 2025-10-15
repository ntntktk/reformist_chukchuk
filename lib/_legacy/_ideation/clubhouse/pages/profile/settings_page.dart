import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/deactivate_account.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../room/select_interests.dart';

Future<void> _deleteAccount(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        scrollable: false,
        title: const Text(
            'Are you sure you want to delete the account permanently?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "No",
                      style: TextStyle(color: Style.AccentBlue),
                    )),
                SizedBox(
                  height: 20,
                ),
                InkWell(
                    onTap: () {
                      Get.find<UserController>().deleteAccount();
                    },
                    child: Text(
                      "YES",
                      style: TextStyle(color: Colors.red),
                    ))
              ],
            )
          ],
        ),
      );
    },
  );
}

//ignore: must_be_immutable
class SettingsPage extends StatelessWidget {
  SettingsPage();

  bool pause = false;
  UserController userController = Get.find<UserController>();
  String socialLinkError = '';

  @override
  Widget build(BuildContext context) {
    pause = userController.usermodel.value!.pausenotifications!;
    userController.twitterController.value!.text =
        userController.usermodel.value!.twitter ?? "";
    userController.instagramController.value!.text =
        userController.usermodel.value!.instagram ?? "";
    userController.facebookController.value!.text =
        userController.usermodel.value!.facebook ?? "";
    userController.linkedInController.value!.text =
        userController.usermodel.value!.linkedIn ?? "";

    return Scaffold(
      backgroundColor: Style.themeColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(right: 20.0, left: 20.0, bottom: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.keyboard_arrow_left,
                            color: Colors.black,
                            size: 40.0,
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "Settings",
                              style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black,
                                  letterSpacing: 0.7),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.white),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Get.to(() => DeactivateAccount());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(right: 20),
                                  child: RoundImage(
                                    url: userController
                                        .usermodel.value!.profileImage!,
                                    txtsize: 20,
                                    txt: userController
                                        .usermodel.value!.firstname!,
                                    width: 50,
                                    height: 50,
                                    borderRadius: 15,
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      userController.usermodel.value!.getName(),
                                      style: (TextStyle(
                                          fontSize: 16, color: Colors.black)),
                                    ),
                                    Text(
                                      userController.usermodel.value!.username!,
                                      style: (TextStyle(
                                          fontSize: 13, color: Colors.black)),
                                    )
                                  ],
                                ),
                              ],
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.white),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          setSocialLink('twitter', context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Twitter",
                              style: (TextStyle(
                                  fontSize: 16, color: Colors.black)),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                      ),
                      InkWell(
                        onTap: () {
                          setSocialLink('instagram', context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Instagram",
                              style: (TextStyle(
                                  fontSize: 16, color: Colors.black)),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      Divider(color: Colors.grey),
                      InkWell(
                        onTap: () {
                          setSocialLink('facebook', context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Facebook",
                              style: (TextStyle(
                                  fontSize: 16, color: Colors.black)),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      Divider(color: Colors.grey),
                      InkWell(
                        onTap: () {
                          setSocialLink('linkedin', context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "LinkedIn",
                              style: (TextStyle(
                                  fontSize: 16, color: Colors.black)),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => InterestsPick(
                          fromsignup: false,
                        ));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Interests",
                          style: (TextStyle(fontSize: 16, color: Colors.black)),
                        ),
                        Obx(
                          () => Row(
                            children: [
                              Text(
                                userController
                                    .usermodel.value!.interests!.length
                                    .toString(),
                                style: (TextStyle(
                                  fontSize: 16,
                                  color: Colors.black54,
                                )),
                              ),
                              Icon(
                                Icons.keyboard_arrow_right_rounded,
                                size: 30,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.white),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () async {
                          if (await canLaunchUrl(Uri.parse(whatsnewurl)))
                            await launchUrl(Uri.parse(whatsnewurl));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "What's New",
                                style: (TextStyle(
                                    fontSize: 16, color: Colors.black)),
                              ),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Colors.grey),
                      InkWell(
                        onTap: () async {
                          if (await canLaunchUrl(Uri.parse(contactusurl)))
                            await launchUrl(Uri.parse(contactusurl));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "FAQ / Contact Us",
                                style: (TextStyle(
                                    fontSize: 16, color: Colors.black)),
                              ),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Colors.grey),
                      InkWell(
                        onTap: () async {
                          if (await canLaunchUrl(
                              Uri.parse(communityguidelinesurl)))
                            await launchUrl(Uri.parse(communityguidelinesurl));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Community Guidelines",
                                style: (TextStyle(
                                    fontSize: 16, color: Colors.black)),
                              ),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                      ),
                      InkWell(
                        onTap: () async {
                          if (await canLaunchUrl(
                              Uri.parse(terms_and_conditions)))
                            await launchUrl(Uri.parse(terms_and_conditions));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Terms of Service",
                                style: (TextStyle(
                                    fontSize: 16, color: Colors.black)),
                              ),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Colors.grey),
                      InkWell(
                        onTap: () async {
                          if (await canLaunchUrl(Uri.parse(privacy_policy)))
                            await launchUrl(Uri.parse(privacy_policy));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Privacy Policy",
                                style: (TextStyle(
                                    fontSize: 16, color: Colors.black)),
                              ),
                              Icon(
                                CupertinoIcons.arrow_up_right,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Colors.grey),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.white),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          _deleteAccount(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Delete Account",
                              style: (TextStyle(
                                  fontSize: 16, color: Colors.black)),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 30,
                              color: Colors.black54,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                InkWell(
                  onTap: () {
                    userController.signOut();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Log out",
                            style: (TextStyle(
                                fontSize: 18,
                                color: Colors.red,
                                letterSpacing: 0.7)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  setSocialLink(String type, BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Style.themeColor,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )),
      builder: (context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return DraggableScrollableSheet(
              initialChildSize: 0.93,
              expand: false,
              builder:
                  (BuildContext context, ScrollController scrollController) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(Icons.arrow_back_ios,
                                size: 30, color: Colors.black),
                          ),
                          Center(
                              child: Text(
                            type,
                            style: TextStyle(fontSize: 21, color: Colors.black),
                          )),
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Column(
                        children: [
                          TextFormField(
                            controller: type == 'twitter'
                                ? userController.twitterController.value
                                : type == 'instagram'
                                    ? userController.instagramController.value
                                    : type == 'facebook'
                                        ? userController
                                            .facebookController.value
                                        : userController
                                            .linkedInController.value,
                            autocorrect: false,
                            decoration: InputDecoration(
                              fillColor: Colors.grey[300],
                              filled: true,
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              hintText: 'Paste a link to your account',
                              hintStyle: TextStyle(
                                fontSize: 18,
                              ),
                              errorText: socialLinkError,
                            ),
                            keyboardType: TextInputType.url,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: 100,
                          ),
                          CustomButton(
                              text: "SAVE",
                              color: Style.Blue,
                              onPressed: () async {
                                var savedItem = type == 'twitter'
                                    ? userController
                                        .twitterController.value!.text
                                    : type == 'instagram'
                                        ? userController
                                            .instagramController.value!.text
                                        : type == 'facebook'
                                            ? userController
                                                .facebookController.value!.text
                                            : userController
                                                .linkedInController.value!.text;

                                if (Uri.parse(savedItem).host != '') {
                                  await UserApi().updateUser({type: savedItem},
                                      userController.usermodel.value!.uid!);
                                  Navigator.pop(context);
                                  type == 'twitter'
                                      ? userController
                                          .twitterController.value!.text = ""
                                      : type == 'instagram'
                                          ? userController.instagramController
                                              .value!.text = ""
                                          : type == 'facebook'
                                              ? userController
                                                  .facebookController
                                                  .value!
                                                  .text = ""
                                              : userController
                                                  .linkedInController
                                                  .value!
                                                  .text = "";
                                  socialLinkError = "";
                                  setState(() {});
                                } else {
                                  socialLinkError = "Link not correct";
                                  setState(() {});
                                }
                              })
                        ],
                      ),
                    ],
                  ),
                );
              });
        });
      },
    );
  }
}
