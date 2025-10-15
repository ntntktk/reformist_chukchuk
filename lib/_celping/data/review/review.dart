import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ReviewService {
  final ApiClient apiClient; // API 호출 클라이언트
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  ReviewService({required this.apiClient});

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

  // 리뷰 조회
  Future<Response?> getReviewsByTargetIdx(int page, int targetIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/reviews',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'targetCelperIdx': targetIdx.toString(),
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
      print("getReviewsByTargetIdx error: $e");
      return null;
    }
  }

  // 리뷰 작성
  Future<Response?> postReview(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/reviews',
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
      print("postReview error: $e");
      return null;
    }
  }

  // 리뷰 삭제
  Future<Response?> deleteReviewByIdx(int reviewIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/reviews/$reviewIdx',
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
      print("deleteReviewByIdx error: $e");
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

// // 리뷰 조회
// Future<http.Response?> getReviewsByTargetIdx(int page, int targetIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/reviews').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'targetCelperIdx': targetIdx.toString(),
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
//     print("getReviewsByTargetIdx 에러: $e");
//     return null;
//   }
// }

// // 리뷰 작성
// Future<http.Response?> postReview(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/reviews');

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
//     print("postReview 에러: $e");
//     return null;
//   }
// }

// // 리뷰 삭제
// Future<http.Response?> deleteReviewByIdx(int reviewIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/reviews/$reviewIdx');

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
//     print("deleteReviewByIdx 에러: $e");
//     return null;
//   }
// }
