import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DbBase {
  var postRequestType = "POST";
  var getRequestType = "GET";
  var patchRequestType = "PUT";
  var deleteRequestType = "DELETE";

  databaseRequest(String link, String type,
      {Map<String, dynamic>? body,
      Map<String, String>? bodyFields,
      Map<String, String>? headers}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("access_token");

      headers ??= {
        'Content-Type': 'application/json',
        'Authorization': "Bearer ${token ?? ""}"
      };
      printOut(type);
      var request = http.Request(type, Uri.parse(link));
      if (body != null) {
        request.body = json.encode(body);
      }

      if (bodyFields != null) {
        request.bodyFields = bodyFields;
      }
      printOut(link);

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      return response.stream.bytesToString();
    } catch (e, s) {
      printOut("Error on api $link $e $s");
    }
  }
}
