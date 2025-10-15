import 'dart:convert';
// import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
// import 'package:your_project/services/api_client.dart';

class CelperHistoryService {
  final ApiClient apiClient;

  CelperHistoryService({required this.apiClient});

  // Access token retrieval
  Future<String?> _getAccessToken() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString('accessToken');
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // Fetch profile name history
  Future<Response?> getProfileNameHistory(int page, int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/profiles/history',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
        },
        token: accessToken,
      );
    } catch (e) {
      print("Error in getProfileNameHistory: $e");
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

// // 프로필 이름 변경 이력 조회
// Future<http.Response?> getProfileNameHistory(int page, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/profiles/history').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'celperIdx': celperIdx.toString(),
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
//     print("getProfileNameHistory 에러: $e");
//     return null;
//   }
// }
