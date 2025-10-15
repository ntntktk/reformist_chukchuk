import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/controllers.dart';
import '../../models/models.dart';
import '../../services/api_calls/api_calls.dart';
import '../../util/utils.dart';
import '../../widgets/widgets.dart';
import '../onboarding/people_to_follow.dart';

//ignore: must_be_immutable
class InterestsPick extends StatelessWidget {
  String? title;
  String? subtitle;
  Club? club;
  Function? selectedItemsCallback;
  bool? showbackarrow;
  bool? fromsignup;
  InterestsPick(
      {this.title,
      this.subtitle,
      this.selectedItemsCallback,
      this.club,
      this.showbackarrow = true,
      this.fromsignup = false}) {
    getFirebaseData();
  }

  UserController userController = Get.find<UserController>();
  getFirebaseData() async {
    userController.loadingintestes.value = true;

    userController.tempList.value = await interestsRef.get();
    userController.loadingintestes.value = false;
  }

  @override
  Widget build(BuildContext context) {
    userController.getCurrentProfile(FirebaseAuth.instance.currentUser!.uid);
    return Scaffold(
      backgroundColor: Style.LightBrown,
      resizeToAvoidBottomInset: false, // set
      body: Obx(
        () => Stack(
          children: [
            Container(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: userController.userLoading.isTrue ||
                      userController.loadingintestes.isTrue
                  ? Center(child: CircularProgressIndicator())
                  : ListView(
                      children: [
                        if (showbackarrow == true)
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Stack(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  icon: Icon(Icons.arrow_back_ios,
                                      color: Colors.black),
                                ),
                                Center(
                                  child: Text(
                                    title != null ? title! : 'Interests',
                                    style: TextStyle(
                                        fontFamily: "InterExtraBold",
                                        fontSize: 25),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Center(
                            child: Text(
                              subtitle != null
                                  ? subtitle!
                                  : 'Add your interests so we can begin to personalize Roomies for you. Interests are private to you.',
                              style: TextStyle(
                                fontFamily: "InterLight",
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        ListView.builder(
                            physics: BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount:
                                userController.tempList.value!.docs.length,
                            itemBuilder: (BuildContext context, int i) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      '${userController.tempList.value!.docs[i].id}',
                                      style: TextStyle(
                                          fontSize: 15.0,
                                          fontFamily: "InterSemiBold")),
                                  SizedBox(height: 10),
                                  funListViewData(context,
                                      list: (userController
                                          .tempList.value!.docs[i]
                                          .data() as dynamic)?['data'],
                                      // .tempList.value!.docs[i]['data'],
                                      categoryName: userController
                                          .tempList.value!.docs[i].id
                                          .toString()),
                                  SizedBox(height: 20),
                                ],
                              );
                            }),
                        SizedBox(
                          height: 100,
                        )
                      ],
                    ),
            ),
            if (fromsignup == true)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    width: 200,
                    child: CustomButton(
                        padding:
                            EdgeInsets.symmetric(vertical: 13, horizontal: 25),
                        onPressed: () {
                          Get.to(() => PeopleToFollow(
                                onboarding: true,
                              ));
                        },
                        color: Style.AccentBlue,
                        text: 'Next'),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }

  /*
    single interest widget
   */
  List<Widget> listMyWidgets(List<dynamic> docs, BuildContext context) {
    List<Widget> list = [];

    for (var itemm in docs) {
      String item = itemm;
      list.add(GestureDetector(
        child: Obx(
          () {
            var check = getColor(item) ||
                (userController.usermodel.value!.interests!
                            .where((element) => element == item)
                            .length >
                        0 ||
                    (club != null &&
                        club!.topics!
                                .where((element) => element == item)
                                .length >
                            0));
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              child: Text(
                item,
                style: TextStyle(
                    fontSize: 15,
                    fontFamily: "InterRegular",
                    color: check ? Colors.white : Colors.black),
              ),
              decoration: BoxDecoration(
                color: check ? Colors.red : Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                      // color: ccc.getactiveBgColor.value,
                      // blurRadius: 4,
                      ),
                ],
              ),
            );
          },
        ),
        onTap: () {
          if (club != null) {
            updateClubTopics(item, context);
          } else {
            updateUserInterests(item);
          }
          userController.usermodel.refresh();
        },
      ));
    }
    return list;
  }

  updateUserInterests(String item) async {
    userController.selectedItemList.clear();
    userController.usermodel.value!.interests!.forEach((element) {
      userController.selectedItemList.add(element);
    });
    bool isAddData = true;
    for (var i = 0; i < userController.selectedItemList.length; i++) {
      if (userController.selectedItemList[i] == item) {
        isAddData = false;
        userController.selectedItemList.removeAt(i);
        userController.usermodel.value!.interests!.removeAt(i);
        await UserApi().removeInterestForUser(item);
        break;
      } else {
        isAddData = true;
      }
    }
    if (isAddData) {
      userController.selectedItemList.add(item);
      userController.usermodel.value!.interests!.add(item);

      //check if its from signup
      if (selectedItemsCallback != null) {
        selectedItemsCallback!(userController.selectedItemList);
      }

      await UserApi().addInterestForUser(item);
    }
  }

  void updateClubTopics(String item, BuildContext context) {
    if (userController.selectedItemList.length == 3 &&
        userController.selectedItemList
                .indexWhere((element) => element == item) <
            0) {
      var alert = new CupertinoAlertDialog(
        title: new Text(''),
        content: new Text('A club can only have 3 topics maximum'),
        actions: <Widget>[
          new CupertinoDialogAction(
              child: const Text('Okay'),
              isDefaultAction: true,
              onPressed: () {
                Get.back();
              }),
        ],
      );
      showDialog(
          context: context,
          builder: (context) {
            return alert;
          });
    } else {
      bool isAddData = true;
      for (var i = 0; i < userController.selectedItemList.length; i++) {
        if (userController.selectedItemList[i] == item) {
          isAddData = false;
          userController.selectedItemList.removeAt(i);
          if (club!.id != null) {
            ClubApi().removeTopicClub(club!.id!, {
              "topics": FieldValue.arrayRemove([item])
            });
            Get.find<ClubController>()
                .currentClub
                .value!
                .topics!
                .removeWhere((element) => element == item);
          } else {
            selectedItemsCallback!(userController.selectedItemList);
          }

          break;
        } else {
          isAddData = true;
        }
      }
      if (isAddData) {
        userController.selectedItemList.add(item);
        if (club!.id != null) {
          ClubApi().addTopicClub(club!.id!, {
            "topics": FieldValue.arrayUnion([item])
          });
        } else {
          selectedItemsCallback!(userController.selectedItemList);
        }
      }
    }
  }

// ==========   Use for show data in gridview based on category     ================

  Widget funListViewData(BuildContext context,
      {List? list, String? categoryName}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        width: 650,
        child: Wrap(
          direction: Axis.horizontal,
          children: listMyWidgets(list!, context),
        ),
      ),
    );
  }

// ==========   Use for get data from firebase     ================

  /*
      assign intersts link color
   */
  bool getColor(String itemName) {
    bool val = false;
    if (club != null) {
      for (var i = 0; i < userController.selectedItemList.length; i++) {
        if (userController.selectedItemList[i] == itemName ||
            userController.selectedItemList
                    .indexWhere((element) => element == itemName) >
                0) {
          val = true;
          break;
        } else {
          val = false;
        }
      }
    } else {
      for (var i = 0; i < userController.selectedItemList.length; i++) {
        if (userController.selectedItemList[i] == itemName ||
            userController.usermodel.value!.interests!.contains(itemName)) {
          val = true;
          break;
        } else {
          val = false;
        }
      }
    }
    return val;
  }
}
