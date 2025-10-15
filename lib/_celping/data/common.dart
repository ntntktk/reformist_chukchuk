import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
// import 'api_client.dart';
import 'package:dio/dio.dart';

class ApiHelper {
  final ApiClient _apiClient;

  ApiHelper() : _apiClient = ApiClient();

  /// API 요청 처리
  Future<Response?> api(String method, String path,
      {Map<String, dynamic>? queryParameters, dynamic data}) async {
    try {
      // 요청 생성 및 전송
      final response = await _sendRequest(method, path,
          queryParameters: queryParameters, data: data);

      // 401 상태 코드 처리
      if (response.statusCode == 401) {
        bool result = await _refreshToken();
        if (result) {
          // 액세스 토큰 갱신 후 요청 재전송
          return await _sendRequest(method, path,
              queryParameters: queryParameters, data: data);
        }
      }

      // 기타 상태 코드 처리
      if (response.statusCode == 404) {
        print("리소스를 찾을 수 없습니다: ${response.data}");
      }

      return response;
    } catch (e) {
      print("API 요청 중 오류 발생: $e");
      return null;
    }
  }

  /// 요청 전송 로직
  Future<Response> _sendRequest(String method, String path,
      {Map<String, dynamic>? queryParameters, dynamic data}) async {
    try {
      switch (method.toUpperCase()) {
        case 'GET':
          return await _apiClient.get(path, queryParameters: queryParameters);
        case 'POST':
          return await _apiClient.post(path,
              data: data, queryParameters: queryParameters);
        case 'PUT':
          return await _apiClient.put(path,
              data: data, queryParameters: queryParameters);
        case 'DELETE':
          return await _apiClient.delete(path,
              data: data, queryParameters: queryParameters);
        default:
          throw Exception("Unsupported HTTP method: $method");
      }
    } catch (e) {
      rethrow;
    }
  }

  /// SharedPreferences에서 액세스 토큰 가져오기
  static Future<String?> getAccessToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('accessToken');
    } catch (e) {
      print("Error fetching access token: $e");
      return null;
    }
  }

  /// 리프레시 토큰으로 액세스 토큰 갱신
  Future<bool> _refreshToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? refreshToken = prefs.getString("refreshToken");

    if (refreshToken == null) return false;

    final response = await _apiClient.post('/oauth/token',
        data: {
          'refresh_token': refreshToken,
          'grant_type': 'refresh_token',
        },
        queryParameters: null);

    if (response.statusCode == 200) {
      final data = response.data;
      await prefs.setString('accessToken', data['access_token']);
      await prefs.setString('refreshToken', data['refresh_token']);
      return true;
    } else {
      print("리프레시 토큰 갱신 실패: ${response.data}");
      return false;
    }
  }

  /// 일정 시간 대기 함수
  Future<void> wait(int timeout) async {
    await Future.delayed(Duration(milliseconds: timeout));
  }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";

// // API 요청 함수
// Future<http.Response?> api(http.Request request) async {
//   try {
//     // 요청 전송
//     final response = await http.Response.fromStream(await request.send());

//     // 401 상태 코드 처리
//     if (response.statusCode == 401) {
//       bool result = await refreshToken();
//       if (result) {
//         // 액세스 토큰 갱신 후 요청 재전송
//         String? accessToken = await _getAccessToken();
//         if (accessToken != null) {
//           request.headers['Authorization'] = 'Bearer $accessToken';
//           return await api(request);
//         }
//       }
//     }

//     // 기타 상태 코드 처리
//     if (response.statusCode == 404) {
//       print("리소스를 찾을 수 없습니다: ${response.body}");
//     }

//     return response;
//   } catch (e) {
//     print("API 요청 중 오류 발생: $e");
//     return null;
//   }
// }

// // 리프레시 토큰으로 액세스 토큰 갱신
// Future<bool> refreshToken() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   String? refreshToken = prefs.getString("refreshToken");

//   if (refreshToken == null) return false;

//   final uri = Uri.parse('$serverUrl/oauth/token');
//   final response = await http.post(
//     uri,
//     headers: {
//       'Authorization': 'Basic xxxx',
//       'Content-Type': 'application/x-www-form-urlencoded',
//     },
//     body: {
//       'refresh_token': refreshToken,
//       'grant_type': 'refresh_token',
//     },
//   );

//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     await prefs.setString('accessToken', data['access_token']);
//     await prefs.setString('refreshToken', data['refresh_token']);
//     return true;
//   } else {
//     print("리프레시 토큰 갱신 실패: ${response.body}");
//     return false;
//   }
// }

// // 액세스 토큰 가져오기
// Future<String?> _getAccessToken() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   return prefs.getString('accessToken');
// }

// // 일정 시간 대기 함수
// Future<void> wait(int timeout) async {
//   await Future.delayed(Duration(milliseconds: timeout));
// }
