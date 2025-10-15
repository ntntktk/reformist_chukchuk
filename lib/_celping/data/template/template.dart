import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TemplateService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  TemplateService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // 템플릿 조회
  Future<Response?> getTemplateByCelperIdx(int page,
      {required int celperIdx}) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/template',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
        },
        token: accessToken,
      );
    } catch (e) {
      print("getTemplateByCelperIdx error: $e");
      return null;
    }
  }

  // 템플릿 생성
  Future<Response?> postTemplate(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/template',
        data: data,
        // token: accessToken,
      );
    } catch (e) {
      print("postTemplate error: $e");
      return null;
    }
  }

  // 템플릿 수정
  Future<Response?> putTemplate(
      int templateIdx, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.put(
        '/api/template/$templateIdx',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      print("putTemplate error: $e");
      return null;
    }
  }

  // 템플릿 삭제
  Future<Response?> deleteTemplateByTemplateIdx(int templateIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/template/$templateIdx',
        // token: accessToken,
      );
    } catch (e) {
      print("deleteTemplateByTemplateIdx error: $e");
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

// // 템플릿 조회
// Future<http.Response?> getTemplateByCelperIdx(int page, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/template').replace(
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
//     print("getTemplateByCelperIdx 에러: $e");
//     return null;
//   }
// }

// // 템플릿 생성
// Future<http.Response?> postTemplate(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/template');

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
//     print("postTemplate 에러: $e");
//     return null;
//   }
// }

// // 템플릿 수정
// Future<http.Response?> putTemplate(
//     int templateIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/template/$templateIdx');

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
//     print("putTemplate 에러: $e");
//     return null;
//   }
// }

// // 템플릿 삭제
// Future<http.Response?> deleteTemplateByTemplateIdx(int templateIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/template/$templateIdx');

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
//     print("deleteTemplateByTemplateIdx 에러: $e");
//     return null;
//   }
// }
