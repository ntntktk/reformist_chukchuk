import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
// import 'ApiClient.dart'; // ApiClient 클래스가 포함된 파일을 import

import 'package:dio/dio.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LargeActivityFieldService {
  // class ActivityService {

  final ApiClient apiClient;

  LargeActivityFieldService({required this.apiClient});

  /// Get access token from shared preferences
  Future<String?> _getAccessToken() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString('accessToken');
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  /// Fetch Large Activity Field by query parameters
  Future<Response?> getLargeActivityField(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.get(
        '/api/activities/large',
        queryParameters: {'content': data['content'] ?? ''},
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("getLargeActivityField error: $e");
      return null;
    }
  }

  /// Update Large Activity Field
  Future<Response?> putLargeActivityField(
      String celperIdx, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.put(
        '/api/celpers/$celperIdx/large/activities',
        data: data,
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("putLargeActivityField error: $e");
      return null;
    }
  }

  /// Fetch all Large Activity Fields
  Future<Response?> getLargeActivityFieldAll() async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.get(
        '/api/activities/large',
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("getLargeActivityFieldAll error: $e");
      return null;
    }
  }
}

// final apiClient = ApiClient();

// // 토큰 가져오기 함수
// Future<String?> getAccessToken() async {
//   try {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('accessToken');
//   } catch (e) {
//     print("토큰을 가져오는 중 오류 발생: $e");
//     return null;
//   }
// }

// // Large Activity Field 가져오기
// Future<Response> getLargeActivityField(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final response = await apiClient.get(
//       '/api/activities/large',
//       queryParameters: {'content': data['content'] ?? ''},
//     );

//     return response;
//   } catch (e) {
//     print("getLargeActivityField 에러: $e");
//     rethrow;
//   }
// }

// // Large Activity Field 업데이트
// Future<Response> putLargeActivityField(
//     String celperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final response = await apiClient.put(
//       '/api/celpers/$celperIdx/large/activities',
//       data: data,
//     );

//     return response;
//   } catch (e) {
//     print("putLargeActivityField 에러: $e");
//     rethrow;
//   }
// }

// // 모든 Large Activity Field 가져오기
// Future<Response> getLargeActivityFieldAll() async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final response = await apiClient.get('/api/activities/large');

//     return response;
//   } catch (e) {
//     print("getLargeActivityFieldAll 에러: $e");
//     rethrow;
//   }
// }

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";

// // 토큰 가져오기 함수
// Future<String?> getAccessToken() async {
//   try {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('accessToken');
//   } catch (e) {
//     print("토큰을 가져오는 중 오류 발생: $e");
//     return null;
//   }
// }

// // Large Activity Field 가져오기
// // 특정 데이터를 기반으로 대분류 활동 필드를 조회
// Future<http.Response> getLargeActivityField(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/activities/large').replace(
//       queryParameters: {'content': data['content'] ?? ''},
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
//     print("getLargeActivityField 에러: $e");
//     rethrow;
//   }
// }

// // Large Activity Field 업데이트
// // 특정 celperIdx의 활동 필드 데이터를 업데이트
// Future<http.Response> putLargeActivityField(
//     String celperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/large/activities');

//     final response = await http.put(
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
//     print("putLargeActivityField 에러: $e");
//     rethrow;
//   }
// }

// // 모든 Large Activity Field 가져오기
// Future<http.Response> getLargeActivityFieldAll() async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/activities/large');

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
//     print("getLargeActivityFieldAll 에러: $e");
//     rethrow;
//   }
// }
