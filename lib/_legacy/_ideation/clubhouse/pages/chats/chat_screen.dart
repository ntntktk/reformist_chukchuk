import 'dart:convert';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:path_provider/path_provider.dart';

import 'package:open_filex/open_filex.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_types/flutter_chat_types.dart' as User;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/InboxItem.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/widgets/user_actions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/client.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';
import 'package:uuid/uuid.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pt;

//ignore: must_be_immutable
class ChatPage extends StatelessWidget {
  List<UserModel>? chatusers;
  InboxItem? item;
  String? messagetype;
  final String? chatid;

  ChatPage({Key? key, this.chatusers, this.item, this.messagetype, this.chatid})
      : super(key: key) {
    _chatController.getChatByUsers();
  }
  void _handleSendPressed(types.PartialText message) {
    UserModel userModel = Get.find<UserController>().usermodel.value!;
    final textMessage = types.TextMessage(
      author: User.User(
        id: userModel.uid!,
        firstName: userModel.firstname,
        lastName: userModel.lastname,
        imageUrl: userModel.profileImage,
      ),
      createdAt: DateTime.now().microsecondsSinceEpoch,
      id: const Uuid().v4(),
      text: message.text,
    );
    _sendMessage(textMessage);
    _chatController.textEditingController.text = "";
  }

  void _sendMessage(types.Message message, {String file = ""}) {
    UserModel userModel = Get.find<UserController>().usermodel.value!;
    _chatController.sendMessage(
        chatusers: _chatController.chatUsers,
        chatMessage: message,
        chatid: _chatController.chatid.value,
        messagetype: _chatController.messagetype.value,
        file: file);

    // send notification
    if (_chatController.chatUsers.indexWhere((element) =>
            element.uid == FirebaseAuth.instance.currentUser!.uid) !=
        -1) {
      _chatController.chatUsers.removeWhere(
          (element) => element.uid == FirebaseAuth.instance.currentUser!.uid);
    }
    NotificationApi.sendNotification(
        _chatController.chatUsers.map((e) => e.notificationtoken!).toList(),
        "${userModel.firstname! + " " + userModel.lastname!}",
        message.type == types.MessageType.file
            ? "Received a filed"
            : "New message",
        "ChatPage",
        chatid!);
  }

