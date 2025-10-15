import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/user_model.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/top_tray_popup.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../services/api_calls/api_calls.dart';
import 'style.dart';

printOut(data) {
  if (kDebugMode) {
    print(data);
  }
}

launchURL(String url) async {
  if (await canLaunchUrlString(url)) {
    await canLaunchUrlString(url);
  } else {
    throw 'Could not launch $url';
  }
}

Future<void> unBlockProfile(BuildContext context,
    {UserModel? myprofile, UserModel? reportuser}) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        scrollable: false,
        title: Text("Unblock ${reportuser!.getName()}"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                "This will no longer be prevented from entering rooms where you are a speaker"),
            SizedBox(
              height: 20,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "CANCEL",
                      style: TextStyle(color: Style.AccentBlue),
                    )),
                SizedBox(
                  height: 20,
                ),
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      UserApi().unBlockUser(reportuser.uid!);
                      topTrayPopup("${reportuser.getName()} has been unblocked",
                          bgcolor: Colors.green);
                    },
                    child: Text(
                      "UNBLOCK",
                      style: TextStyle(color: Style.AccentBlue),
                    ))
              ],
            )
          ],
        ),
      );
    },
  );
}

String timeAgoSinceDate(String dateString, {bool numericDates = true}) {
  DateTime notificationDate = DateFormat("dd-MM-yyyy h:mma").parse(dateString);
  final date2 = DateTime.now();
  final difference = date2.difference(notificationDate);
  if (difference.inDays > 8) {
    return dateString;
  } else if ((difference.inDays / 7).floor() >= 1) {
    return (numericDates) ? '1w ago' : 'Last week';
  } else if (difference.inDays >= 2) {
    return '${difference.inDays}d ago';
  } else if (difference.inDays >= 1) {
    return (numericDates) ? '1d ago' : 'Yesterday';
  } else if (difference.inHours >= 2) {
    return '${difference.inHours}h ago';
  } else if (difference.inHours >= 1) {
    return (numericDates) ? '1h ago' : 'An hour ago';
  } else if (difference.inMinutes >= 2) {
    return '${difference.inMinutes}mins ago';
  } else if (difference.inMinutes >= 1) {
    return (numericDates) ? '1mins ago' : 'A minute ago';
  } else if (difference.inSeconds >= 3) {
    return '${difference.inSeconds} seconds ago';
  } else {
    return 'Just now';
  }
}

//creates a timestamp string with how long ago a task was done
String timeFutureSinceDate(
    {String? dateString, int? timestamp, alphas = false}) {
  var date = DateTime.fromMillisecondsSinceEpoch(timestamp!);

  if (dateString != null) {
    return DateFormat('E, d MMM yyyy').format(DateTime.parse(dateString));
  } else {
    return DateFormat('d MMM, E yyyy').format(date);
  }
}
