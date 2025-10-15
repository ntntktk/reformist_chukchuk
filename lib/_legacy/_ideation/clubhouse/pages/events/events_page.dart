import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/new_event.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/widgets/event_card.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

//ignore: must_be_immutable
class EventScreen extends StatelessWidget {
  Event? room;

  EventScreen({this.room});

  RoomsController roomsController = Get.find<RoomsController>();
  EventController eventController = Get.put(EventController());

  @override
  Widget build(BuildContext context) {
    eventController.getEvents();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        backgroundColor: Style.LightBrown,
        title: Row(
          children: [
            Expanded(
              child: Container(
                  child: InkWell(
                onTap: () {
                  showCupertinoModalPopup(
                    context: context,
                    builder: (BuildContext context) => CupertinoActionSheet(
                        title: Text('What would you like to see?'),
                        actions: [
                          CupertinoActionSheetAction(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: const Text('Upcoming For You',
                                      style: TextStyle(
                                          fontSize: 16, color: Colors.black)),
                                ),
                                if (eventController.eventstype.value != "mine")
                                  Icon(
                                    Icons.check,
                                    color: Colors.blue,
                                  )
                              ],
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              eventController.eventstype.value = "";
                              eventController.getEvents();
                            },
                            isDefaultAction: true,
                          ),
                          CupertinoActionSheetAction(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: const Text('My Events',
                                      style: TextStyle(fontSize: 16)),
                                ),
                                if (eventController.eventstype.value == "mine")
                                  Icon(
                                    Icons.check,
                                    color: Colors.blue,
                                  )
                              ],
                            ),
                            onPressed: () {
                              eventController.eventstype.value = "mine";
                              eventController.getEvents();
                              Navigator.pop(context);
                            },
                          ),
                        ],
                        cancelButton: CupertinoActionSheetAction(
                          child: Text(
                            'Cancel',
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        )),
                  );
                },
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        eventController.eventstype.value == "mine"
                            ? "MY EVENTS"
                            : "UPCOMING FOR YOU",
                        style: TextStyle(fontSize: 17, color: Colors.black),
                      ),
                      Icon(Icons.arrow_drop_down, size: 20, color: Colors.black)
                    ],
                  ),
                ),
              )),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(
                CupertinoIcons.calendar_badge_plus,
                size: 35,
                color: Colors.black,
              ),
              onPressed: () {
                Get.to(() => NewUpcomingRoom(
                      roomm: null,
                    ));
              },
            )
          ],
        ),
      ),
      body: Container(
        child: Column(
          children: [
            Expanded(
              child: Obx(
                () {
                  // Handling errors from firebase
                  if (eventController.refreshing.isTrue)
                    Center(child: CircularProgressIndicator());
                  if (eventController.refreshing.isFalse &&
                      eventController.upcomingrooms.length == 0) {
                    return Container(
                        margin: EdgeInsets.symmetric(vertical: 30),
                        child: Center(
                            child: Text(
                          "No Rooms yet",
                          style: TextStyle(fontSize: 21, color: Colors.black87),
                        )));
                  }

                  return eventController.upcomingrooms.length > 0
                      ? Container(
                          margin: EdgeInsets.symmetric(vertical: 10),
                          child: ListView.separated(
                              separatorBuilder: (context, index) {
                                return Container(
                                  height: 0,
                                );
                              },
                              scrollDirection: Axis.vertical,
                              itemCount: eventController.upcomingrooms.length,
                              itemBuilder: (context, index) {
                                return EventCard(
                                  event: eventController.upcomingrooms[index],
                                );
                              }),
                        )
                      // GroupedListView<dynamic, String>(
                      //         elements: snapshot.data.docs,
                      //         groupBy: (element) {
                      //           var date = DateFormat("yyyy-MM-dd").format(
                      //               DateTime.fromMillisecondsSinceEpoch(
                      //                   element['eventdatetimestamp']));
                      //
                      //           var time = DateFormat("H:mm").format(
                      //               DateTime.fromMillisecondsSinceEpoch(
                      //                   element['eventtimetimestamp']));
                      //           // DateTime combinedDate = DateTime
                      //           //     .parse(date.toString()
                      //           //     + " " + time.toString());
                      //           return Functions.timeFutureSinceDate(
                      //               timestamp: element['eventdatetimestamp'],
                      //               alphas: true);
                      //         },
                      //         groupSeparatorBuilder: (String value) => Container(
                      //           width: MediaQuery.of(context).size.width,
                      //           margin: EdgeInsets.symmetric(vertical: 10),
                      //           decoration: BoxDecoration(color: Colors.grey),
                      //           padding: const EdgeInsets.all(8.0),
                      //           child: Text(
                      //             value == "a"
                      //                 ? "Today"
                      //                 : value == "b"
                      //                     ? "Tomorrow"
                      //                     : value,
                      //             style: TextStyle(
                      //                 fontSize: 20, fontWeight: FontWeight.bold),
                      //           ),
                      //         ),
                      //         itemBuilder: (context, dynamic element) =>
                      //             UpcomingRoomCard(
                      //           room: UpcomingRoom.fromJson(element),
                      //         ),
                      //         itemComparator: (item1, item2) =>
                      //             item1['eventtimetimestamp']
                      //                 .compareTo(item2['eventtimetimestamp']),
                      //         // optional
                      //         useStickyGroupSeparators: true,
                      //         // optional
                      //         floatingHeader: true,
                      //         // optional
                      //         order: GroupedListOrder.ASC, // optional
                      //       )
                      : Center(
                          child: CircularProgressIndicator(),
                        );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
