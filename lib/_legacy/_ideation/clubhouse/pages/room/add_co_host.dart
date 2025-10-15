import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/widgets.dart';

import '../../controllers/controllers.dart';

//ignore: must_be_immutable
class AddCoHostScreen extends StatelessWidget {
  final Function? clickCallback;

  AddCoHostScreen({this.clickCallback});

  bool loading = false;
  var searchcontroller = TextEditingController();
  UserController userController = Get.find<UserController>();
  EventController eventController = Get.find<EventController>();
  List<UserModel>? allusers = [];

  @override
  Widget build(BuildContext context) {
    userController.getAllUsers(paginate: true);
    return Scaffold(
      backgroundColor: Style.LightBrown,
      resizeToAvoidBottomInset: false,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            height: 40,
          ),
          InkWell(
            child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Icon(Icons.arrow_back_ios, color: Colors.black)),
            onTap: () {
              Get.back();
            },
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey[300]),
                    child: TextField(
                        onChanged: (tx) {},
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                        ),
                        controller: searchcontroller,
                        decoration: InputDecoration(
                          contentPadding:
                              EdgeInsets.fromLTRB(8.0, 13.0, 8.0, 8.0),
                          prefixIcon: Icon(Icons.search, color: Colors.black45),
                          hintText: "Search people to add as co-host",
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.black45),
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                        )),
                  ),
                  Expanded(
                    child: Container(
                        margin: EdgeInsets.symmetric(vertical: 30),
                        child: loading
                            ? Center(
                                child: CircularProgressIndicator(),
                              )
                            : Obx(() {
                                if (userController.userstofollow.length == 0) {
                                  return Center(child: Text("No Users Yet "));
                                }
                                List<UserModel>? users =
                                    userController.userstofollow;
                                if (users.length == 0) {
                                  return Center(child: Text("No Users Yet "));
                                }
                                allusers = userController.userstofollow;
                                return GridView.builder(
                                  physics: BouncingScrollPhysics(),
                                  controller: userController.scrollController,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: 16,
                                    mainAxisSpacing: 16,
                                    childAspectRatio: 0.67,
                                  ),
                                  itemCount:
                                      _buildSearchList(searchcontroller.text)!
                                          .length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return singleUser(_buildSearchList(
                                        searchcontroller.text)![index]);
                                    // return Container();
                                  },
                                );
                              })),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<UserModel>? _buildSearchList(String userSearchTerm) {
    List<UserModel> _searchList = [];

    if (userSearchTerm.isEmpty) {
      return allusers;
    }
    for (int i = 0; i < allusers!.length; i++) {
      String name = allusers![i].getName();
      if (name.toLowerCase().contains(userSearchTerm.toLowerCase())) {
        _searchList.add(allusers![i]);
      }
    }
    return _searchList;
  }

  singleUser(UserModel user) {
    return Container(
      height: 60,
      child: InkWell(
        onTap: () {
          clickCallback!(user);
          Get.back();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                Center(
                  child: RoundImage(
                    url: user.profileImage!,
                    txtsize: 14,
                    txt: user.username!,
                    width: 60,
                    height: 60,
                  ),
                ),
                eventController.selectedusers.contains(user) == true
                    ? Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.circular(30)),
                        child: Icon(
                          Icons.check,
                          size: 15,
                          color: Colors.white,
                        ))
                    : Container()
              ],
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.username!,
                    textScaleFactor: 1,
                    style: TextStyle(fontSize: 16),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
