import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/tabs/search_tab.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/events_page.dart';
import '../../controllers/controllers.dart';
import 'tabs/home_tab.dart';

//ignore: must_be_immutable
class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final List<Widget> _pages = [
    HomeTab(),
    SearchTab(),
    EventScreen(),
    ProfilePage()
  ];

  static const double CreateButtonWidth = 38.0;
  UserController userController = Get.find<UserController>();

  GlobalController _global = Get.put(GlobalController());

  Widget get customCreateIcon => Container(
      width: 45.0,
      height: 27.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Color(0xFFF05A22),
          style: BorderStyle.solid,
          width: 1.0,
        ),
        color: Colors.black,
      ),
      child: const Icon(
        Icons.add,
        color: Colors.white,
        size: 20.0,
      ));

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: Column(
          children: [
            Expanded(child: _pages[_global.tabPosition.value]),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.grey,
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      _global.tabPosition.value = 0;
                    },
                    child: Icon(
                      Icons.home,
                      color: _global.tabPosition.value == 0
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _global.tabPosition.value = 1;
                    },
                    child: Icon(
                      Icons.search,
                      color: _global.tabPosition.value == 1
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _global.tabPosition.value = 2;
                    },
                    child: Icon(
                      Icons.calendar_today,
                      color: _global.tabPosition.value == 2
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      userController.navigateToProfile(
                          FirebaseAuth.instance.currentUser!.uid);
                      _global.tabPosition.value = 3;
                    },
                    child: Obx(() {
                      if (userController
                          .usermodel.value!.profileImage!.isEmpty) {
                        return Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _global.tabPosition.value == 3
                                ? Colors.red
                                : Colors.black,
                          ),
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                          ),
                        );
                      }
                      return CachedNetworkImage(
                        imageUrl: userController.usermodel.value!.profileImage!,
                        imageBuilder: (context, imageProvider) => Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: imageProvider, fit: BoxFit.cover),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
