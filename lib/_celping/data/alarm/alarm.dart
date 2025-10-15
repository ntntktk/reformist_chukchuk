import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AlarmService {
  final ApiClient apiClient; // API 호출 클라이언트
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  AlarmService({required this.apiClient});

  // 액세스 토큰 가져오기
  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // 알람 데이터 조회
  Future<Response?> getAlarm({
    required int page,
    required int celperIdx,
    required bool isRead,
    required String type,
  }) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/alarms',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'targetCelperIdx': celperIdx.toString(),
          'isRead': isRead.toString(),
          'type': type,
        },
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("getAlarm error: $e");
      return null;
    }
  }

  // 알람 전송
  Future<Response?> sendAlarm(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/expo/message',
        data: data,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("sendAlarm error: $e");
      return null;
    }
  }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";

// // 액세스 토큰 가져오기
// Future<String?> getAccessToken() async {
//   try {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('accessToken');
//   } catch (e) {
//     print("토큰을 가져오는 중 오류 발생: $e");
//     return null;
//   }
// }

// // 알람 데이터 가져오기
// // - 특정 페이지, celperIdx, 읽음 여부, 타입에 따라 알람 데이터 조회
// Future<http.Response?> getAlarm(
//     int page, int celperIdx, bool read, String type) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/alarms').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'targetCelperIdx': celperIdx.toString(),
//         'isRead': read.toString(),
//         'type': type,
//       },
//     );

//     final response = await http.get(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("getAlarm 에러: $e");
//     return null;
//   }
// }

// // 알람 전송
// // - 알람 데이터를 POST 요청으로 전송
// Future<http.Response?> sendAlarm(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/expo/message');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode(data),
//     );

//     return response;
//   } catch (e) {
//     print("sendAlarm 에러: $e");
//     return null;
//   }
// }