  Widget _buildChatTitle(BuildContext context) {
    return _chatController.chatUsers.length == 2
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(right: 10),
                child: Container(
                  margin: EdgeInsets.only(right: 5),
                  child: RoundImage(
                    url: _chatController.chatUsers[0].profileImage!,
                    txt: _chatController.chatUsers[0].username!,
                    height: 32,
                    txtsize: 14,
                    borderRadius: 20,
                    width: 32,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(right: 10),
                child: Container(
                  margin: EdgeInsets.only(right: 5),
                  child: Text(
                    _chatController.chatUsers[0].username!,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
              ),
              Spacer(),
              InkWell(
                onTap: () {
                  userActionSheet(context,
                      user: _chatController.chatUsers[0], fromRoom: false);
                },
                child: Icon(
                  Icons.more_vert,
                  color: Colors.black,
                  size: 35,
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 40,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: _chatController.chatUsers
                        .map((e) => InkWell(
                              onTap: () async {
                                Get.find<UserController>()
                                    .navigateToProfile(e.uid!);
                                Get.to(() => ProfilePage(
                                      fromRoom: false,
                                    ));
                              },
                              child: Container(
                                margin: EdgeInsets.only(right: 10),
                                child: Container(
                                  margin: EdgeInsets.only(right: 5),
                                  child: RoundImage(
                                    url: e.profileImage!,
                                    txt: e.username!,
                                    height: 32,
                                    txtsize: 14,
                                    borderRadius: 20,
                                    width: 32,
                                  ),
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                height: 30,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: _chatController.chatUsers
                      .map((e) => Container(
                            margin: EdgeInsets.only(right: 10),
                            child: Container(
                              margin: EdgeInsets.only(right: 5),
                              child: Text(
                                e.username!,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 16),
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          );
  }

  void _handleFileSelection() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
    );

    if (result != null && result.files.single.path != null) {
      UserModel userModel = Get.find<UserController>().usermodel.value!;

      String fileName = pt.basename(result.files.single.path!);
      Reference firebaseSt =
          FirebaseStorage.instance.ref().child('chats/$fileName');
      UploadTask uploadTask =
          firebaseSt.putFile(File(result.files.single.path!));

      _chatController.imageAttaching.value = true;
      await uploadTask.whenComplete(() async {
        String storagePath = await firebaseSt.getDownloadURL();

        final message = types.FileMessage(
          author: User.User(
            id: userModel.uid!,
            firstName: userModel.firstname,
            lastName: userModel.lastname,
            imageUrl: userModel.profileImage,
          ),
          createdAt: DateTime.now().millisecondsSinceEpoch,
          id: const Uuid().v4(),
          mimeType: lookupMimeType(result.files.single.path!),
          name: result.files.single.name,
          size: result.files.single.size,
          uri: storagePath,
        );
        _chatController.imageAttaching.value = false;
        _sendMessage(message, file: result.files.single.path!);
      });
    }
  }

  void _handleImageSelection() async {
    final result = await ImagePicker().pickImage(
      imageQuality: 70,
      maxWidth: 1440,
      source: ImageSource.gallery,
    );

    if (result != null) {
      final bytes = await result.readAsBytes();
      final image = await decodeImageFromList(bytes);

      UserModel userModel = Get.find<UserController>().usermodel.value!;

      String fileName = pt.basename(result.path);
      Reference firebaseSt =
          FirebaseStorage.instance.ref().child('chats/$fileName');
      UploadTask uploadTask = firebaseSt.putFile(File(result.path));
      _chatController.imageAttaching.value = true;
      await uploadTask.whenComplete(() async {
        String storagePath = await firebaseSt.getDownloadURL();

        final message = types.ImageMessage(
          author: User.User(
            id: userModel.uid!,
            firstName: userModel.firstname,
            lastName: userModel.lastname,
            imageUrl: userModel.profileImage,
          ),
          createdAt: DateTime.now().millisecondsSinceEpoch,
          height: image.height.toDouble(),
          id: const Uuid().v4(),
          name: result.name,
          size: bytes.length,
          uri: storagePath,
          width: image.width.toDouble(),
        );

        _chatController.imageAttaching.value = false;
        _sendMessage(message, file: result.path);
      });
    }
  }

  ChatController _chatController = Get.find<ChatController>();
  UserController authController = Get.put(UserController());
  void _handleAttachmentPressed() {
    showModalBottomSheet<void>(
      context: Get.context!,
      builder: (BuildContext context) => SafeArea(
        child: SizedBox(
          height: 144,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _handleImageSelection();
                },
                child: const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text('Photo'),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _handleFileSelection();
                },
                child: const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text('File'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        Navigator.pop(context, false);
        return Future.value(false);
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          backgroundColor: Style.LightBrown,
          iconTheme: IconThemeData(
            color: Colors.black, //change your color here
          ),
          title: _buildChatTitle(context),
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: Obx(
                  () {
                    print(_chatController.groupmessages.length);
                    return Chat(
                      messages: _chatController.groupmessages,
                      onSendPressed: _handleSendPressed,
                      onAttachmentPressed: _handleAttachmentPressed,
                      onPreviewDataFetched: _handlePreviewDataFetched,
                      onMessageTap: _handleMessageTap,
                      inputOptions: InputOptions(
                          textEditingController:
                              _chatController.textEditingController),
                      isAttachmentUploading:
                          _chatController.imageAttaching.isTrue,
                      showUserNames: true,
                      showUserAvatars: true,
                      user: types.User(
                          id: FirebaseAuth.instance.currentUser!.uid,
                          firstName:
                              authController.currentProfile.value!.firstname,
                          lastName:
                              authController.currentProfile.value!.lastname,
                          imageUrl: authController
                              .currentProfile.value!.profileImage),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handlePreviewDataFetched(
    types.TextMessage message,
    types.PreviewData previewData,
  ) {
    final index = _chatController.groupmessages
        .indexWhere((element) => element.id == message.id);
    final updatedMessage =
        (_chatController.groupmessages[index] as types.TextMessage).copyWith(
      previewData: previewData,
    );
    _chatController.groupmessages[index] = updatedMessage;
  }

  void _handleMessageTap(BuildContext _, types.Message message) async {
    if (message is types.FileMessage) {
      var localPath = message.uri;
      print(message.uri);

      if (message.uri.startsWith('http')) {
        try {
          final index = _chatController.groupmessages
              .indexWhere((element) => element.id == message.id);
          final updatedMessage =
              (_chatController.groupmessages[index] as types.FileMessage)
                  .copyWith(
            isLoading: true,
          );
          _chatController.groupmessages[index] = updatedMessage;
          final request = await DbBase()
              .databaseRequest(message.uri, DbBase().getRequestType);
          final bytes = request.bodyBytes;
          final documentsDir = (await getApplicationDocumentsDirectory()).path;
          localPath = '$documentsDir/${message.name}';

          if (!File(localPath).existsSync()) {
            final file = File(localPath);
            await file.writeAsBytes(bytes);
          }
        } finally {
          final index = _chatController.groupmessages
              .indexWhere((element) => element.id == message.id);
          final updatedMessage =
              (_chatController.groupmessages[index] as types.FileMessage)
                  .copyWith(
            isLoading: null,
          );
          _chatController.groupmessages[index] = updatedMessage;
        }
      }

      await OpenFilex.open(localPath);
    }
  }
}
