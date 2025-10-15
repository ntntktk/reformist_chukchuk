import 'package:lms_app/_legacy/_ideation/clubhouse/services/endpoints.dart';

import 'client.dart';

class NotificationApi {
  static sendNotification(
      List userIds, String title, String message, String screen, String id,
      {String type = "all"}) async {
    var body = {
      "users": userIds,
      "title": title,
      "message": message,
      "screen": screen,
      "id": id,
    };
    print(body);
    print(notificationspath);
    await DbBase().databaseRequest(notificationspath, DbBase().postRequestType,
        body: body);
  }
}
