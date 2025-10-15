import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lms_app/_celping/data/_base/api.dart';

class QuickCelpingService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  QuickCelpingService({required this.apiClient});

  // Access token retrieval
  Future<String?> _getAccessToken() async {
    try {
      return await _secureStorage.read(key: 'accessToken');
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // Get Quick Celping Celper list
  Future<Response?> getQuickCelpingCelper(
      int page, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/business-proposals',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': data['celperIdx'].toString(),
        },
        token: accessToken,
      );
    } catch (e) {
      print("getQuickCelpingCelper error: $e");
      return null;
    }
  }

  // Create Quick Celping Celper
  Future<Response?> postQuickCelpingCelper(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/business-proposals',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      print("postQuickCelpingCelper error: $e");
      return null;
    }
  }

  // Confirm Quick Celping Celper
  Future<Response?> putConfirmQuickCelpingCelper(
      int quickCelpingCelperIdx, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.put(
        '/api/business-proposals/$quickCelpingCelperIdx',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      print("putConfirmQuickCelpingCelper error: $e");
      return null;
    }
  }

  // Delete Quick Celping Celper
  Future<Response?> deleteQuickCelpingCelper(int quickCelpingCelperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/business-proposals/$quickCelpingCelperIdx',
        token: accessToken,
      );
    } catch (e) {
      print("deleteQuickCelpingCelper error: $e");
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

// // Quick Celping Celper 목록 조회
// Future<http.Response?> getQuickCelpingCelper(
//     int page, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/business-proposals').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'celperIdx': data['celperIdx'].toString(),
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
//     print("getQuickCelpingCelper 에러: $e");
//     return null;
//   }
// }

// // Quick Celping Celper 생성
// Future<http.Response?> postQuickCelpingCelper(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/business-proposals');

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
//     print("postQuickCelpingCelper 에러: $e");
//     return null;
//   }
// }

// // Quick Celping Celper 확인
// Future<http.Response?> putConfirmQuickCelpingCelper(
//     int quickCelpingCelperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$serverUrl/api/business-proposals/$quickCelpingCelperIdx');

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
//     print("putConfirmQuickCelpingCelper 에러: $e");
//     return null;
//   }
// }

// // Quick Celping Celper 삭제
// Future<http.Response?> deleteQuickCelpingCelper(
//     int quickCelpingCelperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$serverUrl/api/business-proposals/$quickCelpingCelperIdx');

//     final response = await http.delete(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("deleteQuickCelpingCelper 에러: $e");
//     return null;
//   }
// }
