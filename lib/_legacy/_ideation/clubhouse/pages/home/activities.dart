import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:intl/intl.dart';

import '../../widgets/widgets.dart';

//ignore: must_be_immutable
class ActivitiesPage extends StatelessWidget {
  ActivityController activityController = Get.put(ActivityController());

  @override
  Widget build(BuildContext context) {
    activityController.getActivities();
    return Stack(
      children: [
        Scaffold(
            backgroundColor: Style.themeColor,
            body: CupertinoPageScaffold(
              backgroundColor: Colors.transparent,
              navigationBar: CupertinoNavigationBar(
                border: null,
                padding: EdgeInsetsDirectional.only(top: 20),
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,
                leading: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Icon(
                    CupertinoIcons.back,
                    size: 25,
                    color: CupertinoColors.black,
                  ),
                  onPressed: () {
                    Get.back();
                  },
                ),
                middle: Text(
                  "NOTIFICATIONS",
                  textScaleFactor: 1.0,
                  style: TextStyle(fontSize: 21, color: Colors.black),
                ),
              ),
              child: Obx(
                () => Column(
                  mainAxisAlignment:
                      activityController.allActivities.length == 0
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.start,
                  children: [
                    if (activityController.allActivities.length == 0)
                      noDataWidget("No Activities yet",
                          fontsize: 21, colors: Colors.black),
                    if (activityController.allActivities.length > 0)
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: ScrollPhysics(),
                            itemBuilder: (lc, index) {
                              return Column(
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      if (activityController
                                              .allActivities[index].type ==
                                          "clubinvite") {
                                        Club club = await ClubApi()
                                            .getClubsById(activityController
                                                .allActivities[index]
                                                .actionkey!);
                                        Get.to(() => ViewClub(
                                              clubid: club.id,
                                            ));
                                      } else if (activityController
                                              .allActivities[index].type ==
                                          "user") {
                                        Get.find<UserController>()
                                            .navigateToProfile(
                                                activityController
                                                    .allActivities[index]
                                                    .actionkey!);
                                        Get.to(
                                            () => ProfilePage(fromRoom: false));
                                      } else if (activityController
                                              .allActivities[index].type ==
                                          "room") {
                                        Room? room = await RoomsApi()
                                            .getRoomDetails(activityController
                                                .allActivities[index]
                                                .actionkey!);
                                        if (room != null) {
                                          Get.find<RoomsController>()
                                              .joinRoom(room.roomid!);
                                        } else {
                                          topTrayPopup("The room has ended");
                                        }
                                      } else if (activityController
                                              .allActivities[index].type ==
                                          "upcomingroom") {
                                        Event.fromJson(await UpcomingRoomApi()
                                            .getUpcomingById(activityController
                                                .allActivities[index]
                                                .actionkey!));
                                        Room? room = await RoomsApi()
                                            .getRoomDetails(activityController
                                                .allActivities[index]
                                                .actionkey!);
                                        if (room != null) {
                                          Get.find<RoomsController>()
                                              .joinRoom(room.roomid!);
                                        } else {
                                          topTrayPopup("The room has ended");
                                        }
                                      } else {
                                        topTrayPopup(
                                            "The room has not started");
                                      }
                                    },
                                    child: Container(
                                      margin:
                                          EdgeInsets.symmetric(vertical: 10),
                                      child: Row(
                                        children: [
                                          RoundImage(
                                            url: activityController
                                                .allActivities[index].imageurl!,
                                            txtsize: 10,
                                            txt: activityController
                                                .allActivities[index].name!,
                                            borderRadius: 18,
                                          ),
                                          SizedBox(
                                            width: 8,
                                          ),
                                          Expanded(
                                            child: Wrap(
                                              children: [
                                                Text(
                                                  activityController
                                                      .allActivities[index]
                                                      .name!,
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black),
                                                ),
                                                Text(
                                                    '${activityController.allActivities[index].message}'),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: 8,
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(left: 5),
                                            child: Text(
                                              timeAgoSinceDate(DateFormat(
                                                      "dd-MM-yyyy h:mma")
                                                  .format(DateTime
                                                      .fromMillisecondsSinceEpoch(
                                                          activityController
                                                              .allActivities[
                                                                  index]
                                                              .time!
                                                              .millisecondsSinceEpoch))),
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (activityController
                                              .allActivities[index].type ==
                                          "clubinvite" &&
                                      activityController
                                              .allActivities[index].actioned ==
                                          false)
                                    Column(
                                      children: [
                                        Container(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              CustomButton(
                                                onPressed: () async {
                                                  await Get.find<
                                                          UserController>()
                                                      .acceptClubInvite(
                                                          activityController
                                                              .allActivities[
                                                                  index]
                                                              .actionkey!);
                                                  await activityController
                                                      .activityUpdate(
                                                          activityController
                                                              .allActivities[
                                                                  index]
                                                              .id!,
                                                          {"actioned": true});
                                                  activityController
                                                      .allActivities
                                                      .refresh();
                                                },
                                                minimumWidth: 150,
                                                minimumHeight: 20,
                                                color: Style.AccentBlue,
                                                fontSize: 12,
                                                text: 'Join',
                                              ),
                                              CustomButton(
                                                onPressed: () async {
                                                  await activityController
                                                      .activityUpdate(
                                                          activityController
                                                              .allActivities[
                                                                  index]
                                                              .id!,
                                                          {"actioned": true});
                                                },
                                                minimumWidth: 150,
                                                minimumHeight: 20,
                                                color: Colors.white,
                                                txtcolor: Style.AccentBlue,
                                                fontSize: 12,
                                                text: 'Ignore',
                                              )
                                            ],
                                          ),
                                        ),
                                        Divider(
                                          height: 1,
                                        ),
                                      ],
                                    )
                                ],
                              );
                            },
                            itemCount: activityController.allActivities.length,
                          ),
                        ),
                      ),
                    if (activityController.loading.value == true)
                      Center(
                        child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 10, horizontal: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Loading more activities....",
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
            )),
      ],
    );
  }
}
