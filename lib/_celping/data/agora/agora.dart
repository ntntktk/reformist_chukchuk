import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/ui/config/config.dart';

// 서버 URL 설정
// const String agoraServer = "https://your-agora-server.com";
// const String sttServer = "https://your-stt-server.com";
// const String sttTestServer = "https://your-stt-test-server.com";

// RTC 토큰 가져오기 (POST 요청)
// - Agora 서버에서 RTC 토큰을 요청
Future<String?> fetchToken(
    String uid, String channelName, String tokenRole) async {
  try {
    final uri = Uri.parse('${config['agoraServer']}/fetch_rtc_token');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'uid': uid,
        'channelName': channelName,
        'role': tokenRole,
      }),
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return responseData['token'];
    } else {
      print("fetchToken 실패: ${response.statusCode}, ${response.body}");
      return null;
    }
  } catch (e) {
    print("fetchToken 에러: $e");
    return null;
  }
}

// RTC 토큰 가져오기 (GET 요청)
// - Agora 서버에서 RTC 토큰을 요청
Future<String?> getToken(String channelName) async {
  try {
    final uri = Uri.parse(
        '${config['agoraServer']}/rtcToken?channelName=$channelName&uid=0');

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return responseData['key'];
    } else {
      print("getToken 실패: ${response.statusCode}, ${response.body}");
      return null;
    }
  } catch (e) {
    print("getToken 에러: $e");
    return null;
  }
}

// STT 시작 요청
// - STT 서버에 STT를 시작하도록 요청
Future<http.Response?> postStt(String uid, String channelName) async {
  try {
    final uri = Uri.parse('${config['sttServer']}/api/rtt/start');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'channelName': channelName,
        'userId': uid,
      }),
    );

    return response;
  } catch (e) {
    print("postStt 에러: $e");
    return null;
  }
}

// STT 중지 요청
// - STT 서버에 STT를 중지하도록 요청
Future<http.Response?> stopStt(String channelName) async {
  try {
    final uri = Uri.parse('${config['sttServer']}/api/rtt/stop');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'channelName': channelName,
      }),
    );

    return response;
  } catch (e) {
    print("stopStt 에러: $e");
    return null;
  }
}

// STT 테스트 요청
// - 테스트 서버에 메시지를 보내 테스트 수행
Future<http.Response?> testSttTest(String message) async {
  try {
    final uri = Uri.parse('${config['sttTestServer']}/api/rtt/test').replace(
      queryParameters: {'message': message},
    );

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    return response;
  } catch (e) {
    print("testSttTest 에러: $e");
    return null;
  }
}
