import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

class CelperLoginHistoryService {
  // final Dio dio;
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  CelperLoginHistoryService({
    required this.apiClient,
  });

  // 액세스 토큰 가져오기
  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      Logger().i('AccessToken retrieved: $token');
      return token;
    } catch (e) {
      Logger().e("Error reading token from secure storage: $e");
      return null;
    }
  }

  // 로그인 히스토리 등록
  Future<Response?> postLoginHistory() async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      final response = await apiClient.post(
        '/api/login-histories',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application',
          'Authorization': 'Bearer $token',
        },
        // options: Options(
        //   headers: {
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //     'Authorization': 'Bearer $token',
        //   },
        // ),
      );

      return response;
    } catch (e) {
      Logger().e("postLoginHistory error: $e");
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

// // 로그인 히스토리 등록
// Future<http.Response?> postLoginHistory() async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/login-histories');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("postLoginHistory 에러: $e");
//     return null;
//   }
// }
