import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class QuestionService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  QuestionService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // 질문 및 답변 조회 (유형별)
  Future<Response?> getQuestionAndAnswerByType(int page, String type) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/qas',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'type': type,
        },
        headers: {
          'X-API-VERSION': '1',
          'Authorization': 'Bearer $accessToken',
        },
        // options: Options(
        //   headers: {
        //     'X-API-VERSION': '1',
        //     'Authorization': 'Bearer $accessToken',
        //   },
        // ),
      );
    } catch (e) {
      print("getQuestionAndAnswerByType error: $e");
      return null;
    }
  }

  // 질문 및 답변 조회 (검색어 기반)
  Future<Response?> getQuestionAndAnswerBySearchWord(
      int page, String search) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/qas',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'search': search,
        },
        headers: {
          'X-API-VERSION': '1',
          'Authorization': 'Bearer $accessToken',
        },
        // options: Options(
        //   headers: {
        //     'X-API-VERSION': '1',
        //     'Authorization': 'Bearer $accessToken',
        //   },
        // ),
      );
    } catch (e) {
      print("getQuestionAndAnswerBySearchWord error: $e");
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

// // 질문 및 답변 조회 (유형별)
// Future<http.Response?> getQuestionAndAnswerByType(int page, String type) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/qas').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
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
//     print("getQuestionAndAnswerByType 에러: $e");
//     return null;
//   }
// }

// // 질문 및 답변 조회 (검색어 기반)
// Future<http.Response?> getQuestionAndAnswerBySearchWord(
//     int page, String search) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/qas').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'search': search,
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
//     print("getQuestionAndAnswerBySearchWord 에러: $e");
//     return null;
//   }
// }
