import 'dart:async';
import 'dart:convert';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:agora_rtm/agora_rtm.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_room_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/room_user.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/home_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/room_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';

import '../util/configs.dart';
import '../util/utils.dart';
import '../widgets/widgets.dart';

// TODO: CC
class RoomsController extends GetxController {
  // AgoraRtmClient? _client;
  // AgoraRtmChannel? channel;
  RtcEngine? engine;
  RxList<RoomItem> lobbyBottomSheets = RxList(RoomItem().getItems());

  final TextEditingController textControllerpingusers =
      new TextEditingController();
  TextEditingController pinnedlinkurlController = TextEditingController();
  TextEditingController roomTitle = TextEditingController();
  RxBool getusersrefreshing = RxBool(false);
  RxBool loadingroom = RxBool(false);
  RxBool loadingallrooms = RxBool(false);
  var userJoinedRoom = false.obs;

  Rxn<Room> currentRoom = Rxn(null);
  Rxn<RoomUser> currentUser = Rxn(null);
  RxInt selectedLobbyIndex = RxInt(0);

  RxList<RoomUser> otherusers = RxList([]);
  RxList<RoomUser> raisedhandsusers = RxList([]);
  RxList<RoomUser> moderators = RxList([]);
  RxList<RoomUser> stageusers = RxList([]);
  RxList<RoomUser> allusers = RxList([]);
  RxList<UserModel> usersToOpenRoomsWith = RxList([]);
  RxList<RoomUser> hosts = RxList([]);
  RxList<Room> rooms = RxList([]);
  RxString pinnedLinkUrl = RxString("");
  RxString pinnedError = RxString("Error");
  UserController userController = Get.find<UserController>();
  @override
  void onInit() {
    super.onInit();
    getAllRooms();
  }

  getRoomUserType(String useId) {
    var index = allusers.indexWhere((element) => element.uid == useId);
    if (FirebaseAuth.instance.currentUser!.uid == currentRoom.value!.ownerid) {
      return "host";
    }
    if (index == -1) {
      return "others";
    }
    return allusers[index].usertype;
  }

  getStageUserIndex({String? uid}) {
    var index = stageusers.indexWhere((element) =>
        element.uid ==
        (uid != null ? uid : FirebaseAuth.instance.currentUser!.uid));
    return index;
  }

  userCanControl() {
    int index = stageusers.indexWhere(
        (element) => element.uid == FirebaseAuth.instance.currentUser!.uid);
    return index != -1 &&
        (stageusers[index].usertype == "moderator" ||
            stageusers[index].usertype == "host");
  }

