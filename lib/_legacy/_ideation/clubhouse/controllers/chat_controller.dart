import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/InboxItem.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/firebase_refs.dart';

class ChatController extends GetxController {
  Rxn<TabController> tabController = Rxn(null);
  FirebaseFirestore db = FirebaseFirestore.instance;
  var gettingChats = false.obs;
  var allUserChats = [].obs;
  RxString messagetype = RxString("");
  var chatid = "".obs;

  var unReadChats = 0.obs;
  RxBool roomChatsLoading = RxBool(false);
  RxBool imageAttaching = RxBool(false);

  late Stream<QuerySnapshot> allChatStream;

  RxList<types.Message> groupmessages = RxList([]);
  RxList<UserModel> chatUsers = RxList([]);
  RxList<String> chatUserIds = RxList([]);
  Rxn<InboxItem> inboxItem = Rxn(null);
  RxInt notifications = RxInt(0);
  Rxn<types.User> user = Rxn(null);
  TextEditingController textEditingController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    user.value = types.User(
      id: FirebaseAuth.instance.currentUser!.uid,
    );
    allUserChats.value = [];
  }

  Future<void> getRoomChatById(String id) async {
    roomChatsLoading.value = true;
    groupmessages.value = [];

    singleChatStream(id);

    roomChatsLoading.value = false;
  }

  singleChatStream(String id) {
    print("chats/$id/messages");
    try {
      FirebaseFirestore.instance
          .collection("chats/$id/messages")
          .orderBy("createdAt", descending: true)
          .snapshots()
          .forEach((element) {
        groupmessages.value =
            element.docs.map((e) => types.Message.fromJson(e.data())).toList();
        print("groupmessages.value ${groupmessages.length}");
        refresh();
      });
    } catch (e) {
      print("err $e");
    }
  }

  List<InboxItem> _inboxMessageFromFirebaase(QuerySnapshot querySnapshot) {
    print("_inboxMessageFromFirebaase");
    return querySnapshot.docs.map((e) => InboxItem.fromJson(e)).toList();
  }

  Stream<List<InboxItem>> getInbox(
      {String messagetype = "chats", List<String>? userids}) {
    return chatsRef
        .where("users", arrayContainsAny: userids)
        .orderBy("creationTimestamp", descending: false)
        .snapshots()
        .map(_inboxMessageFromFirebaase);
  }

  void sendMessage(
      {List<UserModel>? chatusers,
      types.Message? chatMessage,
      String messagetype = "",
      InboxItem? inboxitem,
      String? chatid,
      String file = ""}) {
    if (messagetype == "request") {
      if (inboxitem != null) {
        if (chatMessage!.author.id != inboxitem.ownerid) {
          messagetype = "chats";
        }
      }
    }
    chatsRef.doc(chatid).set({
      "users": chatusers!.map((e) => e.uid).toList(),
      "members": chatusers.map((e) => e.toMap(newitem: false)).toList(),
      "lastmessage": "File",
      "ownerid": Get.find<UserController>().usermodel.value!.uid,
      "messagetype": messagetype,
      "receiver": messagetype == "request" ? chatusers[0].uid : "",
      "last_sender": chatMessage!.author.toJson(),
      "creationTimestamp": chatMessage.createdAt,
    });
    chatsRef.doc(chatid).collection("messages").doc().set(chatMessage.toJson());
    if (chatusers
            .indexWhere((element) => element.uid == chatMessage.author.id) !=
        -1) {
      chatusers.removeAt(chatusers
          .indexWhere((element) => element.uid == chatMessage.author.id));
    }

    messagenotificationsRef.doc(chatid).set({
      "unreadusers":
          FieldValue.arrayUnion(chatusers.map((e) => e.uid).toList()),
    });
  }

  getChatByUsers() async {
    List<String>? ids = chatUsers.map((e) => e.uid!).toList();
    chatUserIds.value = ids;
    QuerySnapshot snapshot =
        await chatsRef.where('users', isEqualTo: ids).get();
    if (snapshot.docs.length > 0) {
      snapshot.docs.forEach((element) {
        InboxItem inboxIte = InboxItem.fromJson(element);
        List<String> rr = [];
        for (int i = 0; i < inboxIte.allusers!.length; i++) {
          if (ids.contains(inboxIte.allusers![i])) {
            rr.add(inboxIte.allusers![i]);
          }
        }
        if (rr.length == inboxIte.allusers!.length) {
          inboxItem.value = inboxIte;
        }
      });
    }
    if (inboxItem.value == null) {
      chatid.value = chatsRef.doc().id;
    } else {
      chatid.value = inboxItem.value!.chatid!;
    }
    getRoomChatById(chatid.value);
  }

  Future<void> getUserChats() async {
    gettingChats.value = true;

    allUserChats.bindStream(allUserChatsStream());
    gettingChats.value = false;
  }

  Stream<List> allUserChatsStream() {
    allChatStream = FirebaseFirestore.instance
        .collection("chats")
        .where("users", arrayContains: chatUserIds)
        .snapshots();

    return allChatStream.map((event) {
      var unread = 0;
      var chatty = event.docs.map((e) {
        Map<String, dynamic> data = e.data()! as Map<String, dynamic>;
        InboxItem allChatsModel = InboxItem(
            ownerid: data["ownerid"],
            chatid: data["id"],
            messagetype: data["messagetype"],
            lastmessage: data["lastmessage"],
            timestamp: data["lastMessageTime"],
            lastsender: data["lastSender"],
            allusers: data["users"]);

        return allChatsModel;
      }).toList();
      chatty.sort((a, b) => b.timestamp!.compareTo(a.timestamp!));
      unReadChats.value = unread;
      return chatty;
    });
  }

  getMessages(String chatid, InboxItem inboxItem) {
    updateInbox(chatid, Get.find<UserController>().usermodel.value!.uid);

    return chatsRef
        .doc(chatid)
        .collection("messages")
        .orderBy("createdAt", descending: true)
        .get();
  }

  getMessageChatType(String touid) {
    return Get.find<UserController>()
                .usermodel
                .value!
                .followers!
                .contains(touid) ==
            true
        ? "chats"
        : "request";
  }

  static updateInbox(chatid, removeid) {
    messagenotificationsRef.doc(chatid).update({
      "unreadusers": FieldValue.arrayRemove([removeid])
    });
  }
}
