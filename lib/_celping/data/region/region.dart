import 'dart:convert';
// import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class RegionService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  RegionService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  Future<Response?> getRegionSido(int page) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.get(
        '/api/regions',
        queryParameters: {
          'page': page.toString(),
          'size': '50',
          'type': 'SIDO',
        },
        token: accessToken,
      );
    } catch (e) {
      print("getRegionSido 에러: $e");
      return null;
    }
  }

  Future<Response?> getRegiongunGu(int page, String sido) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.get(
        '/api/regions',
        queryParameters: {
          'page': page.toString(),
          'size': '50',
          'sort': 'sigungu,ASC',
          'type': 'SIGUNGU',
          'sido': sido,
        },
        token: accessToken,
      );
    } catch (e) {
      print("getRegiongunGu 에러: $e");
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

// // 시도 목록 조회
// Future<http.Response?> getRegionSido(int page) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/regions').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '50',
//         'type': 'SIDO',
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
//     print("getRegionSido 에러: $e");
//     return null;
//   }
// }

// // 군/구 목록 조회
// Future<http.Response?> getRegiongunGu(int page, String sido) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/regions').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '50',
//         'sort': 'sigungu,ASC',
//         'type': 'SIGUNGU',
//         'sido': sido,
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
//     print("getRegiongunGu 에러: $e");
//     return null;
//   }
// }
