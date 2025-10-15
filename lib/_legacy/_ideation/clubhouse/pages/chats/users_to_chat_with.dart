import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/user_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

//ignore: must_be_immutable
class UsersToChatWith extends StatelessWidget {
  List<UserModel> filteredallusers = [];
  final UserController userController = Get.find<UserController>();
  ChatController chatController = Get.put(ChatController());

  String searchtxt = "";

  itemClicked(UserModel userModel) {
    userController.selecteduserstochatwith
                .indexWhere((element) => element.uid == userModel.uid) ==
            -1
        ? userController.selecteduserstochatwith.add(userModel)
        : userController.selecteduserstochatwith.removeAt(userController
            .selecteduserstochatwith
            .indexWhere((element) => element.uid == userModel.uid));
    // setState(() {});
    userController.myfollowing.refresh();
  }

  @override
  Widget build(BuildContext context) {
    userController.getMyFollowing(
        FirebaseAuth.instance.currentUser!.uid, "followers");
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Style.LightBrown,
          appBar: AppBar(
            iconTheme: IconThemeData(
              color: Colors.black, //change your color here
            ),
            backgroundColor: Colors.transparent,
            title: Text(
              "NEW MESSAGE",
              style: TextStyle(color: Colors.black),
            ),
          ),
          body: SafeArea(
            child: CupertinoPageScaffold(
              backgroundColor: Colors.transparent,
              child: Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 10, top: 20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.blueGrey),
                                  color: Style.LightBrown),
                              child: TextField(
                                  style: TextStyle(
                                    fontSize: 16.0,
                                  ),
                                  onChanged: (value) async {
                                    searchtxt = value;
                                    filteredallusers.clear();
                                    for (int i = 0;
                                        i < userController.myfollowing.length;
                                        i++) {
                                      if (userController
                                              .myfollowing[i].firstname!
                                              .toLowerCase()
                                              .contains(value.toLowerCase()) ==
                                          true) {
                                        filteredallusers
                                            .add(userController.myfollowing[i]);
                                        // setState(() {});
                                      }
                                    }
                                  },
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.fromLTRB(
                                        8.0, 13.0, 8.0, 8.0),
                                    prefixIcon: Icon(Icons.search,
                                        color: Style.HintColor),
                                    hintText: "Search Followers",
                                    hintStyle:
                                        TextStyle(color: Style.HintColor),
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      userController.selecteduserstochatwith.length == 0
                          ? Container()
                          : Container(
                              height: 100,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: userController.selecteduserstochatwith
                                    .map((e) => InkWell(
                                          onTap: () => itemClicked(e),
                                          child: Container(
                                            margin: EdgeInsets.only(right: 10),
                                            child: Stack(
                                              children: [
                                                Column(
                                                  children: [
                                                    Container(
                                                      margin: EdgeInsets.only(
                                                          right: 5),
                                                      child: RoundImage(
                                                        url: e.profileImage!,
                                                        txt: e.username!,
                                                        height: 65,
                                                        borderRadius: 25,
                                                        width: 65,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 5,
                                                    ),
                                                    Text(
                                                      e.username!,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          decorationColor:
                                                              Style.Blue),
                                                    )
                                                  ],
                                                ),
                                                Positioned(
                                                  right: -10,
                                                  top: -10,
                                                  child: IconButton(
                                                    icon: Icon(
                                                      Icons.cancel,
                                                      color: Colors.red,
                                                    ),
                                                    onPressed: () =>
                                                        itemClicked(e),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ),
                      if (userController.selecteduserstochatwith.length > 0)
                        Column(
                          children: [
                            Divider(),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      Expanded(child: Obx(() {
                        if (userController.loadingmyfollowing.isTrue) {
                          return Container(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        if (userController.myfollowing.length == 0) {
                          return noDataWidget(
                              "No Friends who have followed you yet");
                        }
                        if (userController.myfollowing.length > 0) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            separatorBuilder: (c, i) {
                              return Container(
                                height: 15,
                              );
                            },
                            itemCount: searchtxt.isEmpty
                                ? userController.myfollowing.length
                                : filteredallusers.length,
                            itemBuilder: (context, index) {
                              UserModel e = searchtxt.isEmpty
                                  ? userController.myfollowing[index]
                                  : filteredallusers[index];
                              return InkWell(
                                onTap: () => itemClicked(e),
                                child: Container(
                                  margin: EdgeInsets.only(right: 10),
                                  child: Stack(
                                    children: [
                                      Column(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(right: 5),
                                            child: RoundImage(
                                              url: e.profileImage!,
                                              txt: e.username!,
                                              height: 65,
                                              borderRadius: 25,
                                              width: 65,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            e.username!,
                                            style: TextStyle(
                                                color: Colors.black,
                                                decorationColor: Style.Blue),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        } else {
                          return noDataWidget("No friends to follow for now");
                        }
                      })),
                    ],
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: Obx(() {
            if (userController.selecteduserstochatwith.length > 0)
              return FloatingActionButton(
                child: Icon(Icons.arrow_forward_rounded),
                onPressed: () {
                  Get.back();
                  Get.find<ChatController>().chatUsers.value =
                      userController.selecteduserstochatwith;
                  Get.to(() => ChatPage(
                        chatusers: userController.selecteduserstochatwith,
                        messagetype: "chats",
                      ));
                },
              );
            return Container();
          }),
        ),
      ],
    );
  }
}
