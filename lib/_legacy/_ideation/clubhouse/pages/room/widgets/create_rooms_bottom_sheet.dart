import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/followers_match_grid_sheet.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_image.dart';

//ignore: must_be_immutable
class LobbyBottomSheet extends StatelessWidget {
  final Function onButtonTap;
  final Function? onChange;

  LobbyBottomSheet({Key? key, required this.onButtonTap, this.onChange})
      : super(key: key);

  bool gistcoin = true;

  RoomsController roomsController = Get.find<RoomsController>();

  String txterror = "";

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        color: Style.LightBrown,
      ),
      padding: const EdgeInsets.only(
        top: 10,
        bottom: 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                InkWell(
                  onTap: () {
                    addTopicDialog(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    alignment: Alignment.centerRight,
                    child: Text(
                      '+ Add a Topic',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(
                      () => Wrap(
                        direction: Axis.horizontal,
                        children: [
                          for (var i = 0, len = 3; i < len; i++)
                            InkWell(
                              borderRadius: BorderRadius.circular(15),
                              onTap: () {
                                roomsController.selectedLobbyIndex.value = i;
                                onChange!(roomsController
                                    .lobbyBottomSheets[roomsController
                                        .selectedLobbyIndex.value]
                                    .text);
                              },
                              child: Ink(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                    color: i ==
                                            roomsController
                                                .selectedLobbyIndex.value
                                        ? Style.AccentBrown
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: i ==
                                              roomsController
                                                  .selectedLobbyIndex.value
                                          ? Style.AccentBrown
                                          : Colors.transparent,
                                    )),
                                child: Column(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          color: i ==
                                                  roomsController
                                                      .selectedLobbyIndex.value
                                              ? Style.Blue
                                              : Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border: Border.all(
                                            color: i ==
                                                    roomsController
                                                        .selectedLobbyIndex
                                                        .value
                                                ? Colors.transparent
                                                : Colors.transparent,
                                          )),
                                      padding: const EdgeInsets.all(5),
                                      child: RoundImage(
                                        width: 80,
                                        height: 80,
                                        borderRadius: 20,
                                        path: roomsController
                                            .lobbyBottomSheets[i].image!,
                                        txt: "",
                                      ),
                                    ),
                                    Text(
                                      roomsController
                                          .lobbyBottomSheets[i].text!,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Obx(
                      () => Container(
                        height: 150,
                        margin: EdgeInsets.symmetric(horizontal: 30),
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (var i = 3,
                                    len = roomsController
                                        .lobbyBottomSheets.length;
                                i < len;
                                i++)
                              InkWell(
                                borderRadius: BorderRadius.circular(15),
                                onTap: () {
                                  roomsController.selectedLobbyIndex.value = i;
                                  onChange!(roomsController
                                      .lobbyBottomSheets[roomsController
                                          .selectedLobbyIndex.value]
                                      .text);
                                },
                                child: Ink(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                      color: i ==
                                              roomsController
                                                  .selectedLobbyIndex.value
                                          ? Style.AccentBrown
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: i ==
                                                roomsController
                                                    .selectedLobbyIndex.value
                                            ? Style.AccentBrown
                                            : Colors.transparent,
                                      )),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            color: i ==
                                                    roomsController
                                                        .selectedLobbyIndex
                                                        .value
                                                ? Style.AccentBrown
                                                : Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(
                                              color: i ==
                                                      roomsController
                                                          .selectedLobbyIndex
                                                          .value
                                                  ? Style.AccentBrown
                                                  : Colors.transparent,
                                            )),
                                        padding: const EdgeInsets.all(5),
                                        child: RoundImage(
                                          width: 60,
                                          height: 60,
                                          borderRadius: 20,
                                          url: roomsController
                                              .lobbyBottomSheets[i].image!,
                                          txt: roomsController
                                              .lobbyBottomSheets[i].text!,
                                        ),
                                      ),
                                      Center(
                                        child: Text(
                                          roomsController
                                              .lobbyBottomSheets[i].text
                                              .toString(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontFamily: "InterBold",
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(
                  thickness: 1,
                  height: 40,
                  indent: 20,
                  endIndent: 20,
                  color: Color(0XFF425171),
                ),
                if (roomsController
                        .lobbyBottomSheets[
                            roomsController.selectedLobbyIndex.value]
                        .club !=
                    null)
                  SizedBox(
                    height: 20,
                  ),
                if (roomsController.lobbyBottomSheets.length > 0)
                  Obx(
                    () => Column(
                      children: [
                        Text(
                          roomsController
                              .lobbyBottomSheets[
                                  roomsController.selectedLobbyIndex.value]
                              .selectedMessage!,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        if (roomsController
                            .lobbyBottomSheets[
                                roomsController.selectedLobbyIndex.value]
                            .slogan!
                            .isNotEmpty)
                          Text(
                            roomsController
                                .lobbyBottomSheets[
                                    roomsController.selectedLobbyIndex.value]
                                .slogan!,
                            style: TextStyle(fontSize: 13, color: Colors.white),
                          )
                      ],
                    ),
                  ),
                SizedBox(
                  height: 20,
                ),
                Obx(
                  () {
                    if (roomsController
                            .lobbyBottomSheets[
                                roomsController.selectedLobbyIndex.value]
                            .type !=
                        "private") {
                      roomsController.usersToOpenRoomsWith.clear();
                      Get.find<UserController>().getMyFollowing("", "");
                    }
                    return roomsController
                                    .lobbyBottomSheets[roomsController
                                        .selectedLobbyIndex.value]
                                    .type ==
                                "private" &&
                            roomsController.usersToOpenRoomsWith.length == 0
                        ? CustomButton(
                            radius: 8,
                            color: Style.Blue,
                            txtcolor: Colors.white,
                            fontSize: 15,
                            onPressed: () {
                              showModalBottomSheet(
                                  backgroundColor: Style.LightBrown,
                                  isScrollControlled: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(15.0)),
                                  ),
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(builder:
                                        (BuildContext context,
                                            StateSetter customState) {
                                      return DraggableScrollableSheet(
                                          expand: false,
                                          builder: (BuildContext context,
                                              ScrollController
                                                  scrollController) {
                                            return Container(
                                                padding:
                                                    EdgeInsets.only(top: 20),
                                                child: FollowerMatchGridPage(
                                                    title: "With...",
                                                    fromroom: false));
                                          });
                                    });
                                  });
                            },
                            text: '🎉  Choose People',
                          )
                        : CustomButton(
                            radius: 20,
                            color: Style.AccentGreen,
                            txtcolor: Colors.white,
                            onPressed: () {
                              if (roomsController.roomTitle.text.isEmpty) {
                                addTopicDialog(context);
                              } else {
                                onButtonTap();
                              }
                            },
                            text: '🎉  Let\'s go',
                            fontSize: 15,
                          );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

//dialog for adding a topic
  Future<void> addTopicDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Style.LightBrown,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Add a Topic',
                    style: TextStyle(fontSize: 16, color: Colors.black)),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'e.g what if every body in the world loved each other?',
                  style: TextStyle(fontSize: 13, color: Colors.black),
                )
              ],
            ),
            content: TextField(
              style: TextStyle(color: Colors.black),
              onChanged: (value) {},
              controller: roomsController.roomTitle,
              decoration: InputDecoration(
                  hintText: "write topic here",
                  hintStyle: TextStyle(color: Colors.black45, fontSize: 12)),
            ),
            actions: <Widget>[
              TextButton(
                child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    color: Style.Blue,
                    child: Text(
                      'CANCEL',
                      style: TextStyle(color: Colors.black),
                    )),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              TextButton(
                child: Container(
                    color: Style.Blue,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    child: Text(
                      'SET TOPIC',
                      style: TextStyle(color: Colors.black),
                    )),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          );
        });
  }
}
