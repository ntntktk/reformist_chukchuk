import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';

class RoomChatController extends GetxController {
  FirebaseFirestore db = FirebaseFirestore.instance;
  late Stream<QuerySnapshot> roomChatsStream;
  var roomChatsLoading = false.obs;
  RxList<types.Message> groupmessages = RxList([]);

  @override
  void onInit() {
    if (Get.find<RoomsController>().currentRoom.value != null) {
      getRoomChatById(Get.find<RoomsController>().currentRoom.value!.roomid!);
    }
    super.onInit();
  }

  Future<void> getRoomChatById(String roomid) async {
    roomChatsLoading.value = true;
    groupmessages.value = [];

    groupmessages.bindStream(singleChatStream(roomid));

    roomChatsLoading.value = false;
  }

  Stream<List<types.Message>> singleChatStream(String id) {
    try {
      roomChatsStream = FirebaseFirestore.instance
          .collection("chats/$id/messages")
          .orderBy("createdAt", descending: true)
          .snapshots();
    } catch (e) {}

    var chat = roomChatsStream.map((event) {
      var chatty = event.docs.map((e) {
        Map<String, dynamic> data = e.data()! as Map<String, dynamic>;
        return types.Message.fromJson(data);
      }).toList();
      return chatty;
    });

    return chat;
  }
}
