import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/search_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/clubs_to_join.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/search_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/select_interests.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/people_to_follow.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/user_widget.dart';

import '../../../controllers/controllers.dart';
import '../../../models/models.dart';
import '../../../services/api_calls/api_calls.dart';

//ignore: must_be_immutable
class SearchTab extends StatelessWidget {
  SearchTab({Key? key}) : super(key: key) {}

  SearchController searchController = Get.put(SearchController());
  UserController userController = Get.put(UserController());
  ClubController clubController = Get.put(ClubController());
  @override
  Widget build(BuildContext context) {
    // return clubsToJoin();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Container(
          decoration: BoxDecoration(boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              spreadRadius: 2,
              offset: Offset(0, 4),
            ),
          ], borderRadius: BorderRadius.circular(30), color: Colors.white),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              cursorColor: Colors.black,
              style: TextStyle(fontSize: 16),
              autofocus: false,
              onTap: () {
                Get.to(() => SearchPage());
              },
              decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.black38,
                  ),
                  hintText: "Search Roomies",
                  hintStyle: TextStyle(color: Colors.black38)),
            ),
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.history,
                color: Colors.black,
                size: 35,
              ))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Obx(() {
            return Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 15,
                    ),
                    Text(
                      "PEOPLE TO FOLLOW",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Style.AccentGrey),
                    ),
                    _peopleToFollow(),
                    SizedBox(
                      height: 5,
                    ),
                    Center(
                      child: InkWell(
                        child: Container(
                          child: Text(
                            "More people to follow",
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          decoration: BoxDecoration(
                              color: Style.themeColor,
                              borderRadius: BorderRadius.circular(20)),
                          padding: EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                        ),
                        onTap: () {
                          Get.to(() => PeopleToFollow(onboarding: false));
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "CLUBS TO JOIN",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Style.AccentGrey),
                    ),
                    clubsToJoin(),
                    SizedBox(
                      height: 5,
                    ),
                    Center(
                      child: InkWell(
                        child: Container(
                          child: Text(
                            "More clubs to join",
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          decoration: BoxDecoration(
                              color: Style.themeColor,
                              borderRadius: BorderRadius.circular(20)),
                          padding: EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                        ),
                        onTap: () {
                          Get.to(() => ClubsToJoin());
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "TOPICS TO FOLLOW",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Style.AccentGrey),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    _interestsToAdd(),
                    SizedBox(
                      height: 10,
                    ),
                    Center(
                      child: InkWell(
                        child: Container(
                          child: Text(
                            "Browse all topics",
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          decoration: BoxDecoration(
                              color: Style.themeColor,
                              borderRadius: BorderRadius.circular(20)),
                          padding: EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                        ),
                        onTap: () {
                          Get.to(() => InterestsPick(
                                fromsignup: false,
                              ));
                        },
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  _interestsToAdd() {
    userController.allinterestitens.clear();
    if (userController.tempList.value != null) {
      List allinterestdata =
          userController.tempList.value!.docs.map((e) => e.data()).toList();
      allinterestdata.map((e) => e["data"]).toList().forEach((element) {
        element.map((user) {
          userController.allinterestitens.add(user);
        }).toList();
      });
    }
    return Obx(
      () {
        if (userController.addinginterests.isTrue)
          return Center(
            child: CircularProgressIndicator(),
          );
        return Wrap(
          direction: Axis.horizontal,
          children: userController.allinterestitens.map((e) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: IntrinsicWidth(
                  child: InkWell(
                onTap: () async {
                  userController.addinginterests.value = true;
                  if (userController.usermodel.value!.interests!
                          .indexWhere((element) => element == e) ==
                      -1) {
                    userController.usermodel.value!.interests!.add(e);
                    userController.addinginterests.value = false;
                    await UserApi().addInterestForUser(e);
                  } else {
                    userController.usermodel.value!.interests!
                        .removeWhere((element) => element == e);
                    userController.addinginterests.value = false;
                    await UserApi().removeInterestForUser(e);
                  }

                  print(userController.usermodel.value!.interests!
                      .indexWhere((element) => element == e));
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: userController.usermodel.value!.interests!
                                  .indexWhere((element) => element == e) ==
                              -1
                          ? Colors.grey[300]
                          : Colors.red,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                      child: Row(
                    children: [
                      Text(
                        e,
                        style: TextStyle(
                            color: userController.usermodel.value!.interests!
                                        .indexWhere(
                                            (element) => element == e) ==
                                    -1
                                ? Colors.black
                                : Colors.white,
                            fontSize: 14),
                      ),
                      userController.usermodel.value!.interests!
                                  .indexWhere((element) => element == e) ==
                              -1
                          ? Icon(
                              Icons.add,
                              color: Colors.black,
                              size: 15,
                            )
                          : Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 15,
                            )
                    ],
                  )),
                ),
              )),
            );
          }).toList(),
        );
      },
    );
  }

  clubsToJoin() {
    return Obx(
      () {
        return Container(
          child: clubController.getclubs.isTrue
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: clubController.allClubs.length > 3
                      ? 3
                      : clubController.allClubs.length,
                  itemBuilder: (context, index) {
                    Club club = clubController.allClubs[index];
                    return Padding(
                      padding: const EdgeInsets.only(top: 25),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              Get.to(() => ViewClub(
                                    clubid: club.id,
                                  ));
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  color: Colors.grey[350],
                                  border: Border.all(
                                      color: Color(0xFFFFFFFF), width: 0),
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: club.imageurl!.isEmpty
                                    ? Center(
                                        child: Text(
                                        club.title!.length > 2
                                            ? club.title!
                                                .substring(0, 2)
                                                .toUpperCase()
                                            : "",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black,
                                            fontFamily: "InterBold"),
                                      ))
                                    : new CircleAvatar(
                                        backgroundImage:
                                            new CachedNetworkImageProvider(
                                        club.imageurl!,
                                      )),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(
                                  child: Row(
                                    children: [
                                      Text(
                                        club.title!,
                                        style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 17),
                                      ),
                                      Icon(
                                        Icons.home,
                                        color: Colors.green,
                                        size: 15,
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  club.description!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: false,
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () async {
                              var i = userController.usermodel.value!.clubs
                                  ?.indexWhere((element) => element == club.id);
                              if (i != -1) {
                                userController.usermodel.refresh();
                                userController.leaveClubInvite(club);
                              } else {
                                userController.usermodel.refresh();
                                userController.acceptClubInvite(club.id!);
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.blue),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 13),
                                child: Text(
                                  userController.usermodel.value!.clubs!
                                              .indexWhere((element) =>
                                                  element == club.id!) !=
                                          -1
                                      ? "Member"
                                      : "Join",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
        );
      },
    );
  }

  _peopleToFollow() {
    return Obx(() {
      if (userController.followloading.isTrue)
        return Center(
          child: Container(
            child: CircularProgressIndicator(),
          ),
        );
      if (userController.allusers.length > 0)
        return Container(
          child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: userController.allusers.length > 3
                  ? 3
                  : userController.allusers.length,
              itemBuilder: (context, index) {
                UserModel userModel = userController.allusers[index];
                return singleItem(userModel, callBack: null);
              }),
        );
      return Container();
    });
  }
}