  void agoraListeners() {
    engine?.registerEventHandler(
      RtcEngineEventHandler(onError: (ErrorCodeType err, String msg) {
        print("Error in agora ${err.name}");
      }, onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
        userJoinedRoom.value = true;
      }),
    );
  }

  Future<void> activateDeactivateUser(RoomUser user) async {
    RoomsApi().updateUserInRoom({"usertype": "speaker", "callmute": true},
        currentRoom.value!.roomid!, user.uid!);
    RoomsApi().removeRaisedHands(
        UserModel(uid: user.uid), currentRoom.value!.roomid!);
    otherusers
        .removeAt(otherusers.indexWhere((element) => element.uid == user.uid));
    stageusers.add(RoomUser.fromJson(user.toMap(usertype: "speaker")));
    await emitRoom(
        currentUser: user.toMap(usertype: "speaker"), action: "add_speaker");
  }

  Future<void> raisehand(Room room) async {
    topTrayPopup(
        " you  raised your hand! we'll let the speakers know you want to talk..");

    RoomsApi()
        .addRaisedHands(userController.usermodel.value!.uid!, room.roomid!);

    await emitRoom(
        currentUser: userController.usermodel.value!.toMap(),
        action: "added_raised_hands");

    // SEND NOTIFICATION TO THE SPEAKER
    List<RoomUser> users = [];
    allusers.forEach((element) {
      if (element.usertype != "others" && element.usertype != "speaker") {
        users.add(element);
      }
    });
    NotificationApi.sendNotification(
        users.map((e) => e.notificationtoken!).toList(),
        "",
        "${userController.usermodel.value!.username} want to speak",
        "RoomScreen",
        room.roomid!);
  }

  // Future<AgoraRtmChannel?> _createChannel(String name) async {
  //   AgoraRtmChannel? channel = await _client?.createChannel(name);
  //   if (channel != null) {
  //     channel.onMemberJoined = (AgoraRtmMember member) {
  //       print("Member joined: " +
  //           member.userId +
  //           ', channel: ' +
  //           member.channelId);
  //     };
  //     channel.onMemberLeft = (AgoraRtmMember member) {
  //       print(
  //           "Member left: " + member.userId + ', channel: ' + member.channelId);
  //     };
  //     channel.onMessageReceived =
  //         (AgoraRtmMessage message, AgoraRtmMember member) {
  //       var decodedData = jsonDecode(message.text);
  //       _roomListeners(decodedData, member.channelId);
  //     };
  //   }
  //   return channel;
  // }

  emitRoom(
      {Map? currentUser,
      required String action,
      String roomId = "",
      Map? extradata = const {}}) {
    // _sendChannelMessage(currentUser!, action, extradata: extradata!);
  }

  // _sendChannelMessage(Map<dynamic, dynamic> user, String action,
  //     {Map<dynamic, dynamic>? extradata}) async {
  //   try {
  //     await channel?.sendMessage(AgoraRtmMessage.fromText(jsonEncode({
  //       "action": action,
  //       "userData": user,
  //       "roomId": currentRoom.value!.roomid,
  //       "extradata": extradata,
  //     })));
  //   } catch (errorCode) {
  //     print('Send channel message error: ' + errorCode.toString());
  //   }
  // }

  // createClient() async {
  //   _client = await AgoraRtmClient.createInstance(agoraAppID);

  //   _client?.onMessageReceived = (AgoraRtmMessage message, String peerId) {
  //     print("Peer msg: " + peerId + ", msg: " + (message.text));
  //   };
  //   _client?.onConnectionStateChanged = (int state, int reason) {
  //     print('Connection state changed: ' +
  //         state.toString() +
  //         ', reason: ' +
  //         reason.toString());
  //     if (state == 5) {
  //       _client?.logout();
  //       print('Logout.');
  //     }
  //   };

  //   _client?.onLocalInvitationReceivedByPeer =
  //       (AgoraRtmLocalInvitation invite) {
  //     print(
  //         'Local invitation received by peer: ${invite.calleeId}, content: ${invite.content}');
  //   };
  //   _client?.onRemoteInvitationReceivedByPeer =
  //       (AgoraRtmRemoteInvitation invite) {};
  // }

  Future<void> _roomListeners(decodedData, String roomId) async {
    print("_roomListeners ${decodedData["action"]}");
    if (decodedData["roomId"] == roomId) {
      var user = UserModel.fromJson(decodedData["userData"]);
      int stageIndex =
          stageusers.indexWhere((element) => element.uid == user.uid);
      int allUsersIndex =
          allusers.indexWhere((element) => element.uid == user.uid);
      int raisedHandsUsersIndex =
          raisedhandsusers.indexWhere((element) => element.uid == user.uid);
      int hostIndex =
          raisedhandsusers.indexWhere((element) => element.uid == user.uid);
      bool roomOwner = currentRoom.value?.ownerid == user.uid;
      RoomUser roomUserObj = RoomUser.fromJson(user.toMap());

      if (decodedData["action"] == "refresh_room") {
        currentRoom.value!.handsraisedby =
            decodedData["extradata"]["handsraisedby"];
        currentRoom.refresh();
      } else if (decodedData["action"] == "join") {
        printOut("allUsersIndex v $allUsersIndex");
        if (allUsersIndex == -1) {
          if (roomOwner && stageIndex == -1) {
            roomUserObj = RoomUser.fromJson(user.toMap(usertype: "host"));
            hosts.add(roomUserObj);
            stageusers.add(roomUserObj);
          } else {
            roomUserObj = RoomUser.fromJson(user.toMap(usertype: "others"));
          }
          allusers.add(roomUserObj);
          otherusers.add(roomUserObj);
        }
        currentRoom.refresh();
      } else if (decodedData["action"] == "user-left") {
        userLeft(roomId, user.uid!);
        currentRoom.refresh();
      } else if (decodedData["action"] == "make_moderator") {
        roomUserObj = RoomUser.fromJson(user.toMap(usertype: "moderator"));
        stageusers.removeWhere((element) => element.uid == user.uid);
        stageusers.add(roomUserObj);
        currentRoom.refresh();
      } else if (decodedData["action"] == "room_ended") {
        if (hosts.length != 1 ||
            hosts.indexWhere((element) => element.uid == user.uid) == -1) {
          Get.snackbar('', 'Room ended',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: const Duration(seconds: 2));

          Future.delayed(const Duration(seconds: 3), () {
            currentRoom.value = Room();
            leaveAgora();
            Get.offAll(HomePage());
          });
        }
      } else if (decodedData["action"] == "add_speaker") {
        roomUserObj =
            RoomUser.fromJson(user.toMap(usertype: "speaker", callmute: true));
        user.callmute = true;
        stageusers.add(roomUserObj);

        currentRoom.value!.users!
            .removeWhere((element) => element.uid == roomUserObj.uid);
        raisedhandsusers
            .removeWhere((element) => element.uid == roomUserObj.uid);
        otherusers.removeWhere((element) => element.uid == roomUserObj.uid);
        currentRoom.refresh();
      } else if (decodedData["action"] == "invite_speaker") {
        //Tell user that they have been added to speaker and update room by adding user to speaker, removing them from raised hands, and from audience
        if (roomUserObj.uid == FirebaseAuth.instance.currentUser!.uid) {
          userController.usermodel.value!.callmute = true;
          engine?.muteLocalAudioStream(true);
          Get.snackbar("", "",
              snackPosition: SnackPosition.TOP,
              borderRadius: 0,
              titleText: Text(
                "👋 you have been invited as a speaker",
                style: TextStyle(
                    fontSize: 16, color: Colors.black, fontFamily: "InterBold"),
              ),
              margin: EdgeInsets.all(0),
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: Duration(seconds: 365),
              messageText: Container(
                margin: EdgeInsets.only(top: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      color: Colors.white70,
                      text: "Maybe later?",
                      txtcolor: Colors.black,
                      fontSize: 13,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    CustomButton(
                      color: Colors.white,
                      text: "Join as a speaker",
                      txtcolor: Colors.green,
                      fontSize: 13,
                      onPressed: () async {
                        Get.back();
                        stageusers.add(
                            RoomUser.fromJson(user.toMap(usertype: "speaker")));
                        otherusers
                            .removeWhere((element) => element.uid == user.uid);
                        currentRoom.refresh();

                        await emitRoom(
                            currentUser: user.toMap(), action: "add_speaker");
                      },
                    )
                  ],
                ),
              ));
        }
      } else if (decodedData["action"] == "remove-user") {
        removeUserFromRoom(roomId, user.uid!);

        if (user.uid == FirebaseAuth.instance.currentUser!.uid) {
          Get.back();
          leaveAgora();
          Get.snackbar('', 'You have been removed from being a speaker',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: const Duration(seconds: 2));
        }
        currentRoom.value = null;

        currentRoom.refresh();
      } else if (decodedData["action"] == "added_raised_hands") {
        roomUserObj =
            RoomUser.fromJson(user.toMap(usertype: "others", callmute: true));
        if (raisedHandsUsersIndex == -1) {
          //Show snackBar to the hosts of the room
          if (hostIndex != -1) {
            Get.snackbar(
                '', '${user.firstname} has raised their hand. Let them speak?',
                backgroundColor: Colors.green,
                colorText: Colors.white,
                duration: const Duration(seconds: 2));
          }
          //Add user to raised hands
          raisedhandsusers.add(roomUserObj);
          currentRoom.refresh();
        }
      } else if (decodedData["action"] == "muted") {
        var extra = decodedData["extradata"]["callmute"];
        stageusers[stageIndex].callmute = extra;
        printOut(user.uid);
        printOut(FirebaseAuth.instance.currentUser!.uid);
        if (user.uid == FirebaseAuth.instance.currentUser!.uid) {
          engine?.enableLocalAudio(!extra);
          engine?.muteLocalAudioStream(extra);
        }
        currentRoom.refresh();
      }
    }
  }

  getAllRooms() async {
    loadingallrooms.value = true;
    rooms.clear();
    QuerySnapshot querySnapshot = await RoomsApi().getAllRooms();
    querySnapshot.docs.forEach((element) async {
      Room room = Room.fromJson(element.data());
      QuerySnapshot users =
          await roomsRef.doc(element.id).collection("users").limit(3).get();
      room.users!
          .addAll(users.docs.map((e) => RoomUser.fromJson(e.data())).toList());
      if (users.docs.length > 0) {
        rooms.add(room);
      } else if (users.docs.length == 0) {
        RoomsApi().deleteRoom(element.id);
      }
    });

    userController.getRoomTypes();
    loadingallrooms.value = false;
  }

  Future checkIfBlocked(roomOwnerId, myId) async {
    DocumentSnapshot response =
        await UserApi().checkIfBlocked(roomOwnerId, myId);
    if (response.data() != null) {
      return true;
    }
    return false;
  }

  Future<void> joinRoom(String roomid) async {
    await [Permission.microphone, Permission.camera].request();

    loadingroom.value = true;
    Get.to(() => RoomScreen(
          roomid: roomid,
          exists: true,
        ));
  }

  // joinChannel(roomid) async {
  //   try {
  //     var token = await RoomsApi.generateRtmToken(
  //         userController.usermodel.value!.agorauid!.toString());
  //     await _client?.login(
  //         token, userController.usermodel.value!.agorauid!.toString());
  //     print('Login success: ' +
  //         userController.usermodel.value!.agorauid!.toString());
  //     channel = await _createChannel(roomid);
  //     await channel?.join();
  //     await emitRoom(
  //         currentUser: userController.usermodel.value!.toMap(), action: "join");
  //   } catch (errorCode) {
  //     print('Login error: ' + errorCode.toString());
  //   }

  //   userController.usermodel.refresh();
  // }

  //check if followed by the speaks
  bool followedBySpeakersCheck(Room room) {
    List<String> ff = [];
    for (var j = 0; j < room.users!.length; j++) {
      RoomUser element = room.users![j];
      if (element.usertype == "speaker" || element.usertype == "host") {
        print(userController.usermodel.value!.followers);
        if (userController.usermodel.value!.followers!.contains(element.uid)) {
          ff.add(element.uid!);
        }
      }
    }
    if (ff.length > 0) {
      return true;
    } else {
      return false;
    }
  }

  Future getRoomDetails(String roomid) async {
    currentRoom.value = await RoomsApi().getRoomDetails(roomid);
    bool blocked = await checkIfBlocked(
        currentRoom.value!.ownerid, FirebaseAuth.instance.currentUser!.uid);
    if (blocked) {
      Get.back();
      Get.snackbar('', 'You have been blocked by the host of this room',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 2));
      currentRoom.value = null;
      refresh();
    } else {
      await activeRoomUsers(roomid);
      Get.find<RoomChatController>().getRoomChatById(roomid);
    }
  }

  createRoom(
      {Event? upcominroom,
      bool openToMembersOnly = false,
      String? roomType}) async {
    loadingroom.value = true;

    String eventid = "";
    String type = roomType != null
        ? roomType
        : lobbyBottomSheets[selectedLobbyIndex.value].type!;
    if (type == "scheduled") {
      if (upcominroom!.clubId != null) {
        type = openToMembersOnly == true ? "club" : "public";
      } else {
        type = "public";
      }
      if (upcominroom.private == true) {
        type = "private";
      }
    }
    //GENERATE AGORA TOKEN
    String roomId;
    if (upcominroom == null) {
      roomId = roomsRef.doc().id;
    } else {
      roomId = upcominroom.roomid!;
      eventid = roomId;
    }

    await [Permission.microphone].request();

    List<String>? invitedusers = [];
    if (type == "private" && usersToOpenRoomsWith.length > 0) {
      invitedusers
          .addAll(usersToOpenRoomsWith.map((element) => element.uid!).toList());

      usersToOpenRoomsWith.forEach((element) {
        NotificationApi.sendNotification(
            usersToOpenRoomsWith
                .map((element) => element.notificationtoken!)
                .toList(),
            "Room invitation",
            "🔒 ${userController.usermodel.value!.getName()} started a closed Room with you, asked you to join the stage.",
            "RoomScreen",
            roomId);
      });
    } else {
      // send notification to my following
      NotificationApi.sendNotification([],
          "${userController.usermodel.value!.getName()} started a room",
          "It's on ${roomTitle.text.isEmpty ? '' : roomTitle.text}, Speak with them?",
          "RoomScreen",
          roomId);
    }

    return await RoomsApi.generateAgoraToken(roomId, "0").then((token) async {
      if (token != null) {
        var roomData = {
          'title': roomTitle.text.isEmpty ? '' : roomTitle.text,
          "ownerid": FirebaseAuth.instance.currentUser!.uid,
          "raisedhands": [],
          'handsraisedby': 1,
          "hosts": [FirebaseAuth.instance.currentUser!.uid],
          "allmoderators": [],
          'invitedfriends': invitedusers,
          'clubId': upcominroom != null && upcominroom.clubId != null
              ? upcominroom.clubId
              : lobbyBottomSheets[selectedLobbyIndex.value].club != null
                  ? lobbyBottomSheets[selectedLobbyIndex.value].club!.id
                  : "",
          'clubName': upcominroom != null && upcominroom.clubName != null
              ? upcominroom.clubName
              : lobbyBottomSheets[selectedLobbyIndex.value].club != null
                  ? lobbyBottomSheets[selectedLobbyIndex.value].club!.title
                  : "",
          'clubMembers': [],
          'roomtype': type,
          'eventid': eventid,
          'roomid': roomId,
          'token': token,
          'speakerCount': 1,
          "created_time": DateTime.now().microsecondsSinceEpoch,
          "openToMembersOnly": openToMembersOnly,
        };
        await RoomsApi().saveRoom(roomData, roomId);

        Get.to(() => RoomScreen(
              exists: false,
              roomid: roomId,
            ));
        usersToOpenRoomsWith.clear();
        loadingroom.value = false;
      }
      roomTitle.clear();
      return roomId;
    });
  }

  sendNotificationToSpeakerFollowers(var user, String roomId) async {
    List<String> userTokens = [];
    userController.myfollowing
        .forEach((e) => userTokens.add(e.notificationtoken!));

    NotificationApi.sendNotification(userTokens,
        "${user.getName()} is speaking", "Join room?", "RoomScreen", roomId);
  }

  activeRoomUsers(String roomid) async {
    QuerySnapshot allUsersStream =
        await roomsRef.doc(roomid).collection("users").get();
    List<RoomUser> all = allUsersStream.docs.map((e) {
      return RoomUser.fromJson(e.data());
    }).toList();
    stageusers.clear();
    allusers.clear();
    hosts.clear();
    otherusers.clear();
    moderators.clear();

    allusers.addAll(all);
    hosts.assignAll(allusers.where((element) => element.usertype == "host"));
    otherusers
        .assignAll(allusers.where((element) => element.usertype == "others"));
    moderators.assignAll(
        allusers.where((element) => element.usertype == "moderator"));
    stageusers.addAll(hosts);
    stageusers.addAll(moderators);
    stageusers
        .addAll(allusers.where((element) => element.usertype == "speaker"));
  }

  muteUnmute(String userId) async {
    int index = stageusers.indexWhere((element) => element.uid == userId);
    bool muted = !stageusers[index].callmute!;
    RoomsApi().updateUserInRoom({
      "callmute": muted,
    }, currentRoom.value!.roomid!, stageusers[index].uid!);
    await emitRoom(
        action: "muted",
        currentUser: stageusers[index].toMap(),
        roomId: currentRoom.value!.roomid!,
        extradata: {
          "callmute": muted,
        });
    stageusers[index].callmute = muted;
    await engine?.enableLocalAudio(!muted);
    await engine?.muteLocalAudioStream(muted);
    stageusers.refresh();
  }

  addUser(UserModel userModel, {String? type, String? room}) async {
    try {
      var onStage = getStageUserIndex() != -1;
      String type = getRoomUserType(FirebaseAuth.instance.currentUser!.uid);
      var user = userModel.toMap(
          usertype: type,
          callmute: onStage ? stageusers[getStageUserIndex()].callmute : true);
      if (onStage) {
        engine?.enableLocalAudio(!stageusers[getStageUserIndex()].callmute!);
        await engine
            ?.muteLocalAudioStream(stageusers[getStageUserIndex()].callmute!);
      } else {
        if (type == "host") {
          stageusers.add(RoomUser.fromJson(
              userController.usermodel.value!.toMap(usertype: "host")));
          await engine?.enableAudio();
        } else {
          if (otherusers.indexWhere((element) => element.uid == user["uid"]) ==
              -1) otherusers.add(RoomUser.fromJson(user));
        }
        await engine?.muteLocalAudioStream(true);
        await engine?.enableLocalAudio(false);
      }

      allusers.add(RoomUser.fromJson(user));
      refresh();

      await RoomsApi().addUserToRoom(user, room!);
    } catch (e) {
      print("removing user error $e");
    }
  }

  sendNotificationToNotifiedUsers(
      List<String> toBeNotified, String roomId, String roomTitle) {
    toBeNotified.forEach((element) async {
      var user = await UserApi.getUserById(element);
      var userModel = UserModel.fromJson(user);
      NotificationApi.sendNotification(
          [userModel.notificationtoken!],
          "Event has started",
          "Event " + roomTitle + " has started",
          "RoomScreen",
          roomId);
    });
  }

  Future<void> removeUserFromRoom(String roomId, String userId) async {
    await RoomsApi().removeFromActiveModeratorsRoom(roomId, userId);

    await RoomsApi().removeFromAllModeratorsRoom(roomId, userId);
    await RoomsApi().removeUserFromRoom(userId, roomId);
    await UserApi().updateUser({"activeroom": ""}, userId);
    int i = allusers.indexWhere((element) => element.uid == userId);
    print("index $i");
    if (i != -1) {
      allusers.removeAt(i);
    }
    int ii = otherusers.indexWhere((element) => element.uid == userId);
    print("index $ii");
    if (ii != -1) {
      otherusers.removeAt(ii);
    }

    refresh();
  }

  sendNotificationToMyInvitedUsers(List<UserModel> users, String id) {
    List<String> userstokens = [];
    users.removeAt(users.indexWhere(
        (element) => element.uid == userController.usermodel.value!.uid));
    users.forEach((element) {
      userstokens.add(element.notificationtoken!);
    });
    NotificationApi.sendNotification(
        userstokens,
        "🔒 ${userController.usermodel.value!.getName()} started a closed Room with you, asked you to join the stage.",
        "",
        "RoomScreen",
        id);
  }

  Future<void> leaveAgora() async {
    print("leaving engine");
    // try {

    await engine?.leaveChannel();
    await engine?.release();
    // await _client?.logout();
    // await engine?.enableLocalAudio(false);
    // await engine?.muteLocalAudioStream(true);
    // } catch (e) {
    //   print("leaving error $e");
    // }
  }

  userLeft(String roomid, String userId) async {
    if (currentRoom.value != null && userId == currentRoom.value!.ownerid) {
      await RoomsApi().deleteRoom(roomid);
      await RoomsApi().deleteRoomChat(roomid);
      await UserApi().updateUser(
          {"activeroom": ""}, FirebaseAuth.instance.currentUser!.uid);
      await leaveAgora();
      allusers.clear();
      stageusers.clear();
      currentRoom.value = null;
      Get.back();
      Get.snackbar(
        "Room ended",
        "The room has ended",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else {
      await removeUserFromRoom(roomid, userId);
    }
  }

  leaveQuietly(String roomId) async {
    print("leaveQuietly");
    await emitRoom(
        currentUser: userController.usermodel.value!.toMap(),
        action: "user-left");
    await userLeft(roomId, FirebaseAuth.instance.currentUser!.uid);
    currentRoom.value = null;
    refresh();
    await leaveAgora();
  }

  Future<void> changeUserType(RoomUser user, String type) async {
    String usertype = "";
    if (type == "make_moderator") {
      usertype = "moderator";
      stageusers.removeWhere((element) => element.uid == user.uid);
      stageusers.add(RoomUser.fromJson(user.toMap(usertype: usertype)));
      otherusers.removeWhere((element) => element.uid == user.uid);
    } else if (type == "remove_speaker") {
      usertype = "others";
      otherusers.add(RoomUser.fromJson(user.toMap(usertype: usertype)));
      stageusers.removeWhere((element) => element.uid == user.uid);
    }

    if (type == "remove_speaker" || type == "make_moderator") {
      await RoomsApi().updateUserInRoom(
          {"usertype": usertype, "callmute": true},
          currentRoom.value!.roomid!,
          user.uid!);
    }
    await emitRoom(
        currentUser: user.toMap(callmute: true, usertype: usertype),
        action: type);
  }

  Future<void> updateRoomType(Map<String, dynamic> data, roomId) async {
    await RoomsApi().updateRoom(data, roomId);
    await emitRoom(
        action: "refresh_room",
        currentUser: userController.usermodel.value!.toMap(),
        extradata: {
          "handsraisedby": data["handsraisedby"],
        });
    currentRoom.value!.handsraisedby = data["handsraisedby"];
    currentRoom.refresh();
  }
}
