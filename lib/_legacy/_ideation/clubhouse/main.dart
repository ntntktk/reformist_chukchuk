import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/InboxItem.dart';
import 'package:logger/logger.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/chat_room_controller.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/InboxItem.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/chats/chat_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/welcome_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/events_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/api_calls.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/dynamic_link_service.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bindings.dart';
import 'controllers/controllers.dart';
import 'pages/clubs/view_club.dart';
import 'pages/home/home_page.dart';

final navigatorKey = GlobalKey<NavigatorState>();

// AndroidNotificationChannel channel = channel;
// FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();
final RoomsController _homeController = Get.find<RoomsController>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await oneSignal();
  runApp(MyApp());
}

Future<void> oneSignal() async {
  initOneSignal();
  oneSignalObservers();
}

initOneSignal() async {
  OneSignal.shared.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);
  OneSignal.shared.setAppId(oneSignalAppID);
  OneSignal.shared
      .promptUserForPushNotificationPermission()
      .then((accepted) {});
}

oneSignalObservers() {
  OneSignal.shared.setNotificationWillShowInForegroundHandler(
      (OSNotificationReceivedEvent event) {
    if (event.notification.additionalData!["screen"] == "ChatScreen") {
      event.complete(null);
    } else if (event.notification.additionalData!["screen"] ==
            "RoomChatScreen" &&
        _homeController.currentRoom.value?.roomid != null) {
      event.complete(null);
    } else {
      event.complete(event.notification);
    }
  });

  OneSignal.shared
      .setNotificationOpenedHandler((OSNotificationOpenedResult result) {
    redirectToRooms(result.notification.additionalData!);
    // handleNotificationOneSignal(result.notification);
  });
}

// Future<void> handleNotificationOneSignal(OSNotification osNotification) async {
//   flutterLocalNotificationsPlugin.show(
//       osNotification.hashCode,
//       osNotification.title,
//       osNotification.body,
//       NotificationDetails(
//         android: AndroidNotificationDetails(
//           channel.id,
//           channel.name,
//           channelDescription: channel.description,
//           importance: Importance.high,
//           priority: Priority.high,
//           // TODO add a proper drawable resource to android, for now using
//           //      one that already exists in example app.
//           icon: '@mipmap/ic_stat_onesignal_default',
//         ),
//       ),
//       payload: " ${osNotification.additionalData!['screen']}  "
//           "${osNotification.additionalData!['id']} ${osNotification.additionalData!['paidroom'] ?? ""}");
// }

Future onSelectNotification(String? payload) async {
  goToPageFromNotification(payload);
}

Future redirectToRooms(Map<String, dynamic> mess) async {
  String screen = mess["screen"];
  String id = mess["id"];

  if (screen == 'ChatPage') {
    InboxItem item =
        await chatsRef.doc(id).get().then((event) => InboxItem.fromJson(event));
    Get.to(() => ChatPage(
          item: item,
          chatusers: item.users!,
        ));
  } else if (screen == "ProfilePage") {
    Get.find<UserController>().navigateToProfile(id);
    Get.to(() => ProfilePage(
          fromRoom: false,
        ));
  } else if (screen == "ViewClub") {
    Club club = await ClubApi().getClubsById(id);
    Get.to(() => ViewClub(clubid: club.id));
  } else if (screen == "RoomScreen") {
    Get.find<RoomsController>().joinRoom(id);
  } else if (screen == 'UpcomingRoomScreen') {
    Get.to(() => EventScreen());
  }
}

goToPageFromNotification(var payload) async {
  String screen;
  String id;

  if (payload == null) {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var combinedString = prefs.getString("from_notification_class");
    var a = combinedString!.split(" ");
    screen = a[0];
    id = a[1];
    Logger().i("screen: $screen, id: $id");
  } else {
    var a = payload.split(" ");
    screen = a[0];
    id = a[1];
  }
  var msg = {"screen": screen, "id": id};
  await redirectToRooms(msg);
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  UserController authController = Get.put(UserController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // handleStartUpLogic();
  }

  // handleStartUpLogic() async {
  //   await DynamicLinkService().handleDynamicLinks();
  // }

  @mustCallSuper
  @protected
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Roomies',
      theme: ThemeData(
        scaffoldBackgroundColor: Style.themeColor,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        fontFamily: "RobotoRegular",
        appBarTheme: AppBarTheme(
          color: Style.black,
          elevation: 0.0,
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),
      ),
      initialBinding: AuthBinding(),
      home: LoadingPage(),
    );
  }

  bool isTimerRunning = false;

  startTimeout([int? milliseconds]) {
    isTimerRunning = true;
    new Timer.periodic(new Duration(seconds: 2), (time) {
      isTimerRunning = false;
      time.cancel();
    });
  }
}

//ignore: must_be_immutable
class LoadingPage extends StatelessWidget {
  final UserController userController = Get.find<UserController>();
  RoomsController roomsController = Get.put(RoomsController());
  RoomChatController roomChatController = Get.put(RoomChatController());
  EventController eventController = Get.put(EventController());
  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser != null) {
      // FirebaseAuth.instance.signOut().then((value) {
      //   Logger().i("User Logged Out");
      // });
      Logger().i("Current User: ${FirebaseAuth.instance.currentUser!.uid}");
      userController.getCurrentProfile(FirebaseAuth.instance.currentUser!.uid);
    }
    return Obx(() {
      if (userController.userLoading.isTrue) {
        return Container(
          color: Style.LightBrown,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (userController.userLoading.isFalse &&
          userController.usermodel.value != null) {
        return HomePage();
      }
      return WelcomeScreen();
    });
  }
}
