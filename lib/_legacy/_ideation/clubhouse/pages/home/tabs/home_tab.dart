import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/follower_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/home/rooms.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/notification_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../widgets/widgets.dart';

//ignore: must_be_immutable
class HomeTab extends StatefulWidget {
  final bool? joinroom;
  final bool? paidroom;
  final String? roomid;
  final Room? room;

  HomeTab({this.joinroom, this.paidroom, this.room, this.roomid});
  @override
  _HomeTabState createState() => _HomeTabState();
}

PageController pageController = PageController(
  initialPage: 1,
  keepPage: true,
);

class _HomeTabState extends State<HomeTab> with WidgetsBindingObserver {
  var screenFromNotification;
  UserController authController = Get.find<UserController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _updateProfileSettings();

    updatesChecker();
  }

  void _updateProfileSettings() async {
    var userOneSignalId = await OneSignal.shared.getDeviceState();
    UserApi().updateUser(
      {
        "online": true,
        "notificationtoken": userOneSignalId?.userId,
      },
      FirebaseAuth.instance.currentUser!.uid,
    );
  }

  // Future handleStartUpLogic() async {
  //   await DynamicLinkService().handleDynamicLinks();
  // }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      UserApi().updateUser({
        "online": true,
      }, FirebaseAuth.instance.currentUser!.uid);
      // handleStartUpLogic();
    }
    if (state == AppLifecycleState.paused) {
      UserApi().updateUser({
        "online": false,
        "lastAccessTime": DateTime.now().microsecondsSinceEpoch,
      }, FirebaseAuth.instance.currentUser!.uid);
    }
  }

  updatesChecker() async {
    settingsRef.snapshots().listen((event) async {
      if (event.docs.length > 0) {
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        String code = packageInfo.buildNumber;
        String type = "";
        String url = "";
        if (Platform.isAndroid) {
          type = "androidVersion";
          url = playstoreUrl;
        } else if (Platform.isIOS) {
          type = "iosVersion";
          url = appstoreUrl;
        }
        if (int.parse(code) < int.parse(event.docs[0].data()[type])) {
          Future.delayed(const Duration(seconds: 2), () {
            GetSnackBar(
              snackPosition: SnackPosition.TOP,
              messageText: Text(
                appUpdate_message,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              mainButton: InkWell(
                onTap: () async {
                  if (await canLaunchUrl(Uri.parse(url))) {
                    await launchUrl(Uri.parse(url));
                  } else {
                    throw "Could not launch $url";
                  }
                },
                child: Text(updateNowMessage,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
              ),
              backgroundColor: Style.kPrimaryColor,
            ).show();
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (authController.userLoading.isTrue) {
          return Scaffold(
            body: Container(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }
        if (authController.userLoading.isFalse) {
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(color: Style.LightBrown),
              child: Column(
                children: [
                  SizedBox(
                    height: 45,
                  ),
                  Container(
                    margin: EdgeInsets.only(right: 10),
                    child: HomeAppBar(
                      profile: authController.usermodel.value,
                      onProfileTab: () {
                        Get.to(() => ProfilePage(
                              fromRoom: false,
                            ));
                      },
                    ),
                  ),
                  Flexible(
                    child: PageView(
                      controller: pageController,
                      children: [AvailableToChat(), Rooms()],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return Text("No User data to show");
      },
    );
  }
}
