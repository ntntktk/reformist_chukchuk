import 'package:animation_wrappers/Animations/faded_scale_animation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_room_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

//ignore: must_be_immutable
class RoomChat extends StatelessWidget {
  RoomChat({Key? key}) : super(key: key);
  RoomChatController _roomChatController = Get.find<RoomChatController>();
  RoomsController _roomsController = Get.find<RoomsController>();
  UserController authController = Get.put(UserController());

  void _addMessage(types.Message message) {
    _roomChatController.groupmessages.insert(0, message);
    _roomChatController.groupmessages.refresh();
    _roomChatController.db
        .collection("chats")
        .doc(_roomsController.currentRoom.value!.roomid)
        .collection("messages")
        .doc()
        .set(message.toJson(), SetOptions(merge: true));
  }

  void _handleSendPressed(types.PartialText message) {
    final textMessage = types.TextMessage(
      author: types.User(
          id: FirebaseAuth.instance.currentUser!.uid,
          firstName: Get.find<UserController>().usermodel.value!.firstname,
          lastName: Get.find<UserController>().usermodel.value!.lastname,
          imageUrl: Get.find<UserController>().usermodel.value!.profileImage),
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: message.text,
    );

    _addMessage(textMessage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Room Chat"),
      ),
      body: FadedScaleAnimation(
        child: Obx(
          () {
            return Chat(
              messages: _roomChatController.groupmessages.value,
              onSendPressed: _handleSendPressed,
              showUserNames: true,
              showUserAvatars: true,
              customDateHeaderText: (dateTime) {
                return timeAgoSinceDate(DateFormat("dd-MM-yyyy h:mma").format(
                    DateTime.fromMicrosecondsSinceEpoch(
                        dateTime.millisecondsSinceEpoch)));
              },
              user: types.User(
                  id: FirebaseAuth.instance.currentUser!.uid,
                  firstName:
                      Get.find<UserController>().usermodel.value!.firstname,
                  lastName:
                      Get.find<UserController>().usermodel.value!.lastname,
                  imageUrl:
                      Get.find<UserController>().usermodel.value!.profileImage),
              isAttachmentUploading: false,
            );
          },
        ),
      ),
    );
  }
}
