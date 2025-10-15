import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';

import '../../controllers/controllers.dart';
import '../../models/models.dart';
import '../../widgets/widgets.dart';

//ignore: must_be_immutable
class ClubsToJoin extends StatelessWidget {
  ClubsToJoin({Key? key}) : super(key: key) {
    clubController.getAllClubs(paginate: true);
  }

  UserController userController = Get.put(UserController());
  ClubController clubController = Get.put(ClubController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: BackButton(color: Colors.black),
          backgroundColor: Colors.transparent,
          title: Text(
            "Clubs to join".toUpperCase(),
            style: TextStyle(color: Colors.black),
          ),
        ),
        backgroundColor: Style.LightGrey,
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(
            () => clubController.getclubs.isTrue
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : clubController.allClubs.length == 0
                    ? Center(
                        child: Text("No clubs to join",
                            style: TextStyle(fontSize: 21, color: Colors.grey)))
                    : GridView.builder(
                        itemCount: clubController.allClubs.length,
                        controller: clubController.clubsscrollController,
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, mainAxisSpacing: 20),
                        itemBuilder: (BuildContext context, int index) {
                          Club club = clubController.allClubs[index];
                          return InkWell(
                            onTap: () {
                              Get.to(() => ViewClub(
                                    clubid: clubController.allClubs[index].id,
                                  ));
                            },
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Style.AccentBrown.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              margin: EdgeInsets.only(right: 6),
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 8.0),
                                        child: RoundImage(
                                          url: clubController
                                              .allClubs[index].imageurl!,
                                          width: 60,
                                          height: 60,
                                          borderRadius: 20,
                                          txt: clubController
                                              .allClubs[index].title!,
                                          txtsize: 13,
                                        ),
                                      ),
                                      Spacer(),
                                      Obx(
                                        () => userController
                                                .acceptingrequest.isTrue
                                            ? Center(
                                                child:
                                                    CircularProgressIndicator())
                                            : InkWell(
                                                onTap: () async {
                                                  var i = userController
                                                      .usermodel.value!.clubs
                                                      ?.indexWhere((element) =>
                                                          element == club.id);
                                                  if (i == -1) {
                                                    await userController
                                                        .acceptClubInvite(
                                                            club.id!,
                                                            owner: club
                                                                    .ownerid ==
                                                                FirebaseAuth
                                                                    .instance
                                                                    .currentUser!
                                                                    .uid);
                                                  } else {
                                                    await userController
                                                        .leaveClubInvite(club);
                                                  }
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      color: Colors.blue),
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 5,
                                                        horizontal: 10),
                                                    child: Text(
                                                      userController.usermodel
                                                                  .value!.clubs!
                                                                  .indexWhere((element) =>
                                                                      element ==
                                                                      club.id!) !=
                                                              -1
                                                          ? "Member"
                                                          : "Join",
                                                      style: TextStyle(
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                      )
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 8.0),
                                        child: Text(
                                          clubController.allClubs[index].title!,
                                          style: TextStyle(fontSize: 21),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 18.0),
                                        child: Text(
                                          clubController.allClubs[index]
                                                  .members!.length
                                                  .toString() +
                                              " members",
                                          style: TextStyle(fontSize: 13),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ));
  }
}
