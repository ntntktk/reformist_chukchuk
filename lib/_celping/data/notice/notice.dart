import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
// import 'api_client.dart'; // Replace with your actual API client import

class NoticeService {
  final ApiClient apiClient;
  static final _secureStorage = FlutterSecureStorage();

  NoticeService({required this.apiClient});

  // Access token retrieval
  static Future<String?> _getAccessToken() async {
    try {
      return await _secureStorage.read(key: 'accessToken');
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // Fetch Notices
  Future<Map<String, dynamic>> getNotices(int page) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      // Get the current date in the desired format
      String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

      // API call
      final response = await apiClient.get(
        '/api/notices',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'currentDate': currentDate,
        },
        token: accessToken,
      );

      return response.data; // Assumes API returns a JSON response
    } on DioException catch (e) {
      print("getNotices DioError: ${e.response?.data}");
      rethrow;
    } catch (e) {
      print("getNotices Error: $e");
      rethrow;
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

// // 공지사항 조회
// Future<http.Response?> getNotices(int page) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     // 현재 날짜 형식 설정
//     String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

//     // 요청 URI 설정
//     final uri = Uri.parse('$serverUrl/api/notices').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'currentDate': currentDate,
//       },
//     );

//     // GET 요청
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
//     print("getNotices 에러: $e");
//     return null;
//   }
// }
