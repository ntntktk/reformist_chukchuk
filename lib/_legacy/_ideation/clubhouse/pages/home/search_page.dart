import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/search_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_profile_image.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

//ignore: must_be_immutable
class SearchPage extends StatelessWidget {
  SearchPage({
    Key? key,
  }) : super(key: key);

  UserController userController = Get.put(UserController());
  SearchingController searchController = Get.put(SearchingController());
  // SearchController searchController = Get.put(SearchController());
  GlobalController globalController = Get.find<GlobalController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(
          () => Container(
            margin: EdgeInsets.only(top: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Container(
                        margin: EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                offset: Offset(0, 1),
                                blurRadius: 0.6,
                                spreadRadius: 2,
                              )
                            ],
                            color: Colors.white),
                        child: TextField(
                            style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.black,
                            ),
                            controller:
                                searchController.searchTextController.value,
                            onChanged: (value) async {
                              searchController.loading.value = true;
                              searchData(value);
                              searchController.loading.value = false;
                            },
                            decoration: InputDecoration(
                                contentPadding:
                                    EdgeInsets.fromLTRB(8.0, 13.0, 8.0, 8.0),
                                prefixIcon:
                                    Icon(Icons.search, color: Colors.grey),
                                hintText: "Search for people and topics...",
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                hintStyle: TextStyle(color: Colors.grey))),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                          onPressed: () {
                            searchController.searchTextController.value!.text =
                                "";
                            Get.back();
                          },
                          child: Text(
                            "Clear",
                            style: TextStyle(
                              color: Style.Blue,
                            ),
                          )),
                    ),
                  ],
                ),
                Expanded(
                    child: Container(
                        margin: EdgeInsets.only(top: 20), child: tabsSearch())),
                if (searchController.loading.isTrue)
                  Center(
                    child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Loading more users....",
                              style: TextStyle(color: Colors.black54),
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Container(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ))
                          ],
                        )),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }

// tab controller
  tabsSearch() {
    return Obx(
      () => DefaultTabController(
        length: 2,
        initialIndex: globalController.searchTabPosition.value,
        child: Column(
          children: [
            // give the tab bar a height [can change hheight to preferred height]
            Container(
              height: 35,
              child: TabBar(
                indicatorColor: Style.Blue,
                indicatorWeight: 3,
                controller: searchController.tabController.value,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.black,
                onTap: (index) {
                  searchController.loading.value = true;
                  globalController.searchTabPosition.value = index;
                  searchData(searchController.searchTextController.value!.text);
                  searchController.loading.value = false;
                },
                tabs: [
                  // first tab [you can add an icon using the icon property]
                  Tab(
                    child: Text(
                      "People",
                      style:
                          TextStyle(fontFamily: "InterSemiBold", fontSize: 15),
                    ),
                  ),
                  // first tab [you can add an icon using the icon property]
                  Tab(
                    child: Text(
                      "Clubs",
                      style:
                          TextStyle(fontFamily: "InterSemiBold", fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Obx(
                  () => TabBarView(
                    controller: searchController.tabController.value,
                    children: [
                      searchController.loading.isTrue
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : userController.allusers.length > 0
                              ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  child: ListView.separated(
                                    separatorBuilder: (c, i) {
                                      return Container(
                                        height: 15,
                                      );
                                    },
                                    itemCount: userController.users.length,
                                    itemBuilder: (context, index) {
                                      return singleItem(
                                          userController.users[index]);
                                    },
                                  ))
                              : Container(),
                      // first tab bar view widget
                      searchController.loading.isTrue
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : searchController.clubs.length > 0
                              ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  child: ListView.separated(
                                    separatorBuilder: (c, i) {
                                      return Container(
                                        height: 15,
                                      );
                                    },
                                    itemCount: searchController.clubs.length,
                                    itemBuilder: (context, index) {
                                      return singleClub(
                                          searchController.clubs[index]);
                                    },
                                  ),
                                )
                              : Container(),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget singleItem(UserModel user) {
    return InkWell(
      onTap: () async {
        await Get.find<UserController>().navigateToProfile(user.uid!);
        Get.to(
          () => ProfilePage(
            fromRoom: false,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 25),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserProfileImage(
              user: user,
              txt: user.firstname!,
              width: 45,
              height: 45,
              txtsize: 16,
              borderRadius: 18,
              clickacle: false,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.getName(),
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
                ),
                SizedBox(
                  height: 3,
                ),
                Text(
                  user.bio!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                ),
              ],
            ),
            Spacer(),
            Obx(
              () => InkWell(
                onTap: () {
                  if (Get.find<UserController>()
                          .usermodel
                          .value!
                          .following!
                          .indexWhere((element) => element == user.uid!) !=
                      -1) {
                    Get.find<UserController>().unFolloUser(user);
                  } else {
                    Get.find<UserController>().folloUser(user);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 13),
                    child: Text(
                      Get.find<UserController>()
                              .usermodel
                              .value!
                              .following!
                              .contains(user.uid)
                          ? "Following"
                          : "Follow",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  //clubs
  Widget singleClub(Club club) {
    return InkWell(
      onTap: () {
        Get.to(() => ViewClub(
              clubid: club.id,
            ));
      },
      child: Container(
        child: Row(
          children: [
            RoundImage(
              url: club.imageurl!,
              txt: club.title!,
              width: 55,
              height: 55,
              txtsize: 16,
              borderRadius: 18,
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
                    club.title!.toUpperCase(),
                    textScaleFactor: 1,
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: "InterSemiBold",
                        color: Colors.black),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    club.members!.length.toString() + " Members",
                    textScaleFactor: 1,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  searchData(value) async {
    if (globalController.searchTabPosition.value == 0) {
      userController.users.assignAll(await searchController.searchUser(value));
    } else if (globalController.searchTabPosition.value == 1) {
      searchController.clubs
          .assignAll(await searchController.searchClub(value));
    }
  }
}
