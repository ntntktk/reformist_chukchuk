import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/InboxItem.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/users_to_chat_with.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:intl/intl.dart';

extension CapExtension on String {
  String get inCaps =>
      this.length > 0 ? '${this[0].toUpperCase()}${this.substring(1)}' : '';

  String get allInCaps => this.toUpperCase();

  String get capitalizeFirstofEach => this
      .replaceAll(RegExp(' +'), ' ')
      .split(" ")
      .map((str) => str.inCaps)
      .join(" ");
}

//ignore: must_be_immutable
class ChatsScreen extends StatelessWidget {
  UserController authController = Get.find<UserController>();
  ChatController chatController = Get.find<ChatController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.LightBrown,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.black, //change your color here
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {},
            child: IconButton(
              icon: Icon(
                CupertinoIcons.pencil_circle,
                size: 30,
                color: Colors.black,
              ),
              onPressed: () => Get.to(() => UsersToChatWith()),
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Style.LightBrown,
        title: Text("BACKCHANNEL".toUpperCase(),
            style: TextStyle(color: Colors.black)),
        // automaticallyImplyLeading: false,
      ),
      body: Obx(
        () => Container(
          height: MediaQuery.of(context).size.height,
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: StreamBuilder(
              stream: chatController
                  .getInbox(userids: [authController.usermodel.value!.uid!]),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print(snapshot.error);
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (!snapshot.hasData) {
                  return noDataWidget("No Messages yet");
                }
                List<InboxItem>? inboxes = snapshot.data as List<InboxItem>?;
                if (inboxes!.length == 0) {
                  return noDataWidget("No Messages yet", colors: Colors.black);
                }
                return ListView(
                  children:
                      inboxes.map((e) => _messageItem(e, context)).toList(),
                );
              }),
        ),
      ),
    );
  }

  Widget _messageItem(InboxItem item, BuildContext context) {
    String names = authController.usermodel.value!.username! + ", ";
    item.users!.forEach((element) {
      if (authController.usermodel.value!.uid != element.uid) {
        names += element.username!.capitalizeFirstofEach;
      }
    });

    return ListTile(
      onTap: () {
        chatController.chatUsers.assignAll(item.users!);
        Get.to(() => ChatPage(
              chatusers: item.users,
              item: item,
              messagetype: item.messagetype,
            ));
      },
      leading: RoundImage(
        txt: item.users!.indexWhere((element) =>
                    element.uid != authController.usermodel.value!.uid) !=
                -1
            ? item
                .users![item.users!.indexWhere((element) =>
                    element.uid != authController.usermodel.value!.uid)]
                .username!
            : "N A",
        url: item.users!.indexWhere((element) =>
                    element.uid != authController.usermodel.value!.uid) ==
                -1
            ? ""
            : item
                .users![item.users!.indexWhere((element) =>
                    element.uid != authController.usermodel.value!.uid!)]
                .profileImage!,
        width: 55,
        height: 55,
        borderRadius: 20,
        txtsize: 14,
      ),
      title: Text(
        names,
        style: TextStyle(
            color: Colors.black, fontSize: 16, fontFamily: "InterSemiBold"),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        // "${item.lastmessage}",
        (item.lastsender!.uid == authController.usermodel.value!.uid
                ? "You: "
                : item.lastsender!.firstname!) +
            ": ${item.lastmessage}",
        style: TextStyle(
            color: Colors.black, fontSize: 14, fontFamily: "InterLight"),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        timeAgoSinceDate(DateFormat("dd-MM-yyyy h:mma").format(
            DateTime.fromMicrosecondsSinceEpoch(
                item.timestamp.toString().length == 13
                    ? item.timestamp! * 1000
                    : item.timestamp!))),
        style: TextStyle(
            color: Colors.black, fontSize: 14, fontFamily: "InterLight"),
      ),
    );
  }
}
