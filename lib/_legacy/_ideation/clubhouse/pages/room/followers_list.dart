import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';

import '../../controllers/controllers.dart';
import '../../widgets/widgets.dart';

//ignore: must_be_immutable
class FollowersList extends StatelessWidget {
  FollowersList();

  UserController userController = Get.find<UserController>();
  ClubController clubController = Get.find<ClubController>();

  @override
  Widget build(BuildContext context) {
    userController.getMyFollowing("", "followers");
    return Scaffold(
      backgroundColor: Style.AccentBlue,
      body: CupertinoPageScaffold(
        backgroundColor: Style.themeColor,
        navigationBar: CupertinoNavigationBar(
          border: null,
          padding: EdgeInsetsDirectional.fromSTEB(0, 10, 10, 10),
          backgroundColor: Style.themeColor,
          automaticallyImplyLeading: false,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: Icon(
              CupertinoIcons.back,
              size: 35,
              color: CupertinoColors.black,
            ),
            onPressed: () {
              Get.back();
            },
          ),
          middle: Text(
            "ADD MEMBERS",
            textScaleFactor: 1.0,
            style: TextStyle(fontSize: 21, color: Colors.black),
          ),
          trailing: clubController.currentClub.value!.id == null
              ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: GestureDetector(
                    onTap: () async {
                      await Get.find<ClubController>().addClub(
                          title: clubController.currentClub.value!.title!,
                          description:
                              clubController.currentClub.value!.description!,
                          allowfollowers:
                              clubController.currentClub.value!.allowfollowers!,
                          membersprivate:
                              clubController.currentClub.value!.membersprivate!,
                          membercanstartrooms: clubController
                              .currentClub.value!.membercanstartrooms!,
                          selectedTopicsList:
                              clubController.currentClub.value!.topics!);
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Done",
                      style: TextStyle(
                          color: Colors.green,
                          fontSize: 23,
                          fontFamily: "InterSemiBold"),
                    ),
                  ),
                )
              : null,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[300]),
                child: TextField(
                    style: TextStyle(
                      fontSize: 16.0,
                      color: Colors.black,
                    ),
                    focusNode: userController.focus.value,
                    controller: userController.searchfollowecontroller.value,
                    onChanged: (value) {},
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.fromLTRB(8.0, 13.0, 8.0, 8.0),
                      prefixIcon: Icon(Icons.search, color: Colors.black54),
                      hintText: "Find People",
                      hintStyle: TextStyle(color: Colors.black54),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                    )),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Recommended Members",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 5.0, left: 5.0),
                child: Divider(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Expanded(child: Obx(() {
                if (userController.loadingmyfollowing.isTrue) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (userController.myfollowing.length == 0) {
                  return noDataWidget("No users to invite yet");
                }
                return ListView.separated(
                  separatorBuilder: (c, i) {
                    return Container(
                      height: 15,
                    );
                  },
                  itemCount:
                      _buildSearchList(userController.myfollowing).length,
                  itemBuilder: (context, index) {
                    return singleItem(
                        _buildSearchList(userController.myfollowing)[index]);
                  },
                );
              })),
            ],
          ),
        ),
      ),
    );
  }

  List<UserModel> _buildSearchList(List<UserModel>? users) {
    List<UserModel> _searchList = [];
    if (userController.searchfollowecontroller.value!.text.isEmpty) {
      return users!;
    }
    for (int i = 0; i < users!.length; i++) {
      String name = users[i].getName();
      if (name.toLowerCase().contains(
          userController.searchfollowecontroller.value!.text.toLowerCase())) {
        _searchList.add(users[i]);
      }
    }
    return _searchList;
  }

  Widget singleItem(UserModel user) {
    return Container(
      child: Row(
        children: [
          RoundImage(
            url: user.profileImage!,
            txt: user.username!,
            height: 45,
            width: 45,
            txtsize: 14,
          ),
          SizedBox(
            width: 16,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.getName(),
                  textScaleFactor: 1,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                Text(
                  user.bio!,
                  textScaleFactor: 1,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Style.HintColor),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 16,
          ),
          if (clubController.currentClub.value!.invited != null &&
              clubController.currentClub.value!.invited!.contains(user.uid) &&
              !clubController.currentClub.value!.members!.contains(user.uid))
            InkWell(
              onTap: () {
                Get.find<ClubController>().unInviteUserToClub(
                    clubController.currentClub.value!, user);
                clubController.currentClub.value!.invited!.remove(user.uid!);
              },
              child: Wrap(
                children: ["✓", " Invited"]
                    .map((e) => Text(
                          e,
                          style: TextStyle(color: Style.Blue),
                        ))
                    .toList(),
              ),
            ),
          if (clubController.currentClub.value!.members != null &&
              clubController.currentClub.value!.members!.contains(user.uid))
            Wrap(
              children: ["✓", " Member"]
                  .map((e) => Text(
                        e,
                        style: TextStyle(color: Style.Blue),
                      ))
                  .toList(),
            ),
          if (!clubController.currentClub.value!.members!.contains(user.uid) &&
              !clubController.currentClub.value!.invited!.contains(user.uid))
            TextButton(
              style: ButtonStyle(
                overlayColor: MaterialStateProperty.all(Colors.transparent),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Style.Blue,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(
                  "Invite",
                  textScaleFactor: 1,
                  style: TextStyle(
                    color: Style.Blue,
                  ),
                ),
              ),
              onPressed: () async {
                Get.find<ClubController>()
                    .inviteUserToClub(clubController.currentClub.value!, user);
                clubController.currentClub.value!.invited!.add(user.uid!);
              },
            ),
        ],
      ),
    );
  }
}
