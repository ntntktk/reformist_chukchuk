import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/profile/user_profile_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/room_screen.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/events/events_page.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/club_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/rooms_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/services/api_calls/event_api.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DynamicLinkService {
  /*
    generate sharing dynamic link
   */
  // Future<String> createGroupJoinLink(String groupId, {String? type}) async {
  //   FirebaseDynamicLinks dynamicLinks = FirebaseDynamicLinks.instance;

  //   final DynamicLinkParameters parameters = DynamicLinkParameters(
  //     uriPrefix: deeplinkuriPrefix,
  //     link: Uri.parse(_createLink(groupId, type!)),
  //     androidParameters: AndroidParameters(
  //       packageName: packagename,
  //     ),
  //     iosParameters: IOSParameters(
  //       bundleId: packagename,
  //       minimumVersion: '3.3',
  //       appStoreId: '1529768550',
  //     ),
  //   );
  //   final ShortDynamicLink shortLink =
  //       await dynamicLinks.buildShortLink(parameters);
  //   Uri url = shortLink.shortUrl;
  //   return url.toString();
  // }

  /*
      when link is clicked, this function handles the link and redirects user to the app if its installed
      or if its not installed its redirected to the website link attached to firebase dynamic links
   */
  // Future handleDynamicLinks() async {
  //   final PendingDynamicLinkData? data =
  //       await FirebaseDynamicLinks.instance.getInitialLink();
  //   if (data != null) {
  //     _handleDeepLink(data);
  //   }

  //   FirebaseDynamicLinks.instance.onLink.listen(
  //       (PendingDynamicLinkData dynamicLink) async {
  //     _handleDeepLink(dynamicLink);
  //   }, onError: (error) async {
  //     print("Error FirebaseDynamicLinks.instance.onLink $error");
  //   });
  // }

  // Future handleDynamicLinks() async {
  //   print("handleDynamicLinks");
  //   final PendingDynamicLinkData? data =
  //       await FirebaseDynamicLinks.instance.getInitialLink();
  //
  //   print("handleDynamicLinks $data");
  //   if (data != null) {
  //     _handleDeepLink(data);
  //     FirebaseDynamicLinks.instance.onLink
  //         .listen((PendingDynamicLinkData dynamicLink) async {
  //       _handleDeepLink(dynamicLink);
  //     }).onError((error) {
  //       print("handleDynamicLinks $error ");
  //     });
  //   }
  // }

  /*
      handle dynamic link redirection logic
   */

  // Future<void> _handleDeepLink(PendingDynamicLinkData? data) async {
  //   final Uri deepLink = data!.link;

  //   // var refererId = deepLink.queryParameters['referer'];
  //   // Get.find<OnboardingController>().referrerid = refererId!;
  //   // SharedPreferences prefs = await SharedPreferences.getInstance();
  //   // prefs.setString("referrerId", refererId);
  //   // Get.back();

  //   if (FirebaseAuth.instance.currentUser == null &&
  //       deepLink.queryParameters['type'] != "invite") {
  //     Get.back();
  //     return;
  //   }
  //   var groupid = deepLink.queryParameters['groupid'];
  //   if (deepLink.queryParameters['type'] == "upcomingroom") {
  //     var upRoom = await UpcomingRoomApi().getUpcomingById(groupid!);
  //     if (upRoom != null) {
  //       Event room = Event.fromJson(upRoom);
  //       Get.to(() => EventScreen(room: room));
  //     }
  //   }
  //   //check if the shared link is an upcoming room
  //   else if (deepLink.queryParameters['type'] == "profile") {
  //     Get.find<UserController>().navigateToProfile(groupid!);
  //     Get.to(
  //       () => ProfilePage(
  //         fromRoom: false,
  //       ),
  //     );
  //   }
  //   //check if the shared link is an club
  //   else if (deepLink.queryParameters['type'] == "club") {
  //     var value = ClubApi().getClubsById(groupid!);
  //     Get.to(
  //       () => ViewClub(clubid: value.id),
  //     );
  //   } //Check if the shared link is a referral
  //   else if (deepLink.queryParameters['type'] == "invite") {
  //     var refererId = deepLink.queryParameters['referer'];
  //     Get.find<OnboardingController>().referrerid = refererId!;

  //     //Save to SharedPreferences
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     prefs.setString("referrerId", refererId);
  //   } else if (deepLink.queryParameters['type'] == "invitetoroom") {
  //     var groupid = deepLink.queryParameters['groupid'];
  //     Get.find<RoomsController>().joinRoom(groupid!);
  //   }
  // }

  _createLink(String groupId, String type) {
    String link;
    String uid = Get.find<UserController>().usermodel.value!.uid!;
    if (type == "invite") {
      link = '$deeplinkuriPrefix/?groupid=$groupId&type=$type&referer=$uid';
    } else {
      link = '$deeplinkuriPrefix/?groupid=$groupId&type=$type&referer=$uid';
    }
    print(link);
    return link;
  }
}
